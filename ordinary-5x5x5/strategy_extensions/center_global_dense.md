# Two six-line defenses on eight cells

Each of these two components protects six full winning lines using only
eight free cells. They are denser than a twelve-cell/eight-line cube-star
component. The second can avoid the center of its grid plane. A full-board
defense still requires disjoint components covering every live line; the
local theorem alone does not establish an opening strategy.

## 1. Path-hub component

Label the cells `0,...,7` and use the targets

```
{3,5,6}, {0,2,3}, {0,1,7}, {1,2,6}, {4,6,7}, {1,4,5}.
```

Breaker wins, with Maker moving first. If Maker's first move is not `1`,
Breaker takes `1`. If Maker takes `1`, Breaker answers `6`. Deleting the
three targets incident with the chosen Breaker hub leaves, respectively,
one of these loose paths:

```
{0,2,3} — {3,5,6} — {4,6,7}
{0,2,3} — {0,1,7} — {1,4,5}.
```

Each path consists of three triples, consecutive triples meet once, and
the first and last are disjoint. Maker has already claimed one of its
seven cells. The remaining targets admit three disjoint pairs: an interval
of k path edges has 2k+1 cells, and deleting one Maker cell leaves at least
2k. Disconnected collections only have more cells. Hall's theorem therefore
assigns two distinct free cells to every path edge.

For direct replay, the checker supplies all eight first replies and their
three residual pairs. It requires no minimax, optimization library, or
strategy book.

### Geometric realization

Use planar coordinates from 0 to 4. Choose

\[
r\in\{0,1,3,4\},\qquad s\notin\{2,r,4-r\}.
\]

The six carrier lines are `y=r`, `x=s`, `y=2`, `x=y`, `x=r`, and `x+y=4`.
Map the eight labeled cells as follows:

| Cell | Planar coordinates |
|---:|---|
| 0 | `(s,2)` |
| 1 | `(2,2)` |
| 2 | `(s,s)` |
| 3 | `(s,r)` |
| 4 | `(r,4-r)` |
| 5 | `(4-r,r)` |
| 6 | `(r,r)` |
| 7 | `(r,2)` |

The parameter restrictions make these eight cells distinct. Each carrier
contains its corresponding three-cell target. Thus preventing those targets
prevents all six full lines, regardless of the marks outside the support.

### Complete catalogue for this component

Applying the eight square symmetries and removing duplicates gives 32
realizations in each of the cube's 21 full grid planes, hence **672** total.
`center_global_dense.py:path_hub_gadgets()` emits these records in the same
`lines`/`targets` format used by the Q3 packing verifier.

Here is why the catalogue is complete for this abstract kernel. Number its
six carrier lines in the order of the displayed targets. Lines 3, 4, and 5
form a nondegenerate triangle, forcing them into a plane. Lines 0 and 2
each meet two sides in distinct support cells, so they lie in that plane.
Line 1 then meets lines 0 and 2 in distinct cells and lies there as well.
The only pairs that can be disjoint are `(0,2)`, `(1,4)`, and `(1,5)`;
every other pair already meets at a specified support cell.

A plane contains at most four of the cube's 13 winning directions. The
checker verifies this small direction calculation; the four-direction
orientations are exactly the three coordinate and six diagonal orientations.
Consequently two disjoint pairs of carriers must be parallel. They must be
`(0,2)` together with either `(1,4)` or `(1,5)`. The two parallel families
are rows and columns of a full grid plane; the remaining two lines are its
diagonals. Their intersection is one of the two hubs. Swapping the hub labels
if necessary, this is cell 1. Square symmetries then put the configuration
in the displayed `(r,s)` form.

The relevant affine planes are exactly the 15 coordinate slices and six
diagonal grid planes. A diagonal orientation with a different affine offset
cannot contain a full five-cell line varying both linked coordinates.

## 2. Alternating-hub component

The following abstract lemma applies to any two perfect matchings on the
same leaf set, including matchings whose union has several cycles.

Let `A,B` be two additional cells. For every edge `{u,v}` of the first
matching, use target `{A,u,v}`; for every edge of the second, use
`{B,u,v}`. Breaker wins by replying `A` unless Maker first takes `A`, in
which case Breaker replies `B`.

The surviving targets form a star through the other hub, with disjoint
leaf pairs. If Maker took that other hub, pair the leaves normally. If
Maker instead took a leaf `u`, replace its matching pair `{u,v}` by
`{other hub,v}` and keep every other pair. All pairs remain free and
disjoint, and every surviving target contains one. This proves the lemma
for every matching size, with no game-tree search.

### Six-cycle realization avoiding the plane center

Choose `a,b` from `{0,1,3,4}`, with `b` different from `a` and `4-a`.
Use the following coordinates:

| Cell | Planar coordinates |
|---|---|
| A | `(a,a)` |
| B | `(b,4-b)` |
| 2 | `(b,a)` |
| 3 | `(4-a,a)` |
| 4 | `(a,4-a)` |
| 5 | `(a,4-b)` |
| 6 | `(4-b,4-b)` |
| 7 | `(b,b)` |

