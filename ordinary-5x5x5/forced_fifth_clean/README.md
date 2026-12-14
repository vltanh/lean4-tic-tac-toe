# Twenty complete continuations after a forced fifth-move block

For each line and hole in the table below, set

```
X5 = {1,120} union (line minus {hole})
O4 = {4,33,62,91}.
```

**O5 at the displayed hole has an ordinary nonlosing continuation against every later legal X move.** The controller reaches an actual O win or a permanent full-board defense by **O10**. This is a theorem about the twenty exact fifth-move positions, not a strategy from the empty board. The computational proof is not yet formalized in Lean.

| Line | Allowed O5 holes | Fourth priority cell |
|---|---|---:|
| `{104,108,112,116,120}` | `108,112,116` | 24 |
| `{1,6,11,16,21}` | `6,11,16,21` | 24 |
| `{100,105,110,115,120}` | `105,110,115` | 24 |
| `{24,48,72,96,120}` | `48,72,96` | 104 |
| `{1,26,51,76,101}` | `26,51,76,101` | 104 |
| `{20,45,70,95,120}` | `45,70,95` | 104 |

Cells are numbered `25*x+5*y+z`, with coordinates from zero through four. All 109 ordinary straight winning lines are used, and an actual win ends the game immediately.

## Controller and scope

Write `B=X5`, `R=O4+{h}`, and `d` for the last column. O5 blocks the unique current X four at `h`. At O6 and O7, take the first currently free cell in

```
0, 124, 31, d.
```

After O5, every surviving line contains at most one point of B. Consequently X6 and X7 cannot win, and no X8 move can win before O responds. This fact is checked directly from the independently regenerated geometry for every root.

When O6/O7 take 0 and 124, the actual equal-turn position is

```
X7 = B plus two arbitrary remaining cells
O7 = {0,4,33,62,91,124,h}.
```

This is exactly the proved domain of `clean_forced_companions`. Adoption of that strategy plays no extra move. Its complete ordinary continuation gives the O10 bound.

The four interception families are checked separately for every root:

| Family | Fixed X | O7 | Additional X marks through X8 | Positions |
|---|---|---|---:|---:|
| a | B+{0} | R+{124,31} | 2 | 6,216 |
| b | B+{124} | R+{0,31} | 2 | 6,216 |
| ac | B+{0,31} | R+{124,d} | 1 | 111 |
| bc | B+{124,31} | R+{0,d} | 1 | 111 |
| **Per root** | | | | **12,654** |
| **All twenty roots** | | | | **253,080** |

Each table quantifies every additional X subset outside its fixed occupied sets. A direct entry supplies O8 and a permanent certificate. A deferred entry supplies a legal O8 and a complete table for all 109 actual X9 choices; O9 then establishes the permanent defense. There are no winning-position exclusions or unresolved entries in these interception domains.

The geometric reflection swaps the x and y coordinates. It fixes `{1,120}`, O4 and the first three priority cells, and sends 24 to 104. This transports all four interception families exactly. The public verifier checks every reflected actual entry afresh, so the symmetry is a search reduction rather than a trusted substitute for replay.

The complete routing census contains **259,900 ordered X6/X7 histories**. Of these, 253,120 route to 126,560 distinct normal post-O7 states. The remaining 6,780 histories represent **752,580 ordered X6/X7/X8 interception histories**.

## Independent default replay

From the repository root:

```sh
python3 -B ordinary-5x5x5/forced_fifth_clean/verify.py
```

The default first replays `clean_forced_companions`, including its complete universal source theorem. It then checks all twenty prefix domains, all eighty interception tables, every complete later book, and actual response-interface trajectories. Python's standard library and a C++20 compiler are required. `--compiler` selects the compiler, and `--report PATH` writes the freshly checked counts. Optimized Python mode is rejected.

`--composition-only` checks the complete composition while retaining the published `clean_forced_companions` theorem as an explicit unreplayed dependency. Its report has `complete: false` and `complete_composition: true`; it is not the standalone default gate.

The manifest binds the exact public code and compressed archive by byte length and SHA-256. No discovery code, search status, stored matching or native search library is imported. Every planar support game is solved by exact minimax. The verifier freshly compiles the public crossing-line checker and finds a new matching for every direct parent and every later response.

Every zero token must be bound to a complete book at that exact colex index. The checker reconstructs the actual X8/O7 sets, checks the legal O8 move and the absence of an immediate X9 win, and verifies every one of its 109 children. Missing, extra, malformed or incomplete books fail. Working caches and address-space limits are restored after verification.

## Actual response interface

```python
from forced_fifth_clean.strategy import Family, initial, advance

family = Family(108)
reply5, node = initial(108)
reply6, node = advance(node, x6, family)
reply7, node = advance(node, x7, family)

while node["mode"] not in ("handoff", "OWIN"):
    reply, node = advance(node, next_actual_x_move, family)
```

Make `ordinary-5x5x5` importable for this example. `Root(h)` gives the exact starting position and priority. Each call accepts one legal actual X move and returns O's reply and actual occupied sets; a family for a different root is rejected. The normal source is initialized lazily at the exact post-O7 position, without adding a move. A final `handoff` includes its actual independently checked certificate, while `OWIN` denotes an actual O winning line. A permanent defense continues past the stated handoff round.
