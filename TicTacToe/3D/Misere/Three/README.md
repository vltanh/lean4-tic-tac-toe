# The winning opening in $3×3×3$ misère tic-tac-toe

The center is the unique winning opening. The first player takes the center and replies to each opposing move at its antipode. A noncentral opening allows a reply that wins for the second player. [Manuscript (PDF)](docs/paper/main.pdf) · [LaTeX source](docs/paper/main.tex)

## Rules and opening values

Players alternate placing their own marks on empty cells. Completing a straight line of three of your own marks loses immediately. The board has $49$ lines, including plane and space diagonals. No full two-coloring avoids a monochromatic line.

The cell number for $(x,y,z)$ is $x+3y+9z$. Coordinate permutations and reversals carry each representative opening and reply to the rest of its orbit.

| Opening | Representative | Winning second-player reply | Value for the first player |
| --- | --- | --- | --- |
| Center | $(1,1,1)$, cell 13 | | Win |
| Corner | $(0,0,0)$, cell 0 | Cell 14 | Loss |
| Edge midpoint | $(1,0,0)$, cell 1 | Cell 3 | Loss |
| Face center | $(1,1,0)$, cell 4 | Cell 14 | Loss |

## Lean statements

| Declaration | Statement |
| --- | --- |
| `CubicMisere.geometry` | The line list agrees with the coordinate midpoint test. |
| `CubicMisere.noDraw` | Every two-coloring of the full cube has a monochromatic line. |
| `CubicMisere.centerWins` | The second player loses when moving after the first player has taken the center. |
| `CubicMisere.uniqueness_of_evaluations` | The center is the only winning opening given the finite search values for the noncentral representatives. |

Lean proves the reduction from the minimax values to uniqueness. The C++ replays check the values in the table. [Challenge](../../../../Palomar/CubicMisere/Challenge.lean) · [Solution](../../../../Palomar/CubicMisere/Solution.lean) · [Reflection and symmetry](CubicMisere.lean) · [Search specification](KernelSearch.lean) · [Comparator](../../../../Palomar/CubicMisere/comparator.json) · [Metadata](../../../../Palomar/CubicMisere/formalization.yaml)

## Reproduce the minimax checks

Run these commands from this directory with a C++20 compiler.

```sh
c++ -O3 -std=c++20 check.cpp -o check
./check
c++ -O3 -std=c++20 independent.cpp -o independent
./independent
```

The first executable also accepts an opening cell `0`, `1`, `4` or `13` to check in isolation. The second builds its line list from displacements and independently checks the full-coloring obstruction and the noncentral replies.

## Related work

Golomb and Hales proved the center-and-reflection strategy for odd hypercubes where a draw is impossible. They asked whether the center is the only winning opening on this cube. [Golomb and Hales, §6](https://library.slmath.org/books/Book42/files/golomb.pdf#page=12)
