# Limits of the core attack

The [center-threat strategy](CORE-THREAT.md) forces a live four by X's ninth
move in Maker–Breaker play. The following result explains why repeatedly
using those threats does not, by itself, extend that strategy to a win.
It also gives a decomposition for studying attacks that mix two cores.
The outcome of the unrestricted game remains open.

## A defense against completed-core attacks

Let C be the 27 cells in `{0,2,4}³`. Its 49 geometric triples extend to 49
full winning lines. The two remaining cells of each line form its **tail**.
These 49 tails partition all 98 cells outside C.

Restrict X to core moves and to moves in a tail whose three core cells
already belong to X. **O can prevent every win under this restriction,**
even in Maker–Breaker play. Claiming a first tail cell usually creates
a four, but this does not defeat the following response strategy.

Use these six disjoint pairs inside C, in full-board numbering `25*x+5*y+z`:

```
(4,14) (12,112) (60,70) (72,124) (102,104) (120,122)
```

Every geometric nine-cell plane of C contains both endpoints of at least
one of these pairs. There are 15 such planes: nine coordinate planes
and six diagonal planes. None of the six pairs uses the center.

O answers a move at a paired core cell by taking its mate, if free.
O answers a tail move by taking its other tail cell, if free. Otherwise
O takes any free cell. The two response systems use disjoint cells.
If a prescribed mate is occupied, it already belongs to O; both endpoints
cannot have been claimed by X under this response strategy.

The 49 lines meeting C cannot be completed because each contains its
tail pair. For each of the other 60 lines, take the union of the five
core triples associated with its five cells. This union is exactly one
of the 15 nine-cell core planes. Completing the outside line under the
stated restriction would therefore require X to own that whole plane.
The six core pairs prevent this. Each core plane arises from four of
the outside lines.

Thus any successful attack based on this core must sometimes claim an
outside cell before completing its associated core triple. This is a
restriction on the attack class, not a defense against arbitrary X play.

## Two interacting cores

The second core is `{1,2,3}³`. The cores share only the center; their
union has 53 cells, leaving 72 cells outside both.

On these 72 cells, consider the global coordinate-value swaps `0↔4`
and `1↔3`. The swaps commute and partition the cells into 18 disjoint
four-cycles. In each cycle, one perfect matching consists of tails
of two noncentral outer-core triples. The other matching consists
of tails of two noncentral inner-core triples.

| Winning lines | Count | Location |
|---|---:|---|
| Central lines | 13 | Entirely in the union of the cores |
| Noncentral outer-core lines | 36 | Three outer-core cells and a cycle edge |
| Noncentral inner-core lines | 36 | Three inner-core cells and a cycle edge |
| Remaining axes | 24 | Entirely in the 72 cells outside both cores |

This identifies a possible fork: if two adjacent cycle edges have their
core triples owned by X and all three tail vertices are free, taking
the shared vertex creates two fours. In ordinary play O must also have
no immediate win. Whether X can force such a position remains unresolved.

## Verification

The standard-library checker independently constructs the 109 lines,
verifies the tail partition, all 60 plane unions, the six disjoint pairs,
and the entire two-core decomposition. From the case directory run:

```sh
python3 -B core_structure/verify.py
```

These finite incidence checks support the response-strategy argument
above. They are outside Lean. [Checker](core_structure/verify.py)
