# Complete defense after the early four blocked at0

**Theorem.** Immediately after O5, let

```
X5 = {1,30,60,90,120}
O5 = {0,4,33,62,91}.
```

Against every later legal X move, O wins or reaches a permanent
full-board defense by **O8**. This closes the exceptional opening-prefix
branch whose early four `{30,60,90,120}` was blocked at0.
Together with [the124 branch](threat_closure_h124.md), it closes two
of the32 early forced-block roots. The other30 roots and the full
empty-board game are outside these two theorems.

Run the complete independent verification with:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/threat_closure_h0.py
```

This uses Python3, a C++20 compiler, and the public small-game and
matching verifiers in the repository. Assertions must be enabled.
It is not yet a Lean formalization.

## A counter after two safe setup turns

After O5=0, every live line contains at most one X mark, by the
[disjoint-star reset](threat_closure_geometry.md). Hence neither X6
nor X7 can create a four. O's complete controller is:

| Situation | O reply | Continuation |
|---|---:|---|
|X6=124|O6=31|Immediate permanent component defense.|
|Any other X6|O6=124|Continue with the next three rows.|
|After X7, both31 and93 are X|O7=20|Immediate permanent component defense.|
|After X7,31 is X and93 is free|O7=93|Second universal family below.|
|After X7,31 is free|O7=31|First universal family if93 is already X; otherwise threaten93.|

If O7 threatens93, X8 cannot win first because X7 has no live four.
An X8 move elsewhere allows O8=93 to win on `{0,31,62,93,124}`.
When X8 takes93, the first universal family supplies O8's permanent
defense. Each proposed O mark is checked to be free.

## Small universal families

Let

```
Q  = {0,4,31,33,62,91,124}
F0 = {1,30,60,90,93,120}
F1 = {3,30,60,90,93,120}.
```

For each i=0,1, every eight-X set consisting of Fi and two arbitrary
distinct cells outside `Fi union Q`, with O7=Q, has a permanent
defensive O8 reply. Each family contains6,216 positions, with **no
winning-X exclusions and no deferred books**. The first uses85
support rows; the second uses108. All of their original masks are
included in `threat_closure_h0_data.py`, so the large normal-family
archives are not dependencies of this replay.

Each support row gives an O8 move, five disjoint planar local games,
and the remaining free cells used for crossing-line pairs. The gate
solves every local game exactly and reconstructs fresh crossing
matchings for every table position, also checking agreement with
the component Hall inequalities.

For the second route, actual O7 is
`Q'={0,4,33,62,91,93,124}` and X contains `X5 union {31}`.
The coordinate-rank permutation tau exchanging1 and3 simultaneously
maps Q' to Q and that six-X base to F1. It exchanges30 and90,
fixes60 and120, maps1 to3, and maps31 to93. The checker verifies
the whole125-cell permutation, all109 line images, and the actual
support-mask transport for every selected row.

When93 or31 is already X at the seventh turn, the corresponding
seven-X state consists of Fi and one further mark after normalization.
Every later X8 gives a member of the appropriate complete family.
The no-four guard proves that X cannot win before the tabulated reply.

## Two direct exceptions

| Handoff | X | O | Components | Reserved cells |
|---|---|---|---:|---:|
|O6 after X6=124|`{1,30,60,90,120,124}`|`{0,4,31,33,62,91}`|25|110|
|O7 after both endpoints|`{1,30,31,60,90,93,120}`|`{0,4,20,33,62,91,124}`|22|104|

The local targets are explicit cell sets. The independent checker
solves each local Maker-Breaker game exactly, verifies free and
mutually disjoint supports, and checks that every live full-board
line contains a protected target. It does not trust discovery
metadata or precomputed local outcomes.

## Exact coverage and interface

There are115 sixth X choices. One reaches the O6 component defense.
The other114 have113 seventh choices, giving12,882 histories:
two reach the O7 component defense,224 reach each endpoint family,
and12,432 create the counter. Each endpoint family reaches all112
possible extra marks, twice. The counter reaches all6,216 unordered
pairs of its112 variable cells, twice. The default gate verifies
these exact domains, all legal replies, the no-four guards, both
complete tables, and all193 actual-coordinate table adapters.

The public interface is `start()` followed by `advance(node, xp)`.
It returns an actual O move and the next finite state, an actual O
win, or a permanent defensive certificate. The finite controller
ends by O8; the permanent component strategies cover unrestricted
later play.
