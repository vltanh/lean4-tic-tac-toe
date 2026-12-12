# Complete continuations after the three interior face-diagonal blocks

For each exact position below, **the displayed O5 block gives an ordinary nonlosing continuation against every later legal X move**. The replies at 60 and 90 establish a permanent full-board defense by **O8**; the reply at 30 does so by **O9**. A permanent defense can continue beyond the handoff round.

| Forced O5 reply | X5 | O4 |
|---|---|---|
| 30 | `{0,1,60,90,120}` | `{4,33,62,91}` |
| 60 | `{0,1,30,90,120}` | `{4,33,62,91}` |
| 90 | `{0,1,30,60,120}` | `{4,33,62,91}` |

These are three fixed fifth-move cases. The theorem does not assert a strategy from an earlier position or settle the empty-board game. The independent Python/C++ proof is not yet formalized in Lean.

Cells are numbered `25*x+5*y+z`, with coordinates from zero through four. The game uses all 109 ordinary straight winning lines and stops when either player actually wins.

## One controller for all three roots

Write h for the selected hole and

```
B = {0,1,30,60,90,120} minus {h}
R = {4,33,62,91,h}.
```

X threatens `{0,30,60,90,120}`, so O5 must occupy h. After this block, every other live line meets B in at most one point. The checker independently regenerates every winning line and verifies this fact for each root.

At each of O6 and O7, take the first currently empty cell in

```
124, 31, 24, 100.
```

Only two X marks have been added by X7, so every live line contains at most three X marks. No next X8 move can win before O responds. The same five complete auxiliary families cover the controller for each h:

| Family | Fixed X | O7 | Additional X marks through X8 | Positions per root |
|---|---|---|---:|---:|
| main | B | R+{124,31} | 3 | 234,136 |
| a | B+{124} | R+{31,24} | 2 | 6,216 |
| b | B+{31} | R+{124,24} | 2 | 6,216 |
| ac | B+{124,24} | R+{31,100} | 1 | 111 |
| bc | B+{31,24} | R+{124,100} | 1 | 111 |
| **Total** | | | | **246,790** |

Each table permits every additional X subset of the stated size outside its fixed occupied sets. There are no already-winning exclusions and no unresolved entries.

| O5 | Direct O8 defenses | Complete O9 books | Actual ninth-move responses |
|---|---:|---:|---:|
| 30 | 246,786 | 4 | 436 |
| 60 | 246,790 | 0 | 0 |
| 90 | 246,790 | 0 | 0 |
| **Total** | **740,366** | **4** | **436** |

The four later branches all belong to h=30's main frame. O8 blocks the unique current X four. Every surviving line then has at most two X marks, and the complete child table supplies a defensive O9 reply for all 109 legal X9 choices.

The full routing check covers 12,995 ordered X6/X7 histories per root: 12,656 in main, 112 in a, 224 in b, one in ac, and two in bc. Every prefix admits 111 X8 moves. Across the three roots this represents **38,985 prefix histories and 4,327,335 ordered X6/X7/X8 histories**.

## Independent default replay

From the repository root:

```sh
python3 -B ordinary-5x5x5/forced_fifth_face/verify.py
```

Python's standard library and a C++20 compiler are required. `--compiler` selects the compiler, and `--report PATH` saves the freshly checked counts. Optimized Python mode is rejected. The verifier limits its working address space to 512 MiB and restores the previous limit afterward.

The manifest binds the exact public code, archive and fifteen coverage arrays by byte length and SHA-256. The replay imports no discovery code. It solves every planar support game by exact minimax, freshly compiles the public crossing-line checker, and reconstructs a fresh crossing matching for **every direct parent entry and every ninth-move response**. Neither saved matchings nor search success counts are accepted as proof.

A zero parent token is accepted only when its exact colex index has a complete later book. The checker reconstructs that actual X8/O7 state, checks its legal forced O8 block and the absence of an earlier X win, and replays all 109 children before allowing the deferred token. Missing, extra, duplicate, malformed or incomplete books fail verification.

The default gate also checks every prefix route and makes **451 actual response-interface calls**: one direct route in each of the fifteen frames, plus all 436 continuations from the four later parents. These interface checks supplement the exhaustive table and routing proofs.

## Actual response interface

Use the same interface for h=30, h=60 or h=90:

```python
from forced_fifth_face.strategy import Family, initial, advance

family = Family(60)
reply5, node = initial(60)
reply6, node = advance(node, x6, family)
reply7, node = advance(node, x7, family)
reply8, node = advance(node, x8, family)
if node["mode"] == "ninth":
    reply9, node = advance(node, x9, family)
```

Make `ordinary-5x5x5` importable for this example. `Root(h)` gives the exact root and its five-frame configuration. Each `advance` accepts one legal actual X move and returns O's reply and the resulting actual position; a family for the wrong root is rejected. A final `handoff` includes a permanent certificate rechecked at the actual occupied sets. `OWIN` denotes an actual O winning line. Run the complete verifier before relying on the universal family claim.
