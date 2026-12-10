# Dynamic defenses remove the final crossing Hall obstruction

The crossing graphs at O7=72 and O7=20 admit a stronger defense than a
fixed disjoint pair for every carrier. After the existing private-cell and
forced-edge reductions, **every terminal demand profile has a defensive
component strategy**. The former theta and K4 Hall failures are handled by
one actual O reply followed by permanent disjoint pairs.

`dynamic_crossing_core.py` supplies the literal tables, an arbitrary
available-cell constructor, and an actual continuing response policy. Its
gate uses only containment, disjointness, graph topology, and small
matchings. It performs no local minimax and imports no discovered outcome
flags, large source tables, or literature decision theorem.

This removes the *final* crossing obstruction after successful peeling.
It does not establish that a suitable set of five disjoint planar defenses
exists at every source position. It therefore does not by itself complete
the larger outer source or solve the ordinary empty-board game.

## 1. Fixed crossing geometry

Use cell index `25*x+5*y+z` and the fixed source marks

\[
B=\{19,24,120,124\},\qquad
C=\{0,4,33,62,91,100\}.
\]

The two cases have O marks `C∪{72}` or `C∪{20}` and use slices of constant
`x`. A crossing carrier meets more than one slice. The input `free` may be
*any* subset of the cells outside the fixed marks: it may exclude additional
X marks, planar reservations, or unused cells.

Every available crossing cell belongs to at most two crossing carriers.
Represent a carrier by a graph vertex, a cell shared by two carriers by an
edge, and a cell on only one carrier by a private cell. The existing
geometry is proved in [square_crossing_hall.md](square_crossing_hall.md)
and [outer20_crossing_hall.md](outer20_crossing_hall.md):

| O7 | Crossing carriers | Residual core |
| --- | ---: | --- |
| 72 | 24 | A theta with path lengths 3,3,4 |
| 20 | 25 | A K4 subdivision with path lengths 1,1,2,2,4,4 |

The original `theta_pairs` and `k4_pairs` functions retain their exact
static-matching meanings and remain unchanged.

## 2. Peeling produces either pairs or a small triple game

First assign up to two available private cells to each carrier. Its
remaining demand is two minus the number already assigned. Repeatedly:

- A carrier with demand zero already has a pair. Remove it and offer each
  incident shared cell to its neighbor.
- A carrier whose demand equals its remaining degree must receive all
  its incident shared cells. Assign them, then remove that vertex.
- If demand exceeds degree, this constructor returns `None`.

Assignments remain disjoint. A released shared cell may become a private
buffer for a surviving carrier; it is private relative to the remaining
graph, even if it originally belonged to two carriers.

At termination every remaining vertex satisfies

\[
0<d(v)<\deg(v).
\]

Thus every degree-two vertex has demand one and already owns exactly one
buffer. Every degree-three vertex has demand one or two. The existing
topology proof leaves only a cycle, a theta, or the full K4 subdivision.
When the total demand does not exceed the number of remaining shared cells,
the existing Hall criterion provides static pairs, reconstructed by a fresh
small matching.

For a failed terminal Hall profile, instead assign these target subsets:

- At each degree-two vertex, take its two incident shared cells and its
  already assigned private buffer.
- At each degree-three vertex, take its three incident shared cells.
  Any previously assigned buffer at that vertex is left unused.

All targets are triples contained in their actual carriers. The component
support is disjoint from the already completed pairs. Ignoring an extra
buffer makes a target smaller and therefore asks for a stronger defense;
the literal table proves that stronger game.

## 3. Four elementary first-reply tables suffice

For each kernel, every possible first X cell has a literal O reply and a
list of disjoint pairs. Every target containing the O cell is blocked.
Every surviving target, with the X cell removed, contains one listed pair.
O thereafter responds to either member of a pair by taking its mate.
These finite containment checks prove the full future defense.

