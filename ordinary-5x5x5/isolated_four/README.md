# Ordinary defense from the isolated four-move position

This certificate gives O a nonlosing strategy from the position immediately
after X's fourth move:

- **X:** `{1, 57, 91, 120}`
- **O:** `{4, 33, 62}`
- **Next move:** O plays **31**.

Every subsequent legal X choice is covered. The strategy reaches an O win or
a checked permanent defense no later than O's eighth move. The empty-board
game is outside this certificate's scope.

Cells use `p = 25*x + 5*y + z`, with all coordinates in `{0,1,2,3,4}`.

## Verification

From the repository root:

```sh
python ordinary-5x5x5/isolated_four/verify.py
```

The verifier uses only Python's standard library and the existing independent
local-game and matching checker in `three_round/verify.py`. It does not import
the discovery programs, their native libraries, or a SAT solver.
This result is not yet formalized in Lean.

It checks 19,549 table positions, all replies in three later response books,
and the complete ordinary controller: 117 choices for X5, 13,455 X5/X6
histories, and 1,520,415 X5/X6/X7 histories. Of the last group, 1,442,784 allow
an immediate O win; the other 77,631 use independently checked table entries.

## Controller

Write `B = {1,57,91,120}` and `O4 = {4,31,33,62}`. Playing 31 blocks the only
previously live pair of fixed X marks, on `{1,31,61,91,121}`. Consequently,
every line avoiding O4 has at most one mark in B. X cannot complete a line
through X7, since only three additional X marks have then been played.

If X5 is 0 or 124, O5 is 93. Otherwise O5 is 0. O6 is determined as follows;
the collision rows take precedence.

| X5/X6 situation | O6 | Continuation |
| --- | ---: | --- |
| X owns both 0 and 124 | 104 | `collision0_104` |
| X owns both 93 and 124 | 24 | `collision93_24` |
| X5 is 0, and X6 is not 124 | 124 | `early0_inner` |
| X5 is 124, and X6 is not 0 | 0 | `force124` |
| X6 is 124, with neither collision | 93 | `force124` |
| All other cases | 124 | `force93` |

In the last row, O owns four cells of `{0,31,62,93,124}`. If X has not claimed
93 by X7, O7 at 93 wins. Otherwise the `force93` table applies. The incidence
bound above checks that X cannot win before this response.

Each of the three main tables contains every two-cell subset of its 114
variable cells. The two collision tables contain every one-cell choice among
113 variable cells.

| Table | Fixed X marks | O before the table's response | Positions |
| --- | --- | --- | ---: |
| `force93` | `B ∪ {93}` | `O4 ∪ {0,124}` | 6,441 |
| `force124` | `B ∪ {124}` | `O4 ∪ {0,93}` | 6,441 |
| `early0_inner` | `B ∪ {0}` | `O4 ∪ {93,124}` | 6,441 |
| `collision0_104` | `B ∪ {0,124}` | `O4 ∪ {93,104}` | 113 |
| `collision93_24` | `B ∪ {93,124}` | `O4 ∪ {0,24}` | 113 |

The tables provide 19,546 permanent defenses after O7. Three positions
continue for one further round: the pair `{90,92}` in `force93`, and the pairs
`{121,122}` and `{122,123}` in `force124`. Each later book checks all 111 legal
X8 moves and supplies a defense after O8.

## Data

The compressed JSON tables contain fixed occupied sets, the complete variable
universe, and explicit planar-support certificates. The coverage files are
gzip-compressed arrays of little-endian unsigned 32-bit integers, indexed by
colex rank. Positive values select support rows with one-based indexing.
Zero values must match an explicit later response book exactly. There are no
excluded X-winning positions in these tables.

For every selected certificate, the checker solves the local defensive games
exactly and reconstructs a matching that reserves two distinct free cells for
every remaining crossing line. All reserved resources are disjoint. The
later books use the same permanent-defense checker and enumerate every legal
next X move. The controller then checks the exact occupied sets when it
reuses those entries in different move orders.
