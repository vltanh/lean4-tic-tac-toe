# A bounded-depth decision for cubic carrier components

`degree_two_rank_three.py` gives an exact Maker-first Maker–Breaker decision
and a playable Breaker reply procedure for every finite hypergraph satisfying:

1. Each target contains at most three free cells.
2. Distinct targets share at most one free cell (linearity).
3. Each free cell occurs in at most two targets.

The procedure uses at most two full Maker/Breaker move pairs and connectivity
tests. It does not recursively explore the remaining game tree. It therefore
permits larger local components than the previously enumerated small cubic
kernels. Its mathematical justification imports the explicitly identified
literature theorem below; this is not a Lean formalization of that theorem.

This is a component result. It does not provide a cover for the ordinary
125-cell empty board or close an additional opening by itself.

## Game convention and edge cases

A target is the set of still-free cells Maker must claim. Maker moves first.
A Maker move `x` contracts `x` out of every target. A Breaker move `y` deletes
all targets containing `y`. Write the resulting family as `H[x;y]`.

The empty family is a Breaker win. A zero-cell target means Maker has already
won. A one-cell target at a Maker-turn state is an immediate Maker win. These
cases are handled before applying a structural theorem. At a Breaker-turn
state, exactly one distinct singleton forces its only cell as the reply; two
distinct singletons cannot both be blocked.

Duplicate target masks are suppressed; this does not change the game. Cells
outside every target can be ignored for the outcome: passing cannot help
Maker, and Breaker can replace an irrelevant move by a relevant deletion.
The exported reply procedure also accepts an explicit free-cell mask, so it
handles actual outside moves and an exhausted board without an illegal reply.

The three hypotheses are preserved by every move and by taking components.
The public entry points reject targets of rank four, nonlinearity, and cells
of degree three. The decision is not claimed outside the validated class.

## Primary mathematical premises

The sources used are:

