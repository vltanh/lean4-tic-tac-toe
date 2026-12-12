# Complete continuations after the forced fifth replies at 122 and 123

For either fixed position below, **the displayed O5 block gives an ordinary nonlosing continuation against every later legal X move**. O establishes a permanent full-board defense by **O9**; the game need not end at round nine.

| Forced O5 reply | X5 | O4 |
|---|---|---|
| 122 | `{1,120,121,123,124}` | `{4,33,62,91}` |
| 123 | `{1,120,121,122,124}` | `{4,33,62,91}` |

These are two exact fifth-move cases. The theorem does not assert a strategy from an earlier position or settle the empty-board game. The independent Python/C++ proof is not yet formalized in Lean. The neighboring reply at 121 has its own separately verified package, [forced_fifth121](../forced_fifth121/).

Cells are numbered `25*x+5*y+z`, with coordinates from zero through four. Play uses all 109 ordinary straight winning lines and stops when either player actually wins.

## One controller for both roots

X threatens `{120,121,122,123,124}`, so O5 must occupy its missing cell h. After that block, every other live line contains at most one of the five fixed X marks. The verifier independently regenerates the lines and checks this fact for both roots.

For O6 and O7, play the first currently empty cell in `(0,31,24,100)`. By X7, only two X marks have been added, so every live line still contains at most three X marks. Consequently every subsequent X8 is nonwinning before O replies.

Let B be the relevant displayed X5 set and R=`{4,33,62,91,h}`. The same five families cover both controllers. Each table allows every additional X subset of the stated size outside its fixed occupied sets.

| Family | Fixed X | O7 | Additional X marks through X8 | Positions per root |
|---|---|---|---:|---:|
| main | B | R+{0,31} | 3 | 234,136 |
| a | B+{0} | R+{31,24} | 2 | 6,216 |
| b | B+{31} | R+{0,24} | 2 | 6,216 |
| ac | B+{0,24} | R+{31,100} | 1 | 111 |
| bc | B+{31,24} | R+{0,100} | 1 | 111 |
| **Total** | | | | **246,790** |

The full routing check covers 12,995 ordered X6/X7 histories per root. The five frame counts are 12,656, 112, 224, one, and two. Each prefix has 111 legal X8 choices, giving 1,442,445 represented ordered histories per root and **2,884,890 across both roots**.

| O5 | Direct O8 defenses | Complete later books | Actual O9 responses |
|---|---:|---:|---:|
| 122 | 246,782 | 8 | 872 |
| 123 | 246,786 | 4 | 436 |
| **Total** | **493,568** | **12** | **1,308** |

All twelve later branches belong to the main frame. O8 blocks the unique current X four. After that block every remaining live line contains at most two X marks, and the supplied complete continuation covers all 109 legal X9 moves. There are no already-winning exclusions or unresolved entries in any table.

## Independent default replay

From the repository root:

```sh
python3 -B ordinary-5x5x5/forced_fifth_neighbors/verify.py
```

Python's standard library and a C++20 compiler are required. `--compiler` selects the compiler; `--report PATH` saves the fresh verification report. The checker rejects optimized Python mode and limits its working address space to 512 MiB, restoring the prior limit afterward.

The manifest binds the exact public code, archive, and ten coverage arrays by byte length and SHA-256. The replay imports no discovery code. It independently solves every planar support game by exact minimax, freshly compiles the public crossing-line checker, and reconstructs a fresh matching for every direct parent entry and every ninth-move response. Saved matchings and search success counters are not accepted as proof.

A zero parent token is accepted only when its exact colex index is supplied by a complete later book. The checker reconstructs that actual X8/O7 position, verifies its legal forced O8 block and timing, and checks every one of the 109 child responses before allowing the deferred token. Missing, extra, duplicate, malformed, or incomplete books fail verification.

The default replay also checks all 25,990 ordered X6/X7 routes and makes 1,318 actual response-interface calls: one direct route in each frame and every next move of all twelve later branches. These interface calls supplement the exhaustive table and routing proofs.

## Actual response interface

Use the same interface for either h=122 or h=123:

```python
from forced_fifth_neighbors.strategy import Family, initial, advance

family = Family(122)
reply5, node = initial(122)
reply6, node = advance(node, x6, family)
reply7, node = advance(node, x7, family)
reply8, node = advance(node, x8, family)
if node["mode"] == "ninth":
    reply9, node = advance(node, x9, family)
```

Make `ordinary-5x5x5` importable for this example. `Root(h)` supplies the exact common domain/controller configuration. `advance` accepts one actual legal X move, returns O's reply and the new actual position, and rejects a family for the wrong root. A final `handoff` contains a permanent certificate rechecked at the actual occupied sets; `OWIN` denotes an actual O win. Follow the full verifier before relying on the universal family claim.
