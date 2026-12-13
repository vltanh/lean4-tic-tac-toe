## Goal and current status

Resolve ordinary **5 × 5 × 5 tic-tac-toe** with checked strategies and Lean formalization.

**The empty-board outcome remains unresolved, and no full first-move class is complete. PR #3 remains open.** The public code head is [82ac553e](https://github.com/vltanh/lean4-tic-tac-toe/commit/82ac553eb4abf36be4be70161c848879faa3a5ce), containing the compiled local Lean theorem described below.

Checkpoint 169 accepts **two complete ordinary fifth-move continuations in the current remaining branch**, plus the Parent116 and XY ordinary sixth-move controllers. It launches the already completed Parent92/94 candidate books through their ordinary-game gates.

The [published opening frontier](https://github.com/vltanh/lean4-tic-tac-toe/blob/82ac553eb4abf36be4be70161c848879faa3a5ce/ordinary-5x5x5/CURRENT_FRONTIER.md) remains **12 complete second-X continuations** after X1=1/O1=62, 659 thirds with fixed O2={33,62}, and 52,749 fourths under the standard third-O choices, including 425 complete thirds with O3=91. The new local results do not yet increase those opening counts.

## Accepted: complete H5 continuations for X5=32 and 34

The [original H5 composition job](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49162762467) and its [frozen recovery checker](https://github.com/vltanh/lean4-tic-tac-toe/blob/7efdf0730a973a4d2f6ef6ce4d090842fbc2a408/exploration/recovered_second_frontier001/root_shared_early0_001/h5_endpoint32_34_controller001/recovery001/recovered_receipt.json) accepted both roots:

- **X5={0,1,32,60,120}, O4={4,31,33,62}**, with O5=91.
- **X5={0,1,34,60,120}, O4={4,31,33,62}**, with O5=91.

For each root, all **115 legal X6 replies** are routed to accepted H6 children: 114 use the O6=30 controller and one uses narrow90. Across the two roots, the gate checked **230 runtime first interfaces** and separately enumerated **25,990 next-move geometric interfaces**.

All five managed phases completed. The four full ordinary-game fixtures ended in O wins, all 16 mutation probes were rejected, and the strict public entry was used for every valid runtime callback. The composition checks its own routing and runtime obligations against frozen, previously accepted child sources. Its exact default boundary contains **372 inputs**.

The [35-file archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/7efdf0730a973a4d2f6ef6ce4d090842fbc2a408/exploration/recovered_second_frontier001/root_shared_early0_001/h5_endpoint32_34_controller001/recovery001/archive_delivery.json) preserves all 15 original exports, their 15 original gzip objects, the numeric source binding and the independent recovery. The gate took 42.97 seconds with peak RSS 115,124 KiB.

This closes the stated local H5 roots. The full H5 router and the opening strategy remain incomplete.

## Accepted: Parent116 and its XY image

The [Parent116 ordinary source job](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49162762449) and [independent recovery](https://github.com/vltanh/lean4-tic-tac-toe/blob/7efdf0730a973a4d2f6ef6ce4d090842fbc2a408/exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent116_source001/recovery001/recovered_receipt.json) accepted two H6 roots, both with O5={4,31,33,62,91}:

| Root | X6 | O6 |
| --- | --- | --- |
| Canonical 211436 | {0,1,20,60,116,120} | 104 |
| XY 133737 | {0,1,60,96,100,120} | 24 |

The source binds **102 support rows and 330 pure continuations per orientation**, with 226 H7 first interfaces across the two roots. Its canonical initial counter split is two endpoint, 65 equal and 44 unequal cases. It checks 4,796 canonical pending callbacks, including 4,752 actual O-win deviations, and 111 ordinary fixtures in each orientation. The rank uses the actual number of free cells; it is not a uniform two-round handoff claim.

All six managed phases and 22 original exports were recovered. The default boundary contains **43 inputs**. The [49-file archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/7efdf0730a973a4d2f6ef6ce4d090842fbc2a408/exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent116_source001/recovery001/archive_delivery.json) preserves the original text and compressed evidence. The source took 125.36 seconds with peak RSS 31,960 KiB.

This is an accepted ordinary controller. It does not add a newly generated concrete Lean instance.

## Two new ordinary-game launches

The earlier searches recovered complete candidate books for both parents. The new gates now test their ordinary counter behavior and complete child continuations.

| Launch | Frozen scope |
| --- | --- |
| Parent92 and XY | H6 indices **100272/133391**, 104 support rows, 330 bindings per orientation, 434 mirrored certificate checks. Canonical initial counter split 2/63/46. |
| Parent94 and XY | H6 indices **107497/133562**, 111 support rows, 330 bindings per orientation, 441 mirrored certificate checks. Canonical initial counter split 2/61/48. |

Both gates have six phases, 22 exports and 43 default inputs. Root reproduced their full producer audits and exact receiver ports, then passed eight focused recovery tests and three synthetic identity tests per gate. Each full receiver suite passed all **94 distinct cases**, with three identity cases. Producer/receiver peer reviews are frozen.

One inherited Parent94 negative test addressed a row that changed frames in the new support roster. Its helper was corrected to select the actual H9 frame; all four production modules remained unchanged. The exact helper delta, completed test slices and root replay of the corrected case are retained.

Actual run/job metadata must still be frozen and checked before either new original output is read. These launches are not accepted sources at publication.

Passing these gates would supply the two missing earlier-defense H6 branches under X5=92 and under X5=94. Each fifth-move continuation still needs its own composition gate, including an explicit adapter for the earlier-defense state and rank conventions.

## Accepted domain and next work

[Checkpoint168](https://github.com/vltanh/lean4-tic-tac-toe/blob/245a3ad42ca33cae1d2d5f96f12ef93c823f9300/exploration/recovery_checkpoint/progress168/PR_BODY.md) records the accepted 525-start primary source and additional 3,100-root O6=30 controller. The accepted totals remain:

- **59,975 primary H7 starts**: 53,262 + 6,188 + 525.
- **5,652 H6 roots in the scoped O6=30 family**: 2,552 + 3,100. Other early-O6 controllers retain separate domains.
- Primary search partition: **59,975 accepted +30 unaccepted candidates +390 unknown =60,395**.

The additional 362-root H6 plan has accepted child premises and an exact fresh incidence check, but its new ordinary wrapper remains pending. H5 parents 37/57 can now be composed from accepted child sources; parents 9/29 additionally need four roots each from the 362 extension. Parents 39/59 still depend on the unresolved priority positions 4890/114887.

The 30 latest search hits remain candidates until their separate source gate runs. The 100 held-out hard positions remain distinct from the 290 regular unknowns.

## Concrete Lean theorem on the public branch

`FiveCube.Hard131268Early24.nonloss_before_O6` proves nonloss for **X={0,1,20,60,100,120}, O={4,31,33,62,91}, with O to move**, using O6=24. It covers all 113 first replies through 330 certified leaf continuations and proves that X cannot force a win at any finite horizon.

The [fresh public validation](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49154036144) built the whole public `FiveCube` library and audited all five required declarations before publication. The 51 generated Lean files contain 2,964 local proofs. All 22 existing foundation modules were preserved; the only allowed axioms are `propext`, `Classical.choice` and `Quot.sound`. The independent validation and public Lean Action CI succeeded. One other pre-existing public composition CI job was still running at this checkpoint.

## Publication evidence

Checkpoint 169 adds **221 files in two research commits**, with zero changes to pre-existing research paths. Each newly recovered original log was retrieved exactly once after the frozen numeric binding and actual-ID tests passed.

All **37 original gzip objects, 221,682 bytes**, were read back from the staged tree and matched exact byte, SHA256 and Git identities. All **151 existing workflows** were checked against the complete change set and are excluded. The two new workflow paths occur first in the changed-path list.

The public PR code head remains 82ac553e. This checkpoint publishes the newly accepted local evidence and launches the two earlier-defense validation jobs.