- Florian Galliot, Sylvain Gravier, Isabelle Sivignon,
  [*Maker-Breaker is solved in polynomial time on hypergraphs of rank 3*,
  arXiv:2209.12819v4](https://arxiv.org/html/2209.12819v4), 11 July 2026.
  **Theorem 3.22** characterizes Breaker wins by the condition
  `J(D1,H)` when a marked 3-uniform hypergraph has no immediate Maker win,
  at least two unmarked vertices, and a snake from every unmarked vertex to
  a mark. In **Notation 3.15**, `D1` consists of single-mark snakes and
  unmarked tadpoles. `J` requires a common legal blocking vertex for all
  such dangers rooted at each possible Maker move.
- Martin Kutz, [*Weak Positional Games*, Chapter 2 of the 2004 dissertation
  *The angel problem, positional games, and digraph roots*](https://people.mpi-inf.mpg.de/alumni/d1/2009/mkutz/diss/kutz_posgames.pdf).
  **Corollary 11** (printed page 35) recognizes a Maker win from two connected
  two-cell targets in a linear rank-three game. **Lemma 17** (page 37)
  decomposes the outcome by components. **Lemma 24** (pages 40–41) reduces
  an initially all-triple game to first-round components containing a
  newly created two-cell target.

The remaining reductions and the explicit diamond policy are given here.
The unavailable primary text of arXiv:2610.21878 is not a premise.

## 1. Forcing chains are a connectivity obstruction

Call a residual family **obstructed** if it contains a target of size zero or
one, or if some connected component has at least two distinct two-cell
targets. Connectivity means adjacency through a shared free cell.

Such a family is a Maker win. For the only nontrivial case, choose a shortest
target path joining two two-cell targets; choose the pair so no other
two-cell target lies inside the path. Linearity makes consecutive overlaps
single cells, and minimality eliminates all nonconsecutive overlaps.
The internal targets have size three.

Starting at the overlap next to one end, Maker creates a singleton in that
end target. Breaker must take the singleton. Maker proceeds to the next
overlap, again forcing a unique reply. At the other end Maker creates two
distinct singletons. Thus an arbitrarily long forcing sequence needs only a
connectivity check in the decision procedure. This is also a direct proof of
the instance of Kutz's Corollary 11 used here.

## 2. One two-cell target needs one complete move pair

Let `H` be connected, with exactly one target of size two and all other
targets of size three. Then

\[
\operatorname{Breaker}(H)
\iff
\forall x\in V(H)\;\exists y\in V(H)\setminus\{x\}:
\quad H[x;y]\text{ is not obstructed}.
\tag{1}
\]

This is an exact equivalence, not a short-horizon approximation.

### Checking the hypotheses of Theorem 3.22

Pad the unique two-cell target with a new, private vertex `m`, declared
already owned by Maker. The result is a marked 3-uniform hypergraph with the
same free game. It remains linear and has maximum vertex degree two; `m`
has degree one. There is no immediate win, and there are at least two free
cells because the original two-cell target remains.

For every free cell `x`, connectedness gives a path from `x` to `m`.
A shortest such path has no nonconsecutive target intersections and does not
revisit either endpoint. It is a linear chain with `m` as its only mark, so
it is the required `x`-snake. All hypotheses of Theorem 3.22 therefore hold.

### Precisely which tadpoles disappear

Under Definition 2.31 of the paper, a tadpole consists of a chain attached
at an **inner vertex** of a cycle. A tail with positive length would give
the attachment vertex two incident cycle targets and a third incident tail
target. Degree at most two rules this out.

**The zero-length-tail case remains:** it is an ordinary cycle rooted at an
inner vertex. It is included in (1). Since our hypergraph is linear, a
two-target cycle, which would require an intersection of size two, is
excluded; cycles of length at least three are retained. A cycle rooted at a
private outer cell is not one of these dangers.

Consequently, the `D1` dangers at `x` are exactly the single-mark `x`-snakes
and the unmarked cycles whose inner vertex is `x`.

### Converting the danger intersection into connectivity

Fix a legal first move `x` and reply `y`. A surviving length-one snake gives
a singleton target after marking `x`. A surviving longer snake gives two
two-cell targets joined by its internal triples. A surviving cycle through
`x` opens into a chain with two two-cell targets. Each is obstructed.

Conversely, suppose `H[x;y]` is obstructed. A singleton lifts to a
length-one snake. Otherwise choose a shortest path between two two-cell
targets with no such target in its interior. Every two-cell target is of
one of two kinds: the original target padded by `m`, or a former triple
incident to `x`. There is only one target of the first kind and at most two
of the second.

If the endpoints have different kinds, restore `m` and `x`: the path lifts
to a single-mark `x`-snake. If both endpoints came from `x`, restore `x`:
the path closes to an unmarked cycle rooted at `x`. No internal target
contains either mark, since all internal targets still have three free
cells. Degree two prevents an additional occurrence of `x`, while
shortestness and linearity give the required chain or cycle intersections.
In either case `y` misses the danger, since all its targets survived.

Thus `y` meets every `D1` danger at `x` exactly when `H[x;y]` is not
obstructed. Formula (1) is precisely `J(D1,H)`, so Theorem 3.22 proves it.

## 3. All-triple components need one earlier pair

For a connected family `H` in which every target has size three, let
`Hot(H[x;y])` be the components of `H[x;y]` containing at least one
two-cell target. Then Kutz's Lemma 24 gives

\[
\operatorname{Breaker}(H)
\iff
\forall x\;\exists y\ne x:\quad
\forall C\in\operatorname{Hot}(H[x;y]),\;
\operatorname{Breaker}(C).
\tag{2}
\]

For completeness, the key implication can be seen by selecting an
inclusion-minimal Maker-winning subhypergraph `W` of `H`. Play a winning
first move in `W`. After any Breaker reply, some residual component is a
Maker win. If all winning components had only triples, one would be a
proper Maker-winning subhypergraph of `W`, contradicting minimality.
Replies outside `W` cannot remove this witness. The converse implication is
the ordinary first-move game rule and component monotonicity.

Each component in (2) is immediately a Maker win if it has at least two
two-cell targets; otherwise apply (1). Components with no two-cell target
are omitted **in this decision reduction only**. Finally, a disconnected
input is a Breaker win exactly when all its components are Breaker wins.

There is therefore no recursive call to the outcome predicate in the
decision's dependency chain:

```
outcome -> triple component -> component with a two-target -> obstruction
```

The second and third steps each inspect at most one complete move pair.
After trivial cases, the number of targets is at most the number `n` of
active cells. With adjacency-list connectivity, the direct implementation
has an `O(n^5)` conservative unit-cost bound; its one-two-target subroutine
has an `O(n^3)` bound. No claim is made that these bounds are optimal.

## 4. Extracting an actual continuing defense

An outcome test is not by itself a move policy. The exported `reply` takes
an already certified Breaker state and the actual Maker move. It tries legal
Breaker cells and applies the **full** outcome test to the residual family,
including components containing only triples. It returns a reply for which
all components are Breaker wins.

Exactness and the finite game's first-move rule guarantee that a reply
exists. Every resulting state remains within the validated class, so the
same argument can be repeated until no target survives. No claim about
the safety of an arbitrary intermediate witness is needed. This gives a
constructive policy using polynomial work per real move (a conservative
`O(n^6)` bound), without generating a full strategy tree.

For an ordinary tic-tac-toe cover, assign every live carrier a target subset
inside a free support. Certify this hypergraph and make the support disjoint
from the supports of every other component. Whenever X plays in this
support, use its continuing Breaker policy. Extra X marks outside a target
cannot help complete that target, and O marks only delete obligations.
Preventing all assigned target completions prevents all corresponding full
carrier completions. A Maker-winning component under this stronger rule
does **not** prove that ordinary X wins the cube.

## 5. An unbounded family with a six-row elementary policy

The following six-cell game is a Breaker win independently of any literature
theorem:

\[
\{0,1,5\},\quad\{2,3\},\quad\{0,2,4\},\quad\{1,3,4\}.
\]

After the first Maker move, make the listed reply and then use the two
disjoint pairs. Each surviving target contains one listed pair.

| First X | O reply | Pair 1 | Pair 2 |
|---:|---:|---|---|
| 0 | 2 | {3,4} | {1,5} |
| 1 | 2 | {3,4} | {0,5} |
| 2 | 3 | {0,4} | {1,5} |
| 3 | 2 | {1,4} | {0,5} |
| 4 | 2 | {1,3} | {0,5} |
| 5 | 0 | {2,3} | {1,4} |

The gate checks the six rows by containment and disjointness, without
minimax. The pairs use exactly the four cells remaining after the first
round.

Now take any ring of `k >= 2` diamonds. A diamond is `K4` with one edge
removed; its two degree-two vertices are its ports. Connect the second port
of each diamond to the first port of the next. The result is a cubic graph
with `4k` vertices and `6k` edges, hence a star game with `4k` targets on
`6k` playable cells.

Assign each connecting edge to the following diamond. Each diamond now owns
its five internal cells and its incoming port cell, six cells in total.
Use the labels

| Local cell | Graph edge inside one diamond |
|---:|---|
| 0 | first port—first inner vertex |
| 1 | first port—second inner vertex |
| 2 | second port—first inner vertex |
| 3 | second port—second inner vertex |
| 4 | between the inner vertices |
| 5 | incoming connecting edge |

The first port's target is `{0,1,5}`, the second port is protected by its
subset `{2,3}`, and the two inner vertices have targets `{0,2,4}` and
`{1,3,4}`. These are exactly the six-cell game above. Distinct diamonds'
assigned supports are disjoint, so their policies compose. This proves a
Breaker defense for **every** ring size, with a fixed six-row local table.
The 48-cell ring is an example, not the boundary of the theorem.

## Verification and counterexamples

Run from the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/degree_two_rank_three.py
python3 -B ordinary-5x5x5/strategy_extensions/degree_two_rank_three.py --compare-exact --extended
```

The default gate checks input rejection, singleton/two-target cases,
length-zero-tail cycles, free cells outside targets, the literal diamond
table, and the explicit diamond-ring decompositions. It also checks the
structural outcomes of the displayed graph fixtures.

The independent comparison option uses the pre-existing exact minimax only
as a cross-check on small examples. It covers K4, K3,3, triangular and square
prisms, the pentagonal and hexagonal prisms, Möbius ladders on 8/10/12 graph
vertices, Petersen, two small diamond rings, and the ten-vertex bridge
fixture. The extended gate also checks arbitrary contractions/deletions of
small fixtures, graph-edge splitting into two private cells, and complete
future response traces.

The completed comparison gate passed 13 whole-graph comparisons, 1,474
first-round components containing a two-cell target, 7,826 distinct arbitrary
contraction/deletion residuals, and 81 split-edge examples. It also completed
three 24-round policy traces on the 48-cell diamond ring and three three-round
traces on the six-cell kernel. These checks support the implementation; the
two-move-pair depth and the unbounded diamond-ring statement come from the
proofs above.

| Graph | Star-game outcome |
|---|---|
| K4; K3,3; triangular prism | Breaker |
| Square prism; eight-vertex Möbius ladder | Breaker |
| Every diamond ring | Breaker, by the explicit decomposition above |
| Petersen; pentagonal prism; ten-vertex Möbius ladder | Maker |
| Hexagonal prism; twelve-vertex Möbius ladder | Maker |
| Two edge-subdivided K4 copies joined at the new vertices | Maker |

Splitting one shared cell into two private cells changes the outcome of
several useful fixtures. Every one-edge split of Petersen is a Breaker win;
10 of the 15 one-edge splits of the pentagonal prism and of the ten-vertex
Möbius ladder are Breaker wins. These are individually checked examples,
not a statement that an arbitrary split of an arbitrary cubic graph is safe.

The larger Maker examples rule out a universal assertion that all cubic
star components are defensible. The proposed cover improvement is to use
the exact predicate or an explicit reusable policy for a particular
component, then verify its embedding and support disjointness in the cube.
