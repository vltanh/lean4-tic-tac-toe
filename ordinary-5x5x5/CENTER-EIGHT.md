# Defensive positions after every reply to the center

After X opens at the center, the earliest possible five-slice defense is round seven for 52 first O replies and round eight for the other 72. Both players may choose moves to reach a witness. From the handoff O can prevent X from completing any of the 109 lines against arbitrary play. The universal six-round obstruction for a center opening and the seven-round obstructions below prove sharpness. [Six-round lower bound](SLICES.md#every-round-six-handoff-needs-o-at-the-center)

Number cells by $25x+5y+z$. Positions A and B suffice for eight rounds. A third position reaches a defense after **seven rounds** for the 52 first replies in the (0,0,1), (0,1,1) and (1,1,1) classes. Each row is a set of marks. Within a position, X can play 62 first and O can play any of its listed marks first, because neither set contains a complete line.

| Position | X | O |
|---|---|---|
| Seven rounds | 62, 2, 14, 29, 88, 98, 113 | 0, 4, 38, 41, 72, 81, 112 |
| A | 62, 9, 32, 59, 69, 73, 74, 88 | 13, 20, 31, 33, 54, 67, 87, 100 |
| B | 62, 27, 28, 29, 75, 77, 78, 119 | 24, 31, 41, 52, 79, 93, 100, 120 |

Coordinate permutations, independent reflections, and simultaneous application of the rank permutation $(0\;1)(3\;4)$ in all three coordinates preserve the winning lines. A nonconstant coordinate of a winning line reads either $t$ or $4-t$, and the rank permutation commutes with reversal. These symmetries fix the center. Sort the three absolute coordinate distances from 2, identifying triples under the simultaneous exchange of distances 1 and 2. The five resulting classes contain all 124 replies.

| Distance class | Number of cells | Representative in a position |
|---|---:|---|
| (0,0,1) | 12 | Seven rounds, cell 72 |
| (0,1,1) | 24 | Seven rounds, cell 38 |
| (0,1,2) | 24 | A, cell 13 |
| (1,1,1) | 16 | Seven rounds, cell 0 |
| (1,1,2) | 48 | B, cell 79 |

The seven-round position uses 26 disjoint response pairs and five local books of 217, 11, 105, 513 and 147 entries. Each eight-round position has 25 disjoint response pairs for the transverse lines that O has yet to hit. The five horizontal slices carry separate strategies for their live horizontal lines. Position A uses 26, 253, 102, 47 and 387 response-book entries in slice order. Position B uses 79, 81, 482, 263 and 45. Each book entry either supplies disjoint pairs for all remaining targets or gives an O reply and an earlier entry for every relevant X move. The kernel checks the geometry of all three positions, reconstructs every root target family and checks every entry. Moves outside the active targets are handled by the component argument in [the six-round construction](SLICES.md).

[Seven-round data](FiveCube/CenterSliceDataSeven.lean) · [Seven-round checks](FiveCube/CenterSliceSeven.lean) · [Shared checker](FiveCube/CenterSliceBook.lean) · [Position A data](FiveCube/CenterSliceDataA.lean) · [Position A checks](FiveCube/CenterSliceA.lean) · [Position B data](FiveCube/CenterSliceDataB.lean) · [Position B checks](FiveCube/CenterSliceB.lean)

## When round eight is necessary

Round seven is sharp for the three classes with seven-round witnesses because every six-round handoff requires O to own the center. For the other two classes, (0,1,2) and (1,1,2), round eight is sharp for all 72 replies. Fixing $z$ as the slice coordinate gives two representatives per class. For (0,1,2) take 7 and 11, according as the slice coordinate is central or noncentral. For (1,1,2) take 1 and 5, according as the slice coordinate has the minority or majority distance. Reflections, interchange of the two in-slice coordinates, and simultaneous exchange of distances 1 and 2 give all other cases. [Six-round center bound](SLICES.md)

The checker fixes O's first mark, excludes X's center and enumerates the other six O marks. For each live transverse line it charges two cells. A layer with $r$ live rows and $c$ live columns needs at least $\max(3\min(r,c),2\max(r,c))$ cells by the square capacity bound and by the disjoint parallel lines. The search prunes branches unable to hit 21 transverse lines, since the local boards alone need at least $75-3\cdot7=54$ cells.

For every surviving planar line family the checker tries possible local supports in increasing size, excluding the center already claimed by X. It rejects a support whenever X can force a local win using at most three general moves followed by forced responses to two-cell targets. The first support surviving this test gives a lower bound on the number of cells required by that layer.

| First O mark | Candidates with room under the row and column bounds | Candidates after testing local attacks |
|---|---:|---:|
| 7 | 29,246 | 0 |
| 11 | 26,080 | 0 |
| 1 | 16,668 | 0 |
| 5 | 137,550 | 2 |

The two surviving O sets are $\{5,12,41,52,81,120,124\}$ and $\{5,12,33,72,93,100,104\}$. The map $(x,y,z)\mapsto(\sigma(x),\tau(y),\sigma(z))$, where $\sigma=(1\;3)$ and $\tau=(0\;4)$, takes the first to the second. It is a simultaneous rank permutation and coordinate reflections, fixes 5 and preserves horizontal slices. [Seven-round reply census](slices/reply_bound.cpp)

For the first set the local support lower bounds are 10, 10, 10, 16 and 13. The 26 live transverse lines require 52 cells, bringing the total to all 111 empty cells. Each local support must attain its lower bound. A second checker enumerates supports of those sizes using the same three-move local attack. It keeps 40, 26, 1, 20,271 and 1,626 candidates in slice order. A valid handoff would use a candidate in each slice.

The checker combines the five choices and seeks two distinct empty cells on each transverse line, disjoint across all lines. It tests this by bipartite matching with two copies of every live line. A branch with four unavailable points on a line can be dropped immediately. Before choosing the final slice support, a matching test with that slice empty also identifies points that every possible matching must use. No combination admits all 26 pairs. This excludes the two remaining O sets. [Final packing check](slices/reply_packing.cpp)

Run the checks from this directory.

```sh
c++ -O3 -std=c++20 slices/reply_bound.cpp -o /tmp/fivecube-reply-bound
/tmp/fivecube-reply-bound
c++ -O3 -std=c++20 slices/reply_packing.cpp -o /tmp/fivecube-reply-packing
/tmp/fivecube-reply-packing
```
