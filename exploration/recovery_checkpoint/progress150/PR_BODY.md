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

## Current work: checkpoint 150

**Primary counter search 014 completed cleanly.** [Run 49103601045](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49103601045) completed all three processes normally. Its [independent receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/d63ed2d8cd378ceb7ad21e5d154066958aaeb050/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery014/recovery001/independent_recovery.json) records **50,509/60,395 candidate-covered positions, 9,886 gaps and 3,290 retained rows**. Root ran all 40 synthetic receiver cases and three actual-binding cases before the single original-log retrieval. All 13 original members (1,792,737 bytes), log, bundle and gzip are preserved; text and staged gzip readbacks are exact.

The 30-second import slices stopped at 2,509/2,924 rows. Comparing authenticated residual bitsets finds **2,210 newly covered positions and 1,303 earlier positions absent from this run**. The proposed union would cover **51,812 positions, leaving 8,583 gaps**. This is a metadata comparison; fresh union matching and compaction are in progress. Four public-check UNKNOWN events remain explicit and supply no admissions.

**Focused six-parent search 015 is ready to run.** Its [reviewed producer](https://github.com/vltanh/lean4-tic-tac-toe/blob/d63ed2d8cd378ceb7ad21e5d154066958aaeb050/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery015/README.md) retains 198 H8 proposals and 58 current/XY H9 proposals. Root independently reproduced 626/666 direct targets, 36/40 counter targets, all 4,360 counter interfaces and 4,320 actual O9 wins. The remaining four counter cells are parent753/{100,119} and parent123740/{20,99}.

H8 remains import-only with 30-second frames and 20-second import slices. H9 uses 60-second frames, 128 queries per pass and a three-second native query cap. Four shards hold 2/2/1/1 parent pairs; the largest nominal shard is 180 seconds under the unchanged 210-second watchdog. All 29 runtime inputs, 27 worker edits and unchanged public-check/admission code are checked by root and peer review. The frozen receiver passed all **55 root synthetic tests**; its actual numeric binding will be frozen before output access.

## Remaining work

Checkpoint 150 adds **70 files in two commits**. Only discovery015 is newly triggered; the public PR head and opening frontier are unchanged.

Search013's twelve completed candidate books and four earlier retiming books remain preserved unchanged. Six more completed books are needed before implementing and cold-validating the complete22 source, followed by the 44-start retiming controller. Both composition plans are preserved as plans only.

The existing alternate005 pool adds no proposals on the 10,793-position012 residual; its assessment is archived. Four additional forced parents outside the retiming22 scope and the broader counter frontier also remain under investigation.

No full H6 router, first-move class or concrete Lean instance is complete. **This PR does not claim the ordinary empty-board result.**
