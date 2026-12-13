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

## Current work: checkpoint 156

**The 44-root retiming controller is accepted.** The [original run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49116731396) completed both managed phases normally in **241.214 seconds**. Its frozen [independent recovery](https://github.com/vltanh/lean4-tic-tac-toe/blob/9c0913a61907777e3990c3349bea8e5e26e6dece/exploration/recovered_second_frontier001/root_shared_early0_001/retiming44_adapter002/recovery001/independent_recovery.json) accepts all **4,972 interfaces**: 4,928 to main60, two to the direct source, 20 to finite26 and 22 to finite22. All **88 ordinary full-game fixtures ended in O wins**; all 20 mutation probes were rejected. Exact explicit and no-argument default checks passed with **1,274 and 1,275 inputs**.

The original log was retrieved once, after the numeric source binding, three actual-identity synthetic tests and pre-output review were frozen and read back. All **10 original files (1,484,324 bytes)** and **10 original gzip objects (320,268 bytes)** are preserved with exact text and staged-base64 readbacks. The accepted controller inherits its four exact child boundaries; it does not replay every child certificate.

**Discovery017 and the separate repairs reduce the primary candidate residual from 7,133 to 3,363.** The [original discovery run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49116731435) completed all three managed processes normally and retained **1,194 rows covering 3,251 of its 7,133 targets**. Its second pass stopped at its bounded search budget. The [frozen recovery](https://github.com/vltanh/lean4-tic-tac-toe/blob/9c0913a61907777e3990c3349bea8e5e26e6dece/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery017/recovery001/candidate_recovery.json) accepts partial candidate metadata. All **12 original members (1,111,064 bytes)** and the **150,789-byte original gzip bundle** are preserved; the original log was read once after the actual binding tests and pre-output review.

The [combined candidate audit](https://github.com/vltanh/lean4-tic-tac-toe/blob/9c0913a61907777e3990c3349bea8e5e26e6dece/exploration/recovered_second_frontier001/root_shared_early0_001/primary017_repair_union001/root_review.json) joins those rows with the separate 50-row and cumulative 508-row repair pools. Root independently reproduces **10,065,844 actual matching queries**, the entire original017 residual, all overlap counts and the final residual bytes. The 1,752-row union covers **3,770** of the frozen targets: repairs add **519** beyond017, with **677** overlapping. Together with the unchanged prior 53,262-board candidate corpus, this is **57,032/60,395 candidate-covered positions**, leaving **3,363 unresolved**. These are candidate results; the existing primary cold source remains frozen to its earlier 3,800 rows and 53,262-position domain.

Root also reproduces the [cumulative repair audit](https://github.com/vltanh/lean4-tic-tac-toe/blob/9c0913a61907777e3990c3349bea8e5e26e6dece/exploration/recovered_second_frontier001/root_shared_early0_001/primary_residual_analysis003/root_review.json): all 508 retained rows have fresh local-game checks and an actual crossing witness. Its full residual scan performs **3,259,935 matching queries** and checks **402,924 local states**. Repair003 supersedes repair002; the union uses the original 50 rows and cumulative 508 rows once each.

The [exact broad H7 partition](https://github.com/vltanh/lean4-tic-tac-toe/blob/9c0913a61907777e3990c3349bea8e5e26e6dece/exploration/recovered_second_frontier001/root_shared_early0_001/primary_residual_analysis001/h6_blockers001/partition.json) is disjoint and exhaustive: **186,095 direct + 60,395 primary + 362 alternate + 52 forced + one narrow exception = 246,905 boards**. The [updated earlier-position incidence](https://github.com/vltanh/lean4-tic-tac-toe/blob/9c0913a61907777e3990c3349bea8e5e26e6dece/exploration/recovered_second_frontier001/root_shared_early0_001/primary_residual_analysis001/h6_blockers002/root_review.json) leaves **2,884 of 6,555 H6 starts** with candidate gaps; **3,671** have none, up **1,119** from the previous candidate baseline. These counts do not establish completed H6 controllers. The hardest predecessor, index 131268 with variable pair {20, 100}, still has 100 primary gaps.

## Remaining work

Checkpoint 156 preserves **100 files in two commits** and launches **no workflows**. The public PR head and published opening frontier remain unchanged.

The next gate must freshly verify the frozen 53,262-position primary source, including every one of its 5,912,082 legal counter interfaces. The separate 3,363-target residual guides the next search; the hardest positions need finite continuations or different earlier replies. Complete earlier controllers and the concrete Lean instance remain subsequent obligations.

**The ordinary empty-board outcome remains unresolved, and PR #3 stays open.**
