# Exact local obstructions to a permanent CLEAN defense

The CLEAN condition has a short, exact repair criterion at **every game
length**. It reduces a position's repair question to a bipartite graph with
two forbidden induced subgraphs. However, the existing highest-ranked-triple
rule in [the eleven-move proof](../ELEVEN.md) does **not** preserve this criterion indefinitely: an explicit legal
history forces that rule into an ordinary X win by move 13.

These statements do not decide the empty-board game. The counterhistory
uses permitted choices of O's earlier unforced replies; it does not force
those choices against an arbitrary O strategy.

## Three local obstruction types

A position is CLEAN if X has no completed line, no live four, and no free
intersection of two live triples. A line is live if it avoids O. Suppose
the position is clean and X adds a mark at `p`.

If that move fills the board, X cannot have won from the clean precursor
and no reply is needed. Otherwise at least one legal O reply remains.
The criterion below concerns maintaining cleanliness. In ordinary play,
an O win may end the game successfully without maintaining it.

Call a line **old** if it had three X marks before the move and still has
three afterward. Call it **new** if it had two before the move and three
afterward. Every new line passes through `p`. Two old lines cannot meet
at a free cell, by the previous clean condition. Two new lines meet only
at the now-occupied `p`, because distinct winning lines intersect at most
once.

Therefore every new fork has exactly one old and one new supporting line.
Construct a bipartite graph whose vertices are the old and new lines and
whose edges are their free intersections. Distinct edges have distinct
intersection cells. A legal O move can kill at most one old and at most
one new supporting line.

**No live four.** If the graph has no edges, the position is already clean.
Otherwise a clean reply exists exactly when there is a graph edge whose
two endpoints meet every graph edge. Playing at that edge's intersection
kills both supporting lines and all forks. Conversely, any cleaning move
kills at most one vertex on each side. If it kills both, their intersection
is an edge; if only one, that vertex belongs to all edges and any incident
edge supplies the required pair.

**A live four.** There is at most one, because two new fours would have
met at the previously free cell `p`, contradicting cleanliness. Its missing
cell cannot lie on any old supporting triple: that would already have
been a fork before X moved. It cannot lie on any new supporting triple
either, since the new line and the threat line both contain `p` and have
no other common point. Thus the forced blocking move removes **no fork**.
A clean reply exists exactly when no fork accompanies the threat.

The complete obstruction list is consequently:

1. A live four accompanied by any fork.
2. An induced `2K2` in the fork graph: two disjoint edges with neither
   cross edge present.
3. A `C4` in the fork graph: two old and two new lines with all four
   free cross intersections.

The last two obstructions involve only four supporting lines. They are
exact, independently of how many X marks have already been played.

### A sharper criterion on the actual board

Each supporting triple has exactly two free cells. Each free cell lies on
at most one old and one new supporting line. The actual fork graph therefore
has maximum degree two on both sides: its nontrivial components are paths
or even cycles.

If there is no live four, a cleaning reply exists precisely when the graph
is empty or its nonisolated part is **one path with at most three edges**.
Indeed, an edge's endpoints can cover at most three graph edges. A connected
bipartite graph of maximum degree two with at most three edges is such a
path, and its middle edge (either edge for a two-edge path) meets all edges.
A second nontrivial component cannot be hit by those endpoints.

Thus the local test only needs component connectivity and the number of
forks; searching for all four-line obstructions is unnecessary when choosing
a reply. The small witnesses remain useful for explaining failures and for
the anticipatory intersection oracle.

## Why these are the only two forbidden bipartite graphs

A bipartite graph with an edge meeting all edges consists of a double
star and isolated vertices. Deleting vertices preserves that property,
and neither `2K2` nor `C4` has it.

Conversely, suppose neither forbidden induced subgraph occurs and the
graph has an edge. Absence of induced `2K2` means the neighborhoods of
vertices on either side are nested: otherwise each of two incomparable
neighborhoods supplies a private neighbor, making `2K2`.

Choose a left vertex `a` with maximum neighborhood. Every other nonempty
left neighborhood is contained in it. If another left vertex had two
neighbors, those two neighbors together with `a` would give `C4`. Thus
every other nonempty neighborhood is a singleton. Nestedness makes all
these singletons equal, say to `{b}`. Then edge `ab` meets every edge. If
there is no other nonempty neighborhood, any edge at `a` suffices.

