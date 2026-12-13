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
| Primary O7=32 counter source | **53,262 selected H7 starts and 5,912,082 native counter interfaces**, with 3,761 public certificate fixtures and 99 authenticated default inputs. |
| Retiming controller | **44 H6 starts and 4,972 legal first interfaces**, composed with four accepted child sources; all 88 full-game fixtures ended in O wins, with 1,275 authenticated default inputs. |

The [checkpoint 141 record](https://github.com/vltanh/lean4-tic-tac-toe/blob/e04e001fc63aadad89801c7fa9ca359be5f148ed/exploration/recovery_checkpoint/progress141/STATUS.md) preserves the latest accepted narrow90 result and original discovery 007/008 outputs. Earlier accepted-source details and immutable evidence links remain in the [archived progress record](https://github.com/vltanh/lean4-tic-tac-toe/blob/5bc9589fcb2e31be7564d6cdfc93e60d45176288/exploration/recovery_checkpoint/progress142/PR_BODY.md).

## Current work: checkpoint 158

**The 53,262-start primary counter source is now accepted.** The [original run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49125344953) passed all **61 phases** in 1,374.212 seconds, with peak recorded RSS of 92,064 KiB. The [independent recovery](https://github.com/vltanh/lean4-tic-tac-toe/blob/c9cd2a27cd8c28127ad774f0a7c8ebdb7cc8eb1e/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source001/recovery001/accepted_recovery.json) accepts the exact original producer records and the completed **99-input default boundary**.

The native gate checks **5,912,082 actual interfaces**: 5,858,820 immediate O-win deviations and 53,262 forced pure handoffs. Python separately executes **106,524 counter callbacks**: one forced handoff and one O-win deviation per selected root. All 3,761 retained certificates receive fresh public checks and fixtures. The verifier uses authenticated caching inside the public/runtime phases; original hooks and input identities are checked at phase boundaries, guards and defaults. This does not claim a strict full-file hash check at every callback.

The [preservation delivery](https://github.com/vltanh/lean4-tic-tac-toe/blob/c9cd2a27cd8c28127ad774f0a7c8ebdb7cc8eb1e/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source001/recovery001/preservation_delivery.json) contains all **132 original logical files (16,589,557 bytes)**, their **142 original gzip objects (2,583,883 bytes)**, the exact original manifest, the single retrieved original log, the producer receipt and accepted default map. Every logical file was read back exactly; all 142 original gzip objects were also fetched from the staged commit as base64 and matched byte-for-byte. Numeric source identity, three actual-identity synthetic tests and a [pre-output review](https://github.com/vltanh/lean4-tic-tac-toe/blob/c9cd2a27cd8c28127ad774f0a7c8ebdb7cc8eb1e/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source001/recovery001/root_preoutput_review.json) were frozen before the sole original-log retrieval.

The accepted domain remains the literal **53,262 positions out of 246,905 raw H7 positions**. The broader residual search remains separate: 57,058/60,395 primary positions have candidate coverage, leaving 3,337 candidate gaps. The 3,687 conditionally clear H6 starts and 2,868 blocked H6 starts are candidate incidence counts, not completed controllers.

The next integration is the reviewed **2,552-root H6 controller**, which has 288,376 first interfaces across seven accepted child sources. Its missing primary dependency is now available; final authority binding, independent recovery and the original controller gate are next. The O6=24 alternative for the hardest H6 root is also being developed separately.

## Remaining work

Checkpoint 158 preserves **286 added files in two commits**, changes no pre-existing file and launches no workflow. The original primary run is accepted only for its stated local domain.

Complete the H6 compositions and residual branches, extend the earlier opening frontier, and construct the concrete Lean instances. The public PR head and published opening frontier remain unchanged.

**The ordinary empty-board outcome remains unresolved, and PR #3 stays open.**
