# Published-source reuse at row cuts

**Theorem.** From every one of the 44,630 stated cuts, O can win or establish
a permanent full-board defense by **O9**, against every later legal X move.
The full default gate has passed, with fresh source games and matchings.

The conditional continuation starts **after X7 and before O7**.
Write `K={4,33,62,91}`. The following domains use seven distinct X cells,
six distinct O cells, and no overlap:

| O6 | Required X cells | Additional condition | Exact roots |
|---|---|---|---:|
| `K+{0,121}` | `{1,120,124}` | X owns 122 and at least one of 123, 37, 57 | 18,985 |
| `K+{0,122}` | `{1,120,121,124}` | X owns 123, 37, or 57; or owns 3 and either 67 or 87 | 19,204 |
| `K+{0,123}` | `{1,120,121,122,124}` | None | 6,441 |

A permanent defense need not end the game by O9. The statement does not assert a strategy for every
row-cut position, every earlier opening history, or the empty board.

## Full replay

From the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/row_public_reuse_verify.py \
  --report row-public-reuse-report.json
```

The default gate uses Python's standard library and a C++20 compiler. It
freshly solves the planar games and reconstructs a crossing matching at
every entry of the eleven relevant `first_diagonal` tables. It also runs
the full public `forced_fifth121` and `forced_fifth_neighbors` gates,
including their complete ninth-round books. No discovery library, saved
truth value, or incoming coverage-completeness flag is accepted as proof.

The separate native composition checker reads those same original masks
and coverage entries. It enumerates all canonical cuts and every ordinary
continuation to a table or literal guard, checking actual occupied sets,
legal replies, and exact colex token bindings. Its target census separately
enumerates the full raw row domains and proves that the displayed predicates
equal the transported source union.

`--geometry-only` omits all certificate bindings and source games.
`--binding-only` checks actual source bindings and adapter executions but
omits the full source proofs. Both modes print `PARTIAL` and write
`complete:false`; neither is the complete gate. Python optimized mode is
rejected explicitly. The verifier limits address space to 512 MiB, bounds
the exact-game caches, and restores shared cache entry points and the prior
soft resource limit on exit.

## The sources and their move order

For `h` in 121, 122, 123, let
`Fh={1,120,121,122,123,124}−{h}`. The published forced-fifth source first
plays O5=h. Two subsequent X moves can be ordered so that its O6=0 reaches
exactly the actual occupied set at the stated row cut. Its actual O7 reply
and later controller then apply. No additional hypothetical O stone is
introduced.

For the other roots, set `F={1,57,120,124}`. The expanded canonical
`first_diagonal` cut domains are:

| O6 | Fixed X7 base | Arbitrary additional X cells |
|---|---|---:|
| `K+{0,122}` | `F` | 3 |
| `K+{0,121}` | `F+122` | 2 |
| `K+{0,123}` | `F+121+122` | 1 |

Their dispatcher checks whether 31 occurs **anywhere in X7**. If so, it
blocks the live line through 31 by taking the first free cell in 83, 5, 109 and uses
the matching published collision family. The122/5 case continues through
the three complete corner O9 tables.

If 31 is free, O normally takes 31 and enters a normal H8 table. A current
four with another hole occurs only in the 122 domain. All 48 such roots
are exactly the published guard domain: O7 blocks the hole; X8=31 uses
the literal guard; every other X8 exchanges the forced source O8 block
with actual O7. The final X and O sets are identical to the source table
entry. The geometry excludes an intervening X win.

The canonical 122 domain has 52 current-four roots: three collision roots,
one whose hole is 31, and the 48 outside guards. The 121 and 123 canonical
domains have no current four. Every displayed target row cut is quiet.

Four line-preserving motions transport these canonical sources: identity,
x/y exchange, the common coordinate-rank permutation `(0,3,2,1,4)`, and
their composition. The checker regenerates all 109 lines, checks each
motion and its inverse, and checks all 1,500 elementary support-bit mappings
for the constructive certificate adapter.

## Constructive interface

```python
from strategy_extensions.row_public_reuse import Family, start_cut, advance

family = Family()
reply, node = start_cut(x7, o6, family)
# Play reply. For each subsequent actual X move:
reply, node = advance(node, x_move, family)
family.close()
```

Stop the short controller on `handoff` or `OWIN`. Every returned permanent
certificate is freshly checked at its actual occupied sets. The helper
`FirstDiagonalFamily.start_cut(x7,o6)` exposes the larger canonical cuts
above; it has no assumption about when 31 was played.

Source files are unchanged. All source and proof-code hashes are recorded
before and after the gate, and a change during replay rejects the run.

## Recorded full replay

The frozen report is `row_public_reuse_verified.json`. The complete run
finished in 266.457 seconds with 142,464 KiB peak Python RSS. It checked:

- 31,627,890 exact table-response bindings and all 48 literal guard bindings;
- all 44,630 actual entry calls and 7,550 terminal adapter calls;
- all 48 guard parents across their 111 legal X8 moves;
- all 20 relevant actual ninth-round books and all 1,500 support transports;
- 75,917 exported original allocation rows across 8,105,401 source-table
  positions, with fresh local games and matching proofs, plus the full
  forced-row dependency gates.

An independent read-only audit found no timing or transport defect. All
three Python entry modules also rejected optimized execution. No new native
search results or unpublished certificate files are used.
