# Two further conditional eight-move families

This package proves a permanent O defense for each of two families of
positions immediately after X's eighth move.  Cells use
`25*x + 5*y + z`, with each coordinate in `0..4`.

| Fixed X cells | Fixed O cells before O8 | Additional X cells |
| --- | --- | --- |
| `{1,93,120,121}` | `{0,4,31,33,62,91,124}` | Any four distinct unoccupied cells |
| `{1,93,120,122}` | `{0,4,31,33,62,91,124}` | Any four distinct unoccupied cells |

Each family contains `C(114,4) = 6,672,876` positions.  Exactly **12** of
these already contain an X winning line.  In every other **6,672,864**
position, O has a legal eighth move followed by a permanent defense.  The
verifier regenerates the 12 exceptions directly from the board geometry.

These are conditional position theorems.  This package supplies no policy
for reaching either fixed position from an earlier opening.  It does not
settle the empty-board ordinary 5×5×5 game, and it is not a Lean proof.

## Run

From the repository root:

```sh
python3 ordinary-5x5x5/normal_expansion/verify.py
```

The requirements are Python 3's standard library, a C++20 `g++` compiler,
and Linux resource limits.  The existing public exact local-game checker
in `three_round/verify.py` and `four_round/verify.py` is also used.  No
discovery code, external solver, prebuilt binary, or coverage array is
required.  The C++ executable is compiled in a temporary directory.

To rebuild just one family, pass `--family 121` or `--family 122`.  An
optional `--report PATH` writes the freshly checked counts and exact
exception sets; this report is never an input to verification.

Every run checks all source supports and starts with an empty decision
diagram.  Python and the native checker each have a **512 MiB address-space
limit**.  The native checker additionally caps its diagram at two million
nodes and collects unreachable nodes every 50 supports.  Exhausting a
resource limit rejects the run; partial coverage is never accepted.

## Compact proof data

The two compressed files contain only their fixed X/O sets and original
support rows.  A row records the eight final O cells, a slicing axis, and
five 25-bit masks reserving cells for the planar games.

| File | Support rows | Compressed bytes |
| --- | ---: | ---: |
| `pair_1_121.json.gz` | 44,054 | 491,220 |
| `pair_1_122.json.gz` | 39,612 | 455,940 |

`manifest.json` binds these inputs by SHA-256.  No graph, winning-exception
list, saved ZDD, saved root, or intermediate coverage result is supplied as
proof data.

For every row, Python checks that O added exactly one legal cell, that all
reserved cells are free, and that each planar target game is defensible
by exact minimax.  It independently regenerates all 109 geometric lines,
the orientation maps, the crossing graph, and its available-cell domain.
It also finds a fresh two-cells-per-line matching at the fixed base
position.  C++ receives only the original reply, axis, and masks and
reconstructs the crossing graph again.

## Why the symbolic coverage check is exact

Fix one validated support row and let `T` be the four additional X marks.
The row can apply only when `T` avoids its O reply and every reserved
planar cell.  Each remaining crossing line needs two distinct available
cells, and different lines need disjoint pairs.  Such pairs supply simple
defensive responses outside the planar supports.

A crossing line with exactly two available cells must use both cells in
every matching.  The verifier reserves that pair, removes its cells from
the other crossing lines, and repeats.  Any `T` meeting a reserved pair
is excluded from this row's domain.  This reduction preserves precisely
the subsets for which a two-cells-per-line matching exists.

For the remaining crossing lines, Hall's theorem gives an exact test.
For each subset `S` of lines, let `U` be the union of their available cells
before removing `T`.  The required inequality is

\[
|T\cap U|\;\le\;|U|-2|S|.
\]

The checker enumerates every subset of residual lines.  There are at most
20 residual lines in these inputs.  It verifies the nonnegative base
slack, and it retains only constraints with slack below four: larger
slacks cannot be violated by a four-cell `T`.  Disconnected subsets add
no new condition, because their cell unions are disjoint and their
inequalities sum.  Identical unions retain the tightest bound.  A further
constraint is removed only when a retained bound mathematically implies
it.

A reduced zero-suppressed decision diagram (ZDD) represents the exact
four-cell subsets satisfying a row's domain and retained inequalities.
The verifier unions these families across **every** support row.  Its
unique-node table, zero-suppression rule, and ordered variables make the
representation canonical.  The final difference from all four-subsets
must equal, as a whole canonical diagram, the 12 winning quads regenerated
from the geometric lines.  The verifier also checks the counts and
enumerates the complete 12-element difference.  This is exact set
equality, not a sample or a count-only comparison.

Thus every nonwinning position has a checked support row and a crossing
matching.  The five disjoint planar defenses together with the disjoint
crossing pairs prevent X from completing any live line after O8.  This is
the same permanent-defense construction used by the existing public
handoff checkers.

## Independent comparison

Both families previously passed exhaustive replay using fresh crossing
matchings for every coverage-array entry.  This package reconstructs the
same families without those arrays.  During preparation, its freshly
regenerated complements and counts were also compared with the frozen
bulk results: every nonwinning entry has a support token, and precisely
the same 12 colex indices are marked as already-winning X positions.
