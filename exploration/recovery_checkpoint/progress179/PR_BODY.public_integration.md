## Status

The ordinary **5×5×5 game remains unresolved**. PR #3 is open and unmerged. No complete first-move class or empty-board result is claimed.

### Public Lean results

PR #3 now contains [commit070076c](https://github.com/vltanh/lean4-tic-tac-toe/commit/070076c597aa1afeeb16bad3fa11d9f3d53c2f05), adding **150 kernel-checked H7 defenses**. `FiveCube.Primary006H7.family_before_O7` proves nonloss for every finite horizon from each literal position in its `admitted` list. X7 contains {0,1,60,120}; O6={4,30,31,33,62,91}, and the defense chooses O7=32.

The exact original bundle compiled 46 modules and audited 27,367 declarations, including all six required entry declarations. It contains 3,589 local proofs. The public addition has 45 generated family modules, the reusable one-endpoint lemma and the audit script:47 Lean files. Their bytes match the accepted original archive. All22 foundations are unchanged. The only allowed axioms are `propext`, `Classical.choice` and `Quot.sound`. [Proof scope and reproduction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/ordinary-5x5x5/FiveCube/Primary006H7/README.md) · [Accepted recovery](https://github.com/vltanh/lean4-tic-tac-toe/blob/b076f2ab6197a2217a5b9ca335c51c5b36032698/exploration/recovered_second_frontier001/root_shared_early0_001/primary006_h7_lean001/recovery003/recovered_receipt.json)

The normal PR CI is pending on this new public head. The exact isolated source build and its axiom audit already passed. The previous public head passed all13 checks.

The earlier `FiveCube.Hard131268Early24.nonloss_before_O6` theorem remains unchanged: X6={0,1,20,60,100,120}, O5={4,31,33,62,91}, O6=24;113 first replies,330 leaves and2,964 local proofs. Both results concern later-game positions. No complete first-move class or empty-board result follows.

### Research checkpoint 178

Two new launches are ready; **neither is accepted from preparation tests**.

**Nine shared families:** 18 before-O6 defenses for families 41,61,64,79,81,84,93,121,123, using O6=104 canonically and O6=24 after XY symmetry. The 540 supports cover 2,970 family bindings on 2,862 shared boards. The gate checks 540 pure fixtures, 999 canonical and 999 mirrored ordinary counter fixtures, 18 phases, 46 exports and the 55-input default. The memory cap remains 245,760 KiB.

The candidate-frame loader and expected-file pin comparison were corrected before launch. The producer's 101-group/136-replacement port and receiver's 33-group/60-replacement port reproduce exactly. Independent peer review, all 49 author failure cases, all three synthetic identity cases and nine root-selected cases passed. Actual cold execution remains required. These alternate-O6 defenses add nothing to fixed-O6=30 coverage. Seven H5 continuations—41,61,64,81,93,121,123—need later parent execution. [Root review](https://github.com/vltanh/lean4-tic-tac-toe/blob/05a29aea891c8a93a50133d267e5a9f82e312314/exploration/recovery_checkpoint/progress178/review/shared9_root_scoped_review.json)

**Four exceptional reply-dependent books:** 452 literal callbacks on 449 distinct boards across one degree-one and one degree-two frame. Fourteen freshly checked seed rows cover 147 boards and 149 callbacks, leaving 302 boards and 303 callbacks. Producer and receiver ports, independent peer review, 48 author cases and nine root-selected cases passed. The bounded search remains candidate-only. Its earlier 113-child forced branch and deeper 6,327-board alternative remain separate. [Root review](https://github.com/vltanh/lean4-tic-tac-toe/blob/05a29aea891c8a93a50133d267e5a9f82e312314/exploration/recovery_checkpoint/progress178/review/exceptional_root_scoped_review.json)

The Shared44 diagnostic also corrects 27 stale bundle counts from unchanged literal gap sets. Historical totals remain 505 shared / 564 family gaps; the later family44 candidate is excluded from that snapshot.

### Accepted result from checkpoint 177


**The additional 52-root H6 controller is accepted.** Its original execution checked 5,876 interfaces, 2,594 forced handoffs and 2,594 corresponding OWIN samples. Six finite entries contain 14 nodes, 1,538 callbacks and 1,530 terminals. All 30 full-play fixtures ended in an actual O win; all 45 mutation probes passed. Five phases, 15 original exports and the 475-input default closure passed the frozen receiver. Runtime was 94.26 seconds with peak RSS 91,164 KiB. All 15 original gzip objects were read back exactly from the staged tree. [Receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/1f53da14d97a5d97f99a82175ef08105f5403a17/exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional52_controller001/recovery001/recovery_receipt.json)

| Accepted scope | Accepted | Remaining |
|---|---:|---|
| Targeted primary H7 family | 60,191 of 60,395 | 204 targets: 104 regular and 100 hard |
| Fixed-O6=30 H6 family | 6,250 of 6,555 | 305 roots |
| H5 moves after X4={0,1,60,120}, O4={4,31,33,62} | 12 of 117 | 105 fifth moves |
| Opening after X1=1, O1=62 | 12 second-X moves in 6 of 46 classes | 111 physical moves in 40 classes |

The accepted H5 moves are **9,29,32,34,37,39,47,57,59,92,94,107**, choosing O5=91. Some unresolved moves require another response. The opening accounting still includes 659 third moves and 52,749 standard fourth moves; no opening class has been added by this checkpoint.

### Checkpoint 177 execution work

| Run | Frozen scope and acceptance obligation |
|---|---|
| H5 moves 40/80 | 230 first replies, 25,990 next interfaces, 229 distinct H6 children and 92 full-play fixtures. Geometry, runtime, four fixture batches and guards passed, but final aggregation exceeded the unchanged memory cap. No complete controller is accepted; a memory-lifetime repair and fresh run are required. |
| Discovery025 | Searches the 104 regular residual targets while retaining all 204 unresolved targets. It admits 1,934 masks only as untrusted hints, with a 32 KiB hint cap and 1,024-query journal cap. Results remain candidates until freshly checked and accepted by an ordinary source. |
| Primary006 Lean repeat003 | Accepted compiled 150-position family from run49205149534, now integrated into the public PR head. Its exact sources, standard-axiom audit and gzip readback passed. The older interrupted intake remains unaccepted and its endpoint remains retired from retrieval. |

The [40/80 run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49205149614), [Discovery025 run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49205149620) and [Lean repeat](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49205149534) have exact run/job/head/workflow bindings and three identity tests per run frozen before original-output access. The 40/80 producer binding, receiver port and selected failure cases were independently replayed. Discovery025 input and receiver ports and all 29 focused cases were replayed. Their immutable reviews are included in this checkpoint.

**Discovery025 is recovered as a clean partial candidate result.** It returned 34 retained rows covering 34 of the 204 residual targets, leaving 170 uncovered (70 regular and 100 hard). The archive preserves all 12 original members, 493,379 raw bytes, 594 attempt records and 34 positive records. Its 54,142-byte gzip was read back exactly from the staged tree. The log was requested once and immediately journaled. These candidates still need fresh local-game/matching replay and ordinary-source acceptance; accepted coverage remains 60,191. [Receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/52b766208274d121fb7a99a21bb94095dcd5a876/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery025/recovery001/recovered_receipt.json)

The accepted Lean repeat preserves the public basis, all 36 inputs, 22 foundations, theorem scope and resource limits. Fresh compilation and the six-declaration standard-axiom audit passed. The original endpoint for the interrupted intake will not be requested again. Future originals are immediately committed to a separate intake journal before decoding. [Interruption record](https://github.com/vltanh/lean4-tic-tac-toe/blob/1f53da14d97a5d97f99a82175ef08105f5403a17/exploration/recovered_second_frontier001/root_shared_early0_001/primary006_h7_lean001/recovery002/intake_interruption.json)

The 40/80 run's aggregate peak was302,656KiB against the245,760KiB cap. All18 diagnostic files and18 original gzip objects are preserved. The repair targets constructor cleanup and sequential receipt processing; it preserves the mathematical scope and limit. [Failure archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/b076f2ab6197a2217a5b9ca335c51c5b36032698/exploration/recovered_second_frontier001/root_shared_early0_001/h5_pair40_80_controller001/recovery001/archive_index.json)

### Further candidates

**A missing leaf for family44:** a targeted search found O7=24, axis2 and five slice masks for X7={0,1,20,40,44,60,120}, O6={4,31,33,62,91,104}. Independent replay reconstructed the mask origins, checked all five local games over 3,587 states and checked the crossing-line matching. This remains a candidate until its ordinary source and later H5 compositions pass execution. It could support H5 moves44/84. A separate family2 search reached its 20,000-matching cap without a hit; that is not an impossibility result. [Audit](https://github.com/vltanh/lean4-tic-tac-toe/blob/1f53da14d97a5d97f99a82175ef08105f5403a17/exploration/recovered_second_frontier001/root_shared_early0_001/shared44_tiny_leaf_screen001/candidate_audit.json)

**Exceptional reply-dependent books:** deeper analysis covers 549 of 6,327 boards without completing any of its 113 books. A separate alternative O6=20 route for H5=90 has 14 of 113 seed branches. No ordinary strategy is admitted from either analysis.

### Why six was easier for this method

The [six-cube proof outline](https://github.com/vltanh/lean4-tic-tac-toe/blob/82ac553eb4abf36be4be70161c848879faa3a5ce/README.md#proof-outline) reaches positions whose surviving lines can be defended on disjoint components. Five has shorter winning lines, and some remaining branches exceed the cell capacity of the flat decompositions used so far. That excludes a particular certificate construction; reply-dependent defenses remain possible and are the focus of the current searches.

See [checkpoint status](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress178/STATUS.md), [accepted scope](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress178/review/accepted_scope.json) and [launch contracts](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress178/review/launch_readiness.json).
