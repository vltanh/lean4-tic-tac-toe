# The unique winning opening in 3 × 3 × 3 misère tic-tac-toe

**The center is the first player's only winning opening.** Each of the eight corners, twelve edge midpoints and six face centers allows a forced win for the second player.

The players alternate placing their own symbols on empty cells. The first to complete a straight line of three of their own symbols loses immediately. The cube has 49 lines, including plane and space diagonals.

Gardner described the winning center-and-reflection strategy in 1971. [“Mathematical Games,” *Scientific American*, August 1971, p. 103](https://www.wkbpic.com/wkbx/SA/1971/1971-08-01.pdf#page=105)

Golomb and Hales gave the reflection theorem in general dimensions and proposed using a computer to decide whether the center was the only winning first move on this cube. The three noncentral refutations below answer their question. [“Hypercube Tic-Tac-Toe,” *More Games of No Chance* (2002), §6, pp. 177–178](https://library.slmath.org/books/Book42/files/golomb.pdf#page=12)

## Lean verification

Run `lake build` in this directory with Lean 4.36.0. This builds the proof using the standard Lean distribution. The proof reads no external certificate and calls no external program.

| Claim | Verification |
| --- | --- |
| The cube has exactly the 49 geometric lines listed in the proof | Lean |
| Every full coloring contains a line, and the center opening wins in misère play | Lean |
| All 26 noncentral openings lose | Two exhaustive C++ replays. Lean reduces uniqueness to three closed numerical equalities. The equalities themselves still require a practical kernel proof. |
| All nine ordinary planar openings draw. Under misère play the center draws and the other eight openings lose. | Lean |

The cube uses cells numbered from 0 through 26. In `CubicMisere.centerWins`, the Boolean `false` describes the losing player to move *after* the center has been taken. The kernel theorem `CubicMisere.uniqueness_of_evaluations` states exactly the three hypotheses remaining for the 26 other openings. The planar proofs cover every opening separately and distinguish forcing a win from forcing at least a draw.

[Auditable statements](Misere/Challenge.lean) · [Proof entry](Misere/Solution.lean) · [Comparator configuration](comparator.json)

## Opening classification

Cell numbers are zero-based, with index x + 3y + 9z. The value is from the perspective of the first player.

| Opening type | Count | Representative | A winning second-player reply | Value |
| --- | ---: | --- | --- | ---: |
| Center | 1 | (1,1,1), cell 13 | — | +1 |
| Corner | 8 | (0,0,0), cell 0 | (2,1,1), cell 14 | −1 |
| Edge midpoint | 12 | (1,0,0), cell 1 | (0,1,0), cell 3 | −1 |
| Face center | 6 | (1,1,0), cell 4 | (2,1,1), cell 14 | −1 |

Permuting the coordinate axes and reversing individual coordinates preserves the lines. The number of coordinates equal to 1 determines the four orbits in the table. Applying the same symmetry to the reply handles each other opening in the orbit.

### Why the center wins

After taking the center, X answers each O move at its antipode. Before each O move, the remaining cells come in free antipodal pairs. X cannot complete a line through the center because each pair has at most one X. If X completed any other line, O would already have completed its reflected line. The board cannot fill safely. The C++ checker verifies directly that every one of the 8,192 choices of one O mark from each of the thirteen pairs contains an O line. The Lean file also verifies that every full two-coloring of the cube contains a monochromatic line.

### Why the other openings lose

For each listed reply the checker evaluates the resulting position with X to move. A move that gives the mover a line loses immediately. Among the remaining moves, a win requires a continuation that loses for the opponent. If no winning move exists, the mover takes a draw if possible, and otherwise loses. The search implements this recurrence on one fewer empty cell at each step. It returns a draw on reaching a full board through safe moves.

For each player's marks the checker maintains the cells that would complete a line. If the opponent has no safe move left after a legal move, the opponent must lose on the next turn provided an empty cell remains. This also covers taking the opponent's only safe cell. The move ordering affects runtime only. The cache compares both full mark masks, so hash collisions can replace an entry but cannot change a value.

## Independent computational replays

From this directory, compile the standalone checker with a C++20 compiler. Its transposition table occupies 128 MiB.

```sh
c++ -O3 -std=c++20 check.cpp -o check
./check
```

The successful result is

```text
Opening cell 13, value for first player: 1 (reflection)
Opening 0, reply 14, value for first player: -1
Opening 1, reply 3, value for first player: -1
Opening 4, reply 14, value for first player: -1
```

The optional argument 0, 1, 4 or 13 checks a single opening.

A second standalone implementation enumerates the geometric lines by displacement and recomputes losing moves from complete mark sets. It first verifies that no full two-coloring is line-free, then independently checks the same three second-player replies.

```sh
c++ -O3 -std=c++20 independent.cpp -o independent
./independent
```
