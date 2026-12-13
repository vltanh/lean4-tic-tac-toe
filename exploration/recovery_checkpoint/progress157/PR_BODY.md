## Goal and current status

Resolve ordinary **5 × 5 × 5 tic-tac-toe** with checked strategies and Lean formalization.

**The empty-board outcome remains unresolved. No entire first-move class or concrete Lean instance is complete.** PR #3 stays open.

The [published opening frontier](https://github.com/vltanh/lean4-tic-tac-toe/blob/e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b/ordinary-5x5x5/CURRENT_FRONTIER.md) contains 12 complete second-X continuations after X1=1/O1=62, 659 thirds under fixed O2={33,62}, and 52,749 fourths under standard O3={33,62,91}, including 425 complete thirds with O3=91. These are specified continuations, not a percentage of the full game. The public PR head remains `e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b`; new research evidence is preserved on `research/five-cube-recovery-checkpoint`.

## Accepted local sources

These completed producer gates and independent recoveries concern the exact stated domains. They do not constitute the full opening result or a concrete Lean proof.

| Source | Accepted scope |
| --- | --- |
| Main60 ordinary H7 | 7,160,234 required starts: 7,157,109 direct and 3,125 finite; 3,235 finite nodes and 358,865 callbacks. |
| Main60 ordinary H6 | 253,416 starts and 28,636,008 first interfaces, composed with the completed H7 child. |
| Narrow force30 free-O7 source and H6 controller | 6,441 H7 starts, including the finite exception; 114 H6 starts and 12,882 first interfaces. |
| Narrow90 ordinary H6 controller | 114 starts, 12,882 first interfaces and 222 finite callbacks; all 32 full-play fixtures ended in actual O wins. |
| Broad O6=30 direct ordinary H7 | **186,095 selected starts**, 1,651 retained supports and 45 authenticated default inputs. All 60,810 positions outside the literal domain are rejected. |
| Additional ordinary H6 controller | **341 starts and 38,533 legal first interfaces**, with 55 authenticated default inputs; all 32 full-play fixtures ended in actual O wins. |
| Literal forced H7 source | **26 starts, 28 finite nodes and 3,104 callbacks**, with 65 authenticated default inputs; 757 full-play fixtures ended in 754 O wins and 3 draws. |
| Additional literal forced H7 source | **22 starts, 139 finite nodes and 15,195 callbacks**, with 63 authenticated default inputs; 688 full-play fixtures ended in 685 O wins and 3 draws. |
| Final literal forced H7 source | **Four starts, 36 finite nodes and 3,932 callbacks**, with 50 authenticated default inputs; all 148 full-play fixtures ended in actual O wins. |
| Alternate O7=34 counter source | **362 starts and 40,182 interfaces**, with 39,820 immediate O wins, 362 pure handoffs and 41 authenticated default inputs; all 70 ordinary fixtures ended in O wins. |
| Retiming controller | **44 H6 starts and 4,972 legal first interfaces**, composed with four accepted child sources; all 88 full-game fixtures ended in O wins, with 1,275 authenticated default inputs. |

The [checkpoint 141 record](https://github.com/vltanh/lean4-tic-tac-toe/blob/e04e001fc63aadad89801c7fa9ca359be5f148ed/exploration/recovery_checkpoint/progress141/STATUS.md) preserves the latest accepted narrow90 result and original discovery 007/008 outputs. Earlier accepted-source details and immutable evidence links remain in the [archived progress record](https://github.com/vltanh/lean4-tic-tac-toe/blob/5bc9589fcb2e31be7564d6cdfc93e60d45176288/exploration/recovery_checkpoint/progress142/PR_BODY.md).

## Current work: checkpoint 157

**The frozen primary counter source is ready for its original verification run.** Its [prelaunch review](https://github.com/vltanh/lean4-tic-tac-toe/blob/c9ee2e6b4e4bfb8311efb90a045ce9240b218614/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source001/review/root_prelaunch_review.json) binds the literal **53,262-start H7 domain**, 3,800 candidate rows and 3,761 retained supports. The gate must freshly check **5,912,082 legal counter interfaces**: 5,858,820 immediate O-win deviations and 53,262 forced pure handoffs. Python separately exercises the forced handoff and one O-win sample for every root; it does not claim to enumerate all 110 deviations per root.

The [frozen producer](https://github.com/vltanh/lean4-tic-tac-toe/blob/c9ee2e6b4e4bfb8311efb90a045ce9240b218614/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source001/producer_delivery.json) has 61 phases, including 30 public-support batches and 27 runtime batches. Completion requires all 132 original files, 97 aggregate receipt inputs and 99 no-argument default inputs. Root independently checks every selected matching, all four deterministic data files, all batch digests, the 33 static inputs and the exact launcher changes. Public/runtime batches explicitly use verifier-only authenticated caching; strict original hooks are required at phase boundaries, guards and defaults.

The [independent recovery](https://github.com/vltanh/lean4-tic-tac-toe/blob/c9ee2e6b4e4bfb8311efb90a045ce9240b218614/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source001/recovery001/receiver_delivery.json) is frozen before source output. All **20 transport tests and 38 semantic tests** pass, along with a full synthetic 132-file decode/manifest/stream/receipt pipeline. Root also reproduces the transport port and tests an independent complete packet and false cache claim. Synthetic packets establish receiver behavior; native/public validity still requires the original producer run.

**The hardest H6 position now has a concrete alternative search using O6=24.** For X6={0,1,20,60,100,120}, the [input audit](https://github.com/vltanh/lean4-tic-tac-toe/blob/c9ee2e6b4e4bfb8311efb90a045ce9240b218614/exploration/recovered_second_frontier001/root_shared_early0_001/primary_residual_analysis001/hard_pair_early24_001/root_review.json) checks 112 direct X7 targets and two pure virtual books with 109 targets each. The special X7=90 requires O7=30; the two books then use counter endpoints 32 and 34 through the existing general-counter theorem. Fresh donor checks cover **180/330 targets**, leaving **150**: 103 direct, 46 in the first virtual book and one in the second.

The [bounded search](https://github.com/vltanh/lean4-tic-tac-toe/blob/c9ee2e6b4e4bfb8311efb90a045ce9240b218614/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_discovery001/producer_delivery.json) uses two passes, with per-frame search budgets of 170/120/60 seconds and query caps of 128/64/16. Every admitted seed must pass fresh native matching and public checks. The [blind receiver](https://github.com/vltanh/lean4-tic-tac-toe/blob/c9ee2e6b4e4bfb8311efb90a045ce9240b218614/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_discovery001/recovery001/receiver_delivery.json) passes **32 full-pipeline synthetic tests** and independent compatibility review. A completed candidate route would still require a separate ordinary controller gate; no bounded ordinary tree is fabricated for the general two-book counter.

A [separate obstruction](https://github.com/vltanh/lean4-tic-tac-toe/blob/c9ee2e6b4e4bfb8311efb90a045ce9240b218614/exploration/recovered_second_frontier001/root_shared_early0_001/primary_residual_analysis001/hard_pair001/root_review.json) explains why one later continuation was abandoned. For its 194 fixed endpoint boards, the specified flat plane-support/crossing-pair certificate needs at least **108, 108 or 109 cells**, depending on axis, while only **107** are free. Root reproduces the 50,000 small-support checks and all 4,096 capacity-table entries. This excludes that certificate form for those boards, not an ordinary strategy.

**Repair004 removes 26 further primary candidate gaps.** Its [independent replay](https://github.com/vltanh/lean4-tic-tac-toe/blob/c9ee2e6b4e4bfb8311efb90a045ce9240b218614/exploration/recovered_second_frontier001/root_shared_early0_001/primary_residual_analysis004/peer_review.json) checks 16 additional XY-closed rows, 32,877 local states and 53,639 matchings. The primary candidate residual is now **3,337**, with **57,058/60,395 positions candidate-covered**. These additions leave **3,687 of the 6,555 H6 starts** without candidate gaps and 2,868 still blocked. They do not enlarge the frozen 53,262-position source or establish completed H6 controllers.

The [2,552-root H6 controller core](https://github.com/vltanh/lean4-tic-tac-toe/blob/c9ee2e6b4e4bfb8311efb90a045ce9240b218614/exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_subset2552_controller001/core_delivery.json) is also preserved as a reviewed draft. Its census has **288,376 interfaces**: 255,831 direct, 32,313 primary, 222 alternate, one finite26, seven finite22 and two narrow-special handoffs. Finite4 is bound but unused. The primary source's accepted 99-input boundary, the final authority and the execution gate remain pending.

The accepted 44-root retiming controller and exact discovery017 archives remain documented in [checkpoint 156](https://github.com/vltanh/lean4-tic-tac-toe/blob/1115a24c3d3fe0f9fab2d1cd5195402cb5db82d4/exploration/recovery_checkpoint/progress156/STATUS.md).

## Remaining work

Checkpoint 157 preserves **143 files in two commits** and launches exactly the primary source gate and hard-position candidate search. Neither new run is accepted by this checkpoint. Each original log remains unread until its numeric source binding, actual-identity synthetic tests and pre-output review are frozen and read back.

The separate 3,337-target residual guides the next discovery. Complete earlier controllers, the remaining opening classes and the concrete Lean instance remain subsequent obligations. The public PR head and published opening frontier are unchanged.

**The ordinary empty-board outcome remains unresolved, and PR #3 stays open.**
