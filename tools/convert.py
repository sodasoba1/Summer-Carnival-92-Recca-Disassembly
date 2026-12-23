#!/usr/bin/env python3
"""Turn graphics and maps into files that common editors open, and back.

    python3 tools/convert.py export     assets/ -> edit/
    python3 tools/convert.py import     edit/ -> assets/ (only files that changed)
    python3 tools/convert.py test       convert there and back, compare

edit/chr/NN.png          4 KiB of tiles each, 16 x 16 tiles, NN = first 1 KiB CHR bank (hex).
                         Four colours; keep the image size and the palette.
edit/chr_tall/NN.png     the same tiles as 8x16 pairs, the way sprites use them.
edit/maps/NAME.tmj       a map for Tiled (https://www.mapeditor.org): the pages of the map
                         below each other, 16 x 16 blocks each. The property "pages" is the
                         order in which the game shows them, the last one first.
edit/maps/NAME.png       the blocks of that map; a picture for Tiled, not read back.
edit/blocks/NAME.tmj     what the blocks are made of, for Tiled: 2 x 2 tiles each, 16 blocks in a
                         row, in the order of maps/NAME.png. The tileset shows the 256 tiles four
                         times, once per palette; all four tiles of a block need the same palette.

Change a tile in chr/ or chr_tall/, not in both. Then run `make`.
edit/ holds graphics of the game, so never commit it.
"""
import json
import re
import struct
import sys
import tempfile
import zlib
from pathlib import Path

from extract import ROOT

GREY = bytes([0, 0, 0, 96, 96, 96, 176, 176, 176, 255, 255, 255])
# RGB of the 64 NES colours, for display only.
NES = bytes.fromhex(
    "7c7c7c0000fc0000bc4428bc940084a80020a81000881400503000007800006800005800004058000000000000000000"
    "bcbcbc0078f80058f86844fcd800cce40058f83800e45c10ac7c0000b80000a80000a844008888000000000000000000"
    "f8f8f83cbcfc6888fc9878f8f878f8f85898f87858fca044f8b800b8f81858d85458f89800e8d8787878000000000000"
    "fcfcfca4e4fcb8b8f8d8b8f8f8b8f8f8a4c0f0d0b0fce0a8f8d878d8f878b8f8b8b8f8d800fcfcf8d8f8000000000000")


# --- PNG ---------------------------------------------------------------------

def write_png(path: Path, width: int, pixels: bytes, palette: bytes) -> None:
    """8-bit picture with a palette."""
    height = len(pixels) // width
    raw = b"".join(b"\0" + pixels[y * width:(y + 1) * width] for y in range(height))
    chunk = lambda kind, data: struct.pack(">I", len(data)) + kind + data + struct.pack(">I", zlib.crc32(kind + data))
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 3, 0, 0, 0)) +
                     chunk(b"PLTE", palette) + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b""))


