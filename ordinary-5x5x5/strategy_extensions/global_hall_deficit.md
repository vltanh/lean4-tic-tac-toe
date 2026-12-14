# A global Hall potential and the missing forcing-fan condition

These are hand-proved structural facts for the actual cube hypergraph.
They do not prove a drawing strategy from the initial board.

## 1. Global matching deficit

Let E be all O-live winning lines, and let N(S) be the union of the
currently free cells of the lines in S⊆E. Define

\[
d(S)=2|S|-|N(S)|,\qquad D=\max_{S\subseteq E}d(S).
\]

The empty family is allowed, so D≥0. By Hall's theorem, D=0 exactly
when every live line can receive a disjoint pair of free cells.

A new X mark removes at most one cell from every N(S), hence increases
D by at most one. An O mark deletes the lines containing it. For each
surviving line family its neighborhood, and therefore its deficit,
is unchanged by that O mark.

### A reply reducing the maximum

At a nonterminal O turn with D>0, all maximum-deficit line families
have a nonempty common line family K. Indeed neighborhood size is
submodular, so d is supermodular. If d(S)=d(T)=D, then

\[
d(S\cap T)+d(S\cup T)\ge2D.
\]

Both terms are at most D; their intersection is therefore another
maximizer, and is not empty because d(∅)=0<D. Repeated intersection
gives K. Choose any line in K and any free cell on it. Such a cell
exists because X has not won. Claiming it destroys every old
maximum-deficit family, reducing D by at least one.

This reply need not address an unrelated urgent threat. The following
fact explains why ordinary tactical replies can be compatible with D.

### Quantitative decrease from a deficient star

Suppose all lines of a family T contain the same free cell p, and
δ=d(T)>0. Claiming p decreases D by at least δ.

For every line family S surviving that move, S and T are disjoint
as families of lines. Therefore

\[
D\ge d(S\cup T)
 =d(S)+d(T)+|N(S)\cap N(T)|\ge d(S)+\delta.
\]

Taking the maximum over surviving S proves the assertion.

In the cube, distinct winning lines meet in at most one cell. If f(L)
is the number of free cells of L, then a star T through p has

\[
\delta=\sum_{L\in T}(3-f(L))-1.
\]

One current X four has δ=1. Two X triples meeting at a free fork site
also have δ=1; three such triples have δ=2. Thus unique-four blocks
and free-fork-site blocks do not increase D over a full X/O round.
On a quiet round, the common-core reply above also suffices to keep D
from increasing.

This is an actual global invariant compatible with those tactical
repairs. It does not supply a strict long-term decrease, or prove that
all simultaneous tactical demands have a common legal repair.

## 2. A forcing fan has deficit one and can still win

Let a live line L have r≥2 free cells. Suppose r−1 of them, denoted
a₁,…,aᵣ₋₁, have distinct live supporting lines whose free targets are
the disjoint pairs `{aᵢ,bᵢ}`. All bᵢ are outside L. Let w be the
remaining free cell of L.

With Maker to move, this family is winning in the Maker–Breaker game.
Maker takes a₁,…,aᵣ₋₂ in order. Each move forces the reply bᵢ.
These replies do not block L or any other supporting line. Maker then
takes aᵣ₋₁, creating two winning holes, w and bᵣ₋₁. One reply cannot
block both. For r=2, the first move already creates the fork.

There are r lines on 2r−1 free cells, so this entire fan has Hall
deficit exactly one. After each forced reply, it becomes a shorter
fan with the same deficit. This explicitly demonstrates why
nonincrease of D alone is not enough.

In ordinary play the same forcing proof requires excluding an earlier
O win; a Maker–Breaker winning fan alone does not establish that.

## 3. Why forbidding individual fans is still insufficient

Consider the six free targets

```
{a,a'}, {b,b'}, {c,c'}, {d,d'},
{p,a,b,u}, {p,c,d,v}.
```

All displayed letters denote distinct free cells. The four pair targets
are disjoint. Each four-cell target meets only two pairs, so neither is
a forcing fan. There are six targets on eleven free cells: deficit one.

Claiming p splits the family into two disjoint three-line fans, each on
five cells. A single O reply cannot touch both. The untouched component
is a Maker win by the fan lemma. Thus excluding individual four- and
five-cell fans does not by itself give an invariant.

The [global plane obstruction](global_plane_obstruction.md) realizes this
mechanism with actual cube lines and a legal alternating position. It also
has a separate pairing in every affine plane. Its ordinary-game proof
explicitly excludes an intervening O win.

The useful positive direction is to retain enough unassigned cells before
these activations occur. The [forest repair theorem](reserve_forest_repair.md)
gives a sufficient condition for doing this after one real move. A proof
that its hypotheses can be maintained along a strategy from the empty
board is still missing. The [cyclic reserve counterexample](reserve_mobius_obstruction.md)
shows why the reserve count alone cannot be that strategy's invariant.

## Scope

The deficit identities, common-core reply, deficient-star bound, and
forcing-fan argument are ordinary mathematical proofs. No numerical
optimization, game-tree enumeration, or saved source certificate is a
premise. They do not establish an empty-board outcome or a completed
opening class. No literature-novelty claim is made.
