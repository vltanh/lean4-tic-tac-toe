# Opening values of $3×3$ tic-tac-toe

In misère tic-tac-toe, the center is the only drawing opening. With perfect play a corner or an edge midpoint loses for the first player. Under ordinary rules every opening draws. [Manuscript (PDF)](docs/paper/main.pdf) · [LaTeX source](docs/paper/main.tex)

## Rules and proof

The players use distinct marks. Play stops when the mover completes a row, column or diagonal of their own marks. This wins in ordinary play and loses in misère play. If the board fills without a line, the game is a draw.

Lean uses row-major cell indices and bit masks for the two players' marks. The recurrence evaluates whether the mover can force a win and whether the mover can force at least a draw. A safe move passes play and switches the objective to be denied to the opponent. The proof starts from a full board and reuses the values at shorter horizons until it obtains the value after each first move. [Rules and line geometry](Planar/Rules.lean) · [Opening values](Planar.lean)

| Declaration | Statement |
| --- | --- |
| `Plane.line_geometry` | The bit masks test exactly the rows, columns and diagonals. |
| `Plane.move_geometry` | The move list contains each square's bit mask once. |
| `Plane.ordinary_can_draw` and `Plane.ordinary_cannot_win` | Ordinary play draws after every opening. |
| `Plane.misere_can_draw` and `Plane.misere_cannot_win` | The center draws and every other opening loses in misère play. |

[Challenge](../../../../Palomar/Planar/Challenge.lean) · [Solution](../../../../Palomar/Planar/Solution.lean) · [Comparator](../../../../Palomar/Planar/comparator.json) · [Metadata](../../../../Palomar/Planar/formalization.yaml)

## Four-in-a-row on the square

On a square of side four, completing four of your own marks loses. The minimax value below is from the perspective of the mover, with $-1$ for a loss, $0$ for a draw, and $1$ for a win. A move completing a line loses immediately, and a safely filled board is a draw.

```python
from functools import cache

rows = [15 << (4 * r) for r in range(4)]
columns = [0x1111 << c for c in range(4)]
lines = rows + columns + [0x8421, 0x1248]
full = (1 << 16) - 1
loses = [any((m & line) == line for line in lines) for m in range(full + 1)]


@cache
def value(mover, opponent):
    free = full ^ (mover | opponent)
    if not free:
        return 0
    best = -1
    while free:
        cell = free & -free
        free ^= cell
        marks = mover | cell
        if not loses[marks]:
            best = max(best, -value(opponent, marks))
            if best == 1:
                break
    return best


assert value(0, 0) == 0
print("4 × 4 misère draws.")
```

## Related work

Gardner discusses the center-and-reflection strategy for avoiding a loss in misère play. Golomb and Hales place the ordinary planar draw in the classification of hypercube games. [Gardner](https://doi.org/10.1038/scientificamerican0871-102) · [Golomb and Hales](https://library.slmath.org/books/Book42/files/golomb.pdf)