| Kernel | Targets | Cells / table rows | Role |
| --- | ---: | ---: | --- |
| Theta 3,3,4 | 9 | 17 | O7=72 and two proper O7=20 cores |
| Theta 2,5,5 | 11 | 21 | Two proper O7=20 cores |
| Theta 1,6,6 | 12 | 23 | Two proper O7=20 cores |
| Full K4 subdivision | 12 | 22 | O7=20 with three or four high-demand hubs |

The theta targets use one private buffer at each internal path vertex.
The full K4 subdivision uses one buffer at each of its eight degree-two
vertices. The largest needed component has **23 cells**, because a proper
theta obtained from the K4 subdivision can have path lengths 1,6,6.

The advantage is visible without any game-tree calculation. The nine-target
theta uses only 17 cells, so it cannot have nine disjoint pairs initially.
After the first X move, O can hit two targets with a shared cell; the seven
remaining targets then have permanent disjoint pairs. Likewise the full
K4 component has 12 targets on 22 cells, fewer than the 24 required by a
static pairing, but its first reply leaves ten disjoint pairs.

There are 83 literal first-reply rows in total. The module checks every row
directly rather than trusting a solver's assertion that the kernel is won.

## 4. All final demand profiles are covered

The O7=72 graph has eight strict terminal demand profiles. Only the full
theta with both hub demands equal to two fails static Hall. The 17-cell
table closes that profile.

The O7=20 graph has 48 strict profiles on 15 terminal topologies: the empty
graph, seven cycles, six proper thetas, and the full K4 subdivision. Its
eleven static failures are:

- One high/high demand profile on each of the six proper thetas.
- Five full-K4 profiles: four choices of three high-demand hubs, and the
  profile with all four hubs high.

The three theta tables and the full-K4 table cover all eleven. Therefore a
successful peeling phase always reaches either a static pairing or one of
these elementary dynamic defenses. No final Hall obstruction remains.

`None` still means only that the constructor failed during peeling. It is
not a claim that X wins the ordinary game, or that no different crossing
or planar allocation can work.

## 5. Actual component construction and continuing policy

```python
from dynamic_crossing_core import crossing_components, advance

plan = crossing_components(free, reply=72)  # Also supports reply=20.
if plan is not None:
    yp, residual_plan = advance(plan, xp, free)
```

The returned plan has two fields:

| Field | Meaning |
| --- | --- |
| `pairs` | Actual, mutually disjoint two-cell targets |
| `dynamic` | `None`, or a kernel name, an injective actual-cell map, and its actual triple targets |

`crossing_components` freshly checks that every support lies in `free`,
different components have disjoint supports, and every live crossing
carrier contains a protected target. `dynamic_reply(component,xp)` maps
the corresponding literal first reply and replacement pairs to board
cells. `advance` handles subsequent pair replies and moves outside the
component support.

An outside move can let O act early. O may take the reply from any first-move
table row and adopt its pairs, leaving the row's hypothetical X cell free.
This is safe because the listed pairs avoid that cell and already protect
subsets of every unblocked original target. The gate checks this case too.

For a whole-board defense, the caller must separately establish the five
planar component strategies, keep their supports disjoint from this
crossing plan, and respond in the component touched by X. Existing static
slice-certificate readers are not silently widened: a source relying on
this improvement must explicitly carry and execute the dynamic plan.

## Verification

Run from the repository root:

```sh
python ordinary-5x5x5/strategy_extensions/dynamic_crossing_core.py
```

The standalone gate checks:

- All 83 literal first replies by legal moves, pair disjointness, and target
  containment.
- All 56 strict terminal demand profiles across both geometries.
- Actual board embeddings for all 12 failed static profiles, each also
  rejected by an independent full crossing matching.
- All 249 first moves in those actual dynamic components, 12 outside-move
  responses, and 24 complete component-policy traces.
- 722 deterministic availability regressions, including missing cells and
  peeling failures; every static positive remains a dynamic positive.

The full gate completes in under a second in the development environment.
The proof's scope is arbitrary available sets in these two fixed crossing
geometries, together with the four literal component strategies. No new
complete opening or source family is asserted here.
