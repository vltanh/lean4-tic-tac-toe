# Uniform counter setup after every quiet main X5

For every quiet main-branch position

```
X5 = {1,120} plus three legal arbitrary cells
O4 = {4,33,62,91},
```

O can create a three-O line with two free endpoints by **O7**, using at
most one exterior forced block. Both virtual endpoint completions can
be kept free of current X fours. The argument covers all **273,787** quiet
main X5 sets, including the 64 body-diagonal transversals, without
enumerating the three arbitrary marks or their move histories.

**This is a geometric setup theorem, not a completed defense.** The
current selector has a four-free virtual completion that loses in the
Maker–Breaker game. The explicit obstruction below is checked by the
same program. A stronger selector and permanent source proofs are still
required before this setup can supply an ordinary nonloss strategy.

## Five disjoint usable forks

Let M={4,33,62,91,120}. Its four O marks lie on one body diagonal.
Take the six mixed vertices of the inner cube with opposite vertices
33=(1,1,3) and 91=(3,3,1):

```
P ∈ {31,41,43,81,83,93}.
```

For each P, the full line through 33 and P and the full line through
91 and P form a fork. Its support is their union with 33 and 91 removed:
seven cells, including P. The six supports are pairwise disjoint.
The 31 fork contains X1=1; the other five avoid both fixed X marks.
Every support avoids the other fixed O marks 4 and 62.

To see disjointness, represent a mixed vertex by the nonempty proper
coordinate subset on which it takes its values from 91 instead of 33.
Rays from the same old O mark meet only at that O mark. A ray from 33
and a ray from 91 can meet away from M only when their varying coordinate
subsets are complementary. This gives precisely their matched pivot P,
not a meeting between different forks. The checker verifies the full
line incidences independently.

Three extra X marks can therefore spoil at most three of the five
usable forks. At least two forks are entirely free of X.

## Also avoid the sole old X triple

There is at most one O4-live line containing three X5 marks. Every live
line contains at most one fixed X mark from B={1,120}; the eight live
B-stars are disjoint outside B. Two live triples would consequently
require at least four extra X marks, whereas X5 has only three.

If this unique triple line is L, choose a fork whose entire support
avoids L as well as X5. Such a fork always exists, with at least two
choices remaining:

| Type of L | Maximum usable supports met by L | Extra X marks outside L |
|---|---:|---:|
| Star through 1 | 1 | 1 |
| Star through 120 | 2 | 1 |
| Nonstar | 3 | 0 |

Thus at most three of the five usable forks are excluded. The only
O4-live nonstar lines meeting three usable supports are

```
{15,41,67,93,119}
{23,43,63,83,103}
{75,81,87,93,99}.
```

These are small fixed incidence checks, not a census of X positions.

## Actual move order and the single possible delay

Play O5 at the selected pivot P. Each arm now contains two O marks,
including P, and its three other cells are free.

If X6 does not create a four, it can obstruct at most one arm. O6 can
put a third O mark on the other arm, leaving two free endpoints. X6
cannot have won: the old X5 was quiet.

If X6 creates a four, it extends the unique old triple L. Block its
missing cell at O6. Both the new X6 mark and this O6 block lie on L,
outside the chosen fork. Every remaining live line now contains at
most two X marks. For a B-star L, this is the earlier one-mark reset
bound plus the one extra off-line X mark. For a nonstar L, a remaining
line meets L at most once and contains at most one B mark.

Therefore X7 cannot create a four, and it can obstruct at most one
arm. O7 creates the counter on the other arm. There is no second
forced-block delay in this setup phase. The checker verifies the reset
bound for all 382 line/hole frames using a one-variable incidence bound.

## Keep both virtual completions free of current fours

The third O mark must be chosen carefully. Call an available arm cell
dangerous if it lies on a current live X triple. Putting a ghost X mark
there would create a virtual four.

No O4-live line meets the two arms in distinct nonpivot cells. Both
arms lie in a diagonal 5×5 plane through M: they are a row and a column,
while both diagonals of that plane are blocked by O at 62. A line
meeting both arms away from their common pivot would have to be one
of those blocked diagonals.

In the direct X6 case, a current triple meeting the fork must be new:
the old triple was avoided. Each such line uses X6 and two old X5 marks.
Distinct new triple lines have disjoint pairs of old X marks, so there
are at most two of them. Each contributes at most one dangerous arm
cell. If X6 itself obstructs one arm, the no-cross-arm incidence rule
leaves the other arm with no dangerous cells.

After the exterior forced block, the same bound holds at X7. Any new
triple uses two old X6 marks, including at least one of the only two
marks outside the blocked four-line. Distinct new triple lines need
distinct such outside marks, so again there are at most two hazards.

Choose an unobstructed arm with at most one dangerous cell. Put O on
that cell if it exists; otherwise choose any of its three free cells.
For the two remaining endpoints u and v, both virtual states

```
(actual X plus u, actual O plus v)
(actual X plus v, actual O plus u)
```

have no current X four. These are seven-X/seven-O states in the direct
case and eight-X/eight-O states after the one exterior block.

## A checked obstruction to treating these as permanent sources

Take the quiet root X5={1,35,60,90,120}. The implemented selector chooses
O5=41. After X6=25 it chooses O6=37, leaving endpoints 29 and 45.
The completion with ghost X45 is

```
X = {1,25,35,45,60,90,120}
O = {4,29,33,37,41,62,91}.
```

It has no current four. Nevertheless, the next Maker move 30 creates
two fours:

```
{0,30,60,90,120}, missing 0
{25,30,35,40,45}, missing 40.
```

One O move cannot block both. Thus this particular virtual completion
has no permanent Maker–Breaker defense. It cannot be used as a source
merely because it is four-free, and an ordinary virtual O win would not
repair that missing Maker–Breaker premise.

A necessary strengthened screen is to reject a completion whenever two
live X triples meet at an empty cell. A move at their intersection
creates the same kind of double four. Choosing O6=45 repairs the stated
example, but completeness of a strengthened selector is a separate
obligation. Even passing that screen would not by itself prove a
permanent defense.

## Checking and interface

Run from the repository root:

```bash
python3 -B ordinary-5x5x5/strategy_extensions/opening_transversal_forks.py
```

The gate checks all board-line incidences, the symbolic triple and reset
bounds, 79 turn-order fixtures, and the losing virtual example. It does
not read an optimization result or a strategy archive.

`start(x5)` returns the actual O5 reply. Successive `advance(state, xp)`
calls return O6 and, if necessary, O7. A `counter_sources_pending` result
contains the two explicit virtual positions. Further play is deliberately
not provided: those positions still need valid permanent source proofs.
