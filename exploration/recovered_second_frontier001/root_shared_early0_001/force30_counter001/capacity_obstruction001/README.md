# Fixed force30 endpoint certificate obstruction

The two fixed endpoint replies cannot produce a flat five-slice certificate accepted by the public checker. Every axis needs more than the 111 free cells on a board with seven X marks and seven O marks.

| Final O set | Axis 0 | Axis 1 | Axis 2 |
|---|---:|---:|---:|
| {4,30,31,32,33,62,91} | 114 | 114 | 116 |
| {4,30,31,33,34,62,91} | 114 | 114 | 116 |

This excludes the 224 endpoint targets in the proposed force30 counter decomposition. The bound depends only on O and the number of X marks, so fixing additional X coordinates cannot evade it. It does not exclude another O7 reply, a finite response book, another pure-defense representation, or an ordinary-game strategy.

## Why the count is necessary

A flat certificate reserves one support H in each of five disjoint planes. The public local checker must defend every live planar line intersected with its plane's H. It also assigns two distinct spare cells to every live crossing line. Those spare cells lie outside every H and every occupied cell.

The existing exhaustive planar-template checker examines every support of size below a claimed lower bound. For each such support it finds a Maker attack: immediate singleton targets, forced replies on two-cell targets, and at most two initial general Maker moves. Its success applies to every adaptive defender policy on those supports, not only sampled or catalogued masks. Explicit cell permutations carry the checked live target families to each required actual plane.

For axes 0 and 1, the five lower bounds are 13,8,12,13,16. The 8-cell term comes directly from four pairwise-disjoint live rows, each requiring at least two support cells. The other terms use explicit exhaustive-template embeddings. Their sum is 62; 26 crossing lines require 52 more cells, totaling 114.

For axis 2, the plane lower bounds total 58 and 29 crossing lines require 58 more cells, totaling 116. Neither final O set already wins, so the public OWIN certificate alternative is unavailable.

## Exact evidence

report.json pins the existing completed planar-template receipt and all seven of its inputs. Every input's bytes, Git blob identity, and SHA256 were independently checked against the checkpoint 125 tree. The needed template IDs are 0,9,11,14,18,21.

independent_review.json supplies explicit row/column permutations and optional transpose maps for every required plane pattern. derive.js reconstructs all 109 cube lines and all 224 actual endpoint positions, checks each embedding as equality of complete live target families, and recomputes all six capacity totals. That derivation was executed in V8. It contains no inference from Finder's UNKNOWN results and does not use the coarse 3×min row/column formula.

No new native minimax run or Lean kernel execution is claimed. The previously completed exhaustive-template receipt is an explicit premise. To repeat the expensive premise checks, use the pinned diagnosis/verify_bounds.py; to repeat only this derivation, evaluate derive.js and call its returned derive(table, receipt, review) function with the pinned planar table, template receipt, and independent review.

The earlier 112-cell search-formula ledger is superseded by this stronger, explicitly witnessed 114/114/116 derivation. The force30 pure225 assembler remains held because its fixed endpoint inputs cannot be supplied in this representation.
