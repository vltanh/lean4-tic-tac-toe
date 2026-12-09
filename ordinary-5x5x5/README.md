# Ordinary five-in-a-row on the 5 × 5 × 5 cube

X and O alternately mark one empty cell. The first to own five collinear cells wins. There are 109 winning lines, comprising 75 coordinate-axis lines, 30 diagonals in coordinate planes, and four body diagonals. **The perfect-play outcome from the empty board remains open.** The results below concern the ordinary game and, where indicated, the stronger defensive task in which only X can win.

## Why the five-cube is harder

The six-cube draw reaches independent, defensible local games after two or three rounds for every opening continuation. The five-cube has 109 five-cell winning lines sharing 125 cells. The six-cube has 148 six-cell lines sharing 216 cells. On an empty board the defender has room for 62 disjoint pairs on the five-cube and 108 on the six-cube. Since two distinct lines share at most one cell, a pair protects at most one line. The initial shortage is therefore 47 pairs on the five-cube and 40 on the six-cube. The five-cube also has a center where 13 lines meet. At most seven meet at any six-cube cell. [Six-cube proof and strategy](https://github.com/vltanh/lean4-tic-tac-toe/pull/1)

On the five-cube, even an optimal local defense in each of five parallel coordinate slices needs **at least six rounds** if every surviving line across slices is to receive its own disjoint pair. After five rounds at least 60 empty cells are needed for the slice games and 56 for the crossing pairs. Only 115 remain. A legal round-six position attains the bound. Every such position requires O to own the center. If X opens there, round seven is the earliest possible handoff. [Five-slice lower bound and strategy](SLICES.md)

Across all 15,500 choices of the first move and reply, **eight rounds is the sharp uniform bound** for reaching a five-slice defense when the players cooperate until the handoff. Some openings admit one in six rounds. Once a handoff is complete, O can defend against every X move for the rest of the game. On the empty five-cube, O still needs an opening strategy that can force a safe position against arbitrary X play.

## Results on the full board

* **O can force a permanent full-board defense from a three-round ordinary position.** X has played 1, 57, 67, and O has played 33, 62, 91. Against every subsequent X choice, O wins or establishes a five-slice defense by round seven. The strategy covers all 13,923 fourth- and fifth-move continuations, including early blocks at either end of O's body diagonal. Its independent verifier uses only Python. [Three-round strategy and certificate](THREE-ROUND.md) · [Earlier, smaller four-round examples](FOUR-ROUND.md)
* **A complete ordinary defense covers 7,021 four-move positions.** From X4 = {1,57,a,b}, O3 = {33,62,91}, with cell 4 free, O4=4 forces an O win or permanent defense by round ten. Independent composition checks all 821,457 X4/X5 histories and routes the 6,903 five-X roots to three complete diagonal strategies. Earlier interceptions of 91 or 4 remain outside this theorem. [Opening reduction and complete replay](generic_four/README.md)
* **A center-owned X position now has a complete defensive continuation.** From X = {1,14,29,62,98,113}, O = {4,38,41,72,81,112}, all 113 next X moves lead to a permanent defense by round eight or nine. Independent replay checks 12,320 table positions representing 24,531 terminal branches. This does not yet force a defense from the center opening. [Center frontier and complete replay](center_frontier/README.md)
* **A critical five-round branch is closed through round seven.** From X = {31,34,52,120,124}, O = {0,4,33,62,91}, the book covers all 115 next X moves: 78 immediate handoffs and 37 complete seventh-move response books. [Critical branch](critical_five/README.md)
* **The swapped fourth-move branch is closed through round nine.** After X has played {1,4,57,91} and O has played {0,33,62}, O4=31 handles every one of the 117 next X moves. An ordinary counterthreat reaches the critical book in the main case; a complete exceptional book covers all 12,995 sixth/seventh X-move combinations. Five distinct late positions require a ninth-round response. [Complete branch and independent replay](swapped_four/README.md)
* **A complete endpoint continuation covers 260,130 six-X positions through round eight.** With X's fixed marks {1,4,57} and O5 = {0,33,62,91,124}, every three additional X marks admit a permanent ordinary defense. The earlier core and four-threat certificates cover 253,460 positions with cell 31 free; nine complete new tables close the other 6,670 positions. Their independent replay checks 7,160,118 nonwinning entries and all 753,710 corresponding X6/X7 histories. Early occupation of124 is covered by the separate continuation below; the preceding interception at0 remains. [Original endpoint core](endpoint_eight/README.md) · [Early occupation of31 and complete replay](endpoint_inner/README.md)
* **The early-124 endpoint interception is closed through round eight.** From X5 = {1,4,57,124,a}, O4 = {0,33,62,91}, every one of the 117 legal additional X marks has a complete ordinary continuation. Independent replay checks 260,013 table positions, including ten complete later response books, and all 1,520,415 X5/X6/X7 histories. [Controller, domains, and replay](endpoint_early124/README.md)
* **The isolated fourth-move branch has a complete defense through round eight.** From X = {1,57,91,120}, O = {4,33,62}, O4=31 covers every later X move. Independent replay checks 19,549 table positions, three complete late response books, and all 1,520,415 fifth/sixth/seventh-move histories. [Controller, exact scope, and replay](isolated_four/README.md)
* **The third unused body-diagonal branch is closed through round eight.** Sixteen five-round positions have fixed X marks {57,79,120}, one further X mark in each of {20,41,83,104} and {24,43,81,100}, and O = {0,4,33,62,91}. The independent verifier checks all 207,920 sixth/seventh-move histories, 297,266 later table entries, and every exceptional response. A checked symmetry transports the result to the corresponding opening branch. [Complete branch, coordinates, and replay](diagonal_two/README.md)
* **The second unused body-diagonal branch is closed through round ten.** All 446 five-round positions in this branch admit an ordinary nonlosing strategy. Independent replay checks 2,865,557 table entries, all later response books, and 5,873,740 ordered opening histories, including every forced-block commutation. [Complete branch, coordinates, and replay](diagonal_one/README.md)
* **The first unused body-diagonal branch is closed through round nine.** All 6,441 five-round roots with fixed X marks {1,57,120} and an initially free body diagonal through 0 have complete ordinary continuations. Independent replay checks 7,638,341 new table entries, the shared eighth-round families, all exceptional replies, and 83,700,795 ordered opening histories. [Strategy, exact domains, and replay](first_diagonal/README.md)
* **A complete eighth-round family covers 6,672,864 nonwinning positions.** With X's fixed marks {1,57,93,120}, O's seven marks {0,4,31,33,62,91,124}, and any four additional X marks, O has an eighth reply giving a permanent defense whenever X has not already won. An independent checker replays every subset, including the 12 excluded X wins. The family also closes a guarded ordinary continuation in which O threatens its body diagonal and forces X8=93. [Complete family and replay](normal_eight/README.md)
* **Three complete inner-diagonal tables cover another 6,913,217 nonwinning positions.** The main family fixes X at {1,31,57,120} and O at {0,4,33,62,83,91,124}; two companion families handle X's occupation of the preferred O reply. Independent replay checks all entries, the 11 genuine X-win exclusions, and the ordinary guard that makes those exclusions unreachable. [Exact domains, guarded continuation, and replay](inner_diagonal/README.md)
* **O can prevent X from winning through X's eleventh move against arbitrary play.** The ninth O reply leaves no immediate threat and no cell where X could create two threats at once. The proof uses the geometry of intersecting lines and exhaustive finite checks on five-by-five planes. [Eleven-move proof and reproduction](ELEVEN.md)
* **A center opening lets X force a live four by move nine in the one-sided game.** X can compel a line with four X marks and one empty cell against every O defense. In ordinary play O can also win first. A further obstruction shows that O can defeat every attack that waits to complete a core triple before claiming its outside cells. [Core strategy and certificate](CORE-THREAT.md) · [Obstruction and two-core decomposition](CORE-STRUCTURE.md)
* **O can force a permanent pairing by round twelve against maximum-potential opening play.** X is free to open anywhere, break every tie, and play arbitrarily after the handoff. The assumption on X's moves two through twelve is essential to the scope of this book. [Twelve-round book and counterexample to a fixed potential defense](POTENTIAL.md)

* **A shorter geometric proof covers X's first ten moves.** While X is in a plane, O controls a weighted sum of its live lines. Once X leaves, two simultaneous threats would have to pass through the latest move. An incidence argument shows how O can prevent this with at most eight existing X marks, and then block the remaining single threat after move nine. The proof covers every legal X move. [Ten-move defense and plane-restricted results](HORIZON.md)
* **The earliest possible residual pairing is round 10 for every noncentral opening and round 12 for a center opening.** A residual pairing assigns disjoint pairs of empty cells so that every line still open to X contains a pair. The lower bounds apply to every legal continuation. Explicit examples attain them. With a center opening there is a round-12 example after each of the 124 legal first replies by O. These are existence statements about subsequent play. Whether O can force a pairing against unrestricted X remains open. [Counting proof and witnesses](PAIRING.md)
* **Six opening positions suffice.** The ordinary first-player win condition is equivalent to the existence of a row below in which X can force a win after every representative reply. To rule out a first-player win, one non-losing O reply in each row suffices. By the ordinary strategy-stealing argument, that would establish the draw. The Lean development proves the reduction and computes the entries, leaving the 123-move continuations unevaluated. [Opening reduction](FiveCube/Openings.lean) · [Exact table](FiveCube/Census.lean)

| X opening | Number of equivalent openings | Representative O replies |
|---|---:|---:|
| (0,0,0) | 16 | 23 |
| (0,0,1) | 48 | 47 |
| (0,0,2) | 24 | 32 |
| (0,1,2) | 24 | 27 |
| (0,2,2) | 12 | 23 |
| (2,2,2) | 1 | 5 |
| **Total** | **125** | **157** |

Coordinates run from 0 through 4. The center opening has precisely the other five first-move representatives as reply representatives. In addition to coordinate permutations and reflections, a common permutation of the five levels that commutes with reversal preserves every full line. Lean proves that the generators preserve ordinary wins at every horizon and checks the two-ply reduction. Dvořák and Valla characterize the general line-preserving group. [Automorphisms of the Cube](https://arxiv.org/abs/1610.05498)

## Earliest defensive handoff after each first move and reply

A round consists of one X move and one O move. Each entry is the minimum over legal continuations from the stated opening. A five-slice defense uses adaptive local play inside five parallel coordinate planes and disjoint pairs on the lines crossing them. A pure pairing uses disjoint pairs for all surviving lines.

| First round | Five-slice defense | Pure pairing | Symmetry classes | Labeled pairs |
|---|---:|---:|---:|---:|
| X off center, O at the center or outside every central coordinate plane | 6 | 10 | 73 | 7,996 |
| X off center, O elsewhere in a central coordinate plane | 7 | 11 | 79 | 7,380 |
| X at center, O distance class (0,0,1), (0,1,1), or (1,1,1) | 7 | 12 | 3 | 52 |
| X at center, O distance class (0,1,2) or (1,1,2) | 8 | 12 | 2 | 72 |

A central coordinate plane has one coordinate fixed at 2. For a center opening, sort the absolute coordinate distances of the O mark from the center, identifying triples under a simultaneous exchange of distances 1 and 2. The constructive bounds allow both players to choose the intervening moves. The impossibility bounds hold under every legal continuation. [Noncentral openings](SLICE-OPENINGS.md) · [Center openings](CENTER-EIGHT.md) · [Pure pairings](PAIRING.md)

Even after any two complete rounds have been prescribed, some legal continuation reaches a permanent five-slice defense by round twelve. This bound covers all 232,593,000 ordered four-move histories. [Two-round extension and replay](PREFIXES.md)

## A solved subgame

**The game with all 75 axes and any two prescribed body diagonals is a draw.** After a center opening, O can block the two chosen diagonals in the first two replies and then defend every axis. After any of the 124 noncentral openings, taking the center defends all 75 axes and all ten nonaxial lines through the center simultaneously. That leaves 24 diagonals on which X could still win. The proof uses disjoint twelve-cell local games and matched pairs after two rounds. Strategy stealing rules out an O win from the empty board under the restricted ordinary rules. [Axis defense](AXES.md)

## Verification

From the case directory, run the full replay with Lean 4.36.0, a C++20 compiler and Python 3.10 or later.

```sh
sh verify.sh
```

The Lean kernel checks the ordinary opening reduction, pure pairings, planar support bounds, explicit local response books, the center threat and the restricted potential strategy. To run the Lean portion alone, use `LEAN_NUM_THREADS=1 lake build`. The C++ checks reproduce the plane calculations for the eleven-move defense and the opening-specific capacity and matching obstructions. The Python checks replay the three-round strategy, the center frontier, the critical five-round branch, the swapped fourth-move branch, the third unused body-diagonal branch, the earlier four-round positions, the core incidence arguments, and the remaining noncentral six-round witnesses. The endpoint, eighth-round, and inner-diagonal families combine exact Python local-game checks with independent C++ enumeration and fresh matchings for every position. These new response books and the bulk families are not yet formalized in Lean. The case notes give the mathematical arguments connecting these finite checks to ordinary play. [Complete replay](verify.sh) · [Three-round proof](THREE-ROUND.md) · [Center frontier](center_frontier/README.md) · [Endpoint continuation](endpoint_eight/README.md) · [Eighth-round family](normal_eight/README.md) · [Inner-diagonal family](inner_diagonal/README.md) · [Eleven-move proof](ELEVEN.md) · [Ordinary-game interpretation of a pairing](FiveCube/Positions.lean)

## Relation to prior work

Beck asks whether the ordinary five-cube is a draw in Open Problem 3.2. Cain, Raymond and Källersjö prove the seven-cube result and discuss the five-cube separately in §6.2. Their reported five-cube potential experiment assumes greedy Maker play. Here the eleven-move defense permits arbitrary Maker play. The twelve-round pairing strategy quantifies over all maximum-potential choices through move twelve. [Beck, *Combinatorial Games: Tic-Tac-Toe Theory*, p. 55](https://www.cs.umd.edu/~gasarch/COURSES/752/S25/BOOKS/Combgamesttt.pdf) · [Cain, Raymond and Källersjö, *Cubic tic-tac-toe*](https://arxiv.org/html/2509.21494v1#S6.SS2)
