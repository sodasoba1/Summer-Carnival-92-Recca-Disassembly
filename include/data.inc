; Macros for structured data

; Enemy created by a spawn command. chr and palette are allocated when it appears.
.macro spawn_record chr, palette, place, flags, type, vx, vy, var, angle, hp, score
        .byte chr
        .byte palette
        .byte place, flags, type, <(vx), <(vy), var, angle, hp, score
.endmacro

; Enemy with its own graphics setup: two CHR banks, two palettes, fixed position.
.macro boss_record chr0, chr1, palette0, palette1, flags, type, xpos, ypos, vx, vy, hp, score
        .byte chr0, chr1
        .byte palette0
        .byte palette1
        .byte flags, type, xpos, ypos, <(vx), <(vy), hp, score
.endmacro

; Scrolling map. first_page is counted down while scrolling.
.macro map_header bank, pages, blocks, tiles, attrs, solid, chr0, chr1, first_page, palette
        .byte bank
        .addr pages, blocks, tiles, attrs, solid
        .byte chr0, chr1, first_page
        .addr palette
.endmacro

; Full-screen picture.
.macro screen_header bank, blocks, tiles, attrs, palette, chr0, chr1, chr2, chr3
        .byte bank
        .addr blocks, tiles, attrs, palette
        .byte chr0, chr1, chr2, chr3
.endmacro

.macro raster_effect latch, handler, level, unused
        .byte latch
        .addr handler
        .byte level, unused
.endmacro

; Followed by columns x rows cells: bits 7-6 flips, bits 5-0 tile, 0 = empty. Cells are 8x16.
.macro metasprite columns, rows
        .byte (columns - 1) << 3 | (rows - 1)
.endmacro
