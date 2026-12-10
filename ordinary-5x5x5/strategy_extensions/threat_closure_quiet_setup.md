# Reorder setup moves around a forced block

This reduction connects the main quiet opening branch to existing complete
ordinary continuations. Published source tables and twelve extracted literal
guards now also close 13,094 quiet early interceptions and 22 delayed cases.
The separate early nonstar source still closes all sixteen fours. The
[complete predecessor census](quiet_fifth_predecessors.md) additionally
proves that this controller closes **13,461 whole quiet fifth-move roots
through O10**. Its two unresolved interception domains are stated below;
it does not close the whole opening.

Write

```
B  = {1,120}
O4 = {4,33,62,91}
C  = {0,4,33,62,91,124}.
```

Start after any quiet X5 containing B, disjoint from O4, with both 0 and 124
free. There are exactly `choose(117,3)-26 = 260,104` such positions.
The 26 subtracted positions are the literal four roots that avoid both
corners. In particular, this includes the 246,879 quiet positions whose
preferred body diagonal `{0,31,62,93,124}` is unused, and also allows X to
have taken 31 or 93 already.

Play **O5=0**. Because X5 was quiet, X6 cannot win.

## Complete ordinary branches

### Quiet X6 and an available 124

If 124 is free and X6 has no four, play O6=124. The next X7 is nonwinning,
contains B, and is disjoint from C. This is exactly the complete
[normal_six](../normal_six/README.md) domain. Its actual response interface
supplies O7 and all later replies, with a permanent defense or actual O win
by O10. The same route applies when the sole current X four has hole 124:
O6=124 also blocks it.

### A forced O6 block can precede the setup corner

Suppose X6 has a four on L, with hole h different from 124. Play O6=h.
If the next X7 move is not 124, play **O7=124** and invoke normal_six at the
virtual position `(X7,C)`. Its returned O7 move is necessarily h, so its
post-reply state has exactly the actual occupied sets:

```
actual:   O5=0, O6=h,   O7=124
virtual:  O5=0, O6=124, O7=h.
```

There is no additional move when the source state is adopted.

Here are the geometric reasons the reordering is safe. Every O4-live line
contains at most one mark of B. If L meets B, the four on L and the other
B mark form a five-mark core F; X6 has just one further mark. Every other
live line contains at most one mark of F, by the separated B-stars and
linearity. Thus it contains at most two marks of X6. If L avoids B, X6 is
exactly B together with the four marks of L; another live line meets each
of these parts at most once, again giving at most two X marks. Blocking h
therefore leaves the next X7 move unable to make a four or win.

The virtual X7 is also nonwinning: L still has exactly four X marks, and
every other C-live line has at most three. Its only current four has hole h.
An O move from C cannot win immediately: the only line with four C marks
is `{4,33,62,91,120}`, whose missing 120 is already X. Consequently every
ordinary nonlosing response, including normal_six's response, must be h.

The gate also checks directly that two distinct current fours against
O4+{0} require at least **eight** X marks. Thus X6 never presents two
incompatible blocking obligations.

### Twenty complete forced-star controllers accept a preplayed 0

For any of the 20 holes in
[forced_fifth_clean](../forced_fifth_clean/README.md), let F be its exact
five-X four-root. Consider any

```
X6 = F + {q},     O5 = O4 + {0},
q outside F, O5 and {h}.
```

Play O6=h. In the complete source controller, the virtual order is
O5=h, X6=q, O6=0: its priority list starts with 0, and 0 is free there.
The two post-O6 positions are identical. Adopt that source state directly.
This proves **2,280 complete six-X continuations**, 114 per hole, by O10.
No assumption about the next X7 move is needed; its 124 interception is
already part of the complete source theorem.

This argument also covers the 342 early X6=124 star-fours. Their holes are
121,122,123, and their existing complete
[121](../forced_fifth121/README.md) and
[122/123](../forced_fifth_neighbors/README.md) controllers also begin their
setup priority with 0. Each has 114 possible extra marks. Exchanging O5=0
and O6=h reaches the exact source post-O6 state and gives a permanent
defense by O9.

### All sixteen early nonstar fours now have a complete source

If X6=124 instead creates a four on a line avoiding B, the four corner
carriers and four possible holes give exactly sixteen six-X roots.
[The complete early nonstar theorem](threat_closure_early124_nonstar.md)
blocks at O6 and supplies a permanent defense after every legal X7 at O7.
The adapter delegates these roots to that source, checking equality of
the actual occupied sets at each move. Together with the 2,622 retimed
roots above, all 2,638 stated six-X roots have complete continuations.

### Nine quiet early interceptions have an immediate permanent defense

The [two-cover theorem](opening_transversal_roots.md) supplies nine complete
quiet fifth roots. All nine start with the same O5=0. If X6=124, the
adapter uses the theorem's permanent O6 cover directly; its other X6 moves
already follow the normal route above. The roots are derived from the
covers' unused cells and x/y symmetry, without an additional response book.
These nine states reduce the unresolved quiet early-interception count
from 259,746 to 259,737 before the next reuse is applied.

### Published outer and startup sources close 13,094 more early branches

