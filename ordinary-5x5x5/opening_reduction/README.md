# Exact residual-game reduction and its opening limit

This package supplies an exact ordinary-game reduction, together with a
negative audit: **the elementary reduction does not reduce the currently
certified two-round opening.** It is a reference implementation for later
search, not a claim to solve the empty five-cube.

## A state needs two residual target families

For disjoint occupied sets X and O and the original winning-line family L,
define

```
F_X = {l \ X : l in L and l disjoint from O},
F_O = {l \ O : l in L and l disjoint from X}.
```

Each family contains the free cells still required for one player's win.
An empty target means that player has already won. Duplicate targets and
any target containing another target can be removed: completing the smaller
one already wins. On an X move at v, remove v from all X targets and discard
every O target containing v. On an O move, interchange X and O in that rule.

**Residual-game theorem.** Up to bijective renaming of active cells, the two
inclusion-minimal target families and the player to move determine the exact
ordinary-game outcome. Historical move order, the number of previously
played rounds, and the number or names of completely dead cells are not
needed. Here a completely dead cell belongs to no target in either family.
This statement concerns the final outcome, not a specified round bound.

Keeping both families is essential. A cell which lies on no live X target
can still create an O counterthreat or block O's winning line. The theorem
does not authorize treating such a cell as dead.

The target update rule gives the result while retaining all free cells.
The dominance lemma below justifies discarding the completely dead ones.
It also yields a stronger move reduction.

## Move domination

Let a and b be distinct free cells. Suppose every target containing a also
contains b, in **both** residual target families. Then playing b weakly
dominates playing a for the player to move. Consequently only maximal
two-color incidence signatures need be searched. Equal signatures are
interchangeable, so retain one representative.

**Proof.** Suppose X is to move; the proof for O is identical after exchanging
the players. Compare the position after X takes a with the position after X
takes b. In the first position rename b to a, using the transposition of a
and b to identify the remaining free boards.

A pre-move X target containing both a and b has the same residual target on
the two identified boards. A target containing neither also stays the same.
A target containing b but not a becomes `(e minus b) union {a}` on the first
board, while the second board requires only `e minus b`. By hypothesis there
is no target containing a but not b. Thus every X target on the first board
contains an X target on the second: X's winning condition has become easier.

For O, the second board retains only targets containing neither a nor b.
All these targets occur on the renamed first board. Any additional first-board
O target, coming from a target containing b but not a, has disappeared.
Thus O's winning condition has become harder.

On the common free board, replay any strategy from the first game. Every
history legal before a terminal result is legal in both. X can only win
earlier and O can only win later. A nonlosing X strategy therefore remains
nonlosing, and an X winning strategy remains winning. This proves dominance.

A completely dead cell a satisfies the hypothesis with every active b.
It can be discarded while an active cell exists. When no active cells
remain and neither player has already won, the game is a draw. No parity
counter for dead cells is necessary.

For exact three-valued minimax, remove dominated moves at either player's
turn. For a defensive certificate that quantifies over all X moves, it
suffices to defeat each maximal X move. For an O choice, some optimal reply
is maximal. A stored controller with other restrictions is not automatically
preserved; the theorem supplies an outcome-preserving strategy transport.

## Immediate threats

If the player to move has a singleton target, that player wins immediately.
Otherwise, two different singleton targets for the opponent force a loss.
One opponent singleton forces its unique block; all other moves lose on the
next move. These reductions use both families, so an immediate own win takes
precedence over an opponent threat.

## Why this does not solve the opening

Distinct full five-cube lines meet in at most one cell. Therefore a residual
target of size at least two cannot be contained in the residual target of
another line. Inclusion-minimal target reduction only removes duplicate or
superset obligations once singleton threats are present.

Similarly, a free cell lying on two live X lines cannot be dominated by
another cell: that other cell would have to belong to both lines. Every
five-cube cell initially lies on at least three winning lines, and a single
O mark can block at most one line through any given free cell. After the
first round, every free cell therefore lies on at least two live X lines.
There is **no nontrivial incidence domination after any first-round play**.

Direct checks give the following additional limits:

