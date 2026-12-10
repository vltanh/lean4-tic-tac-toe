# Tic-tac-toe on squares and cubes, in Lean 4

[![Lean build](https://github.com/vltanh/lean4-tic-tac-toe/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/vltanh/lean4-tic-tac-toe/actions/workflows/lean_action_ci.yml)

In tic-tac-toe on a square or cube of side $n$, two players take turns marking empty cells. Completing a line of $n$ cells ends the game. The player who makes the line wins under ordinary rules and loses under misère rules.

The game value is the outcome under optimal play from the empty board. An opening classification gives the value after each possible first move. Both questions depend on the side length, the dimension, and the rule for completing a line.

## Definitions

A full line has the form $\{p+td: t=0,\ldots,n-1\}$, where $d$ is a nonzero direction with entries from $\{-1,0,1\}$ and the entire line lies on the board. This includes rows, columns, diagonals of coordinate planes, and space diagonals where applicable. A board filled without a line is a draw.

In the **Maker–Breaker** game, Maker moves first and tries to complete a line. Breaker tries to prevent every Maker line and has no line-completion objective of their own. In Lean, a mark set is a predicate on cells. On the six-cube, an attacker wins by owning every cell of an enumerated line.

```lean
abbrev Coord := Fin 6
abbrev Cell := Coord × Coord × Coord

def win (m : Marks Cell) : Prop := ∃ l ∈ lines, ∀ t, m (point l t)
```

`SixCube.survives win n m b` says the defender can keep Maker line-free for the next `n` rounds. In cubic misère play, `CubicMisere.Outcome false a b` says the player to move with marks `a` loses against marks `b`. On the square, `Plane.opening misere strict i` asks whether the first player can reach the chosen objective after opening at cell `i`. A strict objective requires a win. Otherwise a draw suffices. [Ordinary cube definitions](TicTacToe/3D/Normal/Six/SixCube/Defs.lean) · [Misère cube definitions](TicTacToe/3D/Misere/Three/CubicMisere.lean) · [Planar rules](TicTacToe/2D/Misere/Three/Planar/Rules.lean)

## Results

### Squares (2D)

| Rule | Side length | Perfect play | Previously known | Contribution here |
| --- | --- | --- | --- | --- |
| Ordinary | $n\ge 3$ | Draw. | Classical draw at $n=3$ and defenses for larger squares. [Cain et al., §2.5](https://arxiv.org/html/2509.21494v1#S2.SS5) | Lean proves a draw after every opening at $n=3$. [Planar formalization](TicTacToe/2D/Misere/Three/README.md) |
| Misère | $n=3$ | Draw. Only the center draws. | Gardner discusses the center strategy. Levine computes that the other openings lose. [Gardner](https://doi.org/10.1038/scientificamerican0871-102) · [Levine, §5](https://erich-friedman.github.io/research/levine.pdf#page=32) | Lean verifies the value after every opening. [Planar formalization](TicTacToe/2D/Misere/Three/README.md) |
| Misère | $n\ge 4$ | Draw. | David Friedman reports the draw at $n=4$ in *Optimal mnk-games* (2020). Disjoint pairs covering all lines are known for $n\ge 5$. [Square pairing constructions](https://arxiv.org/html/2509.21494v1#S2.SS5) | Independent minimax replay at $n=4$. The pairing argument below gives the draw for $n\ge 5$. [Replay for 4 × 4](TicTacToe/2D/Misere/Three/README.md#four-in-a-row-on-the-square) |

### Cubes (3D)

| Rule | Side length | Perfect play or known guarantee | Previously known | Contribution here |
| --- | --- | --- | --- | --- |
| Ordinary | $n=3,4$ | First-player win. | The center wins on the three-cube. Patashnik solved Qubic on the four-cube. [Cain et al., §2.5](https://arxiv.org/html/2509.21494v1#S2.SS5) · [Patashnik](https://doi.org/10.1080/0025570X.1980.11976855) | |
| Ordinary | $n=5$ | Open. | [Cain et al., §6.2](https://arxiv.org/html/2509.21494v1#S6.SS2) | Verified defensive continuations and opening reductions. The empty-board result remains open. [Five-cube research](ordinary-5x5x5/README.md) · [Current frontier](ordinary-5x5x5/CURRENT_FRONTIER.md) |
| Ordinary | $n=6$ | Draw. | Patashnik lists the six-cube as open. Cain et al. discuss a computational approach. [Patashnik, Table 1](https://doi.org/10.1080/0025570X.1980.11976855) · [Cain et al., §6.2](https://arxiv.org/html/2509.21494v1#S6.SS2) | A verified Breaker strategy gives the draw. Lean proves the reduction from a valid book. Python and C++ replay the strategy. [Six-cube proof](TicTacToe/3D/Normal/Six/README.md) |
| Ordinary | $n\ge 7$ | Draw. | Cain, Raymond, and Källersjö settle the seven-cube. Static pairs suffice on larger cubes. [Seven-cube proof](https://arxiv.org/html/2509.21494v1#S4) · [Larger pairing constructions](https://arxiv.org/html/2509.21494v1#S2.SS5) | |
| Misère | $n=3$ | First-player win. Only the center wins. | Golomb and Hales prove the center win and ask whether the opening is unique. [Golomb and Hales, §6](https://library.slmath.org/books/Book42/files/golomb.pdf#page=12) | Lean verifies the center strategy and reduces uniqueness to representative minimax values. Independent C++ replays establish those values. [Misère cube proof](TicTacToe/3D/Misere/Three/README.md) |
| Misère | $4\le n\le 7$ | For odd $n$, the first player can avoid a loss. For even $n$, the second player can avoid a loss. | Golomb and Hales give the odd-size guarantee. [Theorem 2](https://library.slmath.org/books/Book42/files/golomb.pdf#page=12) | The reflection argument below gives the even-size guarantee. |
| Misère | $n\ge 8$ | Draw. | Disjoint pairs covering all lines are known on these cubes. [Cubic pairing constructions](https://arxiv.org/html/2509.21494v1#S2.SS5) | The pairing argument below gives the misère draw. |

For the misère pairing argument, extend the disjoint pairs that cover the lines to a matching of the board with at most one singleton. As the first player, take the singleton if present, or one cell in a fresh pair. In either move order, if the opponent moves in a pair whose cells were both free, take the other cell. If the opponent takes the singleton or closes a pair you opened, open a fresh pair if play continues. Every completed pair is split. A player using this strategy can therefore never own a full line.

For the even misère boards, central reflection pairs every cell with a distinct antipode. The second player can reply at the antipode of each first-player move. Any second-player line would reflect to a line the first player completed on an earlier turn.

## Proof outline

![An O blocks a full line on the ordinary six-cube. Three layers show X opening at the center of the misère cube and reflecting an O move. On the misère square, the center is marked D for draw and every other opening L for loss.](docs/figures/boards.svg)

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
ordinary-5x5x5/             separate Lean project and finite strategy replays for the open five-cube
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

The five-cube research has its own pinned build: `cd ordinary-5x5x5 && lake build`. Its complete source replay commands and proof boundaries are documented in its README.

The case READMEs give the external replays for the ordinary and misère cubes. Build any manuscript with `tectonic main.tex` from its `docs/paper` directory.

## Palomar

Each case has a standalone Challenge and a Solution importing its proof library. The Comparator lists the declarations to check, and the metadata records their scope. The manual [Palomar preflight workflow](.github/workflows/palomar_preflight.yml) takes a case and an authorization relationship.

| Entry | Lean statements | Configuration |
| --- | --- | --- |
| Ordinary cube | [Challenge](Palomar/NormalSix/Challenge.lean) · [Solution](Palomar/NormalSix/Solution.lean) | [Comparator](Palomar/NormalSix/comparator.json) · [Metadata](Palomar/NormalSix/formalization.yaml) |
| Misère cube | [Challenge](Palomar/CubicMisere/Challenge.lean) · [Solution](Palomar/CubicMisere/Solution.lean) | [Comparator](Palomar/CubicMisere/comparator.json) · [Metadata](Palomar/CubicMisere/formalization.yaml) |
| Square | [Challenge](Palomar/Planar/Challenge.lean) · [Solution](Palomar/Planar/Solution.lean) | [Comparator](Palomar/Planar/comparator.json) · [Metadata](Palomar/Planar/formalization.yaml) |

[Credits](CREDITS.md) · [Apache-2.0 license](LICENSE)