The [outer/startup reuse](opening_outer_reuse.md) applies after actual O5=0.
For quiet X6 containing 124, play O6=24 when X owns 100 and 24 is free;
otherwise play 104 when X owns 20 and 104 is free. The exact G/J coordinate
maps send these boards to the complete outer H7 source. The two regions
contain 12,979 distinct roots, each finishing by O8.

The remaining 115 roots containing `{1,24,104,120,124}` adopt the complete
startup source: play 100 unless X owns 100, then 20. They are disjoint from
both outer regions and the prior nine roots. All 13,094 new entries have
quiet X5 predecessors and legal replies for every subsequent X choice.

The same source also exchanges an actual forced O6=h with a virtual corner
move before delayed X7=124. Its 713-state domain overlaps 694 already-complete
forced-star routes, adding 19 pending states. Twelve literal O7 guards add
three more after their nine-state overlap is removed. The adapter therefore
closes exactly 22 of the formerly pending 762 delayed states, through O8.

## Whole fifth-move predecessors

The early-complete classes have 342 row-four predecessors, sixteen nonstar
predecessors, nine prior literal roots, and 13,094 outer/startup roots.
The [exact predecessor check](quiet_fifth_predecessors.md) regenerates every
quiet X5 predecessor of the 740 pending delayed states: 2,514 histories,
1,933 distinct roots, all already in the pending early-interception set.
Consequently all **13,461** early-complete predecessors are complete whole
fifth-move roots through O10. The existing `start` and `advance` methods
already provide the strategy on this restricted domain.

The [larger source selector](main_prefix_reuse.md) additionally uses whole
published generic-four and second two-round families under exact symmetries.
It proves 34,642 main fifth-move roots and 35,000 fourth-move roots through
O10. A separate virtual-X-predecessor argument supplies 32 of this adapter's
pending delayed states through O9, but the Python dispatcher below has not
been changed to call that source. Its residual count therefore remains 740;
708 is the count after the separate logical adoption is included.

## Exact remaining domains

These are open obligations of this adapter, not failed game positions.

| Pending actual O turn | Exact unresolved domain | Positions |
|---|---|---:|
|O6 after X6=124|Quiet X6 from the stated 260,104 X5 roots, excluding the nine literal-cover and 13,094 outer/startup roots|246,643|
|O7 after O6=h and X7=124|The former 452 corner-star positions, excluding six newly retimed states|446|
|O7 after O6=h and X7=124|The former 310 nonstar positions, excluding sixteen newly closed states|294|

The two delayed rows now comprise **740 distinct X7 positions**. The original
762-state domain is reconstructed before subtracting the exact 22 new cases. No move-order
enumeration is needed. The nonstar count is 62×5, rather than 54×5: the eight
lines meeting 31 or 93 also belong to this earlier domain, even though the
normal_six dispatch places them in its endpoint-owned subfamilies.

For each of the four corner-star holes, the existing corner controller was
also tested for the alternative exchange O6=r followed by virtual O7=0.
Its actual seventh replies are 43/81 or 83/41, so that particular shortcut
does not supply the original 452 states. This is only a limitation of that reply
order.

## Transport for the both-corner subdomain

The independently checked maps

```
g(x,y,z) = (x,4-z,4-y)
k(x,y,z) = (y,4-z,4-x)
```

preserve every winning line and O4. They map O4+{24,100} and O4+{20,104},
respectively, to C. Both map the fixed X set `{0,1,120,124}` to
`{19,24,100,120}`. Thus completing either available other body diagonal's
two corners reaches the precise fixed-base domain of
[corner_normal](../corner_normal/README.md), once the intervening ordinary
safety and corner-interception obligations have been discharged. These
identities do not assert that the earlier setup is already complete.

## Checked interface and proof dependencies

Run from the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/threat_closure_quiet_setup.py
```

The gate regenerates all 109 lines, proves the incidence and forced-reply
bounds, binds all 2,622 retimed source positions and sixteen early nonstar
roots plus nine quiet early interceptions, reconstructs the original 762
delayed states and their exact 22-state subtraction, and checks both
corner-normal transport identities. It also binds all 13,094 new early
entries and exercises every newly closed delayed route. Actual
adapter fixtures exercise the quiet counter, its actual O win, a delayed
corner-star block, a delayed nonstar block, and the late 124 interception in
the complete clean source. All sixteen new adapter routes also exercise
their O7 permanent handoff and a later actual reply. Three embedded literal certificates are freshly
checked; a selected clean-source entry is also checked at its actual state.

The complete normal_six, forced_fifth_clean, forced_fifth121,
forced_fifth_neighbors, early nonstar, nine quiet-root, and outer/startup reuse
theorems are explicit prior dependencies. This small
gate does not rerun their full archives or count them as newly proved data.

`start(x5)` plays O5=0. `advance(node,xp,family)` returns each actual O move
and the next state along a closed route. The delegated source never repeats
an already played O move. A pending unresolved turn raises `OpenBranch`,
whose `.state` records the exact X/O position and whether 124 was intercepted
early or late; no reply or handoff is fabricated. The report explicitly
sets `complete_opening_strategy` and `empty_board_solution_claimed` to false.
The early nonstar delegate marks its O7 state with `permanent_defense=True`;
the nine quiet-root delegate does so already at O6. Both continue to supply
actual component replies through the same interface.
