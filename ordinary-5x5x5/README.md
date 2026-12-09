# Ordinary five-in-a-row on the 5 × 5 × 5 cube

X and O alternately mark one empty cell. The first to own five collinear cells wins. There are 109 winning lines, comprising 75 coordinate-axis lines, 30 diagonals in coordinate planes, and four body diagonals. **The perfect-play outcome from the empty board remains open.** The results below concern the ordinary game and, where indicated, the stronger defensive task in which only X can win.

## Results on the full board

* **O can prevent X from winning through X's tenth move.** While X is in a plane, O controls a weighted sum of its live lines. Once X leaves, two simultaneous threats would have to pass through the latest move. An incidence argument shows how O can prevent this with at most eight existing X marks, and then block the remaining single threat after move nine. The proof covers every legal X move. [Ten-move defense and plane-restricted results](HORIZON.md)
* **The earliest possible residual pairing is round 10 for every noncentral opening and round 12 for a center opening.** A residual pairing assigns disjoint pairs of empty cells so that every line still open to X contains a pair. The lower bounds apply to every legal continuation. Explicit examples attain them. With a center opening there is a round-12 example after each of the 124 legal first replies by O. These are existence statements about subsequent play. Whether O can force one of these positions remains open. [Counting proof and witnesses](PAIRING.md)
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
lake build
```

The build uses the Lean standard library. It checks the ordinary-game opening reduction, the pairing witnesses and the 157 symmetry mappings, the planar potential lemma and its sharp projected opening bound of 28/32, and the local certificates for the axis game. It also proves a forced ordinary win from a specified reachable nine-mark X position. This example exhibits the obstruction to extending the ten-move proof by the same fork argument. [Tactical position](FiveCube/Tactic.lean) The ten-move geometric argument, the incidence bounds underlying the earliest-pairing theorem, and the composition of the axis defenses are given in the accompanying proofs. [Ordinary-game interpretation of the pairing certificates](FiveCube/Positions.lean)

## Relation to prior work

Beck asks whether the ordinary five-cube is a draw in Open Problem 3.2. Cain, Raymond and Källersjö prove the seven-cube result and discuss the five-cube separately in §6.2. Their reported five-cube potential experiment assumes greedy Maker play. Here the ten-move defense permits arbitrary Maker play, and the pairing bounds quantify how early a matching strategy can begin. [Beck, *Combinatorial Games: Tic-Tac-Toe Theory*, p. 55](https://www.cs.umd.edu/~gasarch/COURSES/752/S25/BOOKS/Combgamesttt.pdf) · [Cain, Raymond and Källersjö, *Cubic tic-tac-toe*](https://arxiv.org/html/2509.21494v1#S6.SS2)
