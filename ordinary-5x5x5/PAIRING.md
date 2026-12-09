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
