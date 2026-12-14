# Continuing defenses for crossing systems of cell degree two

`degree_two_crossing.py` constructs a sufficient Maker-first Maker–Breaker
defense from actual free-cell targets. It combines private defensive pairs,
an elementary unicyclic invariant, and the exact rank-three theorem in
`degree_two_rank_three.py`. A larger target may be replaced by a checked
three-cell subset. No local minimax is used by the constructor or its move
policy.

This is a component theorem. A cube application must still supply disjoint
local supports and show that every live carrier contains a certified target.
The module does not assert completeness of an ordinary opening family.

## 1. An elementary unbounded invariant

Let the remaining target family be linear: two distinct targets share at
most one cell. Suppose every free cell belongs to at most two targets and
every target has size two or three.

Form a graph whose vertices are targets and whose edges are shared cells.
Linearity makes this graph simple; cells belonging to one target are private
and do not give graph edges. Assume that each connected component has at
most one cycle.

**Theorem.** Breaker wins with Maker next exactly when each connected
component contains at most one two-cell target.

Zero-cell and singleton targets are immediate Maker wins and are handled
separately. The empty target family is safe.

### Why two two-cell targets lose

Take a shortest target path between two two-cell targets, choosing the
endpoints so that all internal targets have size three. Consecutive overlaps
are single cells, and shortestness excludes nonconsecutive intersections.
Maker claims consecutive overlap cells along the path. Each move forces
Breaker to take the other cell of the shortened target. At the last overlap,
two distinct singleton threats appear. This proves the necessary condition
by a forcing argument, regardless of the component's cycle count.

### Why the invariant is preserved

Only the component containing Maker's move needs attention. Contract the
claimed cell out of its incident targets. Breaker's move deletes every
target containing the reply. Graphically, contracting a shared Maker cell
removes one graph edge; a Breaker move removes one or two graph vertices.
Neither operation can create a cycle.

If Maker plays in the existing two-cell target, its remaining cell is the
forced reply. That reply deletes the old two-cell target. At most one other
target was shortened, so each residual component has at most one two-cell
target.

Otherwise distinguish the following cases.

- **A private cell.** At most one new two-cell target appears. If an old
  two-cell target exists, Breaker takes any cell of that old target, deleting
  it. If none exists, any relevant reply suffices. The invariant remains.
- **A shared cell on a bridge.** Removing the graph edge puts the two new
  two-cell targets in different components. If an old two-cell target exists,
  Breaker deletes it by taking one of its cells. Each residual component then
  contains at most one of the new two-cell targets.
- **A shared cell on the unique cycle.** Removing this edge leaves a tree.
  There are at most three two-cell targets: the two newly shortened targets
  and the possible old one. A tree has a vertex whose removal separates
  these marked vertices into components with at most one mark each. For
  three marks this is the common vertex of their three pairwise paths; for
  two marks any vertex on their path suffices. Breaker takes any still-free
  cell of that separating target. The target has at least two such cells.
  The reply deletes it, and possibly one additional adjacent target, so every
  residual component again contains at most one two-cell target.

Maker moves outside all targets leave them unchanged. Breaker may delete any
remaining target, which also preserves the invariant. If no target remains,
any legal move is safe; if Maker exhausts the board, no reply is required.

This is a recurring invariant, not a horizon-limited outcome test. Repeating
it prevents every target completion until the finite board is exhausted.
It includes cycles of arbitrary length and arbitrarily long paths joining
the sole two-cell target to a cycle. No literature theorem is needed for
this class.

### A direct checkable policy

For a connected target family `C`, the number of shared cells equals

\[
\sum_{E\in C}|E|-\left|\bigcup_{E\in C}E\right|.
\]

Thus the cycle condition is exactly that this number is at most `|C|`.
`unicyclic_safe` checks this condition and counts the two-cell targets in
each component. The move policy tries legal replies and returns one whose
residual family satisfies the same invariant. The proof above guarantees
existence; the implementation need not recognize a particular cycle or
construct the separating vertex explicitly.

