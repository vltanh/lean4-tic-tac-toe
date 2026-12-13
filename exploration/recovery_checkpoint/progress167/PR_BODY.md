## Goal and current status

Resolve ordinary **5 × 5 × 5 tic-tac-toe** with checked strategies and Lean formalization.

**The empty-board outcome remains unresolved, and no full first-move class is complete. PR #3 remains open.** The public branch now contains a cleanly compiled, axiom-audited Lean nonloss theorem for one difficult H6 position, at [`82ac553eb4abf36be4be70161c848879faa3a5ce`](https://github.com/vltanh/lean4-tic-tac-toe/commit/82ac553eb4abf36be4be70161c848879faa3a5ce).

The [published opening frontier](https://github.com/vltanh/lean4-tic-tac-toe/blob/82ac553eb4abf36be4be70161c848879faa3a5ce/ordinary-5x5x5/CURRENT_FRONTIER.md) remains 12 complete second-X continuations after X1=1/O1=62, 659 thirds with fixed O2={33,62}, and 52, 749 fourths under the standard third-O choices, including 425 complete thirds with O3=91. The newly published local theorem does not increase those opening counts.

Earlier accepted ordinary sources and their scopes are documented in [checkpoint 166](https://github.com/vltanh/lean4-tic-tac-toe/blob/3f494cf43d537b4936b33868d2b672115a3592f9/exploration/recovery_checkpoint/progress166/PR_BODY.md). They include the accepted 2,552-root H6 controller, the hard O6=24 controller, two Parent106/XY controllers, and **59, 450 accepted primary H7 starts**.

## Checkpoint 167: concrete Lean proof published

The [fresh public validation](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49154036144) and [independent recovery](https://github.com/vltanh/lean4-tic-tac-toe/blob/df922b9523baabfb71a112573ee93ab03dc9c3ff/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_public_validation001/recovery001/recovered_receipt.json) accepted the exact detached candidate before its public ref was advanced.

`FiveCube.Hard131268Early24.nonloss_before_O6` proves nonloss for **X={0,1,20,60,100,120}, O={4,31,33,62,91}, with O to move**, using O6=24. It covers all 113 first replies through 330 certified leaf continuations and proves that X cannot force a win at any finite horizon.

The exact public commit has **56 changes: 53 additions and three reviewed replacements**. It includes all 51 accepted Lean source files, 2, 964 local proofs, the certificate manifest and explanatory note, plus the aggregate import, compiler and CI changes. All **22 existing foundation modules** remain unchanged.

The isolated validation built the whole public `FiveCube` library from fresh project outputs and audited all five required declarations. Its recorded generated-declaration count is **22,478**; the only allowed axioms are `propext`, `Classical.choice` and `Quot.sound`. All three managed phases succeeded. The build took 1,639.45 seconds and peaked at 2,345,668, 608 bytes of process-group RSS.

The [archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/df922b9523baabfb71a112573ee93ab03dc9c3ff/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_public_validation001/recovery001/archive_delivery.json) preserves all five original evidence files, the original compressed stream, exact numeric source binding and independent recovery. Root retrieved the original log once, checked the frozen receiver, read back the archived gzip, then advanced the public branch under a fresh lease to the exact validated commit. This is a concrete theorem for the stated position; the full opening theorem is still required.

## Parent116: all candidate obligations found

The [Parent116 discovery](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49154036094) recovered **330/330 candidate bindings with zero unknowns**, using 102 retained rows: 32 direct, 35 in the first virtual book and 35 in the second. All five managed processes completed normally and all present journals were checked.

The canonical H6 index is 211436, with X6={0,1,20,60,116,120} and proposed O6=104. Its XY image is 133737, with X6={0,1,60,96,100,120} and O6=24; both have O5={4,31,33,62,91}.

The [36-file archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/df922b9523baabfb71a112573ee93ab03dc9c3ff/exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent116_discovery001/recovery001/archive_delivery.json) preserves the original evidence. The discovery remains candidate-only. Its separate ordinary controller and counter gate are being prepared.

## Five frozen continuation launches

| Launch | Exact scope and remaining gate |
| --- | --- |
| Additional H6 controller | **3, 100 roots**, disjoint from accepted 2,552, with **350, 300 first replies** and eight completed child sources. The cold composition gate has 20 bounded batches, 34 finite entries, 82 fixtures and 35 mutation probes; its default boundary is 391 inputs. |
| Primary source004 | **525 new starts**, disjoint from accepted 59,450:469 discovered in 020 and 56 in 021. The new cold gate checks418 selected supports,58, 275 native interfaces, four public batches and one runtime batch. Nine phases/28 exports;47 default inputs. |
| Discovery022 | **420 target positions**, comprising320 queryable regular targets and 100 held-out hard targets. It carries919 previous attempts only as scheduling data; coverage starts empty, all admission is fresh, and the current journal remains capped at 1, 024 records. |
| Earlier parent92 | Starts with 248/330 freshly checked candidate bindings and 82 gaps. Canonical H6 index 100272 and its XY partner133391 are the two unresolved H6 branches under X5=92. |
| Earlier parent94 | Starts with 228/330 freshly checked candidate bindings and 102 gaps. Canonical H6 index 107497 and its XY partner133562 are the two unresolved H6 branches under X5=94. |

Every package has frozen producer and receiver inputs, exact code-port review, bounded resource contracts and synthetic recovery tests. Original outputs will be read only after actual run/job metadata is bound and checked. These launches are not accepted sources at publication.

The independent H5 incidence review checks all 230 X6 interfaces and 25, 764 O30/X7 interfaces for parents 92/94. Parent92 needs 96 accepted 2, 552 handoffs, 16 pending 3, 100 handoffs, one accepted narrow90 handoff and the two new earlier-defense branches. Parent94 needs 85,27, one and two respectively. Neither depends on the525 Source004 candidates. Fresh H5 composition remains required after its child sources complete.

## Fresh census and next closure

Root independently reproduced all 11 outputs of the021 union, including **1,589, 993 fresh matching queries**. The primary search domain now partitions into **59, 450 accepted +525 unaccepted candidates +420 unknown =60,395**. The resulting **6,014/6, 555 conditional H6** count is a candidate census, not an accepted controller count.

The next concrete H5 gate targets X5=32 and 34, whose child premises are already accepted. Parents37/57 become available through the pending 3,100-root controller;92/94 also require their earlier-defense sources. The larger opening obligations remain explicit.

Checkpoint 167 adds **336 files in three research commits**, with no changes to pre-existing research paths. Both newly archived original gzip objects (**46, 801 bytes**) were read back from the staged tree and checked against exact byte, SHA256 and Git identities. All **144 old workflows** were checked against the complete change set; none is triggered. The five new workflow files occur within the first 300 changed paths.

**The empty-board game remains unresolved. PR #3 remains open.**
