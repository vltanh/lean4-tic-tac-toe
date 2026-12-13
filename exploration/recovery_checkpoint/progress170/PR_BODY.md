## Goal and current status

Resolve ordinary **5 × 5 × 5 tic-tac-toe** with checked strategies and Lean formalization.

**The empty-board outcome remains unresolved, and no full first-move class is complete. PR #3 remains open.** The public code head is [82ac553e](https://github.com/vltanh/lean4-tic-tac-toe/commit/82ac553eb4abf36be4be70161c848879faa3a5ce). All **13 public CI checks succeeded**; their [metadata snapshot](https://github.com/vltanh/lean4-tic-tac-toe/blob/2edc40e69903b3305f50cc4dc5c8f5508154f265/exploration/recovery_checkpoint/progress170/review/public_ci_metadata.json) is preserved without rereading original logs.

Checkpoint 170 preserves the failed Parent92/94 validation runs, identifies stale row-count defects, and launches three independent continuation jobs. Neither failed controller is accepted.

## Parent92/94: diagnostic evidence and repairs

| Original job | Observed result | Defect identified in frozen source |
| --- | --- | --- |
| [Parent92](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49167411555) | Assembly selected all **104 rows / 330 bindings**. The native phase stopped at the exact equality check between the assembled source and the Python reconstruction. | Two verifier loops still used `range(1,103)`, reconstructing only 102 rows. The native frame counts are already correct. |
| [Parent94](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49167411552) | The native selector failed during assembly. No completed source or assembly record was emitted. | Its C++ parser retained `row_counts{32,35,35}`; the declared 111-row book requires **37/38/36**. The same two verifier loops also need the declared token roster. |

The frozen recovery checkers returned **RECOVERED_DIAGNOSTICS_ONLY** for both originals. Their exact numeric bindings and pre-output synthetic tests were completed before either log was retrieved.

The [Parent92 archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/2edc40e69903b3305f50cc4dc5c8f5508154f265/exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent92_source001/recovery001/archive_delivery.json) retains all 11 original files, including the assembled source bytes and the equality failure. The [Parent94 archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/2edc40e69903b3305f50cc4dc5c8f5508154f265/exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent94_source001/recovery001/archive_delivery.json) retains all four original files and the failed selector invocation.

Separately versioned source002 repairs are being prepared. They will derive the verifier token roster from the declared frame sizes, assert exact row/witness coverage, correct Parent94's native frame counts, and preserve selector stderr before re-raising a failure. **The equality, native certificate and ordinary-game checks remain required.** Failed source001 files remain unchanged.

The H5 bridge for parents 92/94 has a reviewed core using actual-free-cell outer ranks and explicit adapters for the different child state types. Its authority remains unbound until the repaired child sources are accepted.

## Three frozen launches

| Launch | Scope |
| --- | --- |
| Additional **362-root O6=30 H6 controller** | Disjoint from the accepted 5,652 roots. Checks **40,906 first interfaces**, 11 reachable finite entries, 7,652 finite callbacks and 36 fixtures. Three runtime batches, seven phases, 19 exports and **402 default inputs**. Its child premises include the already accepted primary Source004. |
| **H5 X5=37/57 composition** | X5={0,1,60,120,v}, v∈{37,57}, O4={4,31,33,62}, with O5=91. All **230 first replies** route as 134 accepted 2552, 94 accepted 3100 and two narrow90 handoffs. Separately checks **25,990 successor geometries**, 22 fullplay fixtures and 24 mutations. Five phases, 15 exports and **468 default inputs**. |
| **Discovery023** | Searches 390 unresolved positions: **290 regular targets and 100 hard holdouts**. It has 696 hints and 1,849 historical attempts used only for scheduling. Previously tried defenses 20/100 are retried at growth 8, capped at 290 endpoint retries per pass. No prior coverage is imported. |

The ordinary controller launches have exact producer input audits, independent compatibility reviews and frozen recovery checkers. Root reproduced both complete input audits and receiver ports, then passed eight focused recovery cases and three synthetic identity cases for each. The author suites passed **84 +3** cases for the 362 source and **86 +3** for H5 37/57.

