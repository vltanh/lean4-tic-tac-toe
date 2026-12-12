# Complete continuation after the forced fifth reply at 121

From

```
X5 = {1,120,122,123,124}
O4 = {4,33,62,91},
```

**O5=121 gives an ordinary nonlosing continuation against every later legal X move.** O establishes a permanent full-board defense by **O9**. The game need not end at round nine.

This is one of the 32 forced fifth-move cases in the [opening-prefix reduction](../opening_closure_prefix.md). It does not settle the other 31 cases or provide an empty-board strategy. The independent Python/C++ proof is not yet formalized in Lean.

Cells are numbered `25*x+5*y+z`, with coordinates from 0 through 4. The game uses all 109 ordinary five-cell straight winning lines and stops when a player actually wins.

## Ordinary reply order

X threatens the line `{120,121,122,123,124}`, so O5=121 is compulsory. The checker independently regenerates all 109 lines and proves that, after this block, **every other live line contains at most one X mark**.

For each of O6 and O7, play the first currently empty cell in

```
0, 31, 24, 100.
```

These replies are safe: X has only added two further marks by X7, so every live line has at most three X marks. No subsequent X8 can already win before O's eighth reply. The checker enumerates all **12,995** ordered X6/X7 histories and binds each to exactly one of five complete response families.

Write `R={4,33,62,91,121}` for O's occupied set after O5, and let B be the displayed X5 set. Each auxiliary table allows every additional X subset of the stated size outside its fixed occupied sets.

| Family | Fixed X marks | O7 | Further X marks through X8 | Positions | Direct O8 defenses | Complete O9 books |
|---|---|---|---:|---:|---:|---:|
| main | B | R+{0,31} | 3 | 234,136 | 234,128 | 8 |
| a | B+{0} | R+{31,24} | 2 | 6,216 | 6,215 | 1 |
| b | B+{31} | R+{0,24} | 2 | 6,216 | 6,216 | 0 |
| ac | B+{0,24} | R+{31,100} | 1 | 111 | 111 | 0 |
| bc | B+{31,24} | R+{0,100} | 1 | 111 | 111 | 0 |
| **Total** | | | | **246,790** | **246,781** | **9** |

There are no already-winning exclusions and no unresolved entries. In each of the nine later branches, O8 blocks the unique live X four. The corresponding complete table supplies a defensive O9 reply for **all 109** next X choices, totaling **981** ninth-move continuations. The replay checks the actual blocked position and the absence of an earlier X win before accepting any later book.

The five prefix-history counts are 12,656, 112, 224, one, and two, respectively. Each prefix has 111 legal X8 choices, giving **1,442,445 represented ordered X6/X7/X8 histories**. The prefix geometry supplies the universal binding; every auxiliary response table is separately checked in full.

## Independent replay

From the repository root, run:

```sh
python3 -B ordinary-5x5x5/forced_fifth121/verify.py
```

Python's standard library and a C++20 compiler are required. `--compiler` selects the compiler; `--report PATH` saves the freshly checked counts. The verifier rejects optimized Python mode and caps its address space at 512 MiB.

The replay reads only the public proof archive, five coverage arrays, and the existing independent checker source. It does not import the discovery library or accept saved matchings. For every support it solves all five planar games by exact minimax. A freshly compiled checker then reconstructs a fresh crossing-line matching for **every direct table entry and every later reply**, independently of the coverage producer.

A zero in an eighth-move coverage array is accepted only when it corresponds exactly to a supplied complete ninth-move book. Python reconstructs that zero's X8 set, checks the legal forced O8 block, and replays every child response before marking the entry as deferred for the native checker. Every other entry must point to a valid direct certificate. Missing, extra, duplicate, malformed, or incomplete books reject verification.

An independent audit also checked the five-frame routing, all 246,790 colex encode/decode positions, actual reply timing, and the deferred-book boundary. These checks supplement the complete data replay.

## Actual response interface

[strategy.py](strategy.py) exports `initial()`, which returns O5=121 and the resulting position, and `advance(node, xp, family)`, which accepts one legal X move and returns O's actual reply and the next state. Construct `family=Family()` from the same module. States end in `handoff` with a permanent defensive certificate, or `OWIN` if O has already won.

The interface checks every returned certificate at the actual occupied sets. The full verifier exercises a direct route in every frame and all 109 next moves for selected later routes. The mathematical coverage claim comes from the complete table replay and prefix proof, not from those additional interface examples.
