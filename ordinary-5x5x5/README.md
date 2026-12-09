# Ordinary five-in-a-row on the 5 × 5 × 5 cube

X and O alternately mark one empty cell. The first to own five collinear cells wins. There are 109 winning lines, comprising 75 coordinate-axis lines, 30 diagonals in coordinate planes, and four body diagonals. **The perfect-play outcome from the empty board remains open.** The results below concern the ordinary game and, where indicated, the stronger defensive task in which only X can win.

## Why the five-cube is harder

The six-cube draw reaches independent, defensible local games after two or three rounds for every opening continuation. The five-cube has 109 five-cell winning lines sharing 125 cells. The six-cube has 148 six-cell lines sharing 216 cells. On an empty board the defender has room for 62 disjoint pairs on the five-cube and 108 on the six-cube. Since two distinct lines share at most one cell, a pair protects at most one line. The initial shortage is therefore 47 pairs on the five-cube and 40 on the six-cube. The five-cube also has a center where 13 lines meet. At most seven meet at any six-cube cell. [Six-cube proof and strategy](https://github.com/vltanh/lean4-tic-tac-toe/pull/1)

On the five-cube, even an optimal local defense in each of five parallel coordinate slices needs **at least six rounds** if every surviving line across slices is to receive its own disjoint pair. After five rounds at least 60 empty cells are needed for the slice games and 56 for the crossing pairs. Only 115 remain. A legal round-six position attains the bound. Every such position requires O to own the center. If X opens there, round seven is the earliest possible handoff. From its round-five predecessor, O can force an immediate ordinary win or this permanent defense against every X continuation. Reaching that predecessor from arbitrary opening play remains a separate question. [Five-slice lower bound and strategy](SLICES.md)

After any prescribed first X move and O reply, some legal continuation reaches a permanent five-slice defense by round eight. Round seven suffices for every noncentral X opening. If X opens off center and O replies on a body diagonal, round six is sharp. From the center, X and O can reach the sharp round-seven bound for at least 28 of the 124 first replies. These are bounds on reachable positions. For an empty-board draw, O needs a strategy that works through the opening against every legal X choice. [Noncentral openings](SLICE-OPENINGS.md) · [Center openings](CENTER-EIGHT.md)

## Results on the full board

* **O can defend a specified position after four rounds against every subsequent X move.** The opening is X 13, 14, 30, 54 and O 4, 33, 62, 91, in the order shown for each player. X must block an immediate O win. After the block, O can defend even in the one-sided game. Of the next 115 legal X moves, 109 lead directly to permanent defenses on round six. All continuations after the other six lead to them on round seven. [Four-round strategy and independent verifier](FOUR-ROUND.md)
* **O can prevent X from winning through X's eleventh move against arbitrary play.** The ninth O reply leaves no immediate threat and no cell where X could create two threats at once. The proof uses the geometry of intersecting lines and exhaustive finite checks on five-by-five planes. [Eleven-move proof and reproduction](ELEVEN.md)
* **A center opening lets X force a live four by move nine in the one-sided game.** X can compel a line with four X marks and one empty cell against every O defense. In ordinary play O can also win first. [Core strategy and certificate](CORE-THREAT.md)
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

## Earliest pairing after a specified first move and reply

A round consists of one X move followed by one O move. On fixing both first moves, the minimum over all legal continuations depends only on the following three conditions. A central coordinate plane has at least one coordinate fixed at 2.

| First round | Earliest possible pairing | Opening/reply classes | Labeled opening/reply pairs |
|---|---:|---:|---:|
| X takes the center | 12 | 5 | 124 |
| X opens elsewhere and O takes a noncentral cell in a central coordinate plane | 11 | 79 | 7,380 |
| All other legal first rounds | 10 | 73 | 7,996 |

These 15,500 ordered pairs exhaust the legal first rounds. Each upper bound allows both players to choose later moves to reach the exhibited position. Each lower bound holds regardless of their choices. [Sharpness proof and certificates](PAIRING.md)

## A solved subgame

**The game with all 75 axes and any two prescribed body diagonals is a draw.** After a center opening, O can block the two chosen diagonals in the first two replies and then defend every axis. After any of the 124 noncentral openings, taking the center defends all 75 axes and all ten nonaxial lines through the center simultaneously. That leaves 24 diagonals on which X could still win. The proof uses disjoint twelve-cell local games and matched pairs after two rounds. Strategy stealing rules out an O win from the empty board under the restricted ordinary rules. [Axis defense](AXES.md)

## Verification

From this directory, run the following with the pinned Lean 4.36.0 toolchain.

```sh
LEAN_NUM_THREADS=1 lake build
```

The build uses the Lean standard library. It replays the planar support bounds, the round-six local strategies, the center-threat certificate and the twelve-round potential books. Three C++20 checkers support the eleven-move theorem, and a fourth supports the center-specific six-round obstruction. [Run the finite plane checks](ELEVEN.md#reproduction)

The package also checks the ordinary-game opening reduction, the pairing witnesses and the 157 symmetry mappings, the planar potential lemma and its sharp projected opening bound of 28/32, and the local certificates for the axis game. It also proves a forced ordinary win from a specified reachable nine-mark X position. This example exhibits the obstruction to extending the ten-move proof by the same fork argument. [Tactical position](FiveCube/Tactic.lean) The ten-move geometric argument, the incidence bounds underlying the earliest-pairing theorem, and the composition of the axis defenses are given in the accompanying proofs. [Ordinary-game interpretation of the pairing certificates](FiveCube/Positions.lean)

## Relation to prior work

Beck asks whether the ordinary five-cube is a draw in Open Problem 3.2. Cain, Raymond and Källersjö prove the seven-cube result and discuss the five-cube separately in §6.2. Their reported five-cube potential experiment assumes greedy Maker play. Here the eleven-move defense permits arbitrary Maker play. The twelve-round pairing strategy quantifies over all maximum-potential choices through move twelve. [Beck, *Combinatorial Games: Tic-Tac-Toe Theory*, p. 55](https://www.cs.umd.edu/~gasarch/COURSES/752/S25/BOOKS/Combgamesttt.pdf) · [Cain, Raymond and Källersjö, *Cubic tic-tac-toe*](https://arxiv.org/html/2509.21494v1#S6.SS2)
