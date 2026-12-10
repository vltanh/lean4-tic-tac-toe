# A drawing strategy for 6 × 6 × 6 tic-tac-toe

Under ordinary six-in-a-row rules the empty board is a draw with perfect play. Under Maker–Breaker rules, the second player can prevent the first from claiming any complete line. [The proof note](cubic_tic_tac_toe_proof.pdf) supplies the mathematical argument connecting the opening tree, the local games and the ordinary game.

## Reproduce the calculation

Use Python 3.10 or later. From this directory, run this command with assertions enabled. It checks the entire defense with the Python standard library.

```sh
python3 verify_strategy.py --trace local_defenses.json.gz
```

The explicit local policy contains 731,558 nodes. Of these, 672,030 reserve a pair, 59,527 list individual replies, and one certifies an empty target family.

The opening checker reconstructs all local games. The trace checker checks a constructive policy for every one of them. A node either reserves a pair and proves the remaining targets on disjoint cells, or gives a legal Breaker reply and a checked successor for each legal relevant Maker move. The sole terminal node has no surviving targets. The checker drops targets that contain a smaller target, then renumbers the remaining cells. This lets several branches share a previously checked position. Every successor has a smaller index, so a cycle cannot be accepted as a proof.

Two solver-based replays can also be run with a C++20 compiler on Linux. Each solves the local games afresh. For the first replay use

```sh
c++ -O3 -std=c++20 -fPIC -shared component_reference.cpp -o component_reference.so
python3 verify_strategy.py
```

A second replay, with separately written board construction, opening checks, component checks and minimax:

```sh
c++ -O3 -std=c++20 local_exact.cpp -o local_exact
python3 replay_full.py strategy.json --workers 4
```

The first C++ replay prints

```
Strategy SHA-256: 282bc86b379d366218ec819031ada1f83fdc42196531940d18c8790c46250f58
All legal opening branches covered. Leaves by round: {2: 615, 3: 5724}
PASS: 6339 leaves, 7078 component records, 4490 distinct local games, all defended.
```

The second C++ replay ends with

```
PASS 4490 local games, 6339 opening leaves.
```

Both builds were replayed successfully. The programs reject a missing move, an illegal reply, an invalid leaf assignment or a local win for Maker.

## Reading the strategy

Cells have numbers 36x + 6y + z for x, y, z in {0,…,5}. Sort the six cells of each geometric line in increasing order, then sort the 148 resulting tuples lexicographically. A line's zero-based index is its identifier.

In `strategy.json`, `roots` is indexed by Maker's representative first move. Breaker takes `first_defender_move` in these coordinates. In these coordinates the second reply is (5,5,5) if available and (1,1,4) otherwise. From this position each object key is a legal next move by Maker. The corresponding value contains Breaker's reply followed by either another object or a list of component identifiers. A list ends the opening phase. Each entry in `components` specifies its assigned line identifiers and its available cells. Its local targets are obtained by intersecting each listed line with the listed cells.

| Representative | Cells in orbit | Leaves after two rounds | Leaves after three rounds |
| --- | ---: | ---: | ---: |
| (0,1,2) | 48 | 206 | 1,696 |
| (0,0,1) | 144 | 205 | 1,908 |
| (1,1,1) | 24 | 204 | 2,120 |
| Total | 216 | 615 | 5,724 |

Every one of the 642 second-move branches is supplied explicitly after symmetry reduction at the first move. Exactly 27 continue to round three. Each has all 212 legal continuations. The 6,339 terminal histories use 7,078 different component records and 4,490 distinct local target families. A component uses at most 27 cells and at most 18 targets. The verification makes no assumption about Maker's intentions or choice of attack.

## The two solvers

The first solver represents the local position by its family of remaining targets. It drops targets containing a smaller target, recognizes disjoint defensive pairs of cells with identical incidence, and prunes dominated moves. It uses exact recursive game search and remembers previously evaluated families.

The second solver tracks actual Maker and Breaker marks. It recognizes forced replies to one-cell threats and searches for disjoint defensive pairs by bipartite matching. Otherwise it searches every relevant legal move until the outcome follows by minimax. Its state cache keeps the surviving lines, Maker marks on those lines and the player to move. Input to its executable is the number of targets followed by their hexadecimal bit masks, one local game per input line. Output 0 means Breaker wins.

The compressed response tables can be followed directly. The format is described in LOCAL-DEFENSES.md. A local strategy can also be played by using the minimax evaluator. After each local Maker move, test possible Breaker replies and play one that leaves a defensible residual family. A previously taken spare Breaker mark can satisfy that reply virtually. This implements the global strategy described in the PDF.

## Lean formalization

Run `lake build` here with the pinned Lean 4.36.0 toolchain. The package uses Lean's standard library. It checks the 216-cell board, 148 distinct line endpoints, six distinct cells per line, composition of defenses on disjoint components, soundness of a covered opening tree, and the extra-first-mark argument. The theorem `SixCube.Board.draw_of_book` takes a valid defense book as a hypothesis. The Python replay checks the actual book and every local policy against the board. This release therefore has a complete computer-assisted proof, with the game-theoretic reduction formalized in Lean and the full certificate replayed outside Lean.

## Five consecutive marks on a larger cube

[Five in a row](FIVE-IN-A-ROW.md) gives the count of winning segments, an explicit drawn play for every board size, and the limits of the planar Gomoku result. The Lean lemma in [FixedFive.lean](SixCube/FixedFive.lean) checks the coloring on every direction and residue.

## Historical sources

Oren Patashnik, “Qubic: 4 × 4 × 4 Tic-Tac-Toe,” *Mathematics Magazine* 53 (1980), 202–216. Table 1 lists the six-in-a-row, three-dimensional game as open. [DOI](https://doi.org/10.1080/0025570X.1980.11976855)

John W. Cain, Ioannis M. Raymond and Nora C. Källersjö, “Cubic tic-tac-toe: A matching-based approach” (2025). Their theorem settles the 7 × 7 × 7 case and section 6.2 discusses 6 × 6 × 6. [arXiv:2509.21494](https://arxiv.org/abs/2509.21494)
