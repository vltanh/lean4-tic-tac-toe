# Eight complete four-round continuations

Write `D={0,33,62,91,124}`. O has an ordinary nonlosing continuation from
every position

```
X4 = {4,120,s,t},   s ∈ {1,121}, t ∈ {3,123}
O4 = D minus {d},   d ∈ {33,91}.
```

These are **eight complete four-round roots**. Against every later X move,
O either wins or establishes a permanent defense by O7. The proof moves
the [460-root continuation](global_quiet_double_five.md) back one full
round and closes every interception of the intended O5 move in this domain.

The two new finite families use **42 slicing allocations in 2,823 bytes**.
Their largest local game has **13 cells**. They are independently checked
at every actual position, without trusting the allocation search.

This is still a conditional occupied-set theorem. It does not force these
roots from an earlier opening or solve the empty-board game. The four-round
prefixes with the same X cores and `d∈{0,62,124}` remain outside this result.
The proof has not been formalized in Lean.

## Why the fifth reply is safe

Use index `25*x+5*y+z`, and let P be the plane `x=y`. All four fixed X cells
lie in P. D occupies one cell in every row and column of P and blocks both
diagonals at 62.

Removing 33 exposes only the row with first coordinate 1 and the column
with third coordinate 3. The row contains no fixed X mark; the column
contains exactly t. Removing 91 similarly exposes an empty fixed-X row
and a column containing exactly s. Both diagonals remain blocked.
Every line outside P intersects P at most once. Thus **every O4-live line
contains at most one X mark** in each of the eight roots.

After any X5, a live line therefore has at most two X marks. If X5 is not d,
O5=d completes D and enters the proved 460-root family immediately. There
are 928 such fifth-move histories, yielding all 460 distinct source roots.

Only X5=d needs a new continuation.

## The exceptional move reduces to two small families

The identity, antipodal map `p↦124-p`, common rank swap `(0,3,2,1,4)`, and
their composition reduce the eight interceptions to two representatives:

```
X5 = {1,3,4,33,120}       or {1,4,33,120,123}
O4 = {0,62,91,124}.
```

Play **O5=31**. O now threatens 93 on `{0,31,62,93,124}`. Any X6 other than 93
allows an actual O6 win at 93. X cannot win first: the preceding live-line
bound was at most two.

If X6=93, play **O6=63**. The two resulting fixed positions are

```
X6 = {1,3,4,33,93,120}    or {1,4,33,93,120,123}
O6 = {0,31,62,63,91,124}.
```

Each has exactly 113 legal X7 choices. Every choice receives a permanent
defense after O7=20 or O7=100. The two complete allocation families contain
18 and 24 rows, respectively.

### Why preplaying 63 matters

The fixed X marks occupy three cells of the face diagonal
`{3,33,63,93,123}`. Cell 63 is the center of its coordinate plane. Taking it
on O6 prevents X from taking that center before the final allocation.

Discovery first found defenses with O6=20 and O7=63. Their occupied sets
allow those two O moves to be exchanged whenever X7 avoids both cells.
Exchanging the first two coordinates fixes the entire X6 base and all six
O6 marks, while interchanging 20 and 100. It supplies the alternate side
reply, including X7=20. The final certificate records only actual O7
allocations after O6=63; its validity does not depend on the discovery-time
reply order or on an unproved virtual-game claim.

For d=91, the same verified maps give O5=93, force X6=31, and preplay O6=61.
The final side replies are the corresponding images of 20 and 100. All
reported O wins use the actual occupied sets.

## Fresh verification

From the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/global_quiet_double_four.py
```

The default gate replays the 460-root composition gate, then:

1. Checks both new schemas and all 113 coverage entries in each family.
2. Reconstructs all 226 actual seventh-round positions, verifies each reply
   is free, solves its local games by exact Maker-first minimax, and builds
   a fresh transverse matching. Every stored allocation must be used.
3. Checks the live-line bound at each of the eight earlier roots and
   exercises all 936 legal fifth-move branches.
4. Replays all 912 actual counter wins at O6 and all 904 transported O7
   handoffs, plus 16 later defensive replies.

Permanent components are checked again at their actual cells. Their
supports are free and pairwise disjoint, each local target game admits a
defense, and every surviving global line contains a protected target.
Assertions must be enabled. The standalone verifier has a 512 MiB
address-space limit.

The independent 246,905-position universal theorem remains an explicit
dependency of the 460-root source. This command does not repeat its full
proof and reports `complete_universal_source_replayed: false`.

## Actual move interface

Add `ordinary-5x5x5/strategy_extensions` to the Python import path:

```python
from global_quiet_double_four import initial, advance

state = initial({1,3,4,120}, missing=33)
state = advance(state, 33)    # X5 intercepts; O5=31.
state = advance(state, 93)    # X6 blocks; O6=63.
state = advance(state, 20)    # X7 intercepts a side move; O7=100.
```

Each state records the actual O reply and occupied sets. The same
`advance(state, x_cell)` call continues after the permanent handoff. A real
O line returns `OWIN`, and a full board without an X win returns `DRAW`.

## Remaining opening choice

The usual endpoint branch of the existing opening reduction has
`O4={0,33,62,91}` and would complete D with O5=124. Its interception X5=124
is one of the corner-missing cases excluded above. The new theorem closes
the inner-missing prefixes completely; it does not remove that distinct
opening obligation.
