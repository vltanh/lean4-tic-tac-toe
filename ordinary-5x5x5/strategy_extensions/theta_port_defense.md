# Sharing a theta buffer with an exterior target

A small coordinated component improves the O7=72 crossing defense from
47 cells to **46 cells**. One private theta buffer is shared with an exterior
two-cell target. The resulting **18-cell, ten-target game** has an elementary
defense, proved by four literal tables containing **62 response rows**.
Within at most three local X/O rounds, every remaining target has a
permanent disjoint pair.

The proof imports neither a literature outcome theorem nor a crossing
minimax result. `theta_port_defense.py` checks each table entry by legal
moves, exact target transitions, pair disjointness, and containment. It
also constructs actual board embeddings and provides a continuing
ordinary-game policy.

## 1. The shared-buffer component

Start with the theta from
[dynamic_crossing_core.md](dynamic_crossing_core.md), whose three paths have
lengths 3,3,4. Its two hubs each have a target consisting of their three
incident shared cells. Every internal vertex has a triple consisting of
its two path cells and a private buffer.

Choose an internal vertex of a length-three path. If its buffer is `p`,
add one exterior target `{p,w}`, with a new cell `w`. The original theta
has nine targets on 17 cells. The added target needs only one new cell,
giving ten targets on 18 cells. Its shared buffer is internal to a single
coordinated component, so no disjoint-component premise is violated.

With the canonical path labels used in the module, the targets are

```text
{0,3,6}   {2,5,9}
{0,1,10}  {1,2,11}
{3,4,12}  {4,5,13}
{6,7,14}  {7,8,15}  {8,9,16}
{10,17}
```

The last target shares buffer 10 with the first internal vertex of a short
path. Reversing the hubs or interchanging the two short paths gives every
other short-path placement.

## 2. The four-table proof

For most first X moves, one O reply immediately leaves disjoint pairs.
Only two first moves need another table:

| First X | Actual O reply | Remaining work |
| ---: | ---: | --- |
| 0 | 10 | Every next X move has an O reply leaving disjoint pairs |
| 10 | 17 | Every next X move except 0 has an O reply leaving disjoint pairs |

In the second row, X's next move at 0 forces O at 1. The fourth table then
gives an O reply and permanent pairs for every subsequent X move.

The four active supports have 18,15,16,13 cells, respectively, giving
18+15+16+13=62 table rows. These are complete response tables, not sampled
paths. The checker verifies the child target family exactly after each
nonterminal X/O transition and checks every terminal pairing directly.
Induction over the acyclic table dependencies proves the entire future
defense.

An outside move can let O act early. Taking the O reply from any table row
still works: its continuation protects smaller subsets of the original
targets while the hypothetical X cell remains free. The implementation
rechecks this containment and handles subsequent outside moves too.

## 3. Six actual ports and a fresh matching

Use the fixed outer frame

\[
B=\{19,24,120,124\},\qquad
O_7=\{0,4,33,62,72,91,100\},
\]

with slices of constant `x`. The six suitable shared buffers are

```text
21, 23, 61, 63, 101, 103
```

Each joins an exterior carrier to an internal vertex of one of the two
length-three theta paths. Port 64 is on the middle of the length-four path
and is outside this lemma.

For an arbitrary available-cell set, `crossing_plan(free,port)` reserves
the ten theta shared cells and the chosen port. A fresh bipartite matching
then assigns:

- One buffer to each of the other six internal theta vertices.
- One additional cell to the exterior target sharing the port.
- Two cells to each of the other fourteen crossing carriers.

The target family is mapped to the checked 18-cell component, and the
fourteen other pairs occupy 28 cells. Thus the total crossing support is
18+28=46 cells. The constructor freshly checks that these supports are
disjoint, lie in the supplied free set, and protect every crossing carrier.

The old 47-cell constructor required the exterior pair and theta buffer
to use three different cells. Here their two targets coordinate through
one shared cell. This also repairs some failures that occur during the
old forced-edge peeling, before its final Hall test.

## 4. Two complete full-board source positions

The module includes these literal O7=72 allocations. The X7 set is `B`
together with the stated three extra marks, and both use port 21.

| Extra X marks | Five planar masks |
| --- | --- |
| `{48,76,78}` | `13049280,23240247,361341,16282805,6551962` |
| `{26,51,53}` | `12819338,24304661,364405,16266429,15167952` |

Each reserves 64 planar cells and 46 crossing cells, leaving one free cell
outside the supports. The five planar games have at most 14 cells each and
are freshly checked by the existing exact local solver. Both ordinary
static matching and the previous dynamic theta constructor fail for these
same allocations. The new shared-buffer component supplies the missing
complete defense.

```python
from theta_port_defense import from_allocation, advance

row = {
    'reply': 72,
    'certificate': [0, [13049280,23240247,361341,16282805,6551962]],
    'crossing': 'theta-port-v1',
    'port': 21,
}
state = from_allocation({19,24,48,76,78,120,124}, row)
state = advance(state, xp)
```

The actual policy responds within the component X touches. Crossing moves
use only the literal tables and pair replies. Planar moves use the existing
small exact component policy. After each actual round, all unblocked cube
carriers still contain protected targets. Only actual O marks can produce
an ordinary `OWIN` result.

## Verification and scope

```sh
python ordinary-5x5x5/strategy_extensions/theta_port_defense.py
```

The gate checks all 62 table rows; all 372 mapped table replies across the
six actual ports; 24 outside-component moves; all 222 next X moves at the
two full-board fixtures; and six complete actual policy traces. It confirms
the failures of both earlier crossing criteria on those fixtures.

The two stated source positions are complete. The component and matching
construction apply to arbitrary available sets satisfying their checked
premises. They do not by themselves supply all 246,902 positions of the
larger outer source or solve the empty-board game.
