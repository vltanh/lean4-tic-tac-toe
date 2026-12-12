# One controller closes all six corner-hole early fours

Let `B={1,120}` and `O4={4,33,62,91}`. Among the32 early four-X
positions in the [universal opening prefix](../opening_closure_prefix.md),
six have their forced blocking hole at an outer cube corner:

```
h ∈ {0,20,24,100,104,124}.
```

For each such h, let L be the unique winning line through h and120.
The position immediately after the forced O5=h block is

\[
 X5=\{1,120\}\cup(L\setminus\{h\}),\qquad O5=O4\cup\{h\}.
\]

**Theorem.** From every one of these six positions, against every
later legal X move, O wins or reaches a permanent full-board defense
by **O8**. The same controller handles all six through exact board
symmetries. The other26 early-four roots and the empty-board game
remain outside this theorem.

## Complete independent replay

```sh
python3 -B ordinary-5x5x5/strategy_extensions/threat_closure_corners.py
```

The default gate independently checks all749 support rows, all49,728
positions of eight small tables, all eight direct component defenses,
four exact canonical routings, and all six physical normalizations.
Every table position is checked with a fresh crossing matching and
component Hall inequalities, with agreement required. There are no
already-winning exclusions or deferred books in any of the eight
tables. The large normal-family archives are not replay dependencies:
all selected masks are included in the three small data modules.

Python3, a C++20 compiler, and enabled assertions are required. This
is not yet a Lean formalization.

## The common geometric reason

The [disjoint-star reset](threat_closure_geometry.md) says that the
forced O5 block leaves at most one X mark on every live line. Hence
X6 and X7 cannot create a four; O has two safe setup turns.

The corner h lies on a body diagonal other than the already blocked
diagonal through120. Its body diagonal contains O's center and h,
and no X mark. Indeed, it meets the blocked line L only at h, cell1
is on no body diagonal, and120 is on a different body diagonal.
O can use the two safe turns to occupy two more cells of this body
diagonal and threaten the remaining cell. Only the opponent's early
interceptions need separate treatment.

These observations apply to all six roots before any certificate
lookup. They explain why the six branches share a controller.

## Four canonical positions

The six physical roots normalize to only four occupied-set positions.
Write a for the remaining X anchor, with `a∈{1,19}`:

| Canonical type | X5 | O5 |
|---|---|---|
|Axis|`{a,120,121,122,123}`|`{4,33,62,91,124}`|
|Face diagonal|`{a,30,60,90,120}`|`{0,4,33,62,91}`|

The relevant body diagonal is now `A={0,31,62,93,124}`. In each
canonical position, O already owns its center and one endpoint.
Call the other endpoint c: c=0 for the axis type and c=124 for
the face-diagonal type.

The normalizations are explicit. For cell coordinates `(x,y,z)`, put

\[
 g(x,y,z)=(x,4-z,4-y),\qquad h_*(x,y,z)=(y,4-z,4-x).
\]

| Physical blocking hole | Canonical type | Anchor | Normalization |
|---:|---|---:|---|
|0|Face diagonal|1|Identity|
|124|Axis|1|Identity|
|24|Face diagonal|19|g|
|100|Axis|19|g|
|20|Axis|19|h_*|
|104|Face diagonal|19|h_*|

All three maps preserve O4 and120, and preserve every full winning
line. The checker verifies their125-cell bijections, all109 line
images, each occupied-set equality, and preservation of coordinate
slices. It does not assume that h_* is an involution; actual replies
are transported using its computed inverse.

## One ordinary rule for every canonical root

On X6, if X takes c, O6=31 gives a directly checked permanent
component defense. Otherwise O6=c. Now O's six marks are always

```
O6 = {0,4,33,62,91,124}.
```

Respond to X7 as follows:

| X ownership after X7 | O7 | Continuation |
|---|---:|---|
|Both31 and93|20|Direct permanent component defense.|
|31 only|93|Second universal family.|
|93 only|31|First universal family.|
|Neither31 nor93|31|Threaten93; use the first family if X8 blocks.|

All replies are free. In the last row X8 cannot win first: the reset
bound leaves at most three X marks on every live line after X7.
An X8 move elsewhere lets O8=93 win on A. If X8=93, the first
universal family supplies a permanent defensive O8 reply.

Thus the only non-table exceptions are the single early interception
of c and the position where X uses both setup moves on31 and93.
They require two fixed component certificates per canonical root.
Each certificate is replayed by exact minimax on its small, disjoint
local target sets, together with complete109-line coverage.

## Eight small universal families

Set `Q={0,4,31,33,62,91,124}` and let tau interchange ranks1 and3
simultaneously in all coordinates. For a canonical five-X set X5,
define

\[
 F_0=X5\cup\{93\},\qquad F_1=\tau(X5\cup\{31\}).
\]

For either Fi, every eight-X set formed from Fi and two arbitrary
distinct cells outside `Fi union Q`, with O7=Q, has a permanent
defensive O8 reply. There are `choose(112,2)=6,216` positions per
family. All eight families are completely covered.

| Root type and anchor | F0 support rows | F1 support rows |
|---|---:|---:|
|Axis,1|72|122|
|Face diagonal,1|85|108|
|Axis,19|66|70|
|Face diagonal,19|115|111|
|**Total**|**338**|**411**|

Every support consists of an O reply, a coordinate slicing direction,
and five reserved planar boards. Their local games are solved exactly;
all transverse lines receive disjoint pairs outside those boards.
These permanent defenses cover arbitrary later moves by X.

For a seventh-turn state with93 already X, its canonical marks are
F0 plus one arbitrary extra. Every next X8 therefore belongs to the
first complete family. If31 is already X, actual O7 equals
`Q'={0,4,33,62,91,93,124}`. Tau maps Q' to Q and its six fixed X
marks to F1, so the second family applies. The adapter transports the
reply and all support masks back to the actual board and checks the
resulting certificate.

In each canonical case, one of115 sixth X moves goes directly to
the O6 certificate. The other114 have113 seventh choices, giving
12,882 histories: two direct O7 handoffs,224 handoffs to each
endpoint family, and12,432 counter routes. Each endpoint family
reaches every one of its112 single extra marks twice. The counter
reaches every one of its6,216 unordered extra pairs twice. The gate
checks exact labelled domains and multiplicities.

## Actual-board interface and proof boundary

Use `start(hole)` for one of the six physical blocking holes, then
`advance(state, xp)` for each actual X move. The module keeps the
normalization internal. It returns an actual O move and either the
next controller state, an actual O win, or a permanent certificate
in actual board coordinates.

`CornerCase` is the shared parameterized controller; the anchor and
blocked-line type select data, not a different strategic argument.
The default gate also exercises both component handoffs, the
counter-forced table handoff, and the actual O win through all six
physical adapters. All geometric and finite proof obligations are
checked from the stated occupied sets. No earlier reachability or
empty-board nonloss is assumed.
