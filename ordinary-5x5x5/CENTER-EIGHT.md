# Defensive positions after every reply to the center

If X opens at the center, then for every legal first O reply there is a legal continuation through round eight after which O can prevent X from completing any of the 109 lines. The intervening X and O choices are existential. After the handoff, the defense covers every X move.

Every round-six handoff requires O to own the center. The seven-round example therefore attains the earliest possible handoff after X takes it. [Center lower bound](SLICES.md#every-round-six-handoff-needs-o-at-the-center)

Number cells by $25x+5y+z$. Positions A and B suffice for eight rounds. A third position reaches a defense after **seven rounds** for the 28 first replies in the (0,0,1) and (1,1,1) classes. Each row is a set of marks. Within a position, X can play 62 first and O can play any of its listed marks first, because neither set contains a complete line.

| Position | X | O |
|---|---|---|
| Seven rounds | 62, 18, 28, 49, 118, 119, 122 | 12, 41, 43, 52, 81, 120, 124 |
| A | 62, 9, 32, 59, 69, 73, 74, 88 | 13, 20, 31, 33, 54, 67, 87, 100 |
| B | 62, 27, 28, 29, 75, 77, 78, 119 | 24, 31, 41, 52, 79, 93, 100, 120 |

Coordinate permutations, independent reflections, and simultaneous application of the rank permutation $(0\;1)(3\;4)$ in all three coordinates preserve the winning lines. A nonconstant coordinate of a winning line reads either $t$ or $4-t$, and the rank permutation commutes with reversal. These symmetries fix the center. Sort the three absolute coordinate distances from 2, identifying triples under the simultaneous exchange of distances 1 and 2. The five resulting classes contain all 124 replies.

| Distance class | Number of cells | Representative in a position |
|---|---:|---|
| (0,0,1) | 12 | A, cell 67 |
| (0,1,1) | 24 | A, cell 54 |
| (0,1,2) | 24 | A, cell 13 |
| (1,1,1) | 16 | A, cell 20 |
| (1,1,2) | 48 | B, cell 79 |

The seven-round position uses 26 disjoint response pairs and five local books of 278, 11, 103, 268 and 220 entries. Each eight-round position has 25 disjoint response pairs for the transverse lines that O has yet to hit. The five horizontal slices carry separate strategies for their live horizontal lines. Position A uses 26, 253, 102, 47 and 387 response-book entries in slice order. Position B uses 79, 81, 482, 263 and 45. Each book entry either supplies disjoint pairs for all remaining targets or gives an O reply and an earlier entry for every relevant X move. The kernel checks the geometry of all three positions, reconstructs every root target family and checks every entry. Moves outside the active targets are handled by the component argument in [the six-round construction](SLICES.md).

[Seven-round data](FiveCube/CenterSliceDataSeven.lean) · [Seven-round checks](FiveCube/CenterSliceSeven.lean) · [Shared checker](FiveCube/CenterSliceBook.lean) · [Position A data](FiveCube/CenterSliceDataA.lean) · [Position A checks](FiveCube/CenterSliceA.lean) · [Position B data](FiveCube/CenterSliceDataB.lean) · [Position B checks](FiveCube/CenterSliceB.lean)
