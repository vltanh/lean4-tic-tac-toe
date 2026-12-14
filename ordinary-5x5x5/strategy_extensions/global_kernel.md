# Global kernel budgets and a small geometric obstruction

These files study a larger class of permanent Maker–Breaker defenses than
five parallel slices. They do **not** prove a defense for the whole ordinary
game or provide a new earlier full-board handoff.

The useful results are a weighted cell budget, corrected geometric generators
that permit central carrier lines, and a complete 4,096-placement obstruction
for one specified position. No timeout or unsuccessful optimization run is
used as evidence of impossibility.

Run from the repository root:

```sh
python ordinary-5x5x5/strategy_extensions/global_kernel_budget.py
python ordinary-5x5x5/strategy_extensions/global_kernel_exact.py
```

Both commands use the Python standard library. The first checks 840 charge
assignments; the second takes about four seconds and checks fixed geometric
placements, not move histories.

## 1. The certificate class

A component consists of a set of currently free cells and several live
winning lines. For each line it specifies a target contained in that line.
Its local Maker–Breaker game must be Breaker-winning with Maker moving first.
Components have disjoint cell supports, and together must cover every live
winning line. Breaker answers a move in the same component; a move outside
all active components can be treated as a pass. This is the composition rule
already checked by `forcing_q3.verify_certificate`.

The class considered here contains:

* ordinary two-cell pairs;
* the vertex-star games of `K4`, `K3,3`, the cube `Q3`, and the triangular
  prism, using graph edges as cells and each vertex's three incident edges
  as its target;
* the two eight-cell/six-target families in `center_global_dense.py`;
* subgames obtained by deleting targets from those components.

The four cubic star games have respectively 6, 9, 12, and 9 cells. The
small exact local verifier checks all four games once. This statement does
not extend to arbitrary cubic graphs: a perfect matching or bipartiteness
alone does not imply a Breaker defense.

Only the given geometric realizations are included. Targets are the specified
two- or three-cell subsets and their selected cells must initially be free.
This is a restriction on a certificate method, not on the strategies available
in the ordinary game.

## 2. Corrected geometric generators

`global_kernel_q3.py` includes all 109 winning lines as potential carriers.
A carrier containing an O mark is removed; an intersection occupied by
either player cannot be selected. In particular, a carrier through cell 62
is permitted when X owns 62, provided the chosen target avoids 62. It is
incorrect to discard every central carrier in that case.

For a cube, choose one bipartition `a,b,c,d` and the other `u,v,z,w`,
with the four nonedges `a-u`, `b-v`, `c-z`, `d-w`. The generator chooses
`a,b,c`, their common neighbor `w`, then the three pairwise common
neighbors `u,v,z`, and finally `d`. It retains precisely the choices with
twelve distinct selected intersections. Every cube realization has this
description; sorting the target records removes the repetitions. This also
retains planar cubes involving diagonal carriers, which a rows-and-columns
formula alone misses.

For `K3,3`, choose three carriers and three of their common neighbors,
requiring nine distinct intersections. For a triangular prism, choose two
carrier triangles and a matching between them, again requiring nine distinct
intersections. These constructions enumerate all carrier-intersection
realizations of the respective graphs. The auxiliary `small_cubic_gadgets`
generator includes the 21-plane grid `K3,3` subfamily and planar `K4`
complete quadrilaterals. The obstruction below is scoped to these generated
families, without asserting a classification of every possible local game.

These generators supplement the earlier noncentral cube catalogue. The
306-entry/11-orbit census in `forcing_q3.md` retains its original scope:
its carriers belong to the 96 noncentral lines. It is not a census on all
109 lines.

## 3. A weighted cell budget

Assign demand 3 to each axis-parallel winning line and demand 2 to every
other winning line. Each selected cell has capacity 2.

A pair can supply its line's demand. In a cubic star component each selected
cell occurs in exactly two triples. Assign one unit along every incidence,
then discard one unit at each nonaxis target. The same assignment restricted
to surviving targets proves the bound for every subgame. More generally,
this works for any triple family of cell degree at most two.

