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

## Current work: checkpoint 163

**Candidate coverage remains 59,450 of 60,395 positions, with 945 gaps.** This checkpoint launches fresh verification of the 6,188 additional starts, two bounded searches and a concrete Lean repair. It makes no new source-completion claim.

### Fresh ordinary verification of 6,188 starts

The [primary source002 producer](https://github.com/vltanh/lean4-tic-tac-toe/blob/3cf94368d9b46920404d963b1b51b9abb4223f4c/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source002/review/launch_delivery.json) covers the exact additive mask, disjoint from the accepted 53,262-start source. Its 2,904 candidate rows supply 2,894 selected supports. The gate requires all **686,868 native counter interfaces**, including 680,680 actual O-win deviations, and separately exercises 6,188 Python pure handoffs plus 6,188 Python O-win samples.

All 23 public batches and four runtime batches must finish. The 31 managed phases produce 72 complete exports, with input boundaries of 33 static, 34 initial, 38 prepared, 67 receipt, 68 explicit and 69 default inputs. Root and an independent reviewer reproduce the exact producer changes, all 6,188 crossing matchings and all four prepared-data hashes. Root also reproduces the receiver's 40 production and 26 fixture/test edit groups. Its 20 transport and 38 semantic cases pass, along with three root identity checks. The [frozen receiver](https://github.com/vltanh/lean4-tic-tac-toe/blob/3cf94368d9b46920404d963b1b51b9abb4223f4c/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source002/recovery001/receiver_delivery.json) admits no old candidate validity.

### Search the remaining positions and change the earlier defense

[Discovery020](https://github.com/vltanh/lean4-tic-tac-toe/blob/3cf94368d9b46920404d963b1b51b9abb4223f4c/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery020/review/launch_delivery.json) retains all **945 output targets**, while sending native queries only to the **845 regular targets**. Its hard-query cap is zero. The 100 triples containing both cells 20 and 100 stay explicit in the unknown mask; fresh incidental coverage is permitted. All 670 masks are search hints, with zero imported coverage. Two passes retain the 512-query, 170-second worker and 210-second process limits. Root reproduces the input audit, six scan/termination cases and all 65 receiver substitutions. The frozen receiver has 68 passing synthetic cases and three additional root binding checks.

The [parent106 search](https://github.com/vltanh/lean4-tic-tac-toe/blob/3cf94368d9b46920404d963b1b51b9abb4223f4c/exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent106_discovery001/audit/launch_delivery.json) starts before that stubborn continuation: X6={0,1,20,60,106,120}, O6=104. Its 79 proposed rows currently match **300 of 330 required bindings**, leaving 17 direct, 12 left-book and one right-book gap. Root rechecks the complete input derivation: 161 local games, 215,971 states and 8,699 actual crossing queries. Every imported proposal must pass fresh admission. Each of the three frames gets one 128-query pass, with the 40-second import allowance inside its 170-second deadline. At most 331 rows and 33 output members are retained. Root reproduces all 98 receiver substitutions and three binding checks; the author reports 36 passing full-pipeline cases. Neither this parent nor its XY companion has a completed ordinary controller yet.

The census remains **5,652 conditionally clear and 903 blocked H6 roots out of 6,555**. Its 400 single-target opportunities could close 434 one-gap roots. These counts require successful ordinary-source verification and composition before they become accepted controllers.

### Concrete Lean proof: compilation repair

[Lean002](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49139883919) passed the direct toolchain probe and generated the proof files. Compilation then failed for two concrete reasons: the FiveCube compiler invocation lacked the single-worker arguments, and the 113-way vacancy case split exceeded Lean's default instance-search size.

The original output also interleaved a Python traceback between the evidence header and chunk zero. The frozen receiver returns **NO_COMPLETE_LEAN_EVIDENCE**, and that rejection is preserved. A separately labeled diagnostic extraction from the same, once-retrieved log recovers all 57 hash-matching files, totaling 4,309,548 bytes. The [archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/3cf94368d9b46920404d963b1b51b9abb4223f4c/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_lean002/recovery001/archive_delivery.json) preserves the raw log, original compressed bytes, interleaved lines, failed recovery and diagnostic derivation. This extraction supplies diagnostics only.

[Lean003](https://github.com/vltanh/lean4-tic-tac-toe/blob/3cf94368d9b46920404d963b1b51b9abb4223f4c/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_lean003/review/launch_delivery.json) makes three repairs: FiveCube's traced compiler arguments become `-j1 -DElab.async=false`; only `initial_free_cases` receives `synthInstance.maxSize 2048`; and handled failures return a nonzero status after ordered evidence export. The one changed configuration file has an explicit old-basis pin. The 28 other inherited inputs, candidate values, theorem statement and five-declaration axiom audit are unchanged. The virtual-space, resident-group, time, log and export limits remain finite and unchanged. Root and an independent reviewer reproduce all exact repair groups. The frozen receiver has 72 passing synthetic cases; root passes eight focused identity/repair cases and the peer passes five focused cases. All 134 old workflow filters were inspected, and root independently checks the combined checkpoint paths for unintended triggers.

The required theorem is still `FiveCube.Hard131268Early24.nonloss_before_O6` for one fixed H6 position and every finite horizon: 330 explicit leaves, two 109-entry endpoint books and all 113 first replies. Successful compilation and the frozen audit are required. A recovered proof must then pass a separate build against the public PR's current foundations before integration.

## Remaining work

Checkpoint 163 preserves **248 added files and one reviewed configuration change in two commits**. The sole existing-path change adds the FiveCube compiler arguments. The original 384,605-byte gzip was read back from the staged commit byte-for-byte. Exactly four new workflows are launched: primary source002, discovery020, parent106 discovery001 and Lean003. Numeric run/job bindings and original results are still pending; this checkpoint admits no new ordinary source or Lean theorem.

The accepted 2,552-root H6 controller and the separate hardest-root O6=24 controller remain complete at the ordinary-controller level. Their evidence is preserved in [checkpoint161](https://github.com/vltanh/lean4-tic-tac-toe/blob/c3e48f46684480f9415d5e4a3a321e44b41273d4/exploration/recovery_checkpoint/progress161/PR_BODY.md). Finish the concrete Lean instance, admit the additive source, compose earlier H6 branches and propagate complete continuations through the opening tree. **The ordinary empty-board outcome remains unresolved. PR #3 stays open, with its public head and published opening frontier unchanged.**