def read_png(path: Path) -> tuple[int, list[tuple[int, int, int]]]:
    """Width and RGB pixels of any PNG that is not interlaced."""
    data = path.read_bytes()
    if data[:8] != b"\x89PNG\r\n\x1a\n":
        raise ValueError(f"{path}: not a PNG file")
    at, chunks = 8, {}
    while at < len(data):
        size, kind = struct.unpack(">I4s", data[at:at + 8])
        chunks[kind] = chunks.get(kind, b"") + data[at + 8:at + 8 + size]
        at += size + 12
    width, height, depth, color, _, _, interlace = struct.unpack(">IIBBBBB", chunks[b"IHDR"])
    channels = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}[color]
    if interlace or depth == 16:
        raise ValueError(f"{path}: save it without interlacing and with 8 bits per channel")
    stride, step = (width * channels * depth + 7) // 8, max(1, channels * depth // 8)
    raw, last, rows = zlib.decompress(chunks[b"IDAT"]), bytearray(stride), []
    for y in range(height):
        kind, line = raw[y * (stride + 1)], bytearray(raw[y * (stride + 1) + 1:(y + 1) * (stride + 1)])
        for i in range(stride):
            a = line[i - step] if i >= step else 0
            b, c = last[i], last[i - step] if i >= step else 0
            if kind == 1:
                line[i] = (line[i] + a) & 255
            elif kind == 2:
                line[i] = (line[i] + b) & 255
            elif kind == 3:
                line[i] = (line[i] + (a + b) // 2) & 255
            elif kind == 4:
                pa, pb, pc = abs(b - c), abs(a - c), abs(a + b - 2 * c)
                line[i] = (line[i] + (a if pa <= pb and pa <= pc else b if pb <= pc else c)) & 255
        rows.append(line)
        last = line
    pixels = []
    for line in rows:
        for x in range(width):
            if depth < 8:
                v = line[x * depth // 8] >> (8 - depth - x * depth % 8) & ((1 << depth) - 1)
                value = (v * 255 // ((1 << depth) - 1),) * 3 if color == 0 else v
            else:
                part = line[x * channels:(x + 1) * channels]
                value = part[0] if color == 3 else tuple(part[:3]) if channels > 2 else (part[0],) * 3
            pixels.append(tuple(chunks[b"PLTE"][value * 3:value * 3 + 3]) if color == 3 else value)
    return width, pixels


# --- Tiles -------------------------------------------------------------------

def tile_pixels(data: bytes) -> list[int]:
    return [(data[y] >> (7 - x) & 1) | (data[y + 8] >> (7 - x) & 1) << 1 for y in range(8) for x in range(8)]


def tile_place(n: int, tall: bool) -> tuple[int, int]:
    """Column and row of tile n of 256 in the picture."""
    return (n // 2 % 16, n // 32 * 2 + n % 2) if tall else (n % 16, n // 16)


def chr_to_pixels(data: bytes, tall: bool) -> bytes:
    out = bytearray(128 * 128)
    for n in range(256):
        col, row = tile_place(n, tall)
        for i, v in enumerate(tile_pixels(data[n * 16:n * 16 + 16])):
            out[(row * 8 + i // 8) * 128 + col * 8 + i % 8] = v
    return bytes(out)


def pixels_to_chr(path: Path, tall: bool) -> bytes:
    width, pixels = read_png(path)
    if width != 128 or len(pixels) != 128 * 128:
        raise ValueError(f"{path}: must be 128 x 128 pixels")
    shades = {tuple(GREY[i * 3:i * 3 + 3]): i for i in range(4)}
    wrong = set(pixels) - set(shades)
    if wrong:
        raise ValueError(f"{path}: colour {sorted(wrong)[0]} is not one of the four of the exported file")
    out = bytearray(4096)
    for n in range(256):
        col, row = tile_place(n, tall)
        for i in range(64):
            v = shades[pixels[(row * 8 + i // 8) * 128 + col * 8 + i % 8]]
            out[n * 16 + i // 8] |= (v & 1) << (7 - i % 8)
            out[n * 16 + 8 + i // 8] |= (v >> 1) << (7 - i % 8)
    return bytes(out)


# --- Data in the source --------------------------------------------------------

class Source:
    """The bytes behind labels made of .incbin, .byte and .res, and the files they come from."""

    def __init__(self, assets: Path):
        self.assets, self.lines, self.at = assets, {}, {}
        for path in sorted((ROOT / "src").glob("bank*/*.asm")):
            text = path.read_text().splitlines()
            for i, line in enumerate(text):
                if m := re.match(r"(\w+):", line):
                    self.lines[m[1]] = text, i + 1

    def parts(self, label: str) -> list[tuple[str | None, bytes]]:
        """(asset file or None, bytes) for each statement up to the next label."""
        text, i = self.lines[label]
        out = []
        while i < len(text) and not re.match(r"\w+:", text[i]):
            code = text[i].split(";")[0].strip()
            if m := re.match(r'\.incbin "(.*?)"', code):
                out.append((m[1], (self.assets / m[1]).read_bytes()))
            elif code.startswith(".byte"):
                out.append((None, bytes(int(v.strip().lstrip("$"), 16 if "$" in v else 10) for v in code[5:].split(","))))
            elif m := re.match(r"\.res (\d+), \$(\w+)", code):
                out.append((None, bytes([int(m[2], 16)]) * int(m[1])))
            i += 1
        return out

    def data(self, label: str) -> bytes:
        return b"".join(d for _, d in self.parts(label))

    def store(self, label: str, data: bytes) -> list[str]:
        """Write data back to the asset files behind label; returns the changed ones."""
        old = self.data(label)
        if len(data) != len(old):
            raise ValueError(f"{label}: {len(data)} bytes, but there is room for {len(old)}")
        changed, at = [], 0
        for name, part in self.parts(label):
            new = data[at:at + len(part)]
            at += len(part)
            if new != part:
                if name is None:
                    raise ValueError(f"{label}: this part is written as .byte in the source; change it there")
                (self.assets / name).write_bytes(new)
                changed.append(name)
        return changed


def maps() -> list[dict]:
    """One entry per set of map blocks, from the map_header and screen_header lines."""
    out = {}
    for path in (ROOT / "src" / "bank08" / "script_engine.asm", ROOT / "src" / "bank13" / "screens.asm"):
        for m in re.finditer(r"^\s+(map|screen)_header (.*)$", path.read_text(), re.M):
            f = [v.strip() for v in m[2].split(",")]
            if m[1] == "map":
                _, pages, blocks, tiles, attrs, _, chr0, chr1, _, palette = f
            else:
                (_, blocks, tiles, attrs, palette, chr0, chr1), pages = f[:7], None
            if blocks != "Map_Solid0" and blocks not in out:
                out[blocks] = dict(name=re.sub(r"_(Blocks|Map)$", "", blocks), blocks=blocks, tiles=tiles, attrs=attrs,
                                   palette=palette, chr=(int(chr0[1:], 16), int(chr1[1:], 16)),
                                   pages=pages if pages != "Map_Solid0" else None, height=16 if m[1] == "map" else 15)
    return list(out.values())


def block_picture(src: Source, info: dict, count: int) -> tuple[bytes, bytes]:
    """Pixels (16 blocks per row) and palette of a map's blocks."""
    chr_, tiles = src.data_chr, src.data(info["tiles"]).ljust(count * 4, b"\0")
    attrs = src.data(info["attrs"]).ljust(count, b"\0")
    height = (count + 15) // 16 * 16
    out = bytearray(256 * height)
    for n in range(count):
        for q in range(4):
            tile = tiles[n * 4 + q]
            at = (info["chr"][tile >> 7] & 0xFE) * 1024 + (tile & 0x7F) * 16
            left, top = n % 16 * 16 + q % 2 * 8, n // 16 * 16 + q // 2 * 8
            for i, v in enumerate(tile_pixels(chr_[at:at + 16])):
                out[(top + i // 8) * 256 + left + i % 8] = (attrs[n] & 3) * 4 + v
    return bytes(out), rgb_palette(src, info)


def rgb_palette(src: Source, info: dict) -> bytes:
    colors = src.data(info["palette"])[:12].ljust(12, b"\x0f")
    return b"".join(NES[c % 64 * 3:c % 64 * 3 + 3] for p in range(4) for c in b"\x0f" + colors[p * 3:p * 3 + 3])


def tiled(name: str, image: str, columns: int, rows: int, size: int, width: int, cells: list[int], props: dict) -> str:
    """A Tiled map with one layer and one tileset."""
    kind = lambda v: "int" if isinstance(v, int) else "string"
    return json.dumps(dict(
        type="map", version="1.10", orientation="orthogonal", renderorder="right-down", infinite=False,
        width=width, height=len(cells) // width, tilewidth=size, tileheight=size, nextlayerid=2, nextobjectid=1,
        tilesets=[dict(firstgid=1, name=name, image=image, imagewidth=columns * size, imageheight=rows * size, tilewidth=size,
                       tileheight=size, tilecount=columns * rows, columns=columns, margin=0, spacing=0)],
        layers=[dict(id=1, name="blocks", type="tilelayer", width=width, height=len(cells) // width, x=0, y=0, opacity=1,
                     visible=True, data=cells)],
        properties=[dict(name=k, type=kind(v), value=v) for k, v in props.items()]), indent=1)


def read_tiled(path: Path) -> tuple[list[int], dict]:
    tmj = json.loads(path.read_text())
    layer = next((l for l in tmj["layers"] if l["type"] == "tilelayer"), None)
    if not layer or not isinstance(layer.get("data"), list):
        raise ValueError(f"{path}: needs one tile layer, saved with the CSV tile layer format")
    return layer["data"], {p["name"]: p["value"] for p in tmj.get("properties", [])}


def block_sets() -> list[dict]:
    """The maps, but only one for each set of blocks."""
    out = {}
    for info in maps():
        out.setdefault(info["tiles"], dict(info, name=re.sub(r"_BlockTiles$", "", info["tiles"])))
    return list(out.values())


def export_blocks(src: Source, info: dict, folder: Path) -> None:
    tiles, sheet = src.data(info["tiles"]), bytearray(128 * 512)
    count = len(tiles) // 4
    attrs = src.data(info["attrs"]).ljust(count, b"\0")
    for n in range(1024):
        at = (info["chr"][n >> 7 & 1] & 0xFE) * 1024 + (n & 0x7F) * 16
        for i, v in enumerate(tile_pixels(src.data_chr[at:at + 16])):
            sheet[(n // 16 * 8 + i // 8) * 128 + n % 16 * 8 + i % 8] = (n >> 8) * 4 + v
    write_png(folder / f"{info['name']}.png", 128, bytes(sheet), rgb_palette(src, info))
    cells = [0] * (32 * 2 * ((count + 15) // 16))
    for n in range(count):
        for q in range(4):
            cells[(n // 16 * 2 + q // 2) * 32 + n % 16 * 2 + q % 2] = (attrs[n] & 3) * 256 + tiles[n * 4 + q] + 1
    (folder / f"{info['name']}.tmj").write_text(tiled(info["name"], f"{info['name']}.png", 16, 64, 8, 32, cells, {}))


def import_blocks(src: Source, info: dict, path: Path) -> list[str]:
    cells, _ = read_tiled(path)
    tiles, attrs = bytearray(src.data(info["tiles"])), bytearray(src.data(info["attrs"]))
    for n in range(len(tiles) // 4):
        four = [cells[(n // 16 * 2 + q // 2) * 32 + n % 16 * 2 + q % 2] - 1 for q in range(4)]
        where = f"{path}: block {n} (column {n % 16}, row {n // 16})"
        if not all(0 <= c < 1024 for c in four):
            raise ValueError(f"{where} has an empty or flipped tile")
        if len({c >> 8 for c in four}) > 1:
            raise ValueError(f"{where} mixes palettes; take all four tiles from the same quarter of the tileset")
        tiles[n * 4:n * 4 + 4] = bytes(c & 255 for c in four)
        if n < len(attrs) and attrs[n] & 3 != four[0] >> 8:
            if info["attrs"] == "Map_Solid0":
                raise ValueError(f"{where}: this map has only the first palette, for all blocks")
            attrs[n] = attrs[n] & 0xFC | four[0] >> 8
    return src.store(info["tiles"], bytes(tiles)) + src.store(info["attrs"], bytes(attrs))


# --- Commands ------------------------------------------------------------------

def export(assets: Path, edit: Path) -> int:
    chr_ = (assets / "chr.bin").read_bytes()
    for bank in range(0, len(chr_) // 1024, 4):
        for folder, tall in (("chr", False), ("chr_tall", True)):
            write_png(edit / folder / f"{bank:02X}.png", 128, chr_to_pixels(chr_[bank * 1024:bank * 1024 + 4096], tall), GREY)
    src = Source(assets)
    src.data_chr = chr_
    for info in maps():
        blocks = src.data(info["blocks"])
        blocks = blocks[:len(blocks) // 16 * 16]
        count = max(max(blocks) + 1, len(src.data(info["tiles"])) // 4)
        write_png(edit / "maps" / f"{info['name']}.png", 256, *block_picture(src, info, count))
        props = {"blocks": count}
        if info["pages"]:
            props["pages"] = " ".join(map(str, src.data(info["pages"])))
        (edit / "maps" / f"{info['name']}.tmj").write_text(
            tiled(info["name"], f"{info['name']}.png", 16, (count + 15) // 16, 16, 16, [b + 1 for b in blocks], props))
    for info in block_sets():
        export_blocks(src, info, edit / "blocks")
    print(f"wrote {edit}/chr, chr_tall, maps and blocks")
    return 0


def import_(assets: Path, edit: Path) -> int:
    changed = []
    chr_ = (assets / "chr.bin").read_bytes()
    new = bytearray(chr_)
    for bank in range(0, len(chr_) // 1024, 4):
        at, old = bank * 1024, chr_[bank * 1024:bank * 1024 + 4096]
        got = []
        for folder, tall in (("chr", False), ("chr_tall", True)):
            path = edit / folder / f"{bank:02X}.png"
            if path.exists() and (data := pixels_to_chr(path, tall)) != old:
                got.append(data)
        if len(got) == 2 and got[0] != got[1]:
            raise ValueError(f"{bank:02X}.png differs from assets/ both in chr/ and in chr_tall/, in different ways; export again")
        if got:
            new[at:at + 4096] = got[0]
    if new != chr_:
        (assets / "chr.bin").write_bytes(new)
        changed.append("chr.bin")
    src = Source(assets)
    for info in maps():
        path = edit / "maps" / f"{info['name']}.tmj"
        if not path.exists():
            continue
        cells, props = read_tiled(path)
        old = src.data(info["blocks"])
        blocks = bytes(b - 1 if 0 < b <= props["blocks"] else fail(path, i, b) for i, b in enumerate(cells))
        changed += src.store(info["blocks"], blocks + old[len(old) // 16 * 16:])
        if info["pages"] and "pages" in props:
            changed += src.store(info["pages"], bytes(int(v) for v in props["pages"].split()))
    for info in block_sets():
        path = edit / "blocks" / f"{info['name']}.tmj"
        if path.exists():
            changed += import_blocks(src, info, path)
    print("changed: " + (", ".join(changed) if changed else "nothing"))
    return export(assets, edit) if changed else 0  # keeps chr/, chr_tall/ and the pictures of the maps in step


def fail(path: Path, i: int, value: int):
    what = "is empty" if value == 0 else "is flipped or not one of the map's blocks"
    raise ValueError(f"{path}: the cell in column {i % 16}, row {i // 16} {what}")


def test(assets: Path) -> int:
    """Export, spoil the copies, import and compare."""
    with tempfile.TemporaryDirectory(prefix="recca-convert-") as name:
        copy, edit = Path(name) / "assets", Path(name) / "edit"
        files = [p for p in assets.rglob("*.bin")]
        for p in files:
            q = copy / p.relative_to(assets)
            q.parent.mkdir(parents=True, exist_ok=True)
            q.write_bytes(p.read_bytes())
        export(copy, edit)
        src, spoiled = Source(copy), [copy / "chr.bin"]
        for info in maps():
            for label in (info["blocks"], info["pages"], info["tiles"], info["attrs"]):
                spoiled += [copy / f for f, _ in src.parts(label) if f] if label else []
        for p in spoiled:
            data = p.read_bytes()
            p.write_bytes(bytes(b ^ 1 for b in data))
        import_(copy, edit)
        bad = [p for p in files if (copy / p.relative_to(assets)).read_bytes() != p.read_bytes()]
    print(f"convert test: {'FAIL ' + ' '.join(p.name for p in bad) if bad else f'{len(set(spoiled))} files there and back: passed'}")
    return 1 if bad else 0


def main() -> int:
    if len(sys.argv) != 2 or sys.argv[1] not in ("export", "import", "test"):
        print(__doc__)
        return 1
    try:
        return {"export": lambda: export(ROOT / "assets", ROOT / "edit"), "import": lambda: import_(ROOT / "assets", ROOT / "edit"),
                "test": lambda: test(ROOT / "assets")}[sys.argv[1]]()
    except ValueError as error:
        print(error, file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
