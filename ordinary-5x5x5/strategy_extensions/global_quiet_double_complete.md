# Complete double-interception continuation

O has a permanent defense immediately after O7 from **every** position

```
{1,4,93,120} ⊆ X7
O6 = {0,31,33,62,91,124}.
```

The other three X marks may be any three of the 115 remaining cells.
All **246,905 positions** are covered: **246,849 quiet positions** and
**56 positions with a current four**. O blocks the unique hole in every
forced case. There are no excluded roots or deferred response books.

This is a conditional occupied-set theorem. It does not establish the
earlier opening or determine the empty-board game. The independent
Python/C++ proof is not yet formalized in Lean.

## Why this finite family is sufficient

Use cell index `25*x + 5*y + z`, and write

```
B = {1,4,93,120}
C = {0,31,33,62,91,124}.
```

Exactly 68 of the 109 winning lines avoid C. Every such line contains at
most one point of B, so adding three more X marks cannot complete a line.
A current four must use one B mark and all three extras on a single live
B-star. There are 14 such stars and four choices of the remaining hole on
each. Linearity of the winning lines makes the resulting 56 fours unique.

The permanent defenses use disjoint local games. Every line surviving the
actual O7 move contains a protected target in one of those games. O
responds within the component touched by X. If X touches no component,
an additional O mark only helps. Thus the proof covers every later move,
without enumerating later full-board histories.

## Logical reductions used to find the defenses

The earlier uniform forced-line covers already defend every live line
except one distinguished line while reserving no cell on that line.
Adjoining a pair of its free cells moves these defenses back to O6. The
[support-avoidance extension](global_quiet_double_support.md) supplies 196
complete six-round roots and 20,547 quiet seven-X positions without a new
support archive.

Most other roots reuse transported plane-support rows. For the small
remaining family, unaffected local components are retained and only the
damaged part is replaced. These repairs solve small residual target games;
they do not search the future full-board game tree. Five final slicing
allocations close the remaining geometric gaps.

The final proof flattens all these constructions to actual O7 certificates.
It does not trust source coverage tables, the discovery-time Hall quotas,
the repair search, or an earlier claimed game outcome.

## Compact proof inputs

`global_quiet_double_complete.json.gz` contains **5,302 rows**:

| Permanent certificate type | Rows |
|---|---:|
| A slicing axis and five reserved plane-support masks | 4,547 |
| Literal disjoint components, including small residual repairs | 755 |

A slicing row covers its surviving in-plane lines by exact local games.
The surviving transverse lines receive two additional free cells each,
with all pairs mutually disjoint and disjoint from the reserved supports.
A literal row directly lists all local targets covering the surviving
global lines. Each row also gives the actual O7 reply.

`global_quiet_double_complete.coverage.gz` contains one little-endian
32-bit row index for each three-cell subset in colexicographic order. An
index is a proof instruction; the corresponding actual position is checked
afresh. The manifest binds both compressed files by SHA-256. The two
compressed inputs contain 74,101 and 328,988 bytes, respectively.

## Fresh independent verification

From the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/global_quiet_double_complete.py
```

The gate uses only Python's standard library, a C++20 compiler, and the
public exact local-game checker. It:

1. Checks the manifest, compressed sizes, schemas, actual cell sets, and
   coverage length.
2. Regenerates all 109 winning lines and the exact 246,905-position domain.
3. Replays every distinct local target game by exact Maker-first minimax,
   with freshly constructed disjoint-pair terminal witnesses when available.
4. Freshly compiles the independent native checker. For every actual X7
   set it checks reply legality, support freedom, and the unique forced
   block when present. Every slicing row receives a fresh crossing matching
   at that actual position. Literal rows have their disjointness and full
   carrier coverage independently checked again.
5. Requires every coverage entry to be nonzero and valid, and every archived
   row to be used. It then exercises the actual Python response interface
   on all 56 forced roots and twelve quiet roots, including later replies.

Assertions must be enabled. The standalone verifier has a 512 MiB address-space
limit. Resource failure, a malformed input, a missing root, a failed local
game, or a failed matching rejects the gate. Use `--compiler` to select a
compiler and `--report PATH` to save the freshly checked result.

## Actual O moves and later play

Add `ordinary-5x5x5/strategy_extensions` to the Python import path:

```python
from global_quiet_double_complete import Family, advance

family = Family()
state = family.respond({1,4,6,11,16,93,120})
assert state['reply'] == 21

# X's next legal move is supplied at its actual time.
state = advance(state, 2)
```

`Family.respond(x7)` freshly checks the selected local games and builds an
actual crossing matching when needed. It returns O's legal reply, the
exact occupied sets, and literal remaining defensive components.
`advance(state, x_cell)` continues that defense. An actual O line is
reported as `OWIN`; a full board without an X win is `DRAW`. Virtual O
wins are never used to stop a defensive simulation.

The covered earlier branches may now hand off to this complete family.
Other opening configurations still require their own proofs.
