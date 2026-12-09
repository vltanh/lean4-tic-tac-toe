# Independent bulk handoff verifier

This verifier checks a complete table of planar-support defenses for ordinary
5×5×5 tic-tac-toe. It establishes defenses for the positions listed by a table;
an earlier ordinary-game strategy must separately show that it reaches those
positions without an earlier X win. It does not establish an empty-board result.

Run from the repository root:

```sh
python ordinary-5x5x5/bulk_verify/verify.py path/to/table.json path/to/table.coverage.gz
```

The second argument is optional when the coverage file has the same stem as the
JSON file and ends in `.coverage` or `.coverage.gz`. JSON can also be gzip
compressed. Python assertions must be enabled. The only requirements are
Python's standard library, the existing `three_round/` and `four_round/`
checkers, and a C++20 compiler supporting the unsigned 128-bit integer type
(GCC or Clang). Use `--compiler clang++` to select another compiler.

The wrapper always compiles the included C++ source into a temporary directory.
No compiled search library, SAT solver, support catalog, or supplied matching is
loaded. Temporary files are removed on completion.

Composite checkers can call `verify_many([(json_path, coverage_path), ...])`
to compile once and check several complete tables. Each table still receives
the same schema, local-game, full-enumeration, and exact pairability checks.
Passing `None` for a coverage path uses the usual filename inference.

The default pairability check uses the [component Hall reduction](../matching_reduction/README.md).
Pass `--fresh-matchings` to run the original matching search on every position,
or `--audit-hall` to compare both methods on every position. The corresponding
keyword arguments to `verify` and `verify_many` are `fresh_matchings=True` and
`audit_hall=True`.

## Table format

The JSON object has five required fields:

- `base_x` and `base_o`: sorted lists of distinct fixed occupied cells.
- `degree`: an integer from 1 through 4.
- `variables`: the sorted list of every other board cell.
- `supports`: rows `[final_o, axis, [mask0, mask1, mask2, mask3, mask4]]`.

Cells are numbered `25*x + 5*y + z`. Each support's `final_o` adds exactly one
cell to `base_o`. The axis is 0, 1, or 2; slice `j` fixes that coordinate to `j`.
Within a slice the remaining coordinates, in their original order, index the
25-bit mask. The final move counts must satisfy
`len(base_x) + degree == len(base_o) + 1`.

The optional descriptive fields `covered`, `total`, and `seconds` are accepted
with checked types and ranges. `total` must equal the universe size. The reported
`covered` count is not evidence: every coverage entry is checked independently.
Unknown fields, duplicate JSON keys, repeated cells, and non-finite numbers are
rejected.

The coverage file contains exactly one little-endian unsigned 32-bit integer
for each `degree`-element subset of `variables`. If the chosen variable ranks
are `r0 < ... < r(k-1)`, its zero-based index is

```text
C(r0,1) + C(r1,2) + ... + C(r(k-1),k).
```

A positive integer is a one-based support index. Zero is an unproved entry and
is rejected. The reserved value `0xffffffff` may occur **only when X already
owns a complete winning line**. A winning X position carrying a normal support
index is also rejected. Thus a successful run proves every nonwinning position
in the specified universe has a legal certified reply. A separate move-order
argument must exclude any sentinel position from the actual strategy.

## What is checked

Python validates every support using `three_round.verify.local_setup`, whose
standard-library exact minimax solver checks all five local Maker–Breaker games.
All support cells must be outside the fixed X marks and final O marks.

The C++ phase independently regenerates the 109 geometric winning lines and
reconstructs the local support cells from the axis and five masks. For every
subset, in colex order, it checks X's winning lines and rejects occupation of
O's reply or any local support cell. It removes every O-blocked line and
separates planar from crossing lines.

For each support when first used, a fresh matching fills two slots per crossing
line. Alternating reachability identifies cells required by every matching.
Removing this mandatory block leaves components with disjoint neighborhoods.
Hall's theorem gives an exact condition for each remaining line family S:
the variable X cells may occupy at most `|N(S)| - 2|S|` of its available cells.
Conditions whose allowance exceeds the deletion budget are automatic; implied
conditions are removed. Subsequent X subsets need only these count comparisons.
All matching witnesses and conditions are reconstructed from the geometry.

A component larger than 22 lines uses the original fresh matcher, so the
resource limit cannot silently discard an obligation. The normal eighth-round
table has no such fallback: its 6,672,864 nonwinning entries use 39,966 template
matchings and 292,692 retained inequalities. A complete audit compared the
reduced predicate with a fresh matching for every one of those entries.

The mixed-table wrapper in `early91/bulk_mixed.cpp` uses this same implementation
with the additional deferred-book sentinel enabled. Its Python caller still
binds and independently replays every deferred response book.

The exact local games and these disjoint crossing pairs together give a
Maker–Breaker defense from the post-reply position. Such a defense prevents
every future X win in the ordinary game; an O win may terminate play earlier.
