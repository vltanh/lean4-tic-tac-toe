# Cycle gadgets for the center opening

These are local Maker--Breaker lemmas, not a strategy for the whole cube.
They provide one compositional rule and rule out a tempting independent
component construction. Run `python3 strategy_extensions/center_gadgets.py`
from `ordinary-5x5x5` for the small checks and geometric incidences.

Write a four-cycle as `v0,v1,v2,v3`. A *gate* is an additional free core
cell on the full winning line associated with a cycle edge. Preventing
Maker from taking an edge and its selected gates suffices to prevent that
full line. Gates belonging to separate components must be disjoint.

## Seven cells and a transferable reply

The four targets

```
{v0,v1}, {v1,v2,a}, {v2,v3,b}, {v3,v0,c}
```

are Breaker-winning. For each fixed pair `S` among the three gates, a
stronger statement holds: Breaker can defend these targets while omitting
the local reply when Maker first acquires both members of `S`. That reply
can be used in another component. The checker verifies this statement by
ordinary minimax on seven labeled cells, explicitly requiring the pass;
it uses no incidence quotient or external strategy book.

Consequently, two disjoint seven-cell gadgets can also protect the target
`S_A ∪ S_B`, where each set is a chosen gate pair of its own gadget. Follow
the two local strategies. When the first of the two gate pairs is completed,
use the transferable reply to take a still-free gate of the other pair.
The latter pair cannot already be all Maker: its earlier completion would
have blocked the first pair. If it already contains Breaker, the extra
target is already blocked. Extra Breaker marks in a component only help.
This proves all four symmetry types of the fourteen-cell composition.

More generally, this implements a Maker--Breaker game on component
indices: completing a designated gate pair is a macro Maker move; the
transferable reply can block another component's gate pair. Any defensive
strategy for this macro game lifts to the disjoint component system.

The designated pair cannot be chosen after seeing both claims. Requiring
a pass whenever Maker acquires *any* two of the three gates is a different,
losing local game. Also, adding any two-gate target directly to a single
gadget is losing: if it contains `a`, take `a`, force the other gate, then
take `v1` and fork at `v0,v2`; use the reflected argument for a pair
containing `c`. All three-gate targets are losing too, as checked separately.

## Why independent seven-cell gadgets do not cover the axes

Every opening claim in the seven-cell gadget requires an immediate local
reply. If Breaker plays elsewhere, Maker has a short local win:

| First claim | Continuation after the omitted reply |
|---|---|
| `v0` or `v1` | Take the other endpoint of the bare target. |
| `v2` | Take `v1`, giving distinct threats at `v0` and `a`. |
| `v3` | Take `v0`, giving distinct threats at `v1` and `c`. |
| `a` | Take `v1`, giving distinct threats at `v0` and `v2`. |
| `c` | Take `v0`, giving distinct threats at `v1` and `v3`. |
| `b` | Take `v2`, force `v3`, then take `v1` and fork at `v0,a`. |

Thus adding a target that selects one cell from each of several untouched,
disjoint seven-cell gadgets makes their union Maker-winning. Maker visits
the target's components in sequence. Breaker must reply inside the current
component, or Maker switches to its local win. Such replies cannot block a
later component's target cell, so the transversal target is completed.

Each of the cube's 24 mixed axes meets five distinct cycle components in
one cell each. Therefore independent seven-cell gadgets cannot absorb an
untouched mixed axis, even if their replies may be chosen adaptively.
This is an obstruction to the tightened gadget certificate, not a forced
win in the original game: the real full line contains the other core cells
that were omitted when choosing one gate.

There is also a central-ray obstruction to the tight `17 × 7 + 4` packing.
A four-gate central target can survive independent seven-cell gadgets only
when its distribution is `2+2`. For `3+1` or `2+1+1`, Maker first takes the
singleton-component gates, each forcing a local reply, and then wins the
remaining three- or two-gate target in its untouched gadget. The `1+1+1+1`
case is the transversal argument. The four-cell path component's sole gate
also requires an immediate local reply, so it behaves like a singleton.
All 13 central rays would therefore require 26 same-ray gate pairs across
the components. Each seven-cell gadget has only three gates and contributes
at most one such pair; there are only 17 gadgets. Thus this independent
packing cannot protect all central rays either.