The dense eight-cell components can contain cells of degree three. The
checker instead constructs an explicit integral assignment of each target's
demand to its three cells, with capacity two at every cell. It checks all
840 geometric images. Deleting targets simply deletes their assigned units,
so no additional subgame enumeration is needed for this weighted bound.

There are 75 axis lines, 30 face diagonals, and 4 body diagonals, hence initial
demand

\[
3\cdot75+2\cdot34=293.
\]

An O mark at the center removes at most 29 units; any other O mark removes
at most 17. Subtracting the sum is a valid lower bound even when two O marks
hit the same line. At the end of round r, the selected support has at most
`125-2r` free cells, hence capacity at most `2(125-2r)`.

If X owns the center, after three O marks the live demand is at least
`293-3*17=242`, greater than the 238 available units. Therefore this disjoint
certificate class cannot hand off by round three. If O owns the center,
after round two the corresponding values are `293-29-17=247` and 242;
handoff cannot occur by round two. These are lower bounds for this class,
not impossibility claims for the underlying game.

## 4. The tight round-five position

Fix

\[
O=\{0,4,33,91,124\},\qquad 62\in X,\qquad |X|=|O|=5.
\]

There are 79 O-live lines and only 115 free cells. The other four X cells
are unrestricted. The following obstruction therefore applies to every
choice of those four cells.

For an unweighted budget, a full cubic star uses exactly `3k/2` cells for
k targets. Every proper nonempty subgame uses at least `3k/2+3/2` cells:
the selected graph vertices have at least three outgoing graph edges. The
checker verifies this small boundary fact on all four abstract graphs.
A pair uses `3k/2+1/2` cells.

A full dense kernel has six targets on eight cells, saving one cell against
the `3k/2` baseline. Every proper nonempty dense subgame costs at least
`3k/2+1/2`; equality occurs only for five targets on all eight cells. The
checker verifies this by the 62 proper nonempty target subsets of each
geometric image.

Only four planes admit a full dense component avoiding the occupied center
and the O marks: the three central coordinate planes and `x+y=4`. Each
admits exactly eight choices. Two full dense components in the same plane
share a cell: each uses three cells of that plane's main diagonal. Thus at
most four full dense components can occur in a disjoint cover.

Let L count target occurrences, including any repeated coverage, and let d
count full dense components. A cover would satisfy

\[
115\ge |S|\ge\tfrac32L-d,\qquad L\ge79,\qquad d\le4.
\]

Consequently `d=4` and `L=79`: all four planes are used, and no line may be
covered twice. After those savings only half a cell of excess above the
baseline remains. Since every full cubic or dense component has an even
number of targets, the odd total of 79 forces exactly one of:

1. one ordinary pair; or
2. one five-target dense subgame on eight cells.

All other components must be full cubic stars. A five-target subgame whose
sixth carrier is still live has the same support as its full dense parent;
it intersects the required full dense component in that plane. Thus only
the 126 five-target components with an O-blocked sixth carrier need to be
considered.

## 5. A finite geometric obstruction, without exact-cover search

The corrected generators give 3,204 cube realizations, 559 `K3,3`
realizations, and 64 prism realizations at this position. Including the
planar `K4` candidates and deduplicating equal support/coverage pairs leaves
3,795 full cubic candidates.

There are only `8^4=4,096` choices for the four forced dense components.
The checker confirms that their supports and carrier sets are disjoint.
For each placement, retain every full cubic candidate disjoint from its
support and carrier sets, and take the union of their covered lines. At
least **five** remaining live lines are outside this union, even before
asking whether the retained cubic candidates can coexist.

One pair cannot cover these lines. The checker also tests all 126 possible
five-target dense components; none is compatible with the placement and
covers all the missing lines. This rejects every placement. There is no
recursive exact-cover search, optimization oracle, or game-tree traversal
in this check.

The conclusion is exactly that this position has no permanent cover by the
listed disjoint kernel families, including their target-deleted subgames.
Overlapping strategies, other local games, ordinary counterwins, and later
adaptive handoffs remain outside this obstruction.
