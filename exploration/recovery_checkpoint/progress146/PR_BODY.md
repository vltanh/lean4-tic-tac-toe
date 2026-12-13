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

The [checkpoint 141 record](https://github.com/vltanh/lean4-tic-tac-toe/blob/e04e001fc63aadad89801c7fa9ca359be5f148ed/exploration/recovery_checkpoint/progress141/STATUS.md) preserves the latest accepted narrow90 result and original discovery007/008 outputs. Earlier accepted-source details and immutable evidence links remain in the [archived progress record](https://github.com/vltanh/lean4-tic-tac-toe/blob/5bc9589fcb2e31be7564d6cdfc93e60d45176288/exploration/recovery_checkpoint/progress142/PR_BODY.md).

## Current work: checkpoint 146

**Primary counter continuation012 is ready to run.** Its [producer and audits](https://github.com/vltanh/lean4-tic-tac-toe/tree/e4f918624f6f5556f5bde46ba99076dcb472d4c5/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery012) use the exact 2,456-row original009 pool over the same 60,395 targets. Root independently recomputed every selected board: **42,947 candidate-covered and 17,448 unknown**, including exact equality of the original unknown bitset. The 28 runtime inputs and complete worker/driver/workflow delta passed review. Two 384-query passes with a new deterministic search order retain the existing timers, fresh native/public admission, process cleanup and export bounds. At most 3,992 rows can result, below the 4,096-row limit. Previous coverage is diagnostic; this remains candidate generation.

**Forced-parent search011 recovered cleanly.** [Original run 49093942304](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49093942304), job 151016504710, completed all ten processes normally. Its unchanged, pre-frozen receiver accepts **5,531/5,772 candidate children, 241 unknowns and 1,376 rows**, with complete candidate books for **24 parents**. The [independent receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/e4f918624f6f5556f5bde46ba99076dcb472d4c5/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery011/recovery001/independent_recovery.json), original log, full 374-member bundle, gzip and finite-candidate file are preserved. The gzip passed exact staged readback. Individual-member preservation continues from that authenticated bundle; no original job is rerun. Discovery010 remains diagnostic only.

**341 additional H6 starts: producer gate succeeded; independent recovery pending.** [Run 49095089967](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49095089967), job 151020148058, completed successfully. Its controller plays O6=30 and delegates all 38,533 legal X7 continuations to the accepted direct H7 child. The exact numeric run/job binding is frozen; original proof outputs remain unread while the blind recovery checker and adversarial fixtures are completed. This source is **not yet accepted**.

**A 26-parent finite ordinary source is being bound.** It combines the 24 complete original011 books with two deeper counter continuations: 28 nodes, 3,104 callbacks and 3,102 terminals, including 216 actual O-win leaves. Fresh native/public verification and the ordinary runtime gate remain required. Candidate counts supply no inherited strategy validity.

## Review and remaining work

Checkpoint 146 adds **29 files in two commits** and launches only discovery012. The public PR head and opening frontier remain unchanged. The [checkpoint145 record](https://github.com/vltanh/lean4-tic-tac-toe/blob/d0f1d6fb8fd3b50112855754e3d721d4ec95f119/exploration/recovery_checkpoint/progress145/STATUS.md) preserves the earlier gate and receiver reviews.

Next work is independent recovery of the 341-root H6 controller, continued search of the primary-counter gaps, cold admission of the 26 finite books, and composition into earlier openings. No whole broad H7 frame, full H6 router, first-move class or concrete Lean instance is complete. **This PR does not claim the ordinary empty-board result.**
