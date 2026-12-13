# Discovery018 fresh candidate union

The exact archived discovery018 pool adds 1,667 candidates to the previous coverage, reaching **58,725 of 60,395 primary targets** with **1,670 unresolved targets**. These remain proposals pending the appropriate fresh source admission.

`derive_union.js` authenticates every raw input and rechecks all 7,133 targets outside the unchanged 53,262-target base. It separately reproduces the previous 1,752-row pool, Hall004 additions and the original018 residual. It checks actual crossing matchings for each board, adds exact XY images, and retains witness rows plus their XY partners. The result contains 2,314 rows from 2,864 distinct input rows; every retained row has a fresh actual crossing witness. The deterministic replay performs 14,769,865 matching queries.

The original018 rows already provide the same selected coverage as their XY closure. They match 2,649 of the 7,133 targets: 982 overlap earlier coverage and 1,667 are new. Hall004 and the previous union jointly cover 3,796. The fresh combined union covers 5,463; adding the unchanged 53,262 base gives 58,725. The 1,670-bit residual is exactly the archived018 unknown mask (SHA256 `84f55be42c6883e8a61576d51b7c3099aeb045220edc46858d27ed00e5b20d25`). It has 847 XY orbits. All 100 targets containing both variable cells 20 and 100 remain.

The audit records individual witnesses, every retained row's witness, source overlap flags and residual geometry. All residual boards are quiet: maximum live-X counts are 1 for 30 boards, 2 for 1,176 and 3 for 464. H6 incidence and search priorities are a separate derivation from the literal residual mask.

## Reproduction

Fetch the exact UTF-8 blobs in `references.json`; preserve original newlines and verify every byte/hash pin. Build the already pinned utility helper, then call `derivePrimary018Union(u, refs)` with the named raw input strings. Its `candidates` and `audit` strings must match both output pins. The fresh matching kernel verifies a concrete crossing assignment on every positive result and exhausts the applicable row sets on every negative result.

## Scope

No original job-log endpoint was read here. Only immutable archived Git inputs were used. This replay does not re-run native or Python public admission, or the planar local games. It does not modify or expand the frozen primary source, and does not claim an ordinary opening strategy or a Lean instance. Previous candidate selectors are not used to decide a matching result. The prior 53,262 coverage is retained as its separate immutable premise; the current replay covers exactly its 7,133-target complement.
