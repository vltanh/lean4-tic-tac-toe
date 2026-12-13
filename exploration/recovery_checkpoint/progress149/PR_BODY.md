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

The [checkpoint 141 record](https://github.com/vltanh/lean4-tic-tac-toe/blob/e04e001fc63aadad89801c7fa9ca359be5f148ed/exploration/recovery_checkpoint/progress141/STATUS.md) preserves the latest accepted narrow90 result and original discovery007/008 outputs. Earlier accepted-source details and immutable evidence links remain in the [archived progress record](https://github.com/vltanh/lean4-tic-tac-toe/blob/5bc9589fcb2e31be7564d6cdfc93e60d45176288/exploration/recovery_checkpoint/progress142/PR_BODY.md).

## Current work: checkpoint 149

**Focused search 013 completed cleanly.** [Run 49100488736](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49100488736) completed all ten processes. Its [independent receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/89cf426a9b45185aaa3290840ad550282800553f/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery013/recovery001/independent_recovery.json) records **112/117 counter continuations, 535 retained rows and 12 complete candidate parents**. Those books contain 9,725 callbacks and still need cold ordinary-source validation.

Five counter gaps remain: parent 753 at cells 100/119 and parent 123740 at 20/87/99. Four other parents stopped before completing their three-second H8 import slices, leaving 47 additional direct continuations unchecked. Their import cursors are 25/37, 27/34, 25/37 and 28/34; no H8 proposal was rejected or hit the public-check limit. The combined result has **52 unresolved replies across six parents**.

Root reproduced all 47 receiver tests and three actual-binding cases before one original-log retrieval. All **218 original members / 948,493 bytes**, the log, bundle, gzip and [36-file candidate index](https://github.com/vltanh/lean4-tic-tac-toe/blob/89cf426a9b45185aaa3290840ad550282800553f/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery013/recovery001/candidate_file_index.json) are preserved. Text readbacks and the 165,473-byte gzip’s staged base64 readback are exact.

**Primary counter search 014 is ready to run.** The [producer](https://github.com/vltanh/lean4-tic-tac-toe/blob/89cf426a9b45185aaa3290840ad550282800553f/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery014/README.md) freshly imports **2,924 compact rows**, down from 3,540, on the unchanged 60,395-target domain. Root independently checked the final pool across every target: **49,602 covered positions and the exact same 10,793 unknown bits**, using 2,111,637 matching queries. The [root census](https://github.com/vltanh/lean4-tic-tac-toe/blob/89cf426a9b45185aaa3290840ad550282800553f/exploration/recovered_second_frontier001/root_shared_early0_001/primary012_compaction001/root_census.json) records this direct replay.

Two passes of 288 queries give a conservative maximum of 4,080 supports, including interruption allowance, below the unchanged 4,096 cap. All 28 runtime inputs, six worker edits and the input audit are checked. Admission, public timers and process handling remain unchanged. The frozen receiver passed all 40 root tests; its real run/job binding will be frozen before output access.

## Remaining work

Checkpoint 149 adds **283 files in two commits**. Only discovery 014 is newly triggered; the public PR head and opening frontier are unchanged.

The next focused continuation will finish deferred H8 imports, exchange current H9 rows under XY symmetry, and search the remaining hard cells. The 12 completed candidate books and four earlier retiming books are preserved for the complete 22-parent source and subsequent 44-start controller.

The broader counter frontier and opening/formal proof remain unfinished. No full H6 router, first-move class or concrete Lean instance is complete. **This PR does not claim the ordinary empty-board result.**