## An eight-cell gadget protects a central ray

Give all four cycle edges one gate `g0,g1,g2,g3`. The four edge targets and
the extra target `{g0,g1,g2,g3}` are Breaker-winning. Two cases prove this:

| Maker's first move | Breaker's reply | Disjoint pairs for the rest |
|---|---|---|
| `v0` | `g0` | `(v1,g1), (v2,g2), (v3,g3)` |
| `g0` | `v0` | `(v1,g1), (v2,v3), (g2,g3)` |

Cycle rotations cover every other first move. Each surviving target
contains a displayed pair. In the cube this protects a central ray when
the four selected gates are exactly its four noncenter cells.

There are exactly 36 geometric incidences of this form. Each of the four
body diagonals has six eligible cycles, each of the six face diagonals has
two, and none of the three coordinate axes has one. Every cycle is eligible
for two central diagonals. These counts are regenerated from the 109 lines.

## Two extra gates allow an immediate move elsewhere

Give one cycle edge two gates and each of the other three edges one gate:
nine cells in all. After Maker takes any tail vertex, Breaker may omit the
local reply. Delete the double-gated edge to leave a path, root that path
at Maker's vertex, and pair each single gate with the child vertex of its
edge. Pair the two gates of the deleted edge. These four disjoint pairs
protect all four targets.

For comparison, one Breaker tail mark deletes its two incident cycle
edges. The two remaining edges are protected with just one gate: the
targets `{a,b}` and `{b,c,g}` have disjoint pairs `(a,b)` and `(c,g)`.
Hence moving elsewhere trades two additional gate cells at an unanswered
Maker cycle against two fewer gate cells at a newly blocked cycle.

This is a resource identity, not yet a global invariant. A full proof must
assign distinct available core gates on the actual incident lines, avoid
Maker-owned gates, and explain how any reassignment preserves established
local strategies. The 13 central lines and 24 mixed axes also need a joint
defense. None of these obligations is discharged by the local counts.

`center_gateflow.py` checks the first exchange using the actual core-to-line
incidences. With initial O tail at either `(0,0,1)` or `(0,1,2)`, the 52
distinct noncenter core gates can be assigned to the 17 untouched cycles
and the one blocked cycle. If the next X tail is in a different cycle,
every O reply on a mixed axis through that X point in a third cycle allows
the five-gate/one-gate reallocation. The check covers respectively 416 and
448 replies and validates the resulting distinct-gate assignment.

The flow has cycle nodes, line nodes, and free core-cell nodes. An
untouched cycle demands three gates through unit-capacity line nodes; a
blocked cycle demands one; the promoted cycle demands five with capacities
`1,1,1,2`. One unit per core point enforces disjointness. This is a small
allocation check, not a search over game continuations.

Fresh residual certificates could be rebuilt after each real move, so
their pairings need not agree with earlier pairings. What remains unproved
is that suitable O moves preserve such certificates indefinitely while
also protecting the central lines and mixed axes. The verified first
exchange is not that closure theorem.

## A corner supplies one unrestricted local reply

There is a stronger reserve after `X=(2,2,2), O=(0,0,0)`. The O corner
blocks six attached noncentral lines, one in each of six cycles. These
cycles become three-edge paths; each path can use all four of its tail
vertices in a pairing certificate and needs only two core gates. The other
12 cycles need three gates each. The total minimum is therefore
`6 × 2 + 12 × 3 = 48`, leaving three of the 51 free noncenter core cells.

`center_corner_gateflow.py` constructs and checks a fresh certificate for
**every one of the 123 possible next X claims, with no O reply at all**.
It does so at the local minimum gate quota:

| Next X claim | Cases | Gates required | Spare core cells |
|---|---:|---:|---:|
| Core point | 51 | 48 | 2 |
| Tail in one of the six paths | 24 | 49 | 2 |
| Tail in one of the 12 intact cycles | 48 | 50 | 1 |

The certificate uses the seven-cell gadget on each still untouched cycle
and disjoint pairs on every other surviving attached line. Its network
has a two-slot demand for each pairing line, a three-gate demand for each
adaptive cycle, unit capacity per free board cell, and a shared core pool
capped at the displayed quota. The checker validates the actual allocated
cells, their line membership, and disjointness, not just the flow value.

Consequently O can spend that reply on any legal cell needed for a central
ray or mixed axis without losing the certified defense of the 72 attached
lines: an additional Breaker mark only helps a Maker--Breaker defense.
This is a genuine one-reply reserve, not a complete opening controller.

One way to replenish the reserve is to take the opposite corner `(4,4,4)`.
The two opposite corners kill both outer edges in six cycles, leaving two
disjoint inner edges in each; those six components need no core gates.
The baseline gate quota drops to 36. Including the actual intervening X
claim, the checker obtains 12 spare core cells in 48 cases and 13 in 74.
In the remaining case X already took `(4,4,4)`; replying at `(1,1,1)` gives
seven spare core cells. All 123 actual two-round positions are checked.

The reserve cannot simply be treated as unlimited passes. With only the
initial O corner, unanswered tail claims at `(0,1,2)` and `(0,2,1)` promote
two intact cycles. This particular certificate family then needs 52 core
cells but has only 51. This is a failure of the stated gadget/pairing
certificate family, not a Maker win in the original game.

## Absolute ports and articulation gluing

For a local game `H`, call `p` an *absolute port* when `H[+p]` remains
Breaker-winning: Maker already owns `p` and still has the next move.
Kutz's Articulation Lemma states that, if `A` and `B` meet in exactly one
vertex `p`, their union is Maker-winning precisely when `A` is, `B` is,
or both `A[+p]` and `B[+p]` are. Thus two Breaker-winning components can
share `p` if at least one has an absolute port there.
[Martin Kutz, *Weak Positional Games on Hypergraphs of Rank Three*,
Lemma 2 (2005)](https://dmtcs.episciences.org/en/articles/3422/download).
The articulation statement itself imposes no rank restriction.

The checker gives the following exact port calculations:

| Local game | Absolute ports |
|---|---|
| Seven-cell gadget | None |
| Eight-cell gadget, without its central-ray target | All four gates; no tail vertex |
| Eight-cell gadget, including its central-ray target | None |
| Nine-cell `(1,1,1,2)` gadget | All nine vertices |

Absolute ports cannot all be spent independently. In the eight-cell base
gadget, preclaiming any two gates makes the game Maker-winning. In the
nine-cell gadget, two preclaimed gates are safe exactly when at least one
belongs to the double-gated edge: seven of the ten pairs. No three-gate
preclaim is safe. These are at most eight-cell residual games, checked
directly without a quotient.

For the concrete construction in which a hub is joined to disjoint
seven-cell leaves at distinct gate ports, repeated application of the
Articulation Lemma requires the hub to remain Breaker-winning after all
shared gates are preclaimed. Each leaf is itself Breaker-winning but is
Maker-winning after its shared gate is preclaimed. Therefore an eight-cell
hub can accept one such leaf; a nine-cell hub can accept at most two, at
one of the seven safe gate pairs.

These particular tree constructions yield no net gate saving. The first
uses `4 + 3 - 1 = 6` distinct gates for two cycles; the second uses
`5 + 3 + 3 - 2 = 9` for three cycles. Both equal three gates per cycle.
This conclusion concerns the stated hub-and-leaf constructions. It does
not rule out other components, cyclic overlaps, or an ordinary-game
strategy using counterthreats.
