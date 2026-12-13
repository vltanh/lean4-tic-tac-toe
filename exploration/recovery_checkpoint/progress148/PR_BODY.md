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

## Current work: checkpoint 148

**The literal 26-parent ordinary source is accepted.** [Original run 49097804769](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49097804769), job 151028733656, completed all 30 phases in 523.64 seconds. Its [independent recovery receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/5905fd4e5dfedb56c31c8c30343fac4ae9e8d477/exploration/recovered_second_frontier001/root_shared_early0_001/forced_h7_finite_source001/recovery001/independent_recovery.json) accepts 28 finite nodes, 3,104 callbacks and 3,102 terminals: 2,886 pure leaves and 216 actual O wins.

The gate freshly checked every crossing matching and public certificate, replayed every finite callback, exercised mutation rejection and real default constructors, and completed **757 ordinary test games: 754 O wins and 3 full-board draws**. Root independently reconstructed the geometry and all four assembled files, read the complete receiver, and passed all 44 synthetic cases using the frozen source binding before retrieving the original log once. The unchanged receiver binds the exact 31→35→63→64/65 input closure.

All **68 original files / 816,180 bytes**, the original log and restoration manifest, and **68 gzip objects / 181,313 bytes** are preserved in the [archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/5905fd4e5dfedb56c31c8c30343fac4ae9e8d477/exploration/recovered_second_frontier001/root_shared_early0_001/forced_h7_finite_source001/recovery001/preservation_index.json). Every original text file passed exact readback; every gzip object passed exact base64 readback at the staged commit. No proof or original job was rerun.

**Focused retiming search 013 is ready for cold execution.** The [18-parent producer](https://github.com/vltanh/lean4-tic-tac-toe/blob/5905fd4e5dfedb56c31c8c30343fac4ae9e8d477/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery013/README.md) targets 1,998 actual H8 positions and 117 selected counter continuations. It imports 494 H8 and 74 H9 proposal rows. Fresh independent matching reproduces 1,881 direct candidates and 83 counter candidates, leaving **34 counter targets in six parents** before native admission. All imported rows must pass fresh native and public checks.

The [retiming geometry](https://github.com/vltanh/lean4-tic-tac-toe/blob/5905fd4e5dfedb56c31c8c30343fac4ae9e8d477/exploration/recovered_second_frontier001/root_shared_early0_001/retiming44_continuation001/README.md) checks 44 earlier starts and all 4,972 first interfaces. Of these, 4,928 can reuse the accepted main60 controller. The 44 exceptional interfaces comprise two accepted direct cases, 20 cases in the newly accepted finite source, four additional complete candidate books and 18 parents assigned to search 013. This is a route toward a complete 44-start controller; the composition is not yet accepted.

For each selected counter, the finalizer restores the actual move order and checks all 109 opponent replies: 108 permit an immediate ordinary O win, and the remaining reply needs the H9 continuation. Root reproduced all 12,753 such interfaces and 12,636 O wins, the full seed/target derivation and exact producer changes. Search remains bounded to two passes over four shards, with fresh admission and explicit unknowns.

**The broader primary counter search remains partial.** The accepted recovery of [original search 012](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49096232331) preserves 49,602 candidate-covered targets out of 60,395, with **10,793 unknowns**. A separate compact continuation is being prepared; it grants no additional strategy validity.

## Review and remaining work

Checkpoint 148 adds **199 files in two commits**: 196 independently checked evidence and producer files, followed by three progress documents. Only the new discovery 013 workflow is triggered. The public PR head and published opening frontier remain unchanged.

The remaining work includes completing and validating the 22 exceptional retiming children, composing the 44-start controller, resolving the broader counter frontier and completing the opening/formal proof. No whole broad H7 frame, full H6 router, first-move class or concrete Lean instance is complete. **This PR does not claim the ordinary empty-board result.**
