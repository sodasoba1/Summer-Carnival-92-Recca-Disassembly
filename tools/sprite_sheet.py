#!/usr/bin/env python3
"""Draw every ship, shot, enemy, boss, bullet and item with its name.

    python3 tools/sprite_sheet.py        writes edit/sprites/index.html and one PNG each

Needs a built ROM: the pictures come from build/recca.nes, so they show your changes.
Point at a frame in index.html to see its label in src/bank10/metasprites.asm and the
tiles it is made of, as FILE:TILE with FILE from edit/chr_tall/. The pictures are not
read back: change tiles in edit/chr_tall/, the layout of a sprite in metasprites.asm.

Tile banks and colours are those of the spawn records in src/bank08/spawn_commands.asm.
Bosses drawn as background show only their sprite parts here.
"""
import html
import sys

from convert import NES, tile_pixels, write_png
from extract import ROOT
from watch_enemy import BULLETS, CONST, ENEMIES, labels

OUT = ROOT / "edit" / "sprites"
SHARED = 0x05  # tile bank with shots, bullets and explosions, always in slot 3
FIXED = [(0x30, 0x21, 0x02), (0x30, 0x16, 0x06)]  # sprite palettes 2 and 3
# Objects without a spawn record look like the one that creates them.
PARENT = dict(HomingMissile="MissileBombSeeker", Rocket="HeavyRocketer", SpreadHomingShips="MiniBoss6Cannon", CoreShard="FinalBoss",
              HeavyOrbBomb="MiniBoss7Warper", HeavyBouncingOrb="MiniBoss7Warper", ThrownFlash="Boss4Form1ClusterBomber",
              SprayBomb="BombSprayer", SpiralRocket="SpinGunner", Caltrop="CaltropCarrier", DelayedRocket="MissileStrafer",
              GravityWell="MiniBoss9Rammer", RepulsorWell="MiniBoss9Rammer")

# Types that share a frame list use only the start of it.
FRAMES = {16: "Turret2 ItemCarrier DiveSideSweeper DiveSideSweeperMirror SideTurnerL SideTurnerR DelayedHomingShip DelayedHomingShipMirror "
              "ParkedFighter Harrier LaserTurret SpinGunner HomingMissile SpreadHomingShips SpiralRocket Turret",
          17: "MechSnakeHead OrbitRing Serpent LaserOrbJuggler SerpentB",
          12: "SpiralShooter", 5: "SlalomDropper SlalomType2",
          4: "Rebounder MechBugDropper ScreenSweeper ScreenSweeperMirror Slalom BoxBouncer Dasher HomingOrbs BounceDiver SideArcer"}
LIMIT = {name: count for count, names in FRAMES.items() for name in names.split()} | {
    "PodEscort": 6, "HeavyBouncingOrb": 1, "ItemPoints": 1, "SprayBomb": 1, "Hatch": 8}
# CHR slot and palette flags that differ from the parent's record.
FLAGS = dict(CoreShard=0x0E, HeavyOrbBomb=0x0F, HeavyBouncingOrb=0x0E, ThrownFlash=0x0F, SpreadHomingShips=0x05)
BULLET_FLAGS = dict(Dart=0x0F, FanDart=0x0F, GunshipBlast=0x0F, Beam=0x0F, PulseBeamRed=0x0F)
BULLET_PARENT = dict(SpreadDart="MiniBoss6Cannon", LaserBeamWide4="MiniBoss6Cannon", WhipArms="LaserTurret", BeamBurst="MiniBoss7Warper", EndingStar="StaffRoll")


class Rom:
    def __init__(self):
        data = (ROOT / "build" / "recca.nes").read_bytes()[16:]
        self.prg, self.chr = data[:0x20000], data[0x20000:]
        self.names = labels()
        self.at = {name: (bank, addr) for bank, table in self.names.items() for addr, name in table.items()}

    def byte(self, bank: int, addr: int) -> int:
        return self.prg[bank * 0x2000 + (addr & 0x1FFF)]

    def bytes(self, label: str, count: int) -> list[int]:
        bank, addr = self.at[label]
        return [self.byte(bank, addr + i) for i in range(count)]

    def frames(self, addr: int, count: int | None = None) -> list[int]:
        """Pointers of a frame list: count, or up to the next label. Some lists run into the next one."""
        out = []
        while True:
            pointer = self.byte(10, addr) | self.byte(10, addr + 1) << 8
            if not self.names[10].get(pointer, "").startswith("Sprite_"):
                return out
            out.append(pointer)
            addr += 2
            if len(out) == count or count is None and addr in self.names[10]:
                return out


def camel(name: str) -> str:
    return "".join(w.capitalize() for w in name.split("_"))


