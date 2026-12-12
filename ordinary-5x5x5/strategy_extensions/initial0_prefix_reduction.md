# The initially-owned-zero prefix reduces to one outer source

**The source premise is now supplied by the separately verified
[complete initial0 package](../initial0_prefix/README.md).** The reduction
below retains its explicit source callback and original conditional
interface. References to the missing source describe that interface's
obligation; the complete package discharges it for the stated domain.
The empty-board game remains open.

One precisely specified source would complete all **6,783 quiet main
fifth-move positions** with X owning 0 and 124 still free. The existing
fixed-X24 normal theorem and four completed corner roots supply every
other branch. Nine possible collisions use the existing both-corner
controller; no additional collision or startup book is required.

## Statement and the missing premise

Use cell index `25*x+5*y+z`, and put

```
K = {4,33,62,91}
B = {19,24,120}
C = K ∪ {0,124}.
```

The initial positions have five X marks, contain `{0,1,120}`, avoid
`K ∪ {124}`, and have no K-live four. O has exactly K and is to play O5.
There are `choose(117,2) = 6,786` candidates. Three contain a four on
`{0,30,60,90,120}`; the quiet domain therefore has 6,783 positions.

The one missing source is:

> For every nonwinning X7 containing `{19,24,120,124}`, with
> O6=`{0,4,33,62,91,100}`, supply a complete ordinary nonloss policy,
> reaching an actual O win or a permanent defense by O10.

There are `choose(115,3) = 246,905` raw source positions. Exactly three
already have an X win, obtained by adding one of

```
{48,72,96}, {49,74,99}, {121,122,123}.
```

Thus the premise concerns **246,902 nonwinning positions**. A policy
finishing by O8 would also suffice. A legal first reply, absence of an
immediate double four, or failed optimizer is not a proof of this premise.

Assuming this one source, the adapter proves the entire stated 6,783-root
prefix through O10. Its source callback is explicit, and the default
implementation raises `MissingOuterSource` when it reaches that obligation.

## 1. An unused outer pair gives the normalization

The two alternative outer pairs are `{24,100}` and `{20,104}`. Apart from
the fixed X marks `{0,1,120}`, X has only two marks. If both pairs are hit,
the initial root must be one of the following four:

| Initial X5 | Existing complete policy | O5 |
|---|---|---:|
| `{0,1,20,24,120}` | `initial0_corner_roots` | 60 |
| `{0,1,20,100,120}` | `initial0_corner_roots` | 60 |
| `{0,1,24,104,120}` | `initial0_startup_small` | 124 |
| `{0,1,100,104,120}` | `initial0_corner_roots` | 60 |

These are exactly the four newly completed initial-zero corner roots.
Their published policies cover all later moves through O8.

Otherwise use the first unhit outer pair. For `{24,100}`, apply

```
G(x,y,z) = (x,4-z,4-y).
```

For `{20,104}`, apply

```
J(x,y,z) = (y,4-z,4-x).
```

Both are line-preserving bijections fixing K. They send the initial fixed
X marks to B, the selected free pair to `{0,124}`, and the initially free
cell 124 to 100. The normalized X5 therefore contains B and avoids
`K ∪ {0,100,124}`. Play canonical O5=0. In physical coordinates this is
O5=24 for G and O5=104 for J.

The exact initial partition is 6,552 G roots, 227 J roots, and the four
existing exceptions. The two regular routes share a single normalized
domain of 6,552 X5 sets. No assumption is made about X's ownership of the
inner body-diagonal points 31 and 93.

## 2. One line-incidence argument controls every sixth move

Consider the normalized position after O5=0. Among the surviving lines,
exactly one contains two fixed B marks:

```
L = {24,48,72,96,120}.
```

The other fixed mark is 19. Its two surviving lines are disjoint from L.
Every other live line contains at most one B mark. Also, distinct cube
lines meet in at most one point.

X6 consists of B and three additional marks. If it creates a four on L,
that four uses two additional marks. Every other possible four would
need at least three additional marks, and the relevant lines cannot share
enough of them with L. If the four instead uses a line through one fixed
mark, it uses all three additional marks. Another four again needs more
marks than are available. Thus **there is at most one current four**.

Let its hole be h. After O6=h, **every surviving line contains at most two
X marks**:

- If the old four lies on L, the only X marks outside it are 19 and one
  other mark. A surviving line through 19 is disjoint from L. Any other
  surviving line meets the old four at most once and contains at most one
  of those two outside marks.
- If the old four contains one fixed B mark, the only X marks outside it
  are the other two fixed marks. They either share no surviving line or
  lie on L while the old four lies on a disjoint 19-line. Every remaining
  line again has at most two X marks.

