# Tic-tac-toe on squares and cubes, in Lean 4

[![Lean build](https://github.com/vltanh/lean4-tic-tac-toe/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/vltanh/lean4-tic-tac-toe/actions/workflows/lean_action_ci.yml)

In tic-tac-toe on a square or cube of side $n$, two players take turns marking empty cells. Completing a line of $n$ cells ends the game. The player who makes the line wins under ordinary rules and loses under misère rules.

The game value is the outcome under optimal play from the empty board. An opening classification gives the value after each possible first move. Both questions depend on the side length, the dimension, and the rule for completing a line.

## Definitions

A full line has the form $\{p+td: t=0,\ldots,n-1\}$, where $d$ is a nonzero direction with entries from $\{-1,0,1\}$ and the entire line lies on the board. This includes rows, columns, diagonals of coordinate planes, and space diagonals where applicable. A board filled without a line is a draw.

Lean represents a cell as a tuple of coordinates and a line as a function of its position along the line. A mark set is a predicate on cells.

```lean
abbrev Cell (n d : Nat) := Fin d → Fin n

def HasLine (marks : SixCube.Marks (Cell n d)) : Prop :=
  ∃ l : Line n d, (∃ i, (l i).varies = true) ∧ ∀ t, marks (point l t)
```

In **Maker–Breaker** play, Maker tries to complete a line and Breaker tries to prevent every Maker line. A Breaker defense also gives a nonlosing strategy for ordinary play. The ordinary win predicate gives a move that completes a line or leaves a winning continuation after every legal opponent reply. A misère draw gives both players a strategy to avoid completing a line before their opponent. [Board geometry](TicTacToe/Common/Board.lean) · [Ordinary rules](TicTacToe/Common/Ordinary.lean) · [Draw criterion](TicTacToe/Outcomes.lean#L30) · [Misère rules](TicTacToe/Common/Misere.lean)

## Results

### Squares (2D)

| Rule | Side length | Perfect play | Previously known | Contribution here |
| --- | --- | --- | --- | --- |
| Ordinary | $n\ge 3$ | Draw. | Classical draw at $n=3$ and defenses for larger squares. [Cain et al., §2.5](https://arxiv.org/html/2509.21494v1#S2.SS5) | Lean proves a draw after every opening at $n=3$ and a draw for $n\ge4$. [Three-square openings](TicTacToe/2D/Misere/Three/README.md) · [Square draw theorem](TicTacToe/Outcomes.lean) |
| Misère | $n=3$ | Draw. Only the center draws. | Gardner discusses the center strategy, Cohen analyzes optimal play, and Levine computes the opening values. [Gardner](https://doi.org/10.1038/scientificamerican0871-102) · [Cohen](https://doi.org/10.2307/2688661) · [Levine, §5](https://erich-friedman.github.io/research/levine.pdf#page=32) | Lean verifies the value after every opening. [Planar formalization](TicTacToe/2D/Misere/Three/README.md) |
| Misère | $n\ge 4$ | Draw. | David Friedman reports the draw at $n=4$ in *Optimal mnk-games* (2020). Disjoint pairs covering all lines are known for $n\ge 5$. [Square pairing constructions](https://arxiv.org/html/2509.21494v1#S2.SS5) | Lean proves the draw by a corner opening and reflection at $n=4$ and by pairings for $n\ge 5$. [Square draw theorem](TicTacToe/Outcomes.lean) |

### Cubes (3D)

| Rule | Side length | Perfect play or known guarantee | Previously known | Contribution here |
| --- | --- | --- | --- | --- |
| Ordinary | $n=3$ | First-player win. Only the center wins. | The center wins, and after a noncentral opening the second player wins by taking the center. [Golomb and Hales, §9](https://library.slmath.org/books/Book42/files/golomb.pdf#page=15) | Lean verifies the center opening and the second-player wins after every other opening. [Three-cube strategies](TicTacToe/3D/Normal/Three/Strategy.lean) |
| Ordinary | $n=4$ | First-player win. | Patashnik solved Qubic. [Patashnik](https://doi.org/10.1080/0025570X.1980.11976855) | Lean verifies a corner opening using the Qubic proof certificate. [Qubic formalization](TicTacToe/3D/Normal/Four/README.md) |
| Ordinary | $n=5$ | Open. | [Cain et al., §6.2](https://arxiv.org/html/2509.21494v1#S6.SS2) | |
| Ordinary | $n=6$ | Draw. | Patashnik lists the six-cube as open. Cain et al. discuss a computational approach. [Patashnik, Table 1](https://doi.org/10.1080/0025570X.1980.11976855) · [Cain et al., §6.2](https://arxiv.org/html/2509.21494v1#S6.SS2) | Lean proves the draw from a checked Breaker opening book and local defenses. [Six-cube proof](TicTacToe/3D/Normal/Six/README.md) |
| Ordinary | $n\ge 7$ | Draw. | Cain, Raymond, and Källersjö settle the seven-cube. Static pairs suffice on larger cubes. [Seven-cube proof](https://arxiv.org/html/2509.21494v1#S4) · [Larger pairing constructions](https://arxiv.org/html/2509.21494v1#S2.SS5) | Lean proves the draw using reserve matchings at $n=7$ and pairings for $n\ge8$. [Cube draw theorem](TicTacToe/Outcomes.lean) |
| Misère | $n=3$ | First-player win. Only the center wins. | Gardner reports opening uniqueness. Golomb and Hales prove the center win and ask whether it is the only winning opening. [Gardner, p. 99](https://www.neeldhara.com/courses/2024/01-mg/02/bookchapter-02.pdf#page=6) · [Golomb and Hales, §6](https://library.slmath.org/books/Book42/files/golomb.pdf#page=12) | Lean verifies the center strategy and a non-antipodal winning reply after a center opening. Independent C++ replays establish the noncentral opening values. [Misère cube proof](TicTacToe/3D/Misere/Three/README.md) |
| Misère | $4\le n\le 7$ | For odd $n$, the first player can avoid a loss. For even $n$, the second player can avoid a loss. | Golomb and Hales give the odd-size guarantee and record that full line-free colorings exist. [Theorem 2](https://library.slmath.org/books/Book42/files/golomb.pdf#page=12) · [Table 1](https://library.slmath.org/books/Book42/files/golomb.pdf#page=11) | Lean proves both nonloss guarantees and exhibits line-free colorings that split all antipodal pairs. [Reflection theorems](TicTacToe/Common/Misere.lean) · [Draw colorings](TicTacToe/Common/DrawColoring.lean) |
| Misère | $n\ge 8$ | Draw. | Disjoint pairs covering all lines are known on these cubes. [Cubic pairing constructions](https://arxiv.org/html/2509.21494v1#S2.SS5) | Lean proves the draw by extending line-covering pairings. [Large-board draw theorems](TicTacToe/Common/LargerBoards.lean) |

## Proof outline

![An O blocks a full line on the ordinary six-cube. Three layers show X opening at the center of the misère cube and reflecting an O move. On the misère square, the center is marked D for draw and every other opening L for loss.](docs/figures/boards.svg)

- **Pairings and reflection.** A reserved pair on each line gives a defense. On the ordinary seven-cube, an opening reduces the problem to assigning two free cells to each surviving line. On larger boards, pairings extend from even and odd base boards via slices. Central reflection gives the first player nonloss on odd misère boards and the second player nonloss on even misère boards. [Shared proofs](TicTacToe/Common) · [Manuscript](docs/paper/classical-outcomes/main.pdf)
- **Qubic.** A corner opening gives the first player a strategy whose branches end in sequences of immediate threats. The certificate uses line-preserving symmetries and a shared check when several opponent replies admit the same forcing sequence. [Qubic formalization](TicTacToe/3D/Normal/Four/README.md)
- **Ordinary six-cube.** Symmetries reduce the opening cell. After Breaker’s second or third reply, the opening book assigns each surviving line to a component of free cells. Local defenses on disjoint components compose. For ordinary play, either player can use the defense, with the first player treating their opening mark as an extra defensive mark. [Defense composition](TicTacToe/Common/Positional.lean) · [Manuscript](TicTacToe/3D/Normal/Six/docs/paper/main.pdf)
- **Misère three-cube.** Every full two-coloring has a monochromatic line. X takes the center and replies at the antipode of each O move. A line through the center uses a split antipodal pair. An X line off the center would reflect to an O line already on the board. Since the board cannot fill safely, O loses. Coordinate symmetries transport the computed replies to every noncentral opening. [Reflection proof](TicTacToe/3D/Misere/Three/CubicMisere.lean) · [Search specification](TicTacToe/3D/Misere/Three/KernelSearch.lean) · [Manuscript](TicTacToe/3D/Misere/Three/docs/paper/main.pdf)
- **Three-square.** A finite recurrence asks whether the mover can force a win or can force at least a draw. After a safe move, forcing a win is equivalent to denying the opponent a draw or better. The proof reuses values from positions with fewer empty cells. [Opening theorems](TicTacToe/2D/Misere/Three/Planar.lean) · [Manuscript](TicTacToe/2D/Misere/Three/docs/paper/main.pdf)

## Layout

```text
TicTacToe.lean               Lean library entry point
TicTacToe/
├── Common/                 geometry, game rules, pairing and matching proofs
├── Outcomes.lean            win and draw theorems on squares and cubes
├── 2D/                      ordinary and misère squares
└── 3D/                      ordinary and misère cubes
Palomar/
├── ClassicalOutcomes/       square and cube outcomes and reflection guarantees
├── NormalSix/               ordinary six-cube entry
├── CubicMisere/             misère three-cube entry
└── Planar/                  three-square entry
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
| Square and cube outcomes | [Challenge](Palomar/ClassicalOutcomes/Challenge.lean) · [Solution](Palomar/ClassicalOutcomes/Solution.lean) | [Comparator](Palomar/ClassicalOutcomes/comparator.json) · [Metadata](Palomar/ClassicalOutcomes/formalization.yaml) |
| Ordinary cube | [Challenge](Palomar/NormalSix/Challenge.lean) · [Solution](Palomar/NormalSix/Solution.lean) | [Comparator](Palomar/NormalSix/comparator.json) · [Metadata](Palomar/NormalSix/formalization.yaml) |
| Misère cube | [Challenge](Palomar/CubicMisere/Challenge.lean) · [Solution](Palomar/CubicMisere/Solution.lean) | [Comparator](Palomar/CubicMisere/comparator.json) · [Metadata](Palomar/CubicMisere/formalization.yaml) |
| Square | [Challenge](Palomar/Planar/Challenge.lean) · [Solution](Palomar/Planar/Solution.lean) | [Comparator](Palomar/Planar/comparator.json) · [Metadata](Palomar/Planar/formalization.yaml) |

[Credits](CREDITS.md) · [Apache-2.0 license](LICENSE)