def records(rom: Rom) -> dict[int, tuple]:
    """enemy type -> ((bank, bank), (palette, palette), flags per frame) from the spawn commands."""
    out = {}
    for name in [n for n in rom.at if n.endswith("_Record")]:
        r = rom.bytes(name, 16)
        short = name[:-7]
        boss = r[9] in ENEMIES and camel(ENEMIES[r[9]]).lower() == short.lower()
        kind = r[9] if boss else r[6]
        flags = {}
        if boss and f"Cmd_Spawn_{short}_Flags" in rom.at:
            count = min(32, 7 if "Turrets" in short else 21)
            for frame, flag in zip(rom.bytes(f"Cmd_Spawn_{short}_Frame", count), rom.bytes(f"Cmd_Spawn_{short}_Flags", count)):
                flags.setdefault(frame, flag & 0x0F)
        base = r[8] & 0x0F if boss else 0
        palettes = (tuple(r[2:5]), tuple(r[5:8])) if boss else (tuple(r[1:4]),) * 2
        out[kind] = ((r[0], r[1]) if boss else (r[0], r[0]), palettes, base, flags)
    return out


def draw(rom: Rom, pointer: int, banks: list[int], palette: int) -> tuple[dict, list[str]]:
    """Pixels {(x, y): colour index} and the tiles of one sprite; slot = CHR slot and palette flags."""
    size, pixels, used = rom.byte(10, pointer), {}, []
    if size & 0x80:
        return pixels, used
    columns, rows = (size >> 3 & 15) + 1, (size & 7) + 1
    for n in range(columns * rows):
        cell = rom.byte(10, pointer + 1 + n)
        if not cell:
            continue
        tile = cell & 0x3E
        bank = banks[palette >> 2 & 3]
        used.append(f"{bank & 0xFC:02X}:{(bank & 3) * 32 + tile // 2}")
        for half in range(2):
            at = bank * 1024 + (tile + half) * 16
            for i, v in enumerate(tile_pixels(rom.chr[at:at + 16])):
                x, y = i % 8, half * 8 + i // 8
                x, y = 7 - x if cell & 0x40 else x, 15 - y if cell & 0x80 else y
                if v:
                    pixels[n % columns * 8 + x - columns * 4, n // columns * 16 + y - rows * 8] = (palette & 3) * 4 + v
    return pixels, used


def sheet(rom: Rom, name: str, group: str, text: str, frames: list[int], banks, palettes, flags_of) -> str:
    """Write NAME.png and return its card for index.html."""
    opening = rom.bytes("FinalBoss_ChrBanks", 16) if name == "FinalBoss" else []
    pictures = [draw(rom, p, [opening[i], *banks[1:]] if opening else banks, flags_of(i)) for i, p in enumerate(frames)]
    points = [xy for pixels, _ in pictures for xy in pixels]
    if not points:
        return ""
    w = 2 * max(max(abs(x), abs(x + 1)) for x, _ in points) + 4
    h = 2 * max(max(abs(y), abs(y + 1)) for _, y in points) + 4
    out = bytearray(w * len(frames) * h)
    for i, (pixels, _) in enumerate(pictures):
        for (x, y), v in pixels.items():
            out[(y + h // 2) * w * len(frames) + i * w + x + w // 2] = v
    rgb = b"".join(bytes([24, 24, 40]) if not i % 4 else NES[palettes[i // 4][i % 4 - 1] % 64 * 3:][:3] for i in range(16))
    write_png(OUT / f"{name}.png", w * len(frames), bytes(out), rgb)
    zoom, spans = 3 if w < 40 else 2, []
    for i, (p, (_, used)) in enumerate(zip(frames, pictures)):
        tip = html.escape(f"frame ${i:02X}: {rom.names[10][p]}\ntiles {' '.join(used) or 'none'}")
        spans.append(f'<i title="{tip}" style="width:{w * zoom}px;height:{h * zoom}px;background:url({name}.png) -{i * w * zoom}px 0/'
                     f'{w * len(frames) * zoom}px {h * zoom}px"></i>')
    return f'<section><h3>{name}</h3><small>{group}</small><p>{html.escape(text)}</p>{"".join(spans)}</section>\n'


def descriptions() -> dict[str, str]:
    text = (ROOT / "docs" / "OBJECTS.md").read_text(encoding="utf-8")
    out = {}
    for line in text.splitlines():
        cells = [c.strip() for c in line.split("|")[1:-1]]
        if len(cells) >= 3 and cells[0].startswith("`$"):
            out[cells[1]] = cells[-1]
    return out


def main() -> int:
    if not (ROOT / "build" / "recca.dbg").exists():
        print("Build first: make, or python tools/build.py", file=sys.stderr)
        return 1
    rom, text = Rom(), descriptions()
    known, names = records(rom), {camel(v): k for k, v in ENEMIES.items()}
    proper = {n.lower(): n for n in text}  # the spelling used in the docs
    items = rom.bytes("Stage_ItemChr", 1)[0]
    cards: dict[str, list[str]] = {}

    ships = [("ShipPlayer", 0x0A, "the player's ship: 0 = full left, 5 = level, 10 = full right"), ("ShipOption", 0x0B, "option"),
             ("ShipChargeGlow", 0x0E, "glow while the bomb charges")]
    for name, flag, note in ships:
        cards.setdefault("Player", []).append(sheet(rom, name, "ship slot", note, rom.frames(rom.at[f"{name}_Frames"][1]), [0, 0, items, SHARED],
                                                    [(0x0F,) * 3] * 2 + FIXED, lambda i, f=flag: f))
    table = rom.at["Shot_FramesTable"][1], rom.at["Shot_FramesTableHi"][1]
    for kind in range(8):
        name = camel(next(k for k, v in CONST.items() if k.startswith("SHOT_") and v == kind and k not in ("SHOT_PIERCES", "SHOT_SLOTS")))
        addr = rom.byte(10, table[0] + kind) | rom.byte(10, table[1] + kind) << 8
        flag = 0x0E if kind in (2, 3) else 0x0F
        cards["Player"].append(sheet(rom, name, f"shot type ${kind:02X}", "", rom.frames(addr), [0, 0, items, SHARED], [(0x0F,) * 3] * 2 + FIXED,
                                     lambda i, f=flag: f))
    for kind, constant in sorted(ENEMIES.items()):
        name = proper.get(camel(constant).lower(), camel(constant))
        at = rom.at["Enemy_FramesTable"][1] + kind * 2
        addr = rom.byte(10, at) | rom.byte(10, at + 1) << 8
        if not addr:
            continue
        if constant == "SCROLLS":
            continue
        source = names.get(PARENT.get(name, ""), kind)
        if name in PARENT:
            source = next(k for k, v in ENEMIES.items() if camel(v).lower() == PARENT[name].lower())
        chr_, palettes, base, flags = known.get(source, ((0, 0), ((0x0F,) * 3,) * 2, None, {}))
        if name in FLAGS:
            base, flags = FLAGS[name], {}
        bank2 = 0x2B if name == "DemoGameOver" else items
        section = "Bosses" if kind == CONST["ENEMY_FINAL_BOSS"] or 0x60 <= kind < 0x70 or "Boss" in name else "Enemies"
        if base is None:  # not from a record
            if kind >= 0x78 and name not in ("StageBanner", "CompleteBanner", "StartBanner"):
                section, base = "Items, explosions and texts", 0x0A
            elif kind in (0x7B, 0x7C, 0x7E):
                section, base, chr_ = "Items, explosions and texts", 0x02, (0x03, 0x03)
            else:
                section, base = "Items, explosions and texts", 0x0E
        cards.setdefault(section, []).append(sheet(
            rom, name, f"enemy type ${kind:02X}", text.get(name, ""), rom.frames(addr, LIMIT.get(name)), [*chr_, bank2, SHARED], [*palettes, *FIXED],
            lambda i, b=base, f=flags: b | f.get(max((k for k in f if k <= i and k >> 4 == i >> 4), default=-1), 0)))
    low, high = rom.at["Bullet_FramesTableLo"][1], rom.at["Bullet_FramesTableHi"][1]
    for kind, constant in sorted(BULLETS.items()):
        if constant == "PIERCES":
            continue
        name, addr = camel(constant), rom.byte(10, low + kind) | rom.byte(10, high + kind) << 8
        name = proper.get(name.lower(), name)
        banks, flag = [0x01, 0x01, items, SHARED], 0x0E
        if "Text" in name:
            banks, flag = [0x01, 0x01, 0x03, SHARED], 0x03 if "Naxat" in name else 0x0A
        palettes = [(0x0F,) * 3] * 2
        flag = BULLET_FLAGS.get(name, flag)
        of = (lambda i, f=flag: f)
        if name in BULLET_PARENT:
            kind_ = next(k for k, v in ENEMIES.items() if camel(v).lower() == BULLET_PARENT[name].lower())
            chr_, palettes, flag, _ = known[kind_]
            banks[:2] = chr_
            beams = rom.bytes("LinkAngle_BeamFrames", 16)
            of = (lambda i, w=name == "WhipArms": beams[i] & 0x0C if w else 0)
        cards.setdefault("Enemy bullets", []).append(sheet(rom, "Bullet" + name, f"bullet type ${kind:02X}", text.get(name, ""), rom.frames(addr), banks,
                                                           [*palettes, *FIXED], of))
    style = ("body{background:#14141f;color:#dde;font:15px/1.4 system-ui,sans-serif;margin:24px}main{display:flex;flex-wrap:wrap;align-items:flex-start;gap:12px}"
             "section{background:#181828;border:1px solid #334;border-radius:6px;padding:10px 12px;max-width:640px}h2{margin:28px 0 10px}"
             "h3{margin:0;font-size:16px}small{color:#99a}p{margin:4px 0 8px;color:#bbc}i{display:inline-block;image-rendering:pixelated;margin:2px}")
    body = "".join(f"<h2>{group}</h2><main>{''.join(c)}</main>" for group, c in cards.items())
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / "index.html").write_text(f'<!DOCTYPE html><html lang="en"><meta charset="utf-8"><title>Recca sprites</title><style>{style}</style>'
                                    f"<h1>Recca sprites</h1><p>Point at a frame for its label and tiles.</p>{body}</html>", encoding="utf-8")
    print(f"wrote {len(list(OUT.glob('*.png')))} pictures and {OUT / 'index.html'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
