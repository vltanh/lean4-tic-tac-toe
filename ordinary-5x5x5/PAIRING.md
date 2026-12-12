# The earliest possible residual pairing

A residual pairing is a matching of empty cells such that every line still open to X contains a matched pair. From this position O can prevent X from winning. Whenever X uses a matched point whose partner is free, O takes the partner. On other moves O takes any free point.

Count one round as one move by X followed by one by O. The earliest legal position admitting such a pairing occurs after **10 rounds**. If X opens at the center, the earliest is **12 rounds**. Every noncentral opening attains ten rounds on some legal history. Every one of the 124 replies to a center opening admits a twelve-round history. The upper bounds are existential. Neither example supplies an O strategy to reach a pairing against every X play.

| Constraint | Earliest round | Cells occupied by O | Open lines | Matched empty cells |
|---|---:|---:|---:|---:|
| Any opening | 10 | 10 | 52 | 104 |
| X opens at the center | 12 | 12 | 48 | 96 |

## A bound on lines met by a set of cells

There are 75 axial lines, 30 face-parallel diagonals and four space diagonals. Write $h(S)$ for the number of distinct lines meeting $S$. We will prove

$$
h(S)\le 4|S|+17,\qquad
h(S)\le 4|S|+13\quad\text{if the center is outside }S.
$$

Use coordinates $0,1,2,3,4$ on each axis. The center belongs to 13 lines. The 16 points of degree seven form two eight-corner cubes, with coordinate sets $\{0,4\}$ and $\{1,3\}$ respectively. The 12 points of degree five have two coordinates equal to 2. Every remaining point has degree at most four. These counts follow by deciding which nonempty sets of coordinates can vary together as $t$ or $4-t$.

Within one eight-corner cube let $s$ count selected corners and let $b$ count selected pairs of opposite corners. Each corner belongs to six lines other than its space diagonal. Each pair of selected corners belongs to one common line. Exactly $b$ of these pairs meet on a space diagonal. Each non-space-diagonal line meets the eight-corner cube in at most two corners. Thus the number of non-space-diagonal lines hit is

$$
6s-\binom{s}{2}+b = 4s+f,\qquad f=2s-\binom{s}{2}+b .
$$

Since $b\le\lfloor s/2\rfloor$, we have $f\le4$ for $0\le s\le8$. If the center belongs to $S$, first count its 13 lines. Each cube contributes at most $4s+4$ further lines. Each remaining point contributes at most four, since the center already hits the axial line through every point of degree five. This gives $4|S|+(13-4)+4+4$.

## Sharper count without the center

For the selected corners of one cube let $q=s-b$ count their distinct space diagonals. Let $c$ count the coordinate directions for which these corners occupy at most one of the two coordinate levels. When $s=0$ take $c=3$. Write $(f_i,q_i,c_i)$ for the profiles of the two cubes.

Their total contribution above four per selected corner is at most $f_1+f_2+\min(4,q_1+q_2)$. The degree-five points can add at most $\min(3,c_1+c_2)$ more above their allowance of four each. To see this, group those points by the three central coordinate axes. On a given axis their common axial line counts only once. If both cubes occupy both levels in that direction, every degree-five point on the axis already shares a face diagonal with a selected corner at its own level. Its four non-axial lines therefore add at most three. Such a group contributes no excess even if its axial line is new. Each other nonempty group can contribute at most one excess line.

For completeness every cube profile is bounded coordinatewise by one of the five rows below. An opposite pair forces $c=0$. If there is no opposite pair, $c$ constant coordinates allow at most $2^{3-c}$ selected corners. Substitution of $s=0,\ldots,8$ in the formulas for $f$ and $q$ gives the rows. The Lean file also checks the domination directly over the 256 subsets.

| Row | $f$ at most | $q$ at most | $c$ at most |
|---|---:|---:|---:|
| A | 4 | 2 | 0 |
| B | 3 | 3 | 1 |
| C | 3 | 2 | 2 |
| D | 2 | 4 | 1 |
| E | 2 | 1 | 3 |

Evaluating $f_1+f_2+\min(4,q_1+q_2)+\min(3,c_1+c_2)$ on the five rows gives

| | A | B | C | D | E |
|---|---:|---:|---:|---:|---:|
| A |12|12|13|11|12|
| B |12|12|13|11|12|
| C |13|13|13|12|11|
| D |11|11|12|10|11|
| E |12|12|11|11|9|

All other cells contribute at most four lines, proving the second bound.

## Depth and witnesses

After $t$ rounds at most $62-t$ disjoint empty pairs are possible. Two distinct cells determine at most one straight line. A pair can therefore protect at most one line, and every residual pairing requires $109-h(O)\le62-t$, or $h(O)\ge47+t$. Combining the inequalities gives $t\ge10$ in general and $t\ge12$ when X has the center.

