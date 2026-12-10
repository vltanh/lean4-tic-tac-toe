# A drawing strategy for $6×6×6$ tic-tac-toe

On the empty six-cube, the second player can prevent the first from completing any full line, even in Maker–Breaker play. The first player can take an arbitrary opening cell and then use the same defense. With perfect play, ordinary tic-tac-toe is a draw. [Manuscript (PDF)](docs/paper/main.pdf) · [LaTeX source](docs/paper/main.tex)

## Board and strategy

A cell $(x,y,z)$ has number $36x+6y+z$. The winning lines are the full axis lines, diagonals in coordinate planes and space diagonals. Coordinate reflections, axis permutation and simultaneous permutation of reversal pairs reduce the first move to $(0,1,2)$, $(0,0,1)$, or $(1,1,1)$.

The opening book assigns a defense after Breaker's second or third reply. At each handoff, every live line is assigned to a component on a disjoint set of free cells. To secure a line, Breaker only needs to defend its intersection with the component. A local policy either reserves a pair or specifies a reply for every relevant Maker move. [Opening book](strategy.json) · [Local reply format](LOCAL-DEFENSES.md)

## Lean statements

| Declaration | Statement |
| --- | --- |
| `SixCube.Board.line_count` | The board has $148$ lines. |
| `SixCube.Board.endpoints_nodup` | Each oriented line has a distinct pair of endpoints. |
| `SixCube.disjoint_defenses` | Local safety strategies on disjoint boards compose. |
| `SixCube.Board.draw_of_book` | A valid opening book yields a nonlosing strategy in either move order. |
| `SixCube.Board.six_cube_draw` | Both players have a nonlosing strategy on the empty six-cube. |

The kernel checks the opening coverage, component handoffs and local replies. Equivalent target families share a defense through checked cell maps. [Certificate proof](Certificate/Strategy.lean) · [Challenge](../../../../Palomar/Cubic/Ordinary/Six/Challenge.lean) · [Solution](../../../../Palomar/Cubic/Ordinary/Six/Solution.lean) · [Comparator](../../../../Palomar/Cubic/Ordinary/Six/comparator.json) · [Metadata](../../../../Palomar/Cubic/Ordinary/Six/formalization.yaml)

## Reproduce the certificate checks

From the repository root, run `lake build 'TicTacToe.«3D».Normal.Six.Certificate.Strategy'` to check the Lean certificate.

Run the external replays from this directory. Python 3.10 or later checks the opening book and explicit local replies with assertions enabled.

```sh
python3 verify_strategy.py --trace local_defenses.json.gz
```

Independent minimax replays reconstruct their local games from the opening book and solve them with C++20.

```sh
c++ -O3 -std=c++20 -fPIC -shared component_reference.cpp -o component_reference.so
python3 verify_strategy.py

c++ -O3 -std=c++20 local_exact.cpp -o local_exact
python3 replay_full.py strategy.json --workers 4
```

To regenerate the Lean certificate, set `nauty_dir` to a configured and built [nauty 2.9.3](https://pallini.di.uniroma1.it/) source directory and `out` to a fresh scratch directory. Run these commands from this directory.

```sh
cc -O3 -fPIC -shared -I"$nauty_dir" family_canon.c -L"$nauty_dir/.libs" \
  -Wl,-rpath,"$nauty_dir/.libs" -lnauty -o "$out/family_canon.so"
python3 canonicalize_local.py "$out/family_canon.so" "$out"
python3 generate_lean_certificate.py "$out/local_canonical.json" \
  --strategy strategy.json --bindings "$out/local_component_bindings.json"
```

## Related work

Patashnik's table records the six-cube problem. Cain, Raymond and Källersjö proved the seven-cube draw and discussed the six-cube in §6.2. For the rule in which any five consecutive marks win on a larger cube, a periodic coloring gives a legal drawing history. [Patashnik](https://doi.org/10.1080/0025570X.1980.11976855) · [Cain, Raymond and Källersjö](https://arxiv.org/html/2509.21494v1#S6.SS2) · [Five in a row](FIVE-IN-A-ROW.md)