The checker independently tests this graph equivalence on all 65,536
bipartite graphs with four labeled vertices on each side. The argument
above proves it for arbitrary graph sizes.

## Geometric consequences

Every `C4` obstruction lies in a single plane. The two new lines span a
plane, and each old line meets both of them at distinct points, so both
old lines also lie in that plane.

For an induced `2K2`, let `P` be the plane of the two new lines. If both
old lines lie outside `P`, their six X marks lie outside it and overlap
in at most one, requiring at least five outside marks. The two new
triples have five distinct X marks in `P`, including `p`. Hence this
nonplanar obstruction needs at least ten X marks. If exactly one old
line lies outside `P`, its three marks are outside. The other old triple
and the two new triples contribute at least seven marks inside `P`:
its own fork intersection is free, and it meets the other new line in
at most one X mark. Again ten marks are required.

For a threat-plus-fork obstruction, the threat and new fork-supporting
line span a plane. Their marked sets have six distinct cells because
they share only the new X mark. If the old supporting triple lies
outside that plane, its three marks are outside it, requiring nine
marks in total. These bounds explain why small-move incidence arguments
work, but they do not exclude the obstructions at later turns.

## A ranked-rule counterhistory with only eleven X moves

Use cell number `25*x+5*y+z`. X's first nine moves, in order, are

`5, 24, 25, 43, 10, 50, 83, 104, 52`.

Let O's nine replies be

`1, 2, 64, 6, 7, 13, 14, 18, 19`.

No winning line contains three of those nine X marks, so all those
positions are clean and the triple-ranking restrictions impose no
choice. The carrier through the first two X cells contains no further
board cell. The first three X marks determine the plane
`4*x+4*y-3*z=4`; its only full winning line is
`{24,44,64,84,104}`, and O3=64 blocks it. X4=43 leaves that plane.
Thus the earlier carrier and planar rules are respected as well.

Now X10=0 creates exactly three live triples:

| Line | X cells | Coordinate weight |
|---|---|---:|
| `{0,5,10,15,20}` | `{0,5,10}` | 1 |
| `{0,25,50,75,100}` | `{0,25,50}` | 1 |
| `{0,26,52,78,104}` | `{0,52,104}` | 2 |

There is no threat and no fork. The prescribed rank therefore forces
O10 to choose 26 or 78, the two remaining cells on the third line. Either
reply leaves the first two triples alive and the position clean.

X11=62 now promotes two more lines to triples:

`{24,43,62,81,100}` and `{20,41,62,83,104}`.

Their free intersections with the two old triples are 100 and 20,
respectively. The other cross intersections do not exist. This is an
induced `2K2`, so no O11 reply can restore cleanliness.

This is also a forced **ordinary-game** loss from the resulting position,
not merely a failure of the clean invariant. The nine O marks together
with **both 26 and 78** contain at most two cells on any winning line.
Consequently any O11 move leaves at most three O marks on a line and
cannot produce an O counterthreat. At least one of the forks at 20 and 100
survives. X12 takes that fork, making two distinct immediate winning
holes. O12 cannot win first from at most three existing marks, and its
one move cannot block both holes. X13 wins.

The independent checker covers both ranked O10 replies and all 208 legal
O11 replies. It checks the live lines, the two distinct winning holes,
and the bound excluding every O counterwin.

## What a successful invariant must add

The ranked rule sees no live triple during the first nine moves of the
counterhistory, even though several two-mark lines are being arranged
for the later obstruction. A permanent defense therefore needs a
restriction on those earlier unforced replies, or an ordinary O threat
that prevents the critical X move. Merely extending the same triple
ranking and cleanliness argument to more rounds cannot establish an
unrestricted defense.

The graph criterion remains useful as an exact local test: when a clean
reply exists it can be chosen from a double star's central edge, and
when it fails the checker can return a three- or four-line witness.
Ordinary counterthreats must be assessed separately before treating an
unclean position as losing.

## Reproduction

From the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/forcing_clean.py
```

The checker reconstructs all 109 lines directly and checks their linear
intersection property. It imports no discovery engine or strategy
archive. These results are pen-and-paper arguments supported by small
exact checks; they are not currently formalized in Lean.