The Lean definitions `leaf10` and `leaf12` list the alternating move histories as separate X and O lists and supply the mate of every point. Their IDs are $25x+5y+z$. In each list pair, take its first X entry, then its first O entry, and continue in that order. The two final mark sets are disjoint and neither contains a completed line, so every prefix is legal. The center, ID 62, is X's first move in the second history.

With O fixed, X can choose any 10 of the 11 available unmatched cells in the first certificate. In the second, X can take the center and any 11 of the other 16 unmatched cells. This gives 11 and 4,368 distinct legal X mark sets, respectively. From each such set O can maintain the same pairing.

The 11 unmatched points in the ten-round example include one point in every noncentral opening class. For the center opening, `leaf12AllReplies` supplies a second twelve-round certificate with 49 matched pairs. Its O marks include every possible reply class. The following IDs give the witnesses under the opening symmetries established in [Census.lean](FiveCube/Census.lean). Coordinate permutations, individual axis reflections, and the simultaneous swap of the two noncentral radii carry these examples to all cells in their classes. Reordering the marks permits the specified opening or reply to occur first.

| Class representative | Available X opening in ten-round example | Available first O reply in twelve-round example |
|---|---:|---:|
| (0,0,0) | 124 | 0 |
| (0,0,1) | 94 | 46 |
| (0,0,2) | 68 | 54 |
| (0,1,2) | 69 | 7 |
| (0,2,2) | 63 | 37 |

The file verifies the positions, every line's coverage, the mate involution, and a non-loss theorem for O at every remaining horizon from both positions. The geometric counting argument and its inference to the depth lower bounds are given above.

[Lean proof and both certificates](FiveCube/Pairing.lean)

## Exact depth for every opening and reply

Fix both X's first cell and O's first reply. Among all legal continuations of that ordered pair the earliest pairing depth has the following form. A central coordinate plane is any of $x=2$, $y=2$, or $z=2$.

| First X move | First O move | Earliest round | Ordered-pair symmetry classes |
|---|---|---:|---:|
| Noncentral | Center, or outside all three central coordinate planes | 10 | 73 |
| Noncentral | In a central coordinate plane, away from the center | 11 | 79 |
| Center | Any | 12 | 5 |

For the new lower bound, suppose a ten-round pairing exists. We must have $h(O)\ge57$, which forces equality in $h(O)\le4\cdot10+17$. The center must belong to O. Both eight-corner cubes must have surplus $f=4$. The formula for $f$ shows this requires a selected opposite pair in each cube. Every remaining O cell must contribute four fresh lines after the center and selected corners have been counted.

A noncentral cell in a central coordinate plane violates that requirement. If exactly one coordinate is 2, the other two have either unequal radii, giving degree three, or equal radii, giving degree four with one line already hit by the center. If two coordinates are 2, the cell has degree five and shares its axial line with the center. In the eight-corner cube at the radius of its remaining coordinate, a selected opposite pair has one corner at that coordinate's level. A face diagonal through the cell and this corner has already been hit as well. In every case at most three fresh lines remain. Thus such a first O mark excludes a ten-round pairing.

For attainability the ten-mark set $S$ of `leaf10` supports a slight change of matching that frees **any specified cell outside $S$**. To verify this, view the two matched cells on each open line as distinguishable slots, each assignable to any cell of that line. Start with the eleven unused cells. Whenever a reached cell belongs to an open line, add the two cells currently assigned to that line. Four rounds of this operation reach every cell outside $S$.

Indeed, to free a particular reached slot, follow its predecessors backwards to an initially unused cell. Choose predecessors from strictly earlier rounds. This produces an alternating path with distinct cells and distinct matched slots. Transfer each slot along the path, starting at the initially unused end. Injectivity is preserved and the specified cell becomes free. This proves the assertion using the finite reachability check. Mates for all remaining lines still define a residual pairing.

For an eleven-round template, add one of the cells 2, 7, or 12 to $S$. Each meets an open line. Given any desired first X move outside the enlarged O set, first free its cell as above. Discard the assigned pairs of all lines blocked by the new O mark. Any old pair actually using that O cell belonged to such a line. At most 51 pairs remain, leaving at least $125-11-2\cdot51=12$ available cells for the eleven X marks, including the specified first move. Adding a single O cell must also leave O without a completed line. The finite check verifies this across all 109 lines for each of the three extensions. No X marks among the available cells can complete a line.

For each of the 157 opening/reply representatives, the file below checks a specific line-preserving symmetry. In the ten-round rows it puts X outside $S$ and O inside $S$. In the eleven-round rows it puts O at the added cell and X outside the enlarged set. In the twelve-round rows it uses `leaf12AllReplies` with the center fixed and O inside that certificate. O's first mark can be taken first in the certified O set and all remaining marks can be interleaved in any order. The table classifies possible pairing endgames for the first two moves. Which player can force the full game from those moves remains open.

[Finite reachability and opening checks](FiveCube/PairingCensus.lean)
