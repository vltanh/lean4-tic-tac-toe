# The outer crossing matching reduces to a theta graph

After the actual O7 reply at 72, the crossing-pair check in the fixed-four-X
outer source has an exact elementary criterion. Private-cell assignment and
forced-edge removal leave either a cycle or one nine-vertex theta graph.
There are only eight possible terminal demand states, and just one fails.

This is a matching theorem for **arbitrary available cells**. It supplies
actual disjoint pairs when they exist. It does not assert that suitable
local slice defenses exist for every position, or solve the outer source.

## Position and scope

Use cell index `25*x+5*y+z`. The fixed occupied cells are

```
X contains {19,24,120,124}
O = {0,4,33,62,72,91,100}.
```

Slice perpendicular to the x coordinate. There are 65 O-live carriers:
41 within the five slices, with counts `7,9,7,9,9`, and 24 crossing them.
Let `F` be any subset of the remaining board cells. In an application,
remove all other actual X marks and every reserved local support from F.
The question is whether all 24 crossing carriers can receive disjoint
two-cell subsets of F.

The stronger fixed-X20 square family is included by deleting 20 from F.
Releasing that point adds only a private cell on
`{20,45,70,95,120}`; it does not change the shared-cell graph. Thus the
criterion also applies to the full fixed-four-X outer family whenever O7=72
is legal. It does not require the extra fixed mark 20.

## The crossing graph

Each potentially available cell belongs to at most two crossing carriers.
Represent a carrier by a vertex and a cell shared by two carriers by an
edge. Cells on just one carrier are private to that vertex.

Four carriers are isolated:

```
{2,27,52,77,102}       {10,35,60,85,110}
{20,45,70,95,120}      {24,49,74,99,124}.
```

The other 20 vertices have 21 edges. Eleven vertices are leaves, each
attached directly to the remaining nine-vertex core. The core has two hubs

```
A = {5,31,57,83,109}
B = {15,41,67,93,119}
```

and three internally disjoint paths between them. Listing the shared-cell
labels in order from A to B specifies each path unambiguously:

| Path | Shared cells, in order | Edges |
|---|---|---:|
| First | `31,81,41` | 3 |
| Second | `83,43,93` | 3 |
| Third | `109,84,44,119` | 4 |

The code regenerates all 109 cube lines, derives these carrier indices from
their geometric cell sets, and checks the incidence of every path. The
theorem does not depend on externally assigned line numbers.

## Exact reduction rules

Use up to two available private cells for each carrier. Let its remaining
*demand* be 0, 1, or 2, and retain the edges whose shared cells belong to F.
Now apply these rules repeatedly:

1. If demand exceeds the current degree, no pair allocation exists.
2. If demand is zero, remove that vertex. Each incident edge becomes a
   private cell for its other endpoint and can pay one unit of its demand.
3. If positive demand equals the degree, every incident edge is compulsory
   for that vertex. Assign all of them to it and remove the vertex and edges.

These operations preserve existence in both directions. Private cells
cannot help another carrier, so using them loses no allocation. A satisfied
vertex has no further requirement on an edge. A vertex requiring every
remaining incident cell leaves no choice about their assignment.

All isolated and leaf vertices disappear under these rules. Every vertex
left afterward has demand strictly between zero and its degree, and degree
at least two. Its graph is a subgraph of the original theta core.

Any nonempty subgraph of a theta with minimum degree two must consist of
two or three **complete** hub-to-hub paths. Indeed an internal vertex of a
path has only its predecessor and successor as possible neighbors. Retaining
one path edge therefore forces that whole path to survive. At a hub at least
two paths must survive. Consequently the final graph is one of the three
cycles, or the complete theta. There cannot be a different core or two
disjoint residual cycles.

## The final condition and actual pairs

On a residual cycle, every vertex has degree two and demand one. Orient the
cycle consistently and assign each edge cell to its receiving endpoint.
Every demand is paid.

On the full theta, every internal vertex again has demand one. Each hub has
demand either one or two. Orienting a whole path pays every internal demand
on that path and supplies exactly one cell to the receiving hub. Three paths
therefore supply three hub cells. A solution exists precisely when

\[
d_A+d_B\leq3.
\]

To construct it, orient `d_A` paths toward A and the remaining paths toward
B. Discard any surplus cell at a hub already supplied with two cells in
total. The only failure is `d_A=d_B=2`: seven internal demands and four hub
demands require eleven shared cells, but the core has only ten.

Together with the safe reductions, this is necessary and sufficient for
the original 24-carrier pair allocation. A rejection means no disjoint
crossing pairs exist for that **particular available-cell set**. It says
nothing about a different local allocation or the outcome of the game.

## Interface and small independent gate

With `strategy_extensions` on the Python import path:

```python
from square_crossing_hall import theta_pairs

pairs = theta_pairs(free_cells)
# None, or one pair for each carrier in square_crossing_hall.CROSS.
```

Every returned pair is checked against its actual carrier; all 48 selected
cells are checked to be available and distinct. The default standalone gate
checks the geometry and the eight possible terminal demand states: empty,
three cycles, and four theta profiles. It realizes all eight with actual
board cells and compares the constructed result with an independent
augmenting-path matching. An enumeration of the 1,024 core edge subsets
also checks the stated topology; the unrestricted proof is the complete
path argument above.

```sh
python3 -B ordinary-5x5x5/strategy_extensions/square_crossing_hall.py
```

For an additional implementation cross-check on the published three-anchor
literal book, add `--published-bindings`. This compares both matching
algorithms on 4,575 compatible support/position bindings, including 873
successful allocations. It does not re-prove local games or count those
bindings as newly completed positions.

The result is a mathematical and executable matching reduction. It is not
yet formalized in Lean and supplies no new whole-family defense by itself.
