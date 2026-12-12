# Close two early X0 interceptions one round sooner

After either fifth-round position below, **X6=0 has a complete ordinary
continuation through O7**. O6=31, followed by a checked reply to every legal
X7, establishes a permanent full-board defense.

| Earlier O5 block | X5 | O5 |
|---|---|---|
| 6 | `{1,11,16,21,120}` | `{4,6,33,62,91}` |
| 26 | `{1,51,76,101,120}` | `{4,26,33,62,91}` |

Cells are numbered `25*x + 5*y + z`. This closes two of the explicit
interceptions in the [forced-reply route](threat_closure_replay.md).
It does not close all continuations from either five-round root.

## Why the earlier handoff reduces the check

The original four has just been blocked at h. The separated-star geometry
gives at most one fixed X mark on every remaining live line. Therefore
X6=0 raises the maximum to at most two, and O6=31 is safe. Every following
X7 leaves at most three marks on a live line, so it cannot win before O7.

At this point there is only **one unspecified X mark**. There are
`125 - 6 - 6 = 113` possible X7 cells. An adaptive O7 handoff resolves all
of them. The previously considered fixed O7 setup would have left two
unspecified X marks at X8, requiring `choose(112,2) = 6,216` positions.
No later counter or forced-block chain is needed for this interception.

For h=6, only two O7 replies are used. Play 100 when X7 belongs to

```
{30,35,40,50,60,61,63,70,80,88,89,90,94,95,101,121,124};
```

otherwise play 124. Both replies are legal in their stated cases.
The attached allocations certify the resulting permanent defenses.

## Small permanent certificates

The proof input contains **38 allocations in 2,093 bytes**. Each allocation
specifies an O7 reply, a coordinate slicing direction, and five 25-bit
supports. It contains no saved game outcome, matching, or coverage table.

For each resulting position, protect the live lines inside each coordinate
slice by its local Maker-first defensive game. The five supports are
disjoint and use only empty cells. Every remaining live line crosses the
slices; give it two distinct empty cells outside all local supports.
A fresh bipartite matching assigns these pairs disjointly. Respond within
the local component touched by X, or with the mate of its reserved pair.
An unrelated O move can only help. This prevents an X win for every later
continuation, rather than merely surviving to a fixed horizon.

The independent checker reconstructs all 109 lines, solves every local
game by exact minimax, and constructs a fresh crossing matching at every
one of the 113 actual X7 positions. It requires complete coverage.
Discovery programs and larger response books are not imported.

## Coordinate exchange gives the second root

The involution `(x,y,z) -> (y,x,z)` fixes 0, 31, 120, 124 and the common
four O marks `{4,33,62,91}`. It sends hole 6 to 26 and transforms the first
displayed X5 set into the second. It preserves all 109 winning lines.
Thus the first certificate and every later local response transport to
the second root. Its exceptional O7 reply is 20, the image of 100.

## Replay and actual moves

From the repository root, run:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/threat_closure_x0.py
```

The gate checks all 113 source positions, all **226 actual O7 handoffs**
in the two orientations, and **444 later response fixtures**. The last
checks exercise every X8 move from both an ordinary and an intercepted-124
handoff in each orientation. The permanent component proof covers all
remaining play.

After the actual sixth X move is 0, use:

```python
from threat_closure_x0 import initial, advance

o6, state = initial(6)       # Use 26 for the exchanged root.
o7, state = advance(state, x7)
o8, state = advance(state, x8)
```

`advance` returns actual occupied sets and rejects a move after an ordinary
win. A permanent handoff includes literal local targets and freshly
constructed crossing pairs. An actual O win ends play sooner.

These two interception roots are complete. Other setup interceptions and
the empty-board game remain separate obligations. This certificate and
its argument are not yet formalized in Lean.
