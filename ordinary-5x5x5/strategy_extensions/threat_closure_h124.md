# Complete defense after the early four blocked at124

**Theorem.** Immediately after O5, let

```
X5 = {1,120,121,122,123}
O5 = {4,33,62,91,124}.
```

Against every subsequent legal X move, O wins or reaches a permanent
full-board defense by **O8**. The game itself need not end by round8.

This closes one of the 32 exceptional five-X branches of the
[universal opening prefix](../opening_closure_prefix.md). Before O5,
X has the four `{120,121,122,123}` and O must block124. The theorem
supplies every later continuation after that block. It does not close
the other31 exceptional branches or the empty-board game.

The proof uses the two free setup turns supplied by the
[disjoint-star reset](threat_closure_geometry.md), two small universal
families, and two direct component certificates. It imports no large
normal-family archive. The data file contains194 support rows and two
collections of small local games; every finite claim is independently
replayed by the default command:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/threat_closure_h124.py
```

Python3 and a C++20 compiler are required. Assertions must be enabled.
The result is not yet formalized in Lean.

## Why O gets two unrestricted setup replies

After the block at124, every live line contains at most one X mark.
The four marks on the blocked axis meet another line at most once.
Any live line through the remaining X point1 cannot meet those four
marks: the only lines joining1 to that axis already meet O's marks.
The checker verifies the resulting one-mark bound on all109 lines.

Thus X6 can leave at most two marks on a live line, and X7 at most
three. Neither move can create a four, regardless of O's intervening
legal reply. O may use these two turns to arrange its own counter.

## The complete ordinary controller

On X6:

| X6 | O6 | Result |
|---|---:|---|
|0|31|Immediate permanent component defense.|
|Every other legal move|0|Continue with the rule below.|

After O6=0, use the following response to X7:

| X ownership of31 and93 after X7 | O7 | Continuation |
|---|---:|---|
|Both|20|Immediate permanent component defense.|
|31 only|93|Second universal family, after the symmetry below.|
|93 only|31|First universal family.|
|Neither|31|Threaten93 on `{0,31,62,93,124}`.|

All stated replies are legal. If both31 and93 are X, they were exactly
the sixth and seventh X moves, so20 is free. In the last row, X7 has
no live four. Consequently X8 cannot win first. If X8 avoids93, O8=93
wins; otherwise the first universal family provides O8's permanent
defense. No assumption is made about X preferring to block: avoiding
the block is checked as an actual ordinary O win.

There are115 legal sixth moves. One uses the direct O6 certificate.
The other114 have113 possible seventh moves, giving12,882 routed
histories. Their exact partition is:

| Destination after O7 | Ordered X6/X7 histories |
|---|---:|
|Direct component certificate|2|
|First universal family, with93 already X|224|
|Second universal family, with31 already X|224|
|O counter forcing93 or winning|12,432|

Each endpoint-family route has112 distinct seven-X states, each
reached in two orders. The counter routes give exactly all6,216
unordered pairs of112 variable cells, also reached in both orders.
The checker verifies exact domains and multiplicities, not just totals.

## Two universal families with only two variable marks

Put

```
Q  = {0,4,31,33,62,91,124}
F0 = {1,93,120,121,122,123}
F1 = {3,93,120,121,122,123}.
```

For each i=0,1, consider any eight-X set consisting of Fi and two
arbitrary distinct cells outside `Fi union Q`, with O7=Q. There are
`choose(112,2)=6,216` positions in each family. Every one has a legal
defensive O8 reply; there are **no winning-X exclusions and no deferred
response books**.

The first family has72 distinct support rows. The second has122.
Each row specifies O's reply, one of the three coordinate slicing
directions, and five masks reserving local defensive games. For each
covered position, all other live lines receive disjoint pairs of free
cells. The local games and pairs are mutually disjoint, so responding
inside the attacked component prevents every future X line.

These statements also give Maker-Breaker defenses from a seven-X
state with Fi and one arbitrary extra mark, provided it has no live
four: every next X move is then a nonwinning member of the complete
eight-X family. The ordinary controller checks this guard before
making either such handoff.

For the second route, the actual O7 set is

```
Q' = {0,4,33,62,91,93,124},
```

and the fixed X marks are `X5 union {31}`. Let tau swap coordinate
ranks1 and3 simultaneously in all three coordinates. It preserves
every winning line, is an involution, maps Q' to Q, and maps those
six fixed X marks to F1. Thus the second universal family applies.
The constructive adapter transports O's reply and all five support
masks back to the actual board, and independently checks the resulting
certificate. It does not silently change the physical board labels.

## The two direct component defenses

The earlier special replies use these exact positions:

| Handoff | X marks | O marks | Components | Reserved cells |
|---|---|---|---:|---:|
|O6 after X6=0|`{0,1,120,121,122,123}`|`{4,31,33,62,91,124}`|24|110|
|O7 after both endpoints|`{1,31,93,120,121,122,123}`|`{0,4,20,33,62,91,124}`|19|103|

Each component has at most12 cells. Its targets are explicit subsets
of live winning lines. The independent verifier solves each local
Maker-Breaker game exactly, checks that all component supports are free
and mutually disjoint, and checks that every live full-board line
contains at least one protected target. No particular name, graph
classification, discovery program, or saved local outcome is trusted.

Responding in the component containing X's latest relevant move gives
a permanent full-board defense. O moves elsewhere when that component
has no remaining target. Additional O marks can only remove targets.

## What the default verification checks

The embedded coverage strings contain only colexicographic support
indices. The gate expands them into temporary files and invokes the
public independent bulk verifier. It freshly solves every local
planar game and checks every one of the12,432 table positions with
both component Hall inequalities and a fresh crossing matching. All
source masks are supplied in the small data file; the old normal
support archives are not dependencies.

The gate then regenerates all ordinary routing states, checks their
legal replies and no-immediate-X-win guards, proves their exact
bindings to the two complete tables, replays the two direct component
certificates, and exercises every one of the194 support rows through
the actual-coordinate response adapter. Counter wins use an actual
completed O line.

The public interface is `start()` followed by `advance(node, xp)`.
Each call returns an actual O move and either another finite controller
state, an actual O win, or a permanent defensive certificate.