## 2. Private pairs are an exact reduction

Suppose a target has two cells private to it among the remaining targets.
Reserve those two cells as a defensive pair and remove that target. The pair
is disjoint from every surviving target and from all previously reserved
pairs. Other cells of the removed target remain available and may become
private during the next iteration.

If the remaining family is a Breaker win, its policy and the reserved pairs
give a disjoint defense of the original family. Conversely, a Maker win in
the remaining subfamily is also a Maker win in the original family; adding
winning targets cannot hurt Maker. Private-pair removal therefore preserves
the exact outcome.

The constructor deliberately does **not** reserve every two-cell target as
an isolated pair. Such a target may need to interact with its neighbors in
a dynamic defense, as in the unicyclic theorem.

## 3. Larger targets may be strengthened by checked subsets

For each original target `E`, select a nonempty target `T` with `T ⊆ E`.
Preventing Maker from claiming all of `T` prevents Maker from claiming all
of `E`. Consequently a defense of the selected smaller targets is also a
defense of the originals.

Deleting incidences cannot violate linearity or increase cell degree. The
constructor therefore tries three-cell subsets of targets larger than
three, while retaining the original two- and three-cell targets. It accepts
a selection only after checking its complete rank-three outcome and the
actual-cell containment condition for every original target.

The search has an explicit budget per connected component. It searches
small target selections, not future game histories. Failure to find a safe
selection is **not** a Maker-win claim for the larger original targets. If
private-pair removal leaves only targets of size at most three, the imported
exact decision makes the constructor exact for that input.

## 4. The general rank-three fallback

Components outside the elementary unicyclic class use the separately
documented exact decision in `degree_two_rank_three.py`. Its premises are
linearity, rank at most three, and maximum cell degree two. It handles
singletons, multiple two-targets, all-triple components, and actual continuing
reply extraction. Its dependency chain examines at most two full move pairs;
it does not recursively search the remaining game tree.

The imported mathematical premises are Galliot, Gravier and Sivignon,
[*Maker-Breaker is solved in polynomial time on hypergraphs of rank 3*,
Theorem 3.22](https://arxiv.org/html/2209.12819v4), and Kutz,
[*Weak Positional Games*, Lemma 24](https://people.mpi-inf.mpg.de/alumni/d1/2009/mkutz/diss/kutz_posgames.pdf).
The marked-vertex padding, snake hypothesis, surviving zero-tail cycles,
and full policy extraction are explained in `degree_two_rank_three.md`.
This fallback is not a Lean formalization of those literature results.

## 5. API and scope of validation

Targets are a sorted tuple of distinct nonnegative integer bitmasks. A cell
number `p` is represented by `1 << p`.

- `construct(edges, max_truncations=256)` returns an immutable rank-three
  certificate or `None`. Its default first step is a static pair matching.
- `check(edges, certificate)` freshly checks shape, actual-cell containment,
  and the certificate's defensive outcome.
- `advance(certificate, x, free)` returns the actual O bit and a continuing
  certificate after the actual X bit. `free` includes X's move and may also
  include cells outside the certificate. O is `None` only if X exhausted
  the free board.
- `unicyclic_safe`, `private_pairs`, and `pairing` expose the elementary
  subroutines for independent use.

The caller removes both actual moves from its free mask. When combining the
certificate with planar defenses, their active supports must be disjoint,
and a move inside a planar support must use that planar policy. The crossing
policy alone does not defend an unrelated planar target.

Run the independent small gate with:

```sh
python ordinary-5x5x5/strategy_extensions/degree_two_crossing_check.py
```

The gate compares the constructor against exact minimax on all 253 simple
five-vertex star games with minimum graph degree two. It also explores full
policy continuations, including outside moves, for five small fixtures.
Finally it checks every first move in 60 cycle-and-tail families, with cycle
lengths 3–12 and tail lengths 0–5. These finite checks support the
implementation; the unbounded result is the invariant proof above.
