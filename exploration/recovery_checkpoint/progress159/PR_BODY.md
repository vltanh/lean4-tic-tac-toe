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

## Current work: checkpoint 159

**The hardest H6 position now has candidate coverage for all 330 required replies.** For X6={0,1,20,60,100,120} against O5={4,31,33,62,91}, the alternative O6=24 has 112 direct X7 cases and two 109-entry virtual continuation books. The [original bounded search](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49125344967) recovered **316/330 targets with 94 rows**; its [independent receipt and original archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/b342e81bbbf96cd057af72069bc95062fa839ae7/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_discovery001/recovery001/preservation_delivery.json) preserve that result without upgrading its scope.

A [reproducible repair packet](https://github.com/vltanh/lean4-tic-tac-toe/blob/b342e81bbbf96cd057af72069bc95062fa839ae7/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_discovery001/repair001/delivery.json) supplies 11 additional rows, closing all 14 gaps. Independent root replay reconstructs every repair from its archived donor and checks **all 105 rows, all 525 local games, 1,117,490 local states and all 330 selected targets**. The [complete candidate union](https://github.com/vltanh/lean4-tic-tac-toe/blob/b342e81bbbf96cd057af72069bc95062fa839ae7/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_discovery001/repair001/complete_union.json) contains 34 direct rows, 33 rows in the virtual-X32 book and 38 in the virtual-X34 book.

The special X7=90 requires O7=30, followed by the two-book counter on endpoints 32 and 34. The [theorem-to-runtime map](https://github.com/vltanh/lean4-tic-tac-toe/blob/b342e81bbbf96cd057af72069bc95062fa839ae7/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_discovery001/repair001/theorem_runtime_map.json) identifies 2 endpoint adoptions, 73 common first replies and 36 unequal first replies; all 3,960 corresponding next-X safety checks pass. Later common-reply histories are not exhausted by that census. The controller must maintain both virtual books and decrease the actual number of free cells; a shallow handoff limit is not assumed. **Fresh ordinary controller verification and a concrete Lean LocalBook construction are still required.**

**The 53,262-start primary O7=32 source remains accepted**, as recorded in [checkpoint 158](https://github.com/vltanh/lean4-tic-tac-toe/blob/ffabd02c70fd732f2f4e5eae896677e8c6d8e9ca/exploration/recovery_checkpoint/progress158/STATUS.md). Its original 61-phase gate checked 5,912,082 native interfaces, with 3,761 public certificate fixtures and an exact 99-input default boundary. The reviewed 2,552-root H6 composition can now use that accepted dependency; its own original gate remains pending.

**The next residual search prioritizes earlier H6 closures.** Its [frozen producer](https://github.com/vltanh/lean4-tic-tac-toe/blob/b342e81bbbf96cd057af72069bc95062fa839ae7/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery018/producer_delivery.json) targets exactly **3,337 residual H8 positions**, ordered by the earlier H6 branches they would complete, with the 100 hard-pair targets last. It imports no prior coverage and treats all 619 support masks as hints. Two passes allow at most 512 queries each, with explicit time, memory, journal and export limits.

The [independent receiver](https://github.com/vltanh/lean4-tic-tac-toe/blob/b342e81bbbf96cd057af72069bc95062fa839ae7/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery018/recovery001/receiver_delivery.json) passes 50 synthetic tests. Root reproduces the exact 16 worker changes, the 48 receiver substitutions and the complete input audit, and runs complete, all-unknown and wrong-source pipeline tests. Its [prelaunch review](https://github.com/vltanh/lean4-tic-tac-toe/blob/b342e81bbbf96cd057af72069bc95062fa839ae7/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery018/review/root_prelaunch_review.json) keeps all results candidate-only. Actual numeric source identity and three additional identity-bound tests will be frozen before any original output is read.

## Remaining work

Checkpoint 159 preserves **108 added files in two commits**, changes no existing file and launches only discovery018. The original hard24 gzip was read back from the staged commit byte-for-byte; the original log was retrieved once.

The primary candidate frontier remains **57,058/60,395 covered, with 3,337 gaps**; the hard24 alternative is a separate earlier route. The 3,687 conditionally clear and 2,868 blocked H6 starts are candidate incidence counts, not completed controllers. Complete the ordinary compositions, earlier opening branches and concrete Lean instances.

**The ordinary empty-board outcome remains unresolved, and PR #3 stays open.** The public PR head and published opening frontier remain unchanged.