| X marks | O marks | Legal moves | Undominated moves |
|---|---|---:|---:|
| 1, 57 | 33, 62 | 121 | 121 |
| 1, 57, 91 | 4, 33, 62 | 119 | 119 |
| 1, 31, 57, 91 | 4, 33, 62, 83 | 117 | 117 |
| 1, 14, 29, 62, 98, 113 | 4, 38, 41, 72, 81, 112 | 113 | 113 |

For every one of the 122 legal choices b in the family
`X={1,b}, O={33,62}`, all 121 free cells remain undominated. This is a useful
restriction on the next proof search: generic dead-cell and incidence
domination alone will not remove the early opening explosion. Structural
terminal defenses or stronger game-specific relations are required.

## Exact residual isomorphisms give no further two-round roots

**Transfer obstruction.** Among all positions with two X marks, two O marks,
and X to move, the positions whose two-color residual target hypergraph is
isomorphic to that of `X={1,57}, O={33,62}` are exactly its **192 ordinary
cube-symmetry images**. This rules out extending the current certificate
merely by permitting arbitrary residual-game isomorphisms. It does not rule
out stronger strategy comparisons between nonisomorphic games.

The proof first reduces the O marks without a game-tree search. The reference
position has 90 live X targets: the center lies on 13 lines, cell 33 lies on
7, and exactly one line contains both. Counting axial lines, face diagonals,
and space diagonals gives the noncentral degrees 3, 4, 5, and 7; degree 6 does not
occur. Thus two noncentral O marks can eliminate at most 14 lines and cannot
leave exactly 90 of 109. One O mark must be the center. If the other has
degree d and shares t lines with the center, the condition becomes
`13+d-t=19`. Distinct cells share at most one line, and the listed degrees
force `d=7,t=1`.
The degree-seven cells are precisely the 16 noncentral body-diagonal cells, each
sharing one line with the center; these and only these cells satisfy the
condition. The verified cube symmetries act transitively on those 16 cells,
so normalize O to `{33,62}`.

There remain only `binomial(123,2)=7503` unordered X pairs. Residual-game
isomorphisms preserve the size profile of each colored target family and
the histogram of joint vertex degrees `(degree in F_X, degree in F_O)`.
The reference profiles are seven X targets of size 4 and 83 of size 5; and one O target of size 3,
sixteen of size 4, and 83 of size 5. The checker compares both profiles
and the joint-degree histogram for every pair. Exactly 12 survive:

```
{1,37} {1,57} {19,37} {19,63} {37,115} {37,121}
{57,79} {57,95} {57,121} {63,79} {63,95} {63,115}
```

They are exactly the 12 images of `{1,57}` under the verified symmetry
subgroup fixing `{33,62}`. Every survivor therefore is isomorphic, and every
other pair fails a necessary isomorphism invariant. Undoing the 16 possible
O normalizations gives exactly 192 positions. No graph-isomorphism heuristic
or unverified canonical labeling is used. Since each residual target still
has at least 3 cells, target-minimalization removes no target; every free
cell lies on at least one live X line, so there are also no dead cells to
discard at this stage.

Run the independent finite incidence check from the repository root:

```sh
python3 -B ordinary-5x5x5/opening_reduction/check_transfer.py
```

This is an obstruction to one proposed shortcut, **not a new opening
strategy**. In particular, every transferred position still has O at the
center, so this route cannot address an X-center opening.

## Verification

Run from the repository root:

```sh
python3 -B ordinary-5x5x5/opening_reduction/check.py
```

The independent reference enumerates all moves on explicit occupied boards,
including dead moves. It checks all 55,778 choices of two monotone winning
conditions on four cells and a player to move against the reduced solver.
It also checks unnormalized three-cell target families and the geometric
opening limitations above. These finite tests supplement the general proof;
they are not a five-cube game-tree computation or a Lean formalization.

`residual.py` retains only inclusion-minimal targets, applies immediate-win
and forced-block rules, searches maximal incidence signatures, and forgets
dead-cell names. It does not implement complete hypergraph-isomorphism
canonicalization and is not designed to solve the full 125-cell game.

## Application to the local support games

The same domination lemma does remove moves in smaller local games. An
[optional exact local solver](LOCAL-DEFENDER.md) combines it with target
normalization and a sufficient pairing certificate. It agrees with the
original solver on every four-cell target family and passed one complete
hard-table replay, including all its later response books. The production
local solver remains unchanged; the linked note states the measured scope.
