# The O7=20 crossing problem has a K4 core

After O7=20 in the four-fixed-X outer source, assigning disjoint crossing
pairs has an exact small-graph criterion. Remove private cells and forced
edges. What remains is empty, a cycle, a theta graph, or a subdivision of K4.
The only remaining condition is that total demand does not exceed the
number of remaining shared cells.

The result applies to **every available-cell set** and constructs the actual
pairs. It does not assert that compatible local slice defenses exist for
every position, or complete the outer source.

## Board geometry

Use cell index `25*x+5*y+z`, with

```
X contains {19,24,120,124}
O = {0,4,20,33,62,91,100}.
```

The five slices have constant x. There are 66 live winning lines: 41 within
the slices, with counts `6,9,8,9,9`, and 25 crossing them. An application
removes all further actual X marks and all reserved local support cells
from the available set F.

Every potentially available crossing cell lies on one or two crossing
lines. Treat a line as a vertex, a cell shared by two lines as an edge, and
a cell belonging to only one line as private. There are 71 private cells
and 24 shared cells. Three line vertices are isolated:

```
{2,27,52,77,102}
{10,35,60,85,110}
{24,49,74,99,124}.
```

Ten further vertices are leaves. Removing the leaves leaves a core with
12 vertices and 14 edges. Its four hubs are

| Hub | Actual crossing line |
|---|---|
| A | `{21,41,61,81,101}` |
| B | `{23,43,63,83,103}` |
| C | `{5,31,57,83,109}` |
| D | `{15,41,67,93,119}` |

Every pair of hubs is joined by one path. The paths have disjoint interiors:

| Endpoints | Shared cells along the path |
|---|---|
| A–B | `21,96,48,23` |
| A–C | `81,31` |
| A–D | `41` |
| B–C | `83` |
| B–D | `43,93` |
| C–D | `109,84,44,119` |

Thus the core is a subdivision of K4, with path lengths 1,1,2,2,4,4.
The checker derives the hub indices from their actual line sets and checks
every shared-cell incidence; no external line numbering is assumed.

## Safe reductions

First assign up to two available private cells to each line. Its remaining
demand is 0, 1 or 2. Retain only the shared cells belonging to F, and repeat:

1. If a vertex's demand exceeds its degree, no allocation exists.
2. A vertex with demand zero can be removed. Each incident edge becomes
   private to its other endpoint and pays one unit there if needed.
3. If a positive demand equals the degree, every incident cell is forced
   to that vertex. Assign those cells and remove the vertex.

Each rule preserves existence in both directions. Private cells can serve
no other line. A satisfied vertex has no claim on a shared cell, and a
vertex needing every incident cell leaves no allocation choice.

All isolated and leaf vertices disappear. Every surviving vertex has
demand strictly between zero and its degree. Its graph lies in the K4
subdivision and has minimum degree two.

## Why only cycles, theta graphs and K4 survive

An internal vertex on a subdivided hub-to-hub path has only its predecessor
and successor as possible neighbors. If one path edge survives in a graph
of minimum degree two, the whole path survives. Contracting the surviving
paths therefore gives a subgraph of K4 with minimum degree two.

Such a nonempty subgraph is a triangle or a four-cycle, K4 with one edge
deleted, or all of K4. These correspond to seven possible cycles, six theta
graphs, and one full K4 subdivision. Two disjoint cycles cannot occur on
four hubs. Including the empty graph gives 15 terminal topologies.

All degree-two vertices have demand one. Each degree-three hub has demand
one or two. These topologies have exactly 48 possible strict demand
profiles.

## Exact condition and construction

Every internal vertex on an oriented path receives one edge cell. The path
then supplies exactly one additional cell to its receiving hub. This
reduces the endpoint choices to orientations of the contracted graph.

On a cycle, orient the edges consistently. Every demand is one and is paid.

On a theta, its three paths can supply three hub cells. A solution exists
exactly when the two hub demands sum to at most three. Orient the required
number of paths toward the first hub and the rest toward the second.

On the full K4, the six paths can supply six hub cells. A solution exists
exactly when at most two hubs have demand two. To construct it, put all
such hubs first in an ordering of the four hubs. Orient a four-cycle in
that order, then orient the two diagonals toward the first and second
hubs. The resulting incoming degrees are 2,2,1,1 and meet every demand.
Any surplus cell may be left unused.

Equivalently, in every terminal topology the exact condition is

\[
\sum_v d(v)\ \leq\ |E|.
\]

Necessity is the Hall condition for the entire remaining component. The
explicit orientations prove sufficiency; no other Hall subset can obstruct
the allocation after these reductions. There are 11 impossible terminal
profiles: one on each of the six theta topologies and five on full K4.

Combined with the safe reductions, this proves an exact criterion for the
original 25 crossing pairs for arbitrary F. Failure concerns that particular
available-cell set, not a different local allocation or the game's outcome.

## API and independent checks

```python
from outer20_crossing_hall import k4_pairs

pairs = k4_pairs(free_cells)
# None, or one actual pair for each line in outer20_crossing_hall.CROSS.
```

Every returned pair is checked against its actual line. All 50 chosen cells
must be available and distinct. Pair response then supplies a complete
Breaker policy for these crossing targets.

Run the standalone gate from the repository root:

```sh
python -B ordinary-5x5x5/strategy_extensions/outer20_crossing_hall.py
```

The gate checks all 16,384 core-edge subsets to confirm the 15 terminal
topologies, then compares the constructive orientation with **every Hall
subset** for each of the 48 demand profiles. It also compares the complete
private-cell and forced-edge algorithm against independent original-cell
augmenting matching on 394 deterministic availability perturbations.
These finite regressions check the implementation; the path and orientation
arguments establish the criterion for every available-cell set.

No local-game solver, ordinary game tree, optimizer, proof catalog or saved
matching is read. The result is an executable matching reduction, not a
Lean kernel theorem or a complete outer-source strategy.
