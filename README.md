# Tic-tac-toe on squares and cubes, in Lean 4

[![Lean build](https://github.com/vltanh/lean4-tic-tac-toe/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/vltanh/lean4-tic-tac-toe/actions/workflows/lean_action_ci.yml)

In tic-tac-toe on a square or cube of positive side length $n$, two players take turns marking empty cells. Completing a line of $n$ cells ends the game. The player who makes the line wins under ordinary rules and loses under misère rules.

The game value is the outcome under optimal play from the empty board. An opening classification gives the value after each possible first move. Both questions depend on the side length, the dimension, and the rule for completing a line.

![An O blocks a full line on the ordinary six-cube. Three layers show X opening at the center of the misère cube and reflecting an O move. On the misère square, the center is marked D for draw and every other opening L for loss.](docs/figures/boards.svg)

## Definitions

A full line has the form $\{p+td: t=0,\ldots,n-1\}$, where $d$ is a nonzero direction with entries from $\{-1,0,1\}$ and the entire line lies on the board. This includes rows, columns, diagonals of coordinate planes, and space diagonals where applicable. A board filled without a line is a draw. At $n=1$ the single cell is a full line. At $n=2$ any two distinct cells form a full line.

Lean represents a cell as a tuple of coordinates and a line as a function of its position along the line. A mark set is a predicate on cells.

```lean
abbrev Cell (n d : Nat) := Fin d → Fin n

def HasLine (marks : SixCube.Marks (Cell n d)) : Prop :=
  ∃ l : Line n d, (∃ i, (l i).varies = true) ∧ ∀ t, marks (point l t)
```

In **Maker–Breaker** play, Maker tries to complete a line and Breaker tries to prevent every Maker line. A Breaker defense also gives a nonlosing strategy for ordinary play. The ordinary win predicate gives a move that completes a line or leaves a winning continuation after every legal opponent reply. A misère draw gives both players a strategy to avoid completing a line before their opponent. [Board geometry](TicTacToe/Common/Board.lean) · [Ordinary rules](TicTacToe/Common/Ordinary.lean) · [Draw criterion](TicTacToe/Outcomes.lean) · [Misère rules](TicTacToe/Common/Misere.lean)

## Squares (2D)

### Ordinary

The classical three-square is a draw. Galvin gives a defense on the four-square, and Cain, Raymond, and Källersjö give pairing defenses from side four onward. [Golomb and Hales, §3](https://library.slmath.org/books/Book42/files/golomb.pdf#page=5) · [Galvin](https://academicweb.nd.edu/~dgalvin1/pdf/tictactoe.pdf) · [Cain et al., §§2.5–3](https://arxiv.org/html/2509.21494v1#S2.SS5)

At $n=1$ the first player wins on their first turn. At $n=2$ the first player wins on their second turn. Lean formalizes the draw after every opening for $n\ge3$. [Ordinary square entry](Palomar/Planar/Ordinary/comparator.json)

### Misère

Gardner gives the center strategy on the three-square, Cohen analyzes optimal play, and Levine computes the opening values. David Friedman reports the four-square draw. For larger squares, Cain et al. give the line-covering pairings for ordinary play. [Gardner](https://doi.org/10.1038/scientificamerican0871-102) · [Cohen](https://doi.org/10.2307/2688661) · [Levine, §5](https://erich-friedman.github.io/research/levine.pdf#page=32) · [Friedman](https://dfriedman.org/ramblings/2020/12/31/optimal-mnk.html) · [Cain et al., §2.5](https://arxiv.org/html/2509.21494v1#S2.SS5)

| Side length | Outcome | Proof |
| --- | --- | --- |
| $n=1$ | Second-player win. | The opening mark completes a line. |
| $n=2$ | Second-player win. | The first player completes a line on their second turn. |
| $n=3$ | The center draws. Every other opening loses. | Lean formalizes the full opening classification. [Misère square entry](Palomar/Planar/Misere/comparator.json) |
| $n\ge4$ | Draw from the empty board. | Lean formalizes the four-square draw with a corner strategy and derives the larger draws from known pairings. [Misère square entry](Palomar/Planar/Misere/comparator.json) |

## Cubes (3D)

### Ordinary

Golomb and Hales describe how the first player wins by taking the center at side three and how the second player wins by taking it after any other opening. Patashnik solves Qubic, and Allis et al. independently verify its value. Cain, Raymond, and Källersjö prove the seven-cube draw and leave sides five and six open. Line-covering pairings were known from side eight onward. [Golomb and Hales, §3](https://library.slmath.org/books/Book42/files/golomb.pdf#page=6) · [§9(i)](https://library.slmath.org/books/Book42/files/golomb.pdf#page=15) · [Patashnik](https://ranger.uta.edu/~weems/NOTES6319/PAPERSONE/patashnik.pdf) · [Allis et al.](https://doi.org/10.1016/0004-3702(94)90004-3) · [Cain et al., Corollary 4.2](https://arxiv.org/html/2509.21494v1#S4) · [Open cases in Cain et al.](https://arxiv.org/html/2509.21494v1#S6.SS2) · [Larger pairings](https://arxiv.org/html/2509.21494v1#S2.SS5)

| Side length | Outcome | Proof |
| --- | --- | --- |
| $n=1$ | First-player win. | The opening mark completes a line. |
| $n=2$ | First-player win. | The first player completes a line on their second turn. |
| $n=3$ | The center wins. Every other opening loses. | Lean formalizes the full opening classification. [Ordinary three-cube entry](Palomar/Cubic/Ordinary/Three/comparator.json) |
| $n=4$ | First-player win. | Lean verifies a corner strategy from the Qubic certificate. [Ordinary four-cube entry](Palomar/Cubic/Ordinary/Four/comparator.json) |
| $n=5$ | Open. | |
| $n=6$ | Every opening draws. | **New game outcome.** Lean checks a drawing defense in both move orders. [Ordinary six-cube entry](Palomar/Cubic/Ordinary/Six/comparator.json) · [Manuscript](TicTacToe/3D/Normal/Six/docs/paper/main.pdf) |
| $n\ge7$ | Every opening draws. | Lean formalizes the known draws with reserve matchings at side seven and line-covering pairings at larger sides. [Ordinary cubes of side at least seven](Palomar/Cubic/Ordinary/AtLeastSeven/comparator.json) |

### Misère

Golomb and Hales prove the center win at side three and first-player nonloss on odd boards. They record full line-free colorings from side four. Gardner reports that only the center wins at side three and claims a winning continuation must follow central reflection. Cain et al. record line-covering pairings for ordinary play from side eight onward. [Golomb and Hales, §6](https://library.slmath.org/books/Book42/files/golomb.pdf#page=12) · [Table 1](https://library.slmath.org/books/Book42/files/golomb.pdf#page=11) · [Gardner, p. 99](https://www.neeldhara.com/courses/2024/01-mg/02/bookchapter-02.pdf#page=6) · [Cain et al., §2.5](https://arxiv.org/html/2509.21494v1#S2.SS5)

| Side length | Outcome or guarantee | Proof |
| --- | --- | --- |
| $n=1$ | Second-player win. | The opening mark completes a line. |
| $n=2$ | Second-player win. | The first player completes a line on their second turn. |
| $n=3$ | The center wins for the first player. Every other opening loses according to the C++ replays. | Lean formalizes the center win. Its uniqueness theorem assumes the minimax values checked in C++. [Three-cube results](TicTacToe/3D/Misere/Three/README.md) |
| $4\le n\le7$ | The first player can avoid losing on odd sides, and the second player can avoid losing on even sides. The game values remain unresolved here. | Lean formalizes the odd-side guarantee and extends the reflection argument to the second player on even sides. [Reflection theorems](TicTacToe/Common/Misere.lean) |
| $n\ge8$ | Draw from the empty board. | Lean derives the misère draws from known line-covering pairings. [Misère cube entry](Palomar/Cubic/Misere/comparator.json) |

**New results.** On the three-cube, Lean verifies a winning non-antipodal reply after a center opening, refuting Gardner's continuation claim. Lean proves that every cube of side at least four has a full line-free coloring that puts opposite colors on each antipodal pair. The stronger coloring result gives a cooperative draw that follows central reflection. [Winning reply](TicTacToe/3D/Misere/Three/KernelSearch.lean) · [Antipodal colorings](TicTacToe/Common/DrawColoring.lean)

## Proof outline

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
├── Planar/
│   ├── Ordinary/            ordinary square outcomes
│   └── Misere/              misère square outcomes and three-square openings
└── Cubic/
    ├── Ordinary/
    │   ├── Three/           three-cube opening classification
    │   ├── Four/            Qubic corner win
    │   ├── Six/             six-cube draw
    │   └── AtLeastSeven/    draws for side seven and above
    └── Misere/              openings, reflection guarantees and large-board draws
docs/figures/                board illustrations
scripts/Audit.lean           axiom audit
```

## Verification

The project uses Lean 4.36.0 and its standard library. From the repository root, build the library and Palomar modules, then run the axiom audit.

```sh
lake build
lake build Palomar
lake env lean scripts/Audit.lean
find Palomar -name comparator.json -exec sh -c '
  for config do
    lake env lake comparator --config="$config" || exit 1
  done
' sh {} +
```

The case READMEs give the external replays for the ordinary and misère cubes. Build any manuscript with `tectonic main.tex` from its `docs/paper` directory.

## Palomar

Each case has a standalone Challenge and a Solution importing its proof library. The Comparator lists the declarations to check, and the metadata records their scope. The manual preflight takes a case and an authorization relationship. [Palomar preflight workflow](.github/workflows/palomar_preflight.yml)

| Entry | Lean statements | Configuration |
| --- | --- | --- |
| Squares, ordinary | [Challenge](Palomar/Planar/Ordinary/Challenge.lean) · [Solution](Palomar/Planar/Ordinary/Solution.lean) | [Comparator](Palomar/Planar/Ordinary/comparator.json) · [Metadata](Palomar/Planar/Ordinary/formalization.yaml) |
| Squares, misère | [Challenge](Palomar/Planar/Misere/Challenge.lean) · [Solution](Palomar/Planar/Misere/Solution.lean) | [Comparator](Palomar/Planar/Misere/comparator.json) · [Metadata](Palomar/Planar/Misere/formalization.yaml) |
| Three-cube, ordinary | [Challenge](Palomar/Cubic/Ordinary/Three/Challenge.lean) · [Solution](Palomar/Cubic/Ordinary/Three/Solution.lean) | [Comparator](Palomar/Cubic/Ordinary/Three/comparator.json) · [Metadata](Palomar/Cubic/Ordinary/Three/formalization.yaml) |
| Four-cube, ordinary | [Challenge](Palomar/Cubic/Ordinary/Four/Challenge.lean) · [Solution](Palomar/Cubic/Ordinary/Four/Solution.lean) | [Comparator](Palomar/Cubic/Ordinary/Four/comparator.json) · [Metadata](Palomar/Cubic/Ordinary/Four/formalization.yaml) |
| Six-cube, ordinary | [Challenge](Palomar/Cubic/Ordinary/Six/Challenge.lean) · [Solution](Palomar/Cubic/Ordinary/Six/Solution.lean) | [Comparator](Palomar/Cubic/Ordinary/Six/comparator.json) · [Metadata](Palomar/Cubic/Ordinary/Six/formalization.yaml) |
| Cubes of side at least seven, ordinary | [Challenge](Palomar/Cubic/Ordinary/AtLeastSeven/Challenge.lean) · [Solution](Palomar/Cubic/Ordinary/AtLeastSeven/Solution.lean) | [Comparator](Palomar/Cubic/Ordinary/AtLeastSeven/comparator.json) · [Metadata](Palomar/Cubic/Ordinary/AtLeastSeven/formalization.yaml) |
| Cubes, misère | [Challenge](Palomar/Cubic/Misere/Challenge.lean) · [Solution](Palomar/Cubic/Misere/Solution.lean) | [Comparator](Palomar/Cubic/Misere/comparator.json) · [Metadata](Palomar/Cubic/Misere/formalization.yaml) |

[Credits](CREDITS.md) · [Apache-2.0 license](LICENSE)
