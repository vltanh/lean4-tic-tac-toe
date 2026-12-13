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
| Accepted H6 subset controller | **2,552 roots and 288,376 first interfaces**, including 32,535 forced counter handoffs; 337 authenticated default inputs, 30 ordinary O-win fixtures and 30 mutation probes. |
| Hardest H6 position, O6=24 | **All 113 legal first replies**, 105 admitted supports and 330 leaf bindings; 43 authenticated default inputs. The 111 ordinary full-game fixtures contain 110 O wins and one draw. |
| Retiming controller | **44 H6 starts and 4,972 legal first interfaces**, composed with four accepted child sources; all 88 full-game fixtures ended in O wins, with 1,275 authenticated default inputs. |

The [checkpoint 141 record](https://github.com/vltanh/lean4-tic-tac-toe/blob/e04e001fc63aadad89801c7fa9ca359be5f148ed/exploration/recovery_checkpoint/progress141/STATUS.md) preserves the latest accepted narrow90 result and original discovery 007/008 outputs. Earlier accepted-source details and immutable evidence links remain in the [archived progress record](https://github.com/vltanh/lean4-tic-tac-toe/blob/5bc9589fcb2e31be7564d6cdfc93e60d45176288/exploration/recovery_checkpoint/progress142/PR_BODY.md).

## Current work: checkpoint 165

This checkpoint launches the **two-parent ordinary controller**, preserves the completed discovery021 output and freezes exact numeric recovery bindings for the two verification jobs already launched. It adds no accepted source or concrete Lean theorem. The detailed repair history and fresh 59,919-position candidate union are preserved in [checkpoint164](https://github.com/vltanh/lean4-tic-tac-toe/blob/c231420d159206c147b3f4465c0b617bf5dac38c/exploration/recovery_checkpoint/progress164/PR_BODY.md).

### Complete candidates for two earlier-defense positions

The [parent106 ordinary producer](https://github.com/vltanh/lean4-tic-tac-toe/blob/6e41ace9f2a0a38d9f4f5ffc921ef1eace35c253/exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent106_source001/review/launch_delivery.json) covers these exact H6 positions, with O5={4,31,33,62,91}:

| H6 index | X6 | O6 |
| --- | --- | --- |
| 158351 | {0,1,20,60,106,120} | 104 |
| 131292 | {0,1,46,60,100,120} | 24 |

The second position is the XY reflection of the first. Its controller stores the exact issued canonical state and projects the actual board, moves, terminal status and remaining-cell rank. The state registry and seals reject substituted, nested or cyclic states. Both controllers check the actual X move before replying; virtual O wins do not prematurely stop a pure-game continuation.

The 102 original candidate rows supply **330 bindings per root**. Root independently reproduces the complete input audit: all 32 input identities, 21 fresh basis-path readbacks, 152 exact producer edit groups, 11,223 canonical row/board matching checks and 432 fresh mirrored matching checks. The four prepared-data hashes and canonical/mirrored transcript hashes agree byte-for-byte. Earlier fresh local-game transfer checks remain candidate evidence; the new native and public gates must recheck their obligations.

The gate requires all **six managed phases and 22 complete exports**, with boundaries 32→33→37→41→42→43. It separately exercises 113 initial interfaces and 111 counter interfaces for each root. The canonical counter split is two endpoint, 69 equal-preview and 40 unequal-preview cases; each projected counterpart must agree. Both roots require 4,400 safe-next checks, 4,360 pending callbacks and 111 complete ordinary-game fixtures. Actual remaining-cell rank starts at 113, so the strategy is not limited by a shallow search horizon.

The [blind receiver](https://github.com/vltanh/lean4-tic-tac-toe/blob/6e41ace9f2a0a38d9f4f5ffc921ef1eace35c253/exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent106_source001/recovery001/receiver_delivery.json) is an exact 54-group, 101-replacement port of the accepted hard24 receiver. Root passes **20 focused and identity tests**, including the complete 22-file pipeline, actual full-board draws, empty-log diagnostics and all 14 new mirrored-evidence mutations. The independent reviewers separately check the core projection, launcher/export contracts and frozen receiver compatibility. The author suite covers all 94 cases. A metadata locator was corrected to the existing expected-data file; production and tested bytes were unchanged. Numeric binding and original cold results remain pending for this new launch.

### Discovery021: 56 additional candidate hits

[Discovery021](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49149466575), job151192777651, completed successfully at checkpoint164's exact commit. Its original output was retrieved once after its numeric binding and identity tests were frozen. The [17-file archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/6e41ace9f2a0a38d9f4f5ffc921ef1eace35c253/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery021/recovery001/archive_delivery.json) preserves all 12 original members, the recovery decision, raw log, original JSON bundle and original gzip.

The run retains **38 new rows** and reports **56 of 476 residual targets covered**, leaving **420 unknown: 320 regular and 100 hard**. It imports zero prior validity. All 684 masks are search hints, and the hard-query cap remains zero. These are candidate results; a fresh union and predecessor census are being recomputed. The earlier 6,188-position pending source and the newer candidate additions remain disjoint and must not be counted twice.

The bounded earlier-parent116 continuation has 294/330 freshly checked candidate bindings and 36 gaps. Its producer and narrow discovery receiver are under final independent review; it is not launched by this checkpoint and does not depend on acceptance of the parent106 ordinary controller.

### Two verification results still awaited

The exact numeric identities and synthetic recovery tests are now frozen for:

| Job | Run / job | Required result |
| --- | --- | --- |
| Lean004 | [49149467118](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49149467118) /151192779813 | Compile the explicit singleton theorem and pass its five-declaration axiom audit. |
| Primary source003 | [49149466634](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49149466634) /151192777878 | Finish all 31 cold phases and 72 exports for the additive 6,188-start ordinary source; authenticate the 69-input default boundary. |

Both are bound to commit `c231420d159206c147b3f4465c0b617bf5dac38c`, attempt1. No original output has been read from either job. Their preceding failed originals remain diagnostic-only: Lean003 reached the final Strategy module after compiling 49 support modules; primary002 completed 30 phases before its aggregate verifier hit stale census constants. The reviewed repairs and complete rerun requirements are documented in checkpoint164.

Six [conditional public-integration review files](https://github.com/vltanh/lean4-tic-tac-toe/blob/6e41ace9f2a0a38d9f4f5ffc921ef1eace35c253/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_lean004/review/public_integration/delivery.json) are also preserved. No public replacement is applied. If Lean004 is accepted, every generated proof byte must be carried over and then pass a fresh public build and axiom audit while retaining the public branch's three newer foundation modules.

## Remaining work

Checkpoint165 adds **98 files in two commits**, with no changes to previously published paths. The original **77,586-byte discovery021 gzip** was read back from the staged Git tree byte-for-byte. All **141 old workflow filters** were checked against the complete change set and excluded; only the new parent106 ordinary workflow is launched.

Admit the pending ordinary source, validate the two-parent controller, complete the concrete Lean instance, compose the conditional 3,100-root H6 plan and propagate complete continuations through the opening tree. **The ordinary empty-board outcome remains unresolved. PR #3 stays open, and its public head and opening frontier are unchanged.**
