# The winning opening in $3×3×3$ misère tic-tac-toe

The center is the unique winning opening. After taking the center, the first player can force a win by replying to each opposing move at its antipode. A noncentral opening allows a reply that wins for the second player. [Manuscript (PDF)](docs/paper/main.pdf) · [LaTeX source](docs/paper/main.tex)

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
| `CubicMisere.nonAntipodalReply` | Cell `2` is a winning reply to cell `21` in a position reached by antipodal play. |
| `CubicMisere.uniqueness_of_evaluations` | The center is the only winning opening given the finite search values for the noncentral representatives. |
| `CubeReplay.uniqueWinningOpening` | The center is the only winning opening. |
| `CubeReplay.noncentralOpeningLoses` | A noncentral opening gives the second player a forced win. |

The regular Lean build and Palomar entry include the reduction from the minimax values to uniqueness. The generated `CubeReplay` library supplies the noncentral proofs for a separate kernel build. The C++ replays independently check the values in the table. [Challenge](../../../../Palomar/Cubic/Misere/Challenge.lean) · [Solution](../../../../Palomar/Cubic/Misere/Solution.lean) · [Reflection and symmetry](CubicMisere.lean) · [Search specification](KernelSearch.lean)

## Reproduce the minimax checks

Run these commands from this directory with a C++20 compiler.

```sh
c++ -O3 -std=c++20 check.cpp -o check
./check
c++ -O3 -std=c++20 independent.cpp -o independent
./independent
```

The first executable also accepts an opening cell `0`, `1`, `4` or `13` to check in isolation. The second builds its line list from displacements and independently checks the full-coloring obstruction and the noncentral replies.

## Build the Lean replay

The strategy extractor uses nauty 2.9.3 to label the incidence graph of each residual position. The graph distinguishes the cells and the target families of both players. With nauty built, set `nauty` to the directory containing `nauty.h` and `nauty.a`, then run these commands from this directory.

```sh
scratch_root="$HOME/.local/state/agent-scratch/tic-tac-toe"
mkdir -p "$scratch_root"
scratch=$(mktemp -d "$scratch_root/certificate.XXXXXX")
cc -O3 -I "$nauty" -c canonical_labeling.c -o "$scratch/canonical_labeling.o"
c++ -O3 -std=c++20 certificate_graph.cpp "$scratch/canonical_labeling.o" \
  "$nauty/nauty.a" -o "$scratch/certificate_graph"
"$scratch/certificate_graph" all "$scratch/cube"
python3 generate_certificate.py "$scratch/cube_graph.txt" "$scratch/cube_roots.txt" \
  "$scratch/CubeReplay" --stock-plans
```

From the repository root, build the replay checker and compile the generated proof modules. The generator can record explicit replies within the reserves to speed up kernel checking. The build uses disk scratch space and may take hours. The job limit controls memory use.

```sh
lake build 'TicTacToe.«3D».Misere.Three.PackedNumeral' \
  'TicTacToe.«3D».Misere.Three.DependencyTable' \
  'TicTacToe.«3D».Misere.Three.CoveredReplay'
python3 TicTacToe/3D/Misere/Three/build_certificate.py "$scratch/CubeReplay"
```

The kernel checks the replies and the cell maps between residual positions against their target masks. The generated `Solution.lean` derives the opening theorems from the checked strategies. [Extractor](certificate_graph.cpp) · [Table generator](generate_certificate.py) · [Lean replay checker](GroupedReplay.lean)

Use `--opening 0`, `--opening 1` or `--opening 4` with the generator to build an individual representative's proof. The output contains the positions reachable in that proof and a theorem that the representative opening loses. The full replay combines the representative replies with the symmetry theorem.

The edge opening also loses against the corner reply at cell `0`. To generate its shorter strategy, pass `0` as the final argument to the extractor, for example `"$scratch/certificate_graph" 1 "$scratch/edge" 0`. The symmetry theorem uses the outcome at each representative opening, so the extractor can use either edge reply.

## Related work

Golomb and Hales prove the center-and-reflection strategy for odd hypercubes where a draw is impossible and pose the opening uniqueness question for this cube. Gardner reports opening uniqueness and also claims that all subsequent winning replies are antipodal. The certified reply at cell `2` gives a counterexample to the latter claim. [Golomb and Hales, §6](https://library.slmath.org/books/Book42/files/golomb.pdf#page=12) · [Gardner, p. 99](https://www.neeldhara.com/courses/2024/01-mg/02/bookchapter-02.pdf#page=6)
