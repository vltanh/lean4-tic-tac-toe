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

## Current work: checkpoint 144

**Direct ordinary H7 source accepted.** [Original run 49088580528](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49088580528), job 150999666066, attempt 1, completed successfully. The unchanged, previously frozen recovery accepted all 18 original outputs. The [independent receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/053c84302f581238050dd3aa17b2e5104dc29c03/exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_direct_h7_source001/recovery001/independent_recovery.json) binds the exact producer, 186,095 actual-board replies, native matching, all public certificates, the full selector partition, and the 34→38→43→45 proof-input closure.

The producer freshly checked every retained local support and all selected positions. For each of 1,651 supports it exercised a 56-step virtual continuation and the ordinary wrapper's actual O-win/draw termination. Verification took 2,132 seconds at 58,240 KiB reported RSS. Root's recovery independently checks bytes, domains, actual-board bindings and receipt closure; it relies on the successful pinned producer for native/public and later-play execution. Root reproduced nine transport and 37 completion cases before reading the original log once. All original files, manifest and 18 gzip objects are durable; all three binary files and all gzip objects were read back exactly.

**Forced-parent search011.** Discovery010 produced 4,804 candidate-covered children, 968 unknowns and 1,046 supports, but shard3/pass1 hit its log cap. Its [original 377-file record](https://github.com/vltanh/lean4-tic-tac-toe/blob/053c84302f581238050dd3aa17b2e5104dc29c03/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery010/recovery001/independent_recovery.json) remains **DIAGNOSTICS_ONLY**, despite a successful Actions job. All processes were reaped.

The [successor011](https://github.com/vltanh/lean4-tic-tac-toe/tree/053c84302f581238050dd3aa17b2e5104dc29c03/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery011) shortens stdout snapshots while preserving complete report files, admission checks and existing resource caps. Root and independent peer rebuilt the old-seed/010/XY proposal union: **5,264 of 5,772 children**, 508 unknowns, 1,450 packed seed rows and no empty frames. Ten one-node candidate roots are available. The six earlier candidate books and their 666 callbacks remain byte-identical and separate from current admission. Every reused row still requires fresh native/public checks.

**Counter search009.** The [revised bounded search](https://github.com/vltanh/lean4-tic-tac-toe/tree/053c84302f581238050dd3aa17b2e5104dc29c03/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery009) selects all 60,395 remaining primary-counter H8 targets after subtracting the accepted direct H7 domain. It imports 864 proposals. Root reproduced the full parent projection and all 45,304 crop-matching tests: 78 cropped rows add 98 candidates to 15,091 earlier candidates, leaving a conditional 45,206 unknowns. These are search inputs, not completed policies.

**Earlier H6 controller.** The previously checked geometry identifies 341 additional non90 starts and 38,533 interfaces that all reach the now-accepted direct child. A separately checked ordinary H6 wrapper is the next gate. The whole broad H7 frame and H6 router remain incomplete.

## Review and remaining work

Checkpoint 144 adds **524 files in three commits**, preserving the complete original evidence and receivers and launching only discovery009 and discovery011. Root verified both exact code deltas, all runtime input pins, complete seed derivations and matching audits. Independent producer reviews passed. The 011 stdout snapshot bound is 33,410 bytes per shard, below its unchanged 128 KiB process-log cap; bounded interruptions remain UNKNOWN.

The public PR head and opening frontier remain unchanged. Next steps are the 341-root H6 gate, cold admission of finite forced-parent books, completion of the remaining counter/forced continuations, and composition into earlier openings. Lean completion still requires a concrete checked instance. **This PR does not claim the ordinary empty-board result.**
