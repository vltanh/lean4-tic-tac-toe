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

The [checkpoint 141 record](https://github.com/vltanh/lean4-tic-tac-toe/blob/e04e001fc63aadad89801c7fa9ca359be5f148ed/exploration/recovery_checkpoint/progress141/STATUS.md) preserves the latest accepted narrow90 result and original discovery 007/008 outputs. Earlier accepted-source details and immutable evidence links remain in the [archived progress record](https://github.com/vltanh/lean4-tic-tac-toe/blob/5bc9589fcb2e31be7564d6cdfc93e60d45176288/exploration/recovery_checkpoint/progress142/PR_BODY.md).

## Current work: checkpoint 155

**All 52 forced parents in the broad O6=30 H7 frame now have accepted local sources.** The final [source003 run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49114982359) completed all eight managed phases normally in **182.765 seconds**. Its frozen [independent recovery](https://github.com/vltanh/lean4-tic-tac-toe/blob/c8ee95c24dd7b487464eacdaaaea48140b507a02/exploration/recovered_second_frontier001/root_shared_early0_001/forced_h7_finite_source003/recovery001/independent_recovery.json) accepts exactly parents 39460, 122063, 124058 and 169583: **36 nodes, 3,932 callbacks and 3,900 leaves**, comprising 444 pure leaves and 3,456 actual O wins. All 148 ordinary full-game fixtures ended in O wins. The 49-input explicit and 50-input no-argument default constructors passed.

The original log was retrieved exactly once, after the numeric source binding and its three synthetic identity tests were frozen and read back. All **24 original files (283,827 bytes)** and **24 original gzip objects (51,810 bytes)** are preserved with exact text and staged-base64 readbacks, together with the original manifest, receipt and accepted default map. This closes the four remaining forced-parent source obligations; it does not close the whole H7 frame or an opening class.

**The complete retiming44 composition is ready for its own cold gate.** The [final producer](https://github.com/vltanh/lean4-tic-tac-toe/blob/c8ee95c24dd7b487464eacdaaaea48140b507a02/exploration/recovered_second_frontier001/root_shared_early0_001/retiming44_adapter002/launch_delivery.json) binds the four completed child sources and their exact 843/45/65/63-input default maps. Root reproduces the 963-path child union, all **4,972 first handoffs** and the 88-fixture plan. Its exact parent closure is **1,271 initial → 1,273 receipt → 1,274 explicit → 1,275 default inputs**. The permanent main60 restore roster binds 293 original gzip objects and excludes all 167 reconstructed logical paths from pre-restore requirements. Core, gate, launcher, transport and receiver have independent reviews. All 63 author synthetic receiver cases pass; root independently passes 21 focused transport, role/depth, mutation, terminal and default cases. The [root review](https://github.com/vltanh/lean4-tic-tac-toe/blob/c8ee95c24dd7b487464eacdaaaea48140b507a02/exploration/recovered_second_frontier001/root_shared_early0_001/retiming44_adapter002/review/root_launch_review.json) records the boundaries. No completed44 source is claimed before the actual run and original-output recovery.

**Discovery017 now targets exactly the 7,133 unresolved primary H8 positions.** The [frozen package](https://github.com/vltanh/lean4-tic-tac-toe/blob/c8ee95c24dd7b487464eacdaaaea48140b507a02/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery017/launch_delivery.json) imports **zero prior coverage rows**. Its 406 previous masks are search hints only; the prior 53,262-board candidate coverage stays separate. Two bounded passes allow at most 512 queries each, 1,024 attempt records and 2,052 current rows. The public/native admission and stop/reap code are unchanged. Root reproduces all 28 runtime pins, 16 worker edits and 64 receiver edits. Author, peer and root each pass all 50 synthetic recovery cases. Numeric bindings and actual-ID tests will be frozen before either new run's original log is read.

## Remaining work

Checkpoint 155 adds **161 files in two commits** and launches only **retiming44 and discovery017**. The public PR head and published opening frontier remain unchanged.

Root also replays the [full primary compaction audit](https://github.com/vltanh/lean4-tic-tac-toe/blob/c8ee95c24dd7b487464eacdaaaea48140b507a02/exploration/recovered_second_frontier001/root_shared_early0_001/primary_residual_analysis001/compaction/root_review.json): 3,800 retained rows preserve exactly **53,262/60,395 candidate-covered positions and 7,133 gaps**, with every positive witness rechecked and every zero exhausted in 331,102 matching queries. These rows are now the fixed corpus for a separate cold primary source under preparation.

A separate [50-row repair packet](https://github.com/vltanh/lean4-tic-tac-toe/blob/c8ee95c24dd7b487464eacdaaaea48140b507a02/exploration/recovered_second_frontier001/root_shared_early0_001/primary_residual_analysis001/repair/root_review.json) supplies **110 additional candidate bindings**, yielding 7,023 gaps if unioned. Root reproduces its local recurrence and crossing audit with no UNKNOWN. These proposals remain separate from017's frozen target mask and require native/public validation.

No full H6 router, first-move class or concrete Lean instance is complete. **The ordinary empty-board outcome remains unresolved, and PR #3 stays open.**
