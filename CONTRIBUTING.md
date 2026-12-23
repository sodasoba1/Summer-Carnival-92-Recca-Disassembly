# Contributing

Better names, comments and corrections are welcome. The aim is a readable source of the original game, so the ROM must stay byte-identical. Changes to the game itself belong in a fork.

## Before a pull request

```
make test
```

Without make: `python3 tools/build.py`, then `check_source.py`, `shift_test.py`, `smoke_test.py`, `convert.py test` and `sound_test.py` from `tools/`. All must pass. If you moved the border of a block marked `; no reader found`, `shift_test.py` may ask for new filler areas in `tests/shift_fillers.tsv`.

## Never commit

- a ROM, or anything cut out of one: `original/`, `assets/`, `edit/`, `build/`. Git ignores them; do not force them in.
- pictures of the game's graphics, also not in issues or in `docs/`.
- code or text from leaked material, or copied from another project without its licence.

## Names

| What | How | Example |
|---|---|---|
| routine or table | `Part_What`, words in capitals | `Enemy_BounceX`, `Shots_HitEnemies` |
| part of an object | the object's name first | `Lancer_Update`, `Lancer_Record` |
| branch target inside a routine | `@` and lower case | `@next_slot`, `@exit` |
| RAM | lower case, in `include/ram.inc`, with a description | `enemy_hp` |
| constant | capitals, in `include/constants.inc` | `SHOT_SLOTS` |
| nothing uses it | `Unused_` | `Unused_Intro` |

Name a thing after what it does or shows, not after a guess at its purpose. The name of an enemy appears in several places; search for all of them: the `_Update` routine, `ENEMY_...`, the `Cmd_Spawn_` command, its macro in `include/script.inc` and [docs/OBJECTS.md](docs/OBJECTS.md). `make sprites` shows every object with its name.

## Comments

- Plain, short English. Say why or what for; the instruction itself says how.
- Write what you have checked. `python3 tools/watch_enemy.py NAME` shows what an enemy really does. If you are not sure, write "probably".
- A label keeps its original address behind it: `WaitFrame:                              ; $E510`. Labels must be defined at the start of the line.
- Comments behind code start in column 41.
- A pointer is always a label, never a number. `check_source.py` looks for this.

## Reporting a mistake

Say where (file and label), what the source claims and how you saw that it is wrong: an emulator trace, a stage and position in the game, or a tool's output.
