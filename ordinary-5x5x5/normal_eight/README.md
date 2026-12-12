# A complete family of eighth-round defenses

Suppose X has just made its eighth move. Fix the occupied cells

| Player | Fixed marks |
|---|---|
| X | 1, 57, 93, 120 |
| O | 0, 4, 31, 33, 62, 91, 124 |

X's other four marks may be **any four of the remaining 114 cells**. Whenever
X has not already won, O has a legal eighth move that establishes a permanent
full-board defense. Cell IDs are `25*x + 5*y + z`, with coordinates 0 through 4.

The table covers all **6,672,864 nonwinning positions**. There are
`C(114,4) = 6,672,876` subsets altogether; the other 12 already contain an X
winning line. These 12 positions are explicitly excluded, not assigned
defensive replies. The result does not assert that O can force the displayed
occupied sets from the empty board. The ordinary five-cube outcome remains
open in this repository.

## How this gives an ordinary continuation

One application starts just after X7, with X owning cells 1, 57, 120 and four
other cells, and O owning 0, 4, 33, 62, 91, 124. Suppose 31 and 93 are still
empty and no line unblocked by O contains four X marks. O7 plays 31, making
four marks on the body diagonal `{0,31,62,93,124}`.

X cannot win on its next move: every unblocked line previously had at most
three X marks. If X8 does not take 93, O8 wins at 93. If X8 takes 93, the
displayed table gives O8 a permanent defense. The choice of O7 therefore
precedes X8 and uses no future information.

The table also applies when X already owns 93 before its eighth move and
O's seven marks are as displayed. Earlier moves still need a separate
ordinary-game argument: in particular, X must not win before the table is
reached. Early occupation of O's prescribed cells and earlier four-in-a-row
threats are separate opening branches.

## Certificate and independent replay

`table.json.gz` contains 39,966 support rows. Each row specifies O's eighth
mark, a coordinate slicing axis, and five masks reserving independent planar
games. `table.coverage.gz` selects one row for every four-element subset in
colex order. Both files are ordinary gzip streams; the uncompressed coverage
is a little-endian unsigned 32-bit array.

The [independent bulk verifier](../bulk_verify/README.md) checks every local
game by exact minimax and every table entry by exact component Hall conditions
derived from one matching per support. It regenerates all 109 winning lines,
verifies the legal O move and unoccupied local supports, and proves that two
distinct free cells can be assigned to every remaining transverse line. The
[matching reduction](../matching_reduction/README.md) proves the equivalence;
`--audit-hall` compares it with fresh matching on every entry. These pairs and the local games give a defense against every
future X move. No discovery library, search catalogue, SAT solver, or supplied
matching is trusted.

Run from the repository root with Python 3.10 or later and a C++20 compiler:

```sh
python ordinary-5x5x5/normal_eight/verify.py
```

The replay checks all 6,672,876 entries, including the 12 already-winning
exclusions. This result is independently checked in Python and C++; it is not
yet formalized in Lean.