The first matching is `{2,3}`, `{4,5}`, `{6,7}` and the second is
`{3,4}`, `{5,6}`, `{7,2}`. Their six targets lie, respectively, on
`y=a`, `x=a`, `x=y`, `x+y=4`, `y=4-b`, and `x=b`.
All eight cells are distinct, and none is `(2,2)`.

There are eight distinct images in each full grid plane, already closed
under square symmetries, hence **168** cube images. The generator
`alternating_hub_gadgets()` emits these records. The combined
`dense_gadgets()` generator emits **840** distinct components: 40 in each
of 21 planes. An occupied global center therefore does not by itself
exclude this second component from a plane through that center.

### Why larger two-hub matching components do not embed

This limitation concerns the stated two-hub perfect-matching construction,
with distinct full winning lines as carriers. It is not an upper bound for
all defensive components.

The union of the two matchings consists of alternating cycles. A repeated
matching edge is impossible geometrically: its two carriers would share
both leaf cells. Each cycle therefore has at least four carriers.

Every cycle is planar. One carrier through `A` and its two neighboring
carriers through `B` form a nondegenerate triangle. This plane contains
both hubs. Continuing around the cycle puts every carrier in that plane.
The line through the hubs cannot itself be a carrier, since it would meet
each carrier of the other pencil at the hub rather than at a leaf.

A four-carrier cycle has four distinct directions. A longer cycle has at
least two pairs of parallel carriers, because a plane has at most four
winning directions. Distinct parallel full face diagonals span a full
diagonal grid plane; two repeated axis directions span a coordinate
slice. A full body-diagonal direction has no second parallel full line.
Together with the four-direction calculation above, these observations
place every realizable cycle in one of the 21 full grid planes.

Only the center of such a plane lies on four full lines. A cycle with
eight or more carriers would require at least four distinct full lines
at each of its two distinct hubs, so it is impossible. A six-carrier
cycle must use two rows, two columns, and both diagonals; its two hubs
lie on different diagonals. This gives exactly the displayed `(a,b)`
parametrization.

Both a four-carrier and a six-carrier cycle use all four plane directions.
Consequently the hubs cannot be collinear on a full winning line: the
carrier in that direction through either hub would pass through the
other hub, which was excluded above. Distinct full grid planes, when
they intersect, meet in a full winning line. Thus two cycles sharing the
same hubs cannot occupy distinct planes. Nor can they occupy one plane:
even two four-carrier cycles require four carriers at each hub.

Therefore the entire two-hub matching construction, allowing several
cycles, has at most **six targets on eight cells** in this cube. The
checker verifies the small plane-intersection fact: among 210 pairs of
full planes, 30 are disjoint and 180 meet in a full five-cell line.

## A small planar census and its scope

For a chosen support in one 5-by-5 plane, intersect each of the 12 full
lines with that support, retaining intersections of size at least three.
These are the largest available local targets, hence the easiest ones
for Breaker. If a support carries more than the stated line threshold,
check every subfamily at that threshold as well.

| Support size | Line threshold | Eligible supports | Target subfamilies checked | Breaker-winning subfamilies |
|---:|---:|---:|---:|---:|
| 7 | 5 | 12 | 12 | 0 |
| 8 | 6 | 64 | 64 | 40 |
| 9 | 7 | 146 | 160 | 0 |

For nine cells, 144 supports carry seven eligible lines and two carry
eight; all eight seven-line subfamilies of each latter support are checked.
The 40 winning eight-cell families equal exactly the 32 path-hub and eight
alternating-hub images in that plane. Thus support budgets of seven, eight,
and nine cells can defend at most **four, six, and six** full planar lines,
respectively, when every local target has at least three cells. Four lines
are attainable using the four-carrier alternating-hub construction on six
cells; the eight-cell components attain six lines. Extra unused cells do
not change these attainability statements.

This census does not cover two-cell targets or components outside a single
plane. One useful nonplanar obstruction does hold without a census: no
nine-cell/seven-line component with targets of size at least three can be
defended by one reply followed immediately by disjoint response pairs.
After the first two claims, at most three disjoint pairs remain. The reply
must therefore hit at least four of the seven targets. There must be at
least two such reply cells, since Maker can take either one first. By
linearity and the nine-cell budget, both have degree exactly four, share
one target, and their six other targets give two perfect matchings on six
leaves. These matchings form a six-cycle, but the hubs also lie together
on the shared target's full carrier, contradicting the preceding geometric
argument. More adaptive local defenses are outside this obstruction.

## Reproduction

Run from `ordinary-5x5x5`:

```sh
python3 strategy_extensions/center_global_dense.py
python3 strategy_extensions/center_global_dense.py --planar-census
```

The default checker uses explicit pair certificates and elementary
geometric assertions. The optional support census additionally uses the
independently checked exact local Maker–Breaker solver in
`opening_reduction/local_defender.py`. Neither command searches the full
cube game. These results provide reusable components and scoped
obstructions; they do not establish a universal opening strategy.
