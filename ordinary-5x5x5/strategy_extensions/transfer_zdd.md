# Symbolic coverage of transferred support certificates

**Later result:** the complete fixed-32 family is now proved in
[normal_transfer](../normal_transfer/README.md). This note preserves the
exact result for the earlier frozen support pool. Its 59,194 gaps are
historical pool omissions, not unresolved positions in that complete family.

This experiment changes the normal handoff's fixed X cell from 57 to 32.
The fixed marks are

\[
X_0=\{1,32,93,120\},\qquad
O_7=\{0,4,31,33,62,91,124\}.
\]

The question is whether existing local support games, with new transversal
matchings, cover every nonwinning position `X0 ∪ D` with four variable X cells.
It is a late-position coverage question; a positive result would still need
an opening controller reaching these positions.

## Certificate transfer

A support certificate allocates disjoint local slice games and pairs of free
cells to all remaining transverse lines. Its local game proof depends only
on the O marks and the selected support cells. Changing X marks outside these
supports does not change those games. The transverse matching can then be
recomputed with the changed free-cell set.

This is more flexible than a residual-game isomorphism: the local target
systems are reused without mapping the whole board, and their transversal
resources may be reassigned. Small local changes can replace just one slice's
game. Every resulting certificate is independently checked by the existing
local-game verifier and the exact matching reduction.

For each template, the matching reduction produces an allowed variable set
`A` and Hall quotas `(N_i, q_i)`. Precisely the variable sets satisfying

\[
D\subseteq A,\qquad |D\cap N_i|\le q_i\text{ for every }i
\]

are accepted. The base pool has 21,136 such domains. It omits old supports
that intersect the new fixed X mark or have no transversal matching.

## ZDD complement invariant

`transfer_zdd.cpp` stores a family of sets as a zero-suppressed decision
diagram. Terminal 0 is the empty family and terminal 1 is `{∅}`. A node
`(v, lo, hi)` denotes the sets in `lo`, together with the sets obtained by
adjoining `v` to a set in `hi`. Child variables are strictly larger than `v`.
Nodes are interned by this triple, and a node with `hi=0` is replaced by `lo`.

The initial diagram is the family of all four-subsets of the 114 variable
cells, with completed X lines removed. For each support domain, the checker:

1. restricts the current uncovered family to subsets of `A`;
2. restricts that subfamily to all its Hall quotas;
3. subtracts the resulting covered subfamily from the uncovered family.

Induction on the processed domains proves that the remaining diagram is
exactly their uncovered complement. The recursive operations use the node
semantics directly; neither move histories nor individual four-subsets are
enumerated. Counts are obtained by adding the two child counts. Witnesses
follow paths to terminal 1.

The hard allocation limit is two million nodes. Between domains, garbage
collection retains only the uncovered root. If an operation reaches the
limit, the checker collects and retries that domain once; a second failure
reports `node_cap`, not a coverage result.

## Measured result and limitation

For the base pool and the first 14 repaired templates:

| Quantity | Result |
| --- | ---: |
| Nonwinning four-subsets | 6,672,864 |
| Support domains | 21,150 |
| Covered four-subsets | 6,433,668 |
| Uncovered four-subsets | 239,196 |
| Final uncovered nodes, including terminals | 158,575 |
| Peak allocated nodes, including garbage | 1,529,814 |
| C++ coverage time | 94.7 s |

Examples of uncovered variable sets are `{2,3,8,13}`, `{2,3,8,75}`, and
`{2,3,11,17}`. The Python wrapper independently checks the emitted witnesses
against every processed domain and all completed-line exclusions.

This pool therefore does **not** establish the full changed-base normal
family, and does not establish a new opening strategy. The exact complement
makes that limitation explicit.

The C++ self-test independently enumerates only small universes (at most
11 variables). It passed 2,100 family comparisons and 858,858 membership
checks, including quotas, exclusions, garbage collection, witnesses, and
explicit allocation-cap recovery.

These are intermediate measurements. The reproducible frozen experiment
below additionally includes the 20 certificates closing the forced-57
family and the two new source pools.

## Expanded-pool experiment

The upstream commit `c48e29e6f0b2e1fc33a050f9f90f5754add80f27` published
complete conditional normal families with fixed cells 121 and 122. Their
support masks can be reinterpreted at fixed cell 32 by exactly the same
transfer rule. This retained 18,646 supports from the 121 family and 15,768
from the 122 family. Their local games were independently rechecked; their
Hall components again had at most 18 lines, with no unsupported component.

The union of the original base pool, all 34 repair domains, and these two
reinterpreted pools gives the following exact result:

| Quantity | Result |
| --- | ---: |
| Support domains | 55,584 |
| Covered nonwinning four-subsets | 6,613,670 |
| Uncovered nonwinning four-subsets | 59,194 |
| Final uncovered nodes, including terminals | 45,370 |
| Peak allocated nodes, including garbage | 1,529,814 |
| C++ coverage time | 108.5 s |

The first two uncovered sets remain `{2,3,8,13}` and `{2,3,11,17}`. Thus
even the combined pools do not establish the complete fixed-32 family.
The report and SHA-256-bound inputs are recorded in
`transfer_zdd_32_expanded_result.json` and
`transfer_zdd_32_expanded_manifest.json`. Later experimental repairs are
excluded from this frozen result.

### Reproduce from compact repository inputs

From the repository root:

```sh
python ordinary-5x5x5/strategy_extensions/transfer_reproduce.py
```

The script reads the existing `normal_eight/table.json.gz`, the two existing
`normal_expansion/pair_1_121.json.gz` and `pair_1_122.json.gz` pools, the
1,012-byte `transfer_repair_supports.json`, and the compact forced-57
certificate. It checks their input hashes, regenerates all 55,584 Hall
domains, independently checks every retained local game, and compares the
four regenerated domain files with their frozen hashes. It then rebuilds
the ZDD from the complete four-subset universe and checks the exact gap.

All generated domain files and both native executables live in a temporary
directory. No generated domain file, saved diagram, discovery script,
coverage array, prebuilt binary, or external Python package is needed.
Requirements are Python 3, a C++20 compiler, and Linux resource limits.
The verifier limits its address space to 512 MiB, and the ZDD additionally
enforces the two-million-node cap.

`--domains-only` checks all input hashes, local games, and regenerated
domain hashes while explicitly skipping the ZDD phase. This is useful
when reproducing the input construction separately; it does not report a
fresh coverage count. `--report PATH` writes the freshly recomputed result
when the full pipeline is run.
