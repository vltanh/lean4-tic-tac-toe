# The first possible five-slice defense is at round six

Fix one coordinate, say $z$. Assign each $z$-slice a set of empty cells on which O, moving second in that local game, can prevent X from taking the entire assigned portion of any live horizontal line. Each slice may use an arbitrary adaptive defense. For every other live line, reserve two empty cells in that line as a response pair. The five local boards and every reserved pair must be disjoint, and all their cells must be empty at the handoff. A round comprises one X move and one O move. The first possible handoff of this form on the 5-cube is **round six**.

This is a restriction on how the board is split. An unrestricted strategy could already be winning at an earlier node. There is also a live round-five position in the ordinary game from which O can force either an immediate win or a handoff on round six. X may play anywhere.

## Lower bound

There are 49 lines transverse to the five slices, comprising 25 verticals, 20 diagonals in vertical coordinate planes, and four body diagonals. The center lies in nine of them. Other cells lie on at most four, and each cell lying on four shares a body diagonal with the center. Thus $t$ defender marks hit at most $4t$ transverse lines without the center, and at most $9+3(t-1)$ with it. These statements also follow by enumerating the 49 lines. In particular at most 21 can be hit after five rounds, leaving at least 28 disjoint pairs requiring 56 empty cells.

The following small-board fact bounds the number of cells required inside the slices. On a 5 by 5 board, consider $r$ specified rows and $r$ specified columns, with an arbitrary subset of cells available. Each target is its intersection with the available set. If Maker moves first, any defense against all $2r$ targets requires at least $3r$ available cells, for $1\le r\le 5$.

The finite proof considers every support with fewer than $3r$ cells. Cells belonging to no target can be omitted. A target with at most one cell already gives Maker a win. Within the active rows, within the inactive rows, within the active columns and within the inactive columns, arbitrary permutations preserve the game. Choose a lexicographically least row-major bit string in this orbit (compare each row with its high column bit first). Its rows are sorted within their two groups. Reading from the high column bit toward the low bit, its columns are lexicographically sorted within their two groups. A reversed adjacent pair could be swapped to reduce the first difference in the bit string. Thus it suffices to try sorted row masks, insisting that still-equal column prefixes remain sorted at their first difference. Every active row needs at least two cells, providing an extra cardinality pruning test.

For every surviving support, Maker has a forced attack. If $e=\{x,y\}$ is a surviving target, Maker tries $x$. Breaker must take $y$ or lose on the next move. Delete all targets containing $y$, remove $x$ from all the others, and repeat. Reversing $x,y$ gives the other possible first move on this target. The finite enumeration finds a win by these moves alone. Recursion through 14 forced replies suffices since the support starts with at most 14 cells. [Kernel checks for the five planar bounds](FiveCube/SliceCapacity.lean)

If a slice contains $s$ O marks, at least $r=\max(5-s,0)$ rows and as many columns remain live in it. Any local defense has to protect these targets. X marks present before the handoff may only shorten its surviving targets. More explicitly, if Maker plays just in one slice, claiming its assigned cells on a target suffices to win the local game used by this particular certificate. Applying the planar bound in every slice, the five local boards require at least $75-3t$ empty cells. For $t\le5$ this gives at least 60, in addition to the 56 cells for transversal pairs at $t=5$. At $t=5$ only 115 cells remain. For $1\le t\le5$ the sharper transversal estimate $9+3(t-1)$ dominates $4t$. Altogether at least $2(49-6-3t)+75-3t=161-9t$ empty cells would be required, exceeding $125-2t$. At $t=0$ the requirements already exceed the board. Permuting coordinates proves the bound for the other two slicing directions.

## Every round-six handoff needs O at the center

Fix the slicing direction. At round six, 113 cells are empty. If a slice has $r$ live rows and $c$ live columns, it needs at least $3\min(r,c)$ cells by the preceding lemma. Each live row needs two cells, and the rows are disjoint. The same holds for columns. This gives the second lower bound $2\max(r,c)$. Two small planar calculations strengthen these bounds.