This gives a quiet next turn uniformly. It replaces a census of all
X6/X7 histories: after the block, any one extra X mark leaves at most
three on each actual live line.

The small gate constructs only the possible four carriers and checks
which have a normalized quiet predecessor. There are 372 distinct
reachable six-X fours: two with hole 124 and 370 with another hole.
Their verification is a check of the incidence argument, not a search
for defending source policies.

## 3. Quiet setup and normal-source adoption

If X6 is quiet and 124 remains free, play O6=124. The exact resulting O6
set is C, and X contains B. Every legal X7 is nonwinning because the
six-X board was quiet. The completed
[`initial0_normal`](../initial0_normal/README.md) theorem therefore supplies
the rest of the ordinary policy through O10.

If quiet X6 has taken 124, play O6=100. Cell 100 is still free: it was free
at X5, and X's intervening move was 124. Every X7 is again nonwinning.
This is exactly the stated missing outer source, with no additional
history condition.

If X6 instead created a four with hole 124, O6=124 both blocks the four
and reaches the normal O6 set. The incidence argument above ensures that
the next X7 is nonwinning, so the same complete normal theorem applies.

## 4. Forced blocks commute with the setup moves

Suppose X6 creates a four with hole h different from 124. Play O6=h.
The next actual X7 is quiet by the two-mark bound.

If X still does not own 124, play actual O7=124. Consult the existing
normal source at the virtual board X7/C. Its only exposed four has hole h:
removing the actual block reopens the old four, and every other line has
at most three X marks. `initial0_normal.blocked_start(X7,h,...)` adopts
the exact board after its forced O7=h. The two move orders have identical
occupied sets:

```
actual:  O6=h,   O7=124
virtual: O6=124, O7=h.
```

No extra move is given to O.

If X owns 124 and h=100, the actual O6 board already equals the missing
outer source's O6 board, so use that source directly.

If X owns 124, h differs from 100, and 100 is free, consult the missing
outer source with virtual O6=100. Its reply must be h, and actual O7=100
reaches the same occupied sets:

```
actual:  O6=h,   O7=100
virtual: O6=100, O7=h.
```

The forced-reply assertion is valid for an ordinary source. At its O6
board, every O-live carrier has at most three O marks; the four O marks
on `{4,33,62,91,120}` are blocked by X120. O cannot win immediately at
O7 and must block X's unique four. Thus the premise need not be stronger
than an ordinary nonloss policy.

## 5. All nine collisions use an existing source

The final case has both 100 and 124 already X-owned after the forced
block. Since both were free at X5, they must be the X6 and X7 moves in
some order. The only possible old four carriers are:

| Old carrier | Possible hole h |
|---|---|
| `{24,49,74,99,124}` | 49, 74, 99 |
| `{120,121,122,123,124}` | 121, 122, 123 |
| `{100,105,110,115,120}` | 105, 110, 115 |

For each of these nine cases X7 contains `{19,24,100,120,124}` and the
two other owned points on the listed carrier. Cells 31 and 93 are free.
The completed [`corner_prefix`](../corner_prefix/README.md) early-124
source starts with virtual O6=`K ∪ {0,31}`. It has precisely the same
unique four with hole h, and its actual first response is h.

Play actual O7=31 and adopt that exact source node:

```
actual:  O6=h,  O7=31
virtual: O6=31, O7=h.
```

The complete existing controller handles every subsequent X move. This
uses its proved early-124 domain; it does not assume an additional
source result at the new outer board.

## Interface and verification

From the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/initial0_prefix_reduction.py
```

The gate checks the 109-line geometry, both coordinate bijections, the
unique fixed-pair carrier and disjoint-star argument, all 6,783 initial
routings, the 372 possible sixth fours, and all nine exact existing-source
collisions. It exercises 1,108 actual move-order bindings with callbacks
that are explicitly labeled **unproved fixtures**, and separately checks
four actual handoffs through the existing exceptional source readers.
It does not replay the large published source archives or prove the new
outer source. Its report retains `new_outer_policy_supplied: false`.

With both the case directory and `strategy_extensions` on the import path:

```python
from initial0_prefix_reduction import Family, start, advance

family = Family(outer=proved_outer_policy)  # the still-missing premise
o5, state = start(x5)
reply, state = advance(state, next_x_move, family)
```

`proved_outer_policy.start(x7)` and `.advance(node,xp)` must provide every
later reply at the exact stated occupied sets and player turns, through
O10. The adapter checks legal responses and exact state equality before
adopting them. A permanent handoff requires a valid certificate; arbitrary
callback success is never converted into a defense theorem. Without an
outer object, the adapter explicitly raises `MissingOuterSource` at its
first missing source entry.

These are mathematical and executable reductions with external complete
source premises. They are not a new Lean theorem or an unconditional
solution of the initially-owned-zero prefix.
