# Sound

`Sound_Update` (bank 14) runs in NMI with PRG banks 6 and 7 mapped. It has ten channels: 0-4 for music and 5-9 for effects, each group being pulse 1, pulse 2, triangle, noise and DPCM. An effect channel in use replaces its music counterpart.

- To start a sound, write its number to `snd_request_music`, or number + priority (bits 7-6) to `snd_request_sfx`. An effect with a lower priority than the current one is dropped.
- `Sound_Headers` (bank 6) holds 41 entries of five stream pointers; 0 leaves a channel alone. `Snd_Crisis_Ch3` is channel 3 of the boss song. Parts of a stream are named after the first stream that uses them: `_Phrase` = called, `_Loop` = start of a loop, `_Repeat` = jump target. The same numbers are used by both request bytes.
- The in-game sound test offers 19 music and 23 effect entries.

## Streams

A byte below `$E0` starts a two-byte note: pitch (index into `Sound_PeriodTable`; `$54` = rest; a drum number on the DPCM channel), then vibrato group in bit 7, envelope group in bits 6-5 and length - 1 in bits 4-0. The timer starts at (length x 4) and loses the tempo each frame. Bytes from `$E0` are commands, written with the macros in `include/sound.inc`:

| Byte | Macro | Effect |
|---|---|---|
| `$E8-$EB` | `m_Envelope0`-`3` n | envelope n (`Sound_EnvelopeRanges`) for one of 4 groups |
| `$EC-$ED` | `m_Vibrato0`-`1` n | vibrato n for one of 2 groups |
| `$F0-$F3` | `m_Duty0`-`3` | pulse duty 0-3 |
| `$F4` | `m_LoopStart` n | start of a loop played n times |
| `$F5` | `m_LoopEnd` addr | end of the loop: jump back to addr |
| `$F6` | `m_SweepOff` | sweep off |
| `$F7` | `m_Sweep` | sweep on; the value is the next byte, which is then also read as a note |
| `$F8` | `m_Transpose` n | transpose by n |
| `$F9` | `m_Tempo` n | tempo: amount taken off the note timers each frame |
| `$FA` | `m_Skip` n | ignored |
| `$FC` | `m_Call` addr | call addr |
| `$FD` | `m_Jump` addr | jump to addr |
| `$FE` | `m_Return` | return |
| `$FF` | `m_End` | end; channel off |

Loops and calls share a six-byte stack per channel (`snd_stack`).

## Envelopes and vibrato

- An envelope is a run of bytes in `Sound_EnvelopeData` with a speed in 1/16 bytes per frame. While it moves, the upper digit of each byte is the volume. At the end it stays on the last byte and takes the lower digit.
- A vibrato works the same way. Its digits are signed, doubled and added to the low byte of the period, which stops at 0 and 255.
- A new note restarts both, except on the noise channel (envelope only) and DPCM.
- Triangle, noise and DPCM share one pair of vibrato settings, and noise and DPCM one set of envelopes.
- The final boss song sets vibrato 9; the table ends at 8. The bytes read past it raise the triangle's notes a little.
- A rest is volume 0. The triangle has no volume; it plays its lowest tone instead, about 27 Hz.

`tools/sound_test.py` checks this page: a separate player written from it must give the same volume, duty, period and note starts as `Sound_Update` for sounds `$01`-`$28` (DPCM is left out).

Effects and jingles are named after the place that first plays them (`include/constants.inc`); `Unused` ones can only be heard in the sound test.

## Songs

The titles are those of the soundtrack release, as listed at The Cutting Room Floor. "Track" is the number in the sound test.

| Track | Sound | Title | Constant | Streams | Played |
|---:|---|---|---|---|---|
| 01 | `$01` | AD 2302 | `MUSIC_AD_2302` | `Snd_Ad2302` | unused opening demo; only in the sound test |
| 02 | `$02` | Recca | `MUSIC_RECCA` | `Snd_Recca` | title screen, Area 7 |
| 03 | `$03` | Jetter | `MUSIC_JETTER` | `Snd_Jetter` | Stage 1 first half, Area 5 |
| 04 | `$04` | M.O.M. | `MUSIC_MOM` | `Snd_Mom` | Stage 1 second half, Area 3, Area 5 |
| 05 | `$05` | Hyde | `MUSIC_HYDE` | `Snd_Hyde` | Stage 2, Area 6 |
| 06 | `$06` | Heiner | `MUSIC_HEINER` | `Snd_Heiner` | Score and Time Attack, first half |
| 07 | `$07` | Elm-39 | `MUSIC_ELM_39` | `Snd_Elm39` | Stage 3, Stage 4 |
| 08 | `$08` | Gelgoog | `MUSIC_GELGOOG` | `Snd_Gelgoog` | Score and Time Attack, second half |
| 09 | `$09` | Tera | `MUSIC_TERA` | `Snd_Tera` | Area 2 |
| 10 | `$0A` | Deepspace | `MUSIC_DEEPSPACE` | `Snd_Deepspace` | Area 4 |
| 11 | `$0B` | Crisis | `MUSIC_CRISIS` | `Snd_Crisis` | bosses |
| 12 | `$0C` | Botsune | `MUSIC_BOTSUNE` | `Snd_Botsune` | final boss |
| 13 | `$0D` | Death-Troy | `MUSIC_DEATH_TROY` | `Snd_DeathTroy` | staff roll |
| 14 | `$0E` | Over | `MUSIC_OVER` | `Snd_Over` | game over, end of a run |
| 15 | `$0F` | D.A.D. | `MUSIC_DAD` | `Snd_Dad` | Area 1 |
| 16 | `$10` | Lovin' You | `MUSIC_LOVIN_YOU` | `Snd_LovinYou` | sound test screen, picked at random |
| 17 | `$11` | Dreamin' You | `MUSIC_DREAMIN_YOU` | `Snd_DreaminYou` | sound test screen, picked at random |
| 18 | `$28` | Throbbin' You | `MUSIC_THROBBIN_YOU` | `Snd_ThrobbinYou` | sound test screen, picked at random |
