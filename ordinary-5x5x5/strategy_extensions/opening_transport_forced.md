# Normal fours: an exact census and one complete response family

Set `B={1,93,120}` and `Q={0,4,31,33,62,91,124}`.  Consider all positions
after X8, before O8, with X owning B and five further cells, and O owning Q.
The arbitrary five-cell extension gives 153,476,148 positions.  The geometry
alone classifies every already-winning X position and every live four:

| Class | Exact count |
|---|---:|
| X has already completed a line | 1,164 |
| Nonwinning, with a four on a line meeting B | 244,200 |
| Nonwinning, with a four on a line disjoint from B | 29,700 |

Thus **273,900** nonwinning positions have a live four.  Each has exactly one
forced O8 block.  After that block, every remaining live line contains at
most three X marks.  This reduces the forced-four part to structured local
families; it does not provide permanent defenses for all of them.

The new complete continuation is

```
X8 = {1,6,7,8,9,93,120,a},     O7 = Q,
```

for every legal a outside the fixed marks and cell5: **110** positions.
O8 must take **5**, and sixteen small support allocations then give a
permanent Maker–Breaker defense.  Exchanging coordinates x and y supplies
another disjoint 110-position family, replacing `{6,7,8,9}` by
`{26,27,28,29}` and the forced O reply5 by25.  These are conditional
eighth-move families; the empty-board outcome remains open.

## Why the census needs no root enumeration

There are 64 lines avoiding Q.  Ten meet B exactly once; the other 54 avoid
B.  The ten B-incident lines have disjoint parts outside B.  Any two
geometric lines intersect at most once.  The checker verifies these
incidence facts directly on the 109 full lines.

A winning line through B uses four of the five extra X marks, leaving
111 choices for the fifth.  A line avoiding B requires exactly all five
extra marks.  No two such wins can occur together: two B-incident lines
would require eight distinct extra marks, and any other pair would need
more than five by linearity.  Hence there are `10*111+54=1,164` wins.

A four on a B-incident line uses its B mark and three extras.  Choose one
of four non-B holes, then choose the remaining two extras from 111 cells:
`10*4*C(111,2)=244,200`.  A four on a B-free line uses four extras; choose
one of its five holes and the final extra from 110 cells:
`54*5*110=29,700`.

There is no double counting.  Two B-incident fours would need six extra
marks because their stars are disjoint.  A B-incident four and a B-free
four would share at least two extra marks, contrary to linearity.  Two
B-free fours would share at least three.  The same observations exclude
an unrelated completed X line in any of the counted four roots.

After a B-incident four is blocked, another B-incident line contains none
of its three extra marks, so it has at most its one fixed B mark and the
two remaining extras.  A B-free line meets the blocked line at most once
and has at most the two remaining extras.  If the blocked four was B-free,
every other live line has at most one B mark, one mark from the blocked
four, and the single remaining extra.  This proves the common bound of
three without checking individual roots.

## A slice reset behind the completed family

The former uncovered example
`X8={1,2,6,7,8,9,93,120}` forces O8=5.  Its crowded x=0 slice has a fully
occupied row `{5,6,7,8,9}` and O corners0 and4.  The unblocked planar
obligations reduce to three rows and three columns.  Selecting the nine
cells with `y∈{2,3,4}, z∈{1,2,3}` gives the vertex-star game of `K3,3`, an
exactly checked defensive local game.

That local observation alone is insufficient for arbitrary a, since a may
intercept the rectangle.  The completed family uses two choices of slicing
axis and sixteen independently checked five-slice allocations.  Every
planar target belongs to a defensive local game.  Every transverse line
has a disjoint reserved response pair outside all local supports.  These
local strategies and pairs operate independently for the rest of play.

The allocations were found by separating the five local-mask choices and
the crossing matching.  This permits combinations absent from every
original support row; it repaired a position that the fixed source rows
and a one-slice repair had missed.  The final proof needs only the sixteen
selected allocations.  The discovery solver and source books are not
verification dependencies.

## One matching covers a whole one-cell family

Fix one allocation and temporarily omit the arbitrary X mark a.  Find a
matching assigning two distinct spare cells to each transverse line.
Start from all unmatched spare cells and follow alternating paths in
reverse.  A spare cell is reachable exactly when some such matching can
leave it unused; these are exactly the legal single-cell deletions.

Therefore each allocation supplies an entire set of possible a values
from one matching and one reachability computation.  The checker rebuilds
these sets and requires their union to be exactly the 110 legal choices.
As an independent audit it also recomputes fresh matchings for all 1,760
allocation/deletion combinations, including the failed combinations.

Run from the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/opening_transport_forced.py
```

The input JSON contains only fixed sets, a forced reply, and original
axis/mask rows.  It supplies no saved coverage sets or matching graph.
The default verifier reconstructs the geometry, checks every actual root
for earlier wins and its unique forced reply, solves every local game,
and rebuilds every crossing matching.  It requires only Python's standard
library.  The result has not yet been formalized in Lean.
