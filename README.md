# Tic-tac-toe on squares and cubes, in Lean 4

[![Lean build](https://github.com/vltanh/lean4-tic-tac-toe/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/vltanh/lean4-tic-tac-toe/actions/workflows/lean_action_ci.yml)

Completing a line wins in ordinary tic-tac-toe and loses in misère play. The ordinary $6\times6\times6$ game is a draw with perfect play. On the misère $3\times3\times3$ cube, the first player wins by taking the center and reflecting each opposing move. The same opening on the misère square can secure a draw.

![An O blocks a full line on the ordinary six-cube. Three layers show X opening at the center of the misère cube and reflecting an O move. On the misère square, the center is marked D for draw and every other opening L for loss.](docs/figures/boards.svg)

## Definitions

On the square or cube of side $n$, the players alternate placing their own marks in empty cells. A full line has the form $\{p+td: t=0,\ldots,n-1\}$, where $d$ is a nonzero direction with entries from $\{-1,0,1\}$ and the entire line lies on the board. This includes rows, columns, diagonals of coordinate planes, and space diagonals where applicable. A board filled without a line is a draw.

In the **Maker–Breaker** game, Maker moves first and tries to complete a line. Breaker tries to prevent every Maker line and has no line-completion objective of their own. In Lean, a mark set is a predicate on cells. On the six-cube, an attacker wins by owning every cell of an enumerated line.

```lean
abbrev Coord := Fin 6
abbrev Cell := Coord × Coord × Coord

def win (m : Marks Cell) : Prop := ∃ l ∈ lines, ∀ t, m (point l t)
```

`SixCube.survives win n m b` says the defender can keep Maker line-free for the next `n` rounds. In cubic misère play, `CubicMisere.Outcome false a b` says the player to move with marks `a` loses against marks `b`. On the square, `Plane.opening misere strict i` asks whether the first player can reach the chosen objective after opening at cell `i`. A strict objective requires a win. Otherwise a draw suffices. [Ordinary cube definitions](TicTacToe/3D/Normal/Six/SixCube/Defs.lean) · [Misère cube definitions](TicTacToe/3D/Misere/Three/CubicMisere.lean) · [Planar rules](TicTacToe/2D/Misere/Three/Planar/Rules.lean)

## Results

The side length $n$ is also the length of a line required to win or lose.

### Squares (2D)

| Rule | Side length | Perfect play | Source and verification |
| --- | --- | --- | --- |
| Ordinary | $n\ge 3$ | Draw. | [Classical draw and larger-board defenses](https://arxiv.org/html/2509.21494v1#S2.SS5) · [Lean opening classification for 3 × 3](TicTacToe/2D/Misere/Three/README.md) |
| Misère | $n=3$ | Draw. The center is the only drawing opening. | Gardner discusses the center strategy. Lean checks the value after every opening. [Gardner](https://doi.org/10.1038/scientificamerican0871-102) · [Lean opening classification](TicTacToe/2D/Misere/Three/README.md) |
| Misère | $n\ge 4$ | Draw. | Exact minimax at $n=4$ and disjoint line pairs for $n\ge 5$. [Replay for the 4 × 4 board](TicTacToe/2D/Misere/Three/README.md#four-in-a-row-on-the-square) · [Square pairing constructions](https://arxiv.org/html/2509.21494v1#S2.SS5) |

### Cubes (3D)

| Rule | Side length | Perfect play or known guarantee | Source and verification |
| --- | --- | --- | --- |
| Ordinary | $n=3,4$ | First-player win. | The center wins on the three-cube. Patashnik solved Qubic on the four-cube. [Cain et al., §2.5](https://arxiv.org/html/2509.21494v1#S2.SS5) · [Patashnik](https://doi.org/10.1080/0025570X.1980.11976855) |
| Ordinary | $n=5$ | Open. | [Cain et al., §6.2](https://arxiv.org/html/2509.21494v1#S6.SS2) |
| Ordinary | $n=6$ | Draw. | Breaker can prevent a line. Lean proves the defensive guarantees given a valid opening book. Python and C++ replay the book and local strategies. [Six-cube proof](TicTacToe/3D/Normal/Six/README.md) |
| Ordinary | $n\ge 7$ | Draw. | Cain, Raymond, and Källersjö settle the seven-cube. Static pairs suffice on larger cubes. [Seven-cube proof](https://arxiv.org/html/2509.21494v1#S4) · [Larger pairing constructions](https://arxiv.org/html/2509.21494v1#S2.SS5) |
| Misère | $n=3$ | First-player win. The center is the only winning opening. | Golomb and Hales give the center win and ask about uniqueness. Lean proves the center win and reduces uniqueness to the minimax values checked by C++. [Golomb and Hales, §6](https://library.slmath.org/books/Book42/files/golomb.pdf#page=12) · [Misère cube proof](TicTacToe/3D/Misere/Three/README.md) |
| Misère | $4\le n\le 7$ | For odd $n$, the first player can avoid a loss. For even $n$, the second player can avoid a loss. | Central reflection gives the stated guarantees. [Golomb and Hales, Theorem 2](https://library.slmath.org/books/Book42/files/golomb.pdf#page=12) |
| Misère | $n\ge 8$ | Draw. | Disjoint line pairs give either player a nonlosing strategy. [Cubic pairing constructions](https://arxiv.org/html/2509.21494v1#S2.SS5) |

For the misère pairing argument, extend the disjoint pairs that cover the lines to a matching of the board with at most one singleton. As the first player, take the singleton if present, or one cell in a fresh pair. In either move order, if the opponent moves in a pair whose cells were both free, take the other cell. If the opponent takes the singleton or closes a pair you opened, open a fresh pair if play continues. Every completed pair is split. A player using this strategy can therefore never own a full line.

For the even misère boards, central reflection pairs every cell with a distinct antipode. The second player can reply at the antipode of each first-player move. Any second-player line would reflect to a line the first player completed on an earlier turn.

## Proof outline

- **Ordinary cube.** Symmetries reduce the opening cell. After Breaker’s second or third reply, the opening book assigns each surviving line to a component of free cells. Local defenses on disjoint components compose. For ordinary play, either player can use the defense, with the first player treating their opening mark as an extra defensive mark. [Defense composition](TicTacToe/3D/Normal/Six/SixCube/Defense.lean) · [Manuscript](TicTacToe/3D/Normal/Six/docs/paper/main.pdf)
- **Misère cube.** Every full two-coloring has a monochromatic line. X takes the center and replies at the antipode of each O move. A line through the center uses a split antipodal pair. An X line off the center would reflect to an O line already on the board. Since the board cannot fill safely, O loses. Coordinate symmetries transport the computed replies to every noncentral opening. [Reflection proof](TicTacToe/3D/Misere/Three/CubicMisere.lean) · [Search specification](TicTacToe/3D/Misere/Three/KernelSearch.lean) · [Manuscript](TicTacToe/3D/Misere/Three/docs/paper/main.pdf)
- **Square.** A finite recurrence asks whether the mover can force a win or can force at least a draw. After a safe move, forcing a win is equivalent to denying the opponent a draw or better. The proof reuses values from positions with fewer empty cells. [Opening theorems](TicTacToe/2D/Misere/Three/Planar.lean) · [Manuscript](TicTacToe/2D/Misere/Three/docs/paper/main.pdf)

## Layout

```text
TicTacToe.lean               Lean library entry point
TicTacToe/
├── 3D/Normal/Six/           ordinary six-cube proofs, strategy certificate, and manuscript
├── 3D/Misere/Three/         cubic misère proofs, minimax replays, and manuscript
└── 2D/Misere/Three/         planar rules, minimax proofs, and manuscript
Palomar/
├── NormalSix/               ordinary cube entry
├── CubicMisere/             misère cube entry
└── Planar/                  square entry
docs/figures/                board illustrations
scripts/Audit.lean           axiom audit
```

## Verification

The project uses Lean 4.36.0 and its standard library. From the repository root, build the library and Palomar modules, then run the axiom audit.

```sh
lake build
lake build Palomar
lake env lean scripts/Audit.lean
for config in Palomar/*/comparator.json; do
  lake env lake comparator --config="$config" || exit
done
```

The case READMEs give the external replays for the ordinary and misère cubes. Build any manuscript with `tectonic main.tex` from its `docs/paper` directory.

## Palomar

Each case has a standalone Challenge and a Solution importing its proof library. The Comparator lists the declarations to check, and the metadata records their scope. The manual [Palomar preflight workflow](.github/workflows/palomar_preflight.yml) takes a case and an authorization relationship.

| Entry | Lean statements | Configuration |
| --- | --- | --- |
| Ordinary cube | [Challenge](Palomar/NormalSix/Challenge.lean) · [Solution](Palomar/NormalSix/Solution.lean) | [Comparator](Palomar/NormalSix/comparator.json) · [Metadata](Palomar/NormalSix/formalization.yaml) |
| Misère cube | [Challenge](Palomar/CubicMisere/Challenge.lean) · [Solution](Palomar/CubicMisere/Solution.lean) | [Comparator](Palomar/CubicMisere/comparator.json) · [Metadata](Palomar/CubicMisere/formalization.yaml) |
| Square | [Challenge](Palomar/Planar/Challenge.lean) · [Solution](Palomar/Planar/Solution.lean) | [Comparator](Palomar/Planar/comparator.json) · [Metadata](Palomar/Planar/formalization.yaml) |

[Credits](CREDITS.md) · [Apache-2.0 license](LICENSE)