Discovery023's timer and admission code remain unchanged from 022. Root reproduced its complete input audit, exact receiver port, **all 98 synthetic cases and three identity cases**. Its metadata checker accounts separately for committed endpoint retries and historical attempts.

All three new jobs still require actual numeric source bindings and actual-ID tests before their original outputs are read. **None is an accepted source at publication.** H5 37/57 is independent of the failed Parent92/94 gates.

## Fresh census and accepted boundary

Root independently reproduced all ten outputs of the [fresh 022 union](https://github.com/vltanh/lean4-tic-tac-toe/blob/2edc40e69903b3305f50cc4dc5c8f5508154f265/exploration/recovered_second_frontier001/root_shared_early0_001/primary022_fresh_union001/root_replay.json), including **1,402,637 fresh matching queries**, all 12 new rows, and the old-row exhaustion against the residual targets.

The primary search partition remains:

**59,975 accepted +30 unaccepted candidates +390 unknown =60,395.**

The 30 candidate hits raise the conditional O6=30 H6 census to **6,033/6,555**. Of these, 5,652 already have accepted wrappers, 362 have accepted child premises but await their new wrapper, and another 19 depend on the unaccepted 30-position batch. These are distinct proof obligations. No conditional census is counted as an accepted controller.

The priority positions 4890 and 114887 remain unresolved; they block H5 parents 39/59. Discovery023 targets the missed earlier-defense searches for those positions. The 100 hard holdouts remain separate from the 290 regular unknowns.

## Results already accepted

[Checkpoint 169](https://github.com/vltanh/lean4-tic-tac-toe/blob/cbef7d8ff28b73ebaa6c1d43a13212c13e928008/exploration/recovery_checkpoint/progress169/PR_BODY.md) records the accepted ordinary **H5 X5=32/34 continuations**, each covering all 115 legal X6 replies after the stated opening, and the accepted **Parent116/XY H6 controllers**. These independent results remain valid.

[Checkpoint 168](https://github.com/vltanh/lean4-tic-tac-toe/blob/245a3ad42ca33cae1d2d5f96f12ef93c823f9300/exploration/recovery_checkpoint/progress168/PR_BODY.md) records **59,975 accepted primary H7 starts** and **5,652 accepted H6 roots in the scoped O6=30 family**. Other early-O6 controllers retain separate domains.

The [published opening frontier](https://github.com/vltanh/lean4-tic-tac-toe/blob/82ac553eb4abf36be4be70161c848879faa3a5ce/ordinary-5x5x5/CURRENT_FRONTIER.md) is unchanged: 12 complete second-X continuations after X1=1/O1=62, 659 thirds with fixed O2={33,62}, and 52,749 fourths under the standard third-O choices, including 425 complete thirds with O3=91.

## Concrete Lean theorem

`FiveCube.Hard131268Early24.nonloss_before_O6` proves nonloss for **X={0,1,20,60,100,120}, O={4,31,33,62,91}, with O to move**, using O6=24. It covers all 113 first replies through 330 certified leaves and proves that X cannot force a win at any finite horizon.

The [fresh public validation](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49154036144) built the whole public `FiveCube` library and audited all five required declarations before publication. The 51 generated Lean files contain 2,964 local proofs. All 22 existing foundation modules were preserved. The only allowed axioms are `propext`, `Classical.choice` and `Quot.sound`.

This remains the concrete local Lean instance published by this work. The new searches and ordinary source gates do not claim a full opening theorem.

## Publication evidence

Checkpoint 170 adds **244 files in two research commits**, with zero modifications to pre-existing research paths. Both failed original logs were retrieved exactly once.

All **15 original gzip objects, 33,231 bytes**, were read back from the staged tree and matched exact byte, SHA256 and Git identities. All **153 previous workflows** are excluded by their push filters. Only the three new workflow files are intended to run; their paths occur first in the change list.

The public PR code head remains 82ac553e. PR #3 remains open while the remaining strategy and formalization obligations are resolved.
