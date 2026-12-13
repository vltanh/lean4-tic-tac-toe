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

## Current work: checkpoint 164

**Candidate coverage is now 59,919 of 60,395 positions; 476 gaps remain.** All four checkpoint163 jobs have finished, and each original output was retrieved once after its numeric identity and independent receiver tests were frozen. This checkpoint preserves their results and launches three reviewed follow-ups. It adds no ordinary-source acceptance or concrete Lean theorem.

### Search results and earlier-defense candidates

[Discovery020](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49143413245) supplies **469 new candidate-covered positions**, leaving 376 regular and 100 hard targets. Its 386 retained rows contain no imported validity. The [original archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/95dd9adff50a088cec12ca64ce5a86c2cb8ce109/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery020/recovery001/archive_delivery.json) preserves the complete output and original compressed bytes.

Root and an independent reviewer recompute the fresh union using **13,138,590 crossing-matching queries**. The 6,657 candidate-covered positions outside the accepted 53,262-start source consist of the **6,188 positions awaiting source003 plus the 469 new discoveries**. These domains must not be counted twice. The [fresh union](https://github.com/vltanh/lean4-tic-tac-toe/blob/95dd9adff50a088cec12ca64ce5a86c2cb8ce109/exploration/recovered_second_frontier001/root_shared_early0_001/primary020_fresh_union001/delivery.json) retains 3,290 rows, with 3,274 selected and 16 unused. Its candidate coverage still requires ordinary-game verification.

The independently recomputed H6 census has **5,957 conditionally clear and 598 blocked roots out of 6,555**. The 476 residual targets create 1,428 incidences and 402 one-gap roots. The literal earlier-position analysis now has six conditionally complete fifth moves: **9, 29, 32, 34, 37 and 57**. These are dependency counts, not completed H5 controllers. [Discovery021](https://github.com/vltanh/lean4-tic-tac-toe/blob/95dd9adff50a088cec12ca64ce5a86c2cb8ce109/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery021/review/launch_delivery.json) retains all 476 residual targets and prioritizes targets 4,890 and 114,887, which could close the fifth-move continuations through cells 39 and 59. It keeps the hard-query cap at zero, 684 hint masks, two 512-query passes and the previous process, memory and export limits.

The [parent106 search](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49143413280) covers **all 330 required bindings with 102 original rows**. A fresh transfer check recomputes 240 distinct local games, 300,582 states and 1,783,328 crossing queries. Both the original parent and its XY reflection cover all 330 bindings, yielding candidate H6 indices **158351 and 131292**. No other parent is complete in this screen; the next parent through cell116 covers 294/330. The [original archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/95dd9adff50a088cec12ca64ce5a86c2cb8ce109/exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent106_discovery001/recovery001/archive_delivery.json) and fresh-transfer evidence preserve the precise domain. A separate ordinary controller for these two roots is being checked; no new local Lean instance is claimed.

### Ordinary source: late census assertion repaired

[Primary source002](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49143413179) completed the assemble phase, native verification, all 23 public batches, all four runtime batches and guard checks. Its final aggregate verifier then rejected two stale expected histograms inherited from the 53,262-position predecessor. The frozen receiver returns **RECOVERED_DIAGNOSTICS_ONLY**. The [143-file archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/95dd9adff50a088cec12ca64ce5a86c2cb8ce109/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source002/recovery001/archive_delivery.json) preserves all 69 exported diagnostics and their original gzip objects. The failed run supplies no accepted source or default boundary.

[Source003](https://github.com/vltanh/lean4-tic-tac-toe/blob/95dd9adff50a088cec12ca64ce5a86c2cb8ce109/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source003/review/launch_delivery.json) changes the two expected arrays on one executable line to the independently recomputed 6,188-position census: H7 `[0,308,4980,900,0]`, H8 `[0,209,5049,930,0]`. The other ten executables, selected domain, candidate data and resource limits remain unchanged. Root rechecks every selected board, both histograms, all 6,188 crossing matchings and the four prepared-data hashes. A separate reviewer reproduces the repair.

The entire cold gate must run again: **686,868 native interfaces**, including 680,680 actual O-win deviations; 6,188 Python pure handoffs and 6,188 O-win samples; 23 public and four runtime batches; all 31 managed phases and 72 complete exports. The input boundary must finish at 69. Root passes seven additional receiver checks, including rejection of the old and wrong-sum-preserving histograms, preservation of late-failure diagnostics, identity rejection and the complete 72-file transport pipeline. The three-layer transport and semantic receiver remains frozen before original output access.

The separate **3,100-root H6 composition plan** is preserved as conditional work. Its 350,300 interfaces include 10,569 handoffs to this still-pending child. It cannot be accepted until source003 supplies a successful, independently recovered default boundary.

### Concrete Lean theorem: final definition unfolding

[Lean003](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49143413189) compiled all 27 local-game modules, all 21 leaf modules and Positions. Compilation then stopped in the final Strategy module: the explicit line proof needed `XWins` unfolded at horizon zero. The [64-file diagnostic archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/95dd9adff50a088cec12ca64ce5a86c2cb8ce109/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_lean003/recovery001/archive_delivery.json) preserves all 57 original exported files and the original compressed stream. Its frozen receiver returns **RECOVERED_LEAN_DIAGNOSTICS_ONLY**; the theorem is not accepted.

[Lean004](https://github.com/vltanh/lean4-tic-tac-toe/blob/95dd9adff50a088cec12ca64ce5a86c2cb8ce109/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_lean004/review/launch_delivery.json) inserts only `XWins, ` into the final `simpa only` invocation. The theorem statement, local proofs, explicit leaves, data, compiler configuration, five-declaration axiom audit and resource limits remain unchanged. Root verifies every inherited basis file and all exact port substitutions. The independent peer reproduces the definition reduction and checks strong negative cases. Root passes ten focused transport, identity and repair checks; the author reports 74 synthetic cases.

Successful compilation and the frozen axiom audit are still required for `FiveCube.Hard131268Early24.nonloss_before_O6`: one fixed H6 position, every finite horizon, 330 explicit leaves, two 109-entry endpoint books and all 113 first replies. An accepted proof must then pass a fresh build and axiom audit against the public PR's current foundations before public integration.

## Remaining work

Checkpoint164 adds **508 files in four commits**, with no edits to previously published paths. All **72 original gzip objects, totaling 1,135,826 bytes**, were read back from the staged Git tree and compared byte-for-byte with the recovered originals. Root checked all **138 old workflow filters** against the complete change set; none is triggered. The only new launches are Lean004, primary source003 and discovery021. Their numeric run/job bindings and results are pending at publication.

The accepted 2,552-root H6 controller and separate hardest-root O6=24 ordinary controller remain complete at their stated domains; their accepted evidence is preserved in [checkpoint161](https://github.com/vltanh/lean4-tic-tac-toe/blob/c3e48f46684480f9415d5e4a3a321e44b41273d4/exploration/recovery_checkpoint/progress161/PR_BODY.md). Finish the concrete Lean instance, admit the additive source, validate the two-parent defense, compose earlier H6 branches and propagate complete continuations through the opening tree. **The empty-board outcome remains unresolved. PR #3 stays open; its public head and published opening frontier are unchanged.**