* Four specified rows and three specified columns need at least ten cells. The check enumerates every support of size at most nine within their union. Maker wins on each by using two-cell targets to force replies. Transposing the board gives the same bound for three rows and four columns.
* A slice without O marks has all twelve horizontal lines live and needs at least sixteen cells. On every support of at most fifteen cells, Maker can win with at most two general moves followed by forced replies. For a general move the checker tries a cell and requires a win for every possible active reply. A reply outside the remaining targets can be treated as a reply within them, giving Breaker an extra blocking mark in the simulated game.

Now assume O has six marks, all away from the center. The five local games still need at least $75-3\cdot6=57$ cells. Of the 49 transverse lines, O must therefore already hit at least 21 to fit the remaining pairs. Order the 124 possible O cells by their transverse incidence. At each prefix, prune only if the current number of hit lines plus the number of unchosen marks times the largest remaining incidence falls short of 21. With the row and column bounds alone, exactly 800 six-mark sets survive the cell budget for this slicing direction. With the two additional planar bounds, zero survive. Permuting coordinates proves the same assertion for all three directions.

Consequently, after X opens at the center the earliest possible five-slice handoff is **exactly round seven**. A legal seven-round witness is given in the center opening note. The lower bound also applies to any later capture of the center by X. [Center witnesses](CENTER-EIGHT.md) · [Exhaustive C++20 checker](slices/center_bound.cpp)

From the case directory, reproduce the two planar checks and the six-mark census with

```sh
c++ -std=c++20 -O3 slices/center_bound.cpp -o /tmp/five-center-bound
/tmp/five-center-bound
```

## A legal six-round position

Number cells by $25x+5y+z$. Alternate between the two rows of moves from left to right.

| Player | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|
| X | 13 | 14 | 30 | 54 | 114 | 120 |
| O | 4 | 33 | 62 | 124 | 91 | 0 |

These disjoint mark sets each contain no full line, so every prefix is legal. The remaining 113 cells are split into 26 transverse pairs and five local boards. Each unblocked horizontal line is assigned the subset of its free cells in its own local board. In each board the second player can prevent Maker from occupying any assigned target.

The Lean file contains those five local strategies. A terminal node supplies disjoint pairs covering all residual targets. Otherwise the node gives a legal reply and an earlier child for every Maker move occurring in a remaining target. The child lists exactly the surviving targets after that move and response. The root target lists are reconstructed independently from the indicated horizontal masks, with every O-blocked line removed. A separate finite check verifies all 109 lines, all cell bounds, disjointness, and the opening marks. [Position, partition and five reply books](FiveCube/SliceSix.lean)

On the full board, O answers a move in its own component. Within a local board, O can keep a record of the suggested replies. If O already owns a suggested cell, any free move suffices and the suggested reply is recorded. If X plays outside all current targets, O may take any free cell without changing the local records. Hence all recorded O marks are real, all real X moves remain legal in the corresponding record, and even the final unpaired move cannot complete a live target.

## An ordinary five-round position covering every next X move

Stop the displayed sequence after round five. O has four points of the body diagonal with IDs 4, 33, 62, 91, and 120. X has at most three points on every line and both players are still in the game. If X plays anywhere except 120, O wins by playing 120. If X plays 120, O answers 0 and the five local strategies above protect every surviving line for the rest of the game. This proves a non-losing O strategy in the ordinary game from the displayed five-round position against every possible continuation. In the Maker–Breaker game the opponent can ignore the threat to O's own line, so this last reduction uses the ordinary rules. The certificate also checks all legal alternatives to X's sixth move.

The pure-pairing lower bound of 10 rounds therefore does not explain the entire gap with the 6-cube. Allowing five coordinated planar strategy books cuts the attainable handoff to round six. The missing step for an empty-board draw is forcing a defensible position against arbitrary early play.
