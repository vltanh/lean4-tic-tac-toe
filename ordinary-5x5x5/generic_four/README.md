# A complete defense from 7,021 four-move positions

O has a nonlosing ordinary strategy from every position immediately after
X4 of the form

\[
X_4=\{1,57,a,b\},\qquad O_3=\{33,62,91\},
\]

where a and b are distinct, legal additional X cells and **cell 4 is free**.
There are 7,021 such positions. O plays **O4=4**, then wins or establishes a
permanent full-board defense by O10 against every subsequent legal X move.

This is a conditional ordinary-game theorem. The empty-board outcome remains
open. The broader two-round position X2={1,57}, O2={33,62} still requires
separate continuations when X takes 91 before O3 or 4 before O4.
The certificates are checked independently in Python/C++ and are not yet
formalized in Lean.

Cells use the index `25*x + 5*y + z`, with coordinates in `0..4`. All 109
ordinary straight five-cell lines are winning lines, and play stops as soon
as either player wins.

## Opening reduction

Cells 1 and 57 do not lie on a common winning line. Therefore none of the
four-mark starting sets is a live four, and X5 cannot win immediately.

After O4=4, O owns four cells of `{4,33,62,91,120}`. If X still does not own
120 after X5, O5=120 wins. Otherwise X5 has the form

\[
X_5=\{1,57,120\}\cup T,\qquad O_4=\{4,33,62,91\},
\]

where T is any two-element subset of the other 118 legal cells. The three
unused body diagonals meet only at O's center cell 62. Two further X marks
cannot block all three. O chooses the first unblocked diagonal in the order
below and follows its independently checked continuation.

| Diagonal outside the center | O5 | Five-X roots | Defense established by |
|---|---:|---:|---:|
| `{0,31,93,124}` |0|6,441|O9|
| `{24,43,81,100}` |24|446|O10|
| `{20,41,83,104}` |104|16|O8|

The [first-diagonal package](../first_diagonal/README.md) uses these physical
coordinates directly. The [second-diagonal package](../diagonal_one/README.md)
uses the symmetry `(x,y,z) → (x,4-z,4-y)`. The
[third-diagonal package](../diagonal_two/README.md) uses
`(x,y,z) → (4-z,y,4-x)`. The composition checker regenerates all 109 lines,
verifies both symmetries, and checks the exact occupied sets and root domains
after the selected O5 move.

## Exhaustive scope

Every starting position has 117 legal X5 choices, so the opening check covers
all **821,457 X4/X5 histories**. Of these:

- **800,748** permit O5=120 to win immediately.
- **20,709** enter the three diagonal continuations.

The latter histories represent exactly **6,903 distinct five-X roots**,
each reached in three ways: one of its three marks beyond `{1,57}` was
played at X5. The verifier checks these multiplicities explicitly.

For the two-round prefix X2={1,57}, O2={33,62}, the rule O3=91 applies
whenever X3≠91. This theorem handles all **14,042 ordered X3/X4 histories**
in which X also leaves 4 free. This count does not include the early
interceptions of 91 or 4.

## Independent verification

Run from the repository root with Python 3.10 or later and a C++20 compiler:

```sh
python3 ordinary-5x5x5/generic_four/verify.py
```

The default command replays all three complete diagonal packages, including
their local-game certificates, crossing-line matchings, tactical exceptions,
later response books, and ordinary move-order guards. It then checks every
root of this opening reduction. No discovery program or SAT solver is used.

For a quick check of only the opening composition, use `--routing-only`.
That mode explicitly does not certify the dependent tables or the complete
strategy. The default replay is required for a standalone verification.
