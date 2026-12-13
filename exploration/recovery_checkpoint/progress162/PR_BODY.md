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

## Current work: checkpoint 162

**The fresh candidate union now covers 59,450 of 60,395 positions, leaving 945.** [Discovery019](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49137519026) completed successfully and its frozen [independent receiver](https://github.com/vltanh/lean4-tic-tac-toe/blob/4520b75a4c9b3631c881b45fe7926f6ed8ae90c9/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery019/recovery001/candidate_recovery.json) recovered 725 candidate-covered targets out of the previous 1,670, with 590 retained rows and zero imported coverage. All 100 stubborn triples containing cells 20 and 100 remain unresolved by this pool. The final pass reports 16 committed hard queries; this is a bounded producer report, not an independent semantic replay of the query journals.

The [complete original archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/4520b75a4c9b3631c881b45fe7926f6ed8ae90c9/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery019/recovery001/archive_delivery.json) preserves all 12 files, 800 complete attempt records, 590 complete positive records, the original compressed bundle and the single retrieved job log. Source identity, three actual-binding tests and the pre-output review were frozen before that original read. Candidate recovery does not certify an ordinary strategy.

### Fresh union and earlier-branch census

Root independently replayed the [combined union](https://github.com/vltanh/lean4-tic-tac-toe/blob/4520b75a4c9b3631c881b45fe7926f6ed8ae90c9/exploration/recovered_second_frontier001/root_shared_early0_001/primary019_fresh_union001/delivery.json) over all 7,133 positions outside the accepted primary source, using **13,544,610 fresh crossing-matching queries**. It reproduces the previous 5,463 hits and all 725 new hits, yielding an exact **6,188-start additive domain**, disjoint from the already accepted 53,262-start source. The cold proposal archive has 2,904 rows; first matching selects 2,894 witness tokens. The five derived outputs, including the literal H7/H8 masks and C++ mask header, match byte-for-byte. No old or new candidate validity is inherited.

The [updated geometric census](https://github.com/vltanh/lean4-tic-tac-toe/blob/4520b75a4c9b3631c881b45fe7926f6ed8ae90c9/exploration/recovered_second_frontier001/root_shared_early0_001/primary019_h6_incidence001/delivery.json) contains **5,652 conditionally clear and 903 blocked H6 roots out of 6,555**, improving by 607 roots. Its 945 residuals form 482 XY orbits, including 19 fixed boards, and produce 2,835 predecessor incidences. There are **400 individual targets that could close 434 one-gap H6 roots**. Root replays the full census and independently obtains the same counts by filtering the earlier incidence map with the authenticated original019 unknown mask. These remain conditional counts until the new ordinary sources are admitted and composed.

The new additive ordinary source is being prepared to verify only those 6,188 starts. Its planned gate checks 686,868 native counter interfaces, including 680,680 actual O-win deviations, plus 6,188 Python pure handoffs and 6,188 Python O-win samples. It will freshly admit and exercise the selected support rows. The accepted 53,262-start source and its 99-input boundary remain unchanged. A further bounded search will keep the entire 945-position output domain while focusing queries on the 845 regular gaps; the hard 100 remain explicit and can only gain coverage through fresh matching and admission.

### Concrete Lean theorem: isolated, bounded retry

Both earlier Lean attempts failed **before proof generation**, at `lake env lean --version`. The [second authenticated failure](https://github.com/vltanh/lean4-tic-tac-toe/blob/4520b75a4c9b3631c881b45fe7926f6ed8ae90c9/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_lean001/recovery002/independent_recovery.json) records the same thread-creation abort after 0.362 seconds, with 41,689,088 bytes of peak resident memory under the 512 MiB address-space cap. The 64 MiB stack environment change alone did not resolve it. The exact failing thread or allocation remains unidentified; the [second original archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/4520b75a4c9b3631c881b45fe7926f6ed8ae90c9/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_lean001/recovery002/archive_delivery.json) preserves all diagnostics without replacing the first attempt.

The additive [Lean002 producer](https://github.com/vltanh/lean4-tic-tac-toe/blob/4520b75a4c9b3631c881b45fe7926f6ed8ae90c9/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_lean002/review/launch_delivery.json) now probes `lean -j1 -s65536 --version` directly. It gives each Lean/Lake process a finite 8 GiB **virtual address-space** allowance, retains the sampled 4 GiB **resident process-group** watchdog, and records the exact thread environment and observed virtual size. The generator retains its separate 768 MiB limit. All time, log, export and child cleanup limits are unchanged.

The proof generator, auditor and numeric inputs are byte-identical. All 29 foundation/configuration/renderer inputs are unchanged; the runner is the only changed input among the 34 pinned premises. The [receiver](https://github.com/vltanh/lean4-tic-tac-toe/blob/4520b75a4c9b3631c881b45fe7926f6ed8ae90c9/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_lean002/recovery001/receiver_delivery.json) has 68 passing synthetic cases. Root and an independent peer reproduce the exact 13 runner, three workflow and seven consumer edit groups; root also passes 11 focused pipeline/resource cases. The decoder, kernel checks and axiom acceptance boundary are unchanged.

The required result remains `FiveCube.Hard131268Early24.nonloss_before_O6` for the one fixed H6 position and all finite horizons, with 330 explicit leaves, both 109-entry endpoint books and all 113 first replies. **Generation, compilation and the five-declaration axiom audit must still succeed.** If recovered successfully, the generated proof and audit will receive a separate build against the public PR's current foundations before integration.

### A second earlier-move route

The [earlier-parent screen](https://github.com/vltanh/lean4-tic-tac-toe/blob/4520b75a4c9b3631c881b45fe7926f6ed8ae90c9/exploration/recovered_second_frontier001/root_shared_early0_001/hard_pair_earlier_parents001/delivery.json) examines alternatives before entering the stubborn O6=30 family. It checks 198 legal O6=24/104 choices across the other 200 hard-pair H6 predecessors: 65,340 bindings and 1,812,379 fresh matching queries. No unchanged donor pool closes a full parent.

The best new route is X6={0,1,20,60,106,120}, O6=104. Unchanged rows cover 298 of 330 required bindings; two explicit cell-swap repairs pass fresh local recurrence checks and raise this to **300/330**. Root reproduces the entire screen and repair exactly, including 215 local games with no UNKNOWN outcome. The remaining gaps are 17 direct, 12 in the left virtual book and one in the right book. Exact XY supplies the companion parent X6={0,1,46,60,100,120}, O6=24. A bounded three-frame search is specified, but neither parent has an accepted complete controller yet.

## Remaining work

Checkpoint 162 preserves **107 added files in two commits**, with no existing-path changes. Both original gzip objects were read back from the staged commit byte-for-byte. This publication launches only the new Lean002 workflow; its numeric binding and original result are still pending.

The accepted 2,552-root H6 controller and the separate hardest-root O6=24 controller remain complete at the ordinary-controller level; their full evidence is preserved in [checkpoint161](https://github.com/vltanh/lean4-tic-tac-toe/blob/c3e48f46684480f9415d5e4a3a321e44b41273d4/exploration/recovery_checkpoint/progress161/PR_BODY.md). Finish the concrete Lean instance, admit the additive candidate source, compose earlier H6 branches, and propagate complete continuations through the opening tree. **The ordinary empty-board outcome remains unresolved. PR #3 stays open, with its public head and published opening frontier unchanged.**
