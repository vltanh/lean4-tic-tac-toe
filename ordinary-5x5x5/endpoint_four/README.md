# Complete endpoint family after the fourth X move

For every legal cell a, O has a nonlosing ordinary strategy from

\[
X_4=\{1,4,57,a\},\qquad O_3=\{33,62,91\}.
\]

There are **119 positions** in this family. Every subsequent legal X move
is covered. O wins or reaches a permanent full-board defense by round nine.
Cells use `25*x + 5*y + z`, with coordinates in `0..4`.

## Composition

| Current position | O's reply | Complete continuation |
|---|---:|---|
| X4 contains 0 | O4=3 | [Early-0 controller](../endpoint_zero/README.md) |
| X4 does not contain 0 | O4=0 | Continue to the following rows |
| X5 contains 124 | As specified by the early-124 controller | [All 117 early-124 roots](../endpoint_early124/README.md) |
| X5 does not contain 124 | O5=124 | Continue to the following rows |
| X6 contains 31 | As specified by the inner controller | [All 6,670 inner roots](../endpoint_inner/README.md) |
| X6 does not contain 31 | As specified by the endpoint controller | [All 253,460 other roots](../endpoint_eight/README.md) |

The fixed X marks {1,4,57} are not collinear, so X cannot win on move five.
After O5=124, every line still open to X contains at most one of these
three fixed marks. The three additional X marks available by move six
therefore cannot complete a line. This verifies the move order before
entering either six-X continuation.

The composition checker enumerates the exact root sets and legal prefixes.
Apart from the single early-0 root, the 118 remaining roots give 13,806
X4/X5 histories. Exactly 234 histories enter the 117 early-124 roots, each
twice. The other 13,572 histories reach O5=124. Their 1,560,780 X6 histories
enter exactly 260,130 six-X occupied sets, each six times. The split by
ownership of 31 is exhaustive and disjoint.

## Replay

From the repository root:

```sh
python3 ordinary-5x5x5/endpoint_four/verify.py
```

The default command first independently replays all four constituent
certificates, then checks the composition. `--routing-only` checks only
the final composition and does not establish a complete strategy by itself.

This is a conditional ordinary-game result. It closes the fourth-move
endpoint branch of the chosen opening. The empty-board outcome remains
open, and these certificates are not yet formalized in Lean.
