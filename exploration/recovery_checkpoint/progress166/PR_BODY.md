## Goal and current status

Resolve ordinary **5 × 5 × 5 tic-tac-toe** with checked strategies and Lean formalization.

**The empty-board outcome remains unresolved, and no full first-move class is complete.** This checkpoint accepts the first concrete Lean H6 instance in this work, an additional 6,188-start ordinary source and two earlier-defense controllers. PR #3 stays open.

The [published opening frontier](https://github.com/vltanh/lean4-tic-tac-toe/blob/e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b/ordinary-5x5x5/CURRENT_FRONTIER.md) remains 12 complete second-X continuations after X1=1/O1=62, 659 thirds with fixed O2={33,62}, and 52,749 fourths under the standard third-O choices, including 425 complete thirds with O3=91. These counts concern the specified opening continuations. The public PR head remains `e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b` while the exact new proof candidate awaits separate public validation.

Earlier accepted local sources and their scopes are recorded in [checkpoint165](https://github.com/vltanh/lean4-tic-tac-toe/blob/a9426cf1740cd8fa48a0c8d66cf79c65e5c81ba1/exploration/recovery_checkpoint/progress165/PR_BODY.md). They include Main60 H7/H6, the narrow controllers, the 186,095-start direct H7 source, 53,262-start primary source, 362-start alternate source, finite 26/22/4-start sources, the 2,552-root H6 controller and the hard O6=24 ordinary controller.

## Checkpoint166: accepted results

### Concrete Lean theorem for the hard H6 position

[Lean004](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49149467118) and its [independent recovery](https://github.com/vltanh/lean4-tic-tac-toe/blob/699c77506d2437713c6b3a61291c99ccec4dee97/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_lean004/recovery001/recovered_receipt.json) accept:

`FiveCube.Hard131268Early24.nonloss_before_O6`

For **X={0,1,20,60,100,120}, O={4,31,33,62,91}, with O to move**, the theorem supplies O6=24 and proves that X cannot force a win at any finite horizon. It covers all **113 first replies** through 112 direct local books and a two-endpoint counter with two 109-entry books: **330 certified leaf continuations**.

All four producer phases completed normally. The exact generated proof contains **2,964 local proofs in 51 Lean source files**, totaling 4,283,145 source bytes. All five required declarations passed the axiom audit; the allowed axioms are `propext`, `Classical.choice` and `Quot.sound`. The receiver authenticates the original compilation and exact source bytes. The [63-file archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/699c77506d2437713c6b3a61291c99ccec4dee97/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_lean004/recovery001/archive_delivery.json) preserves all 57 original files, the original compressed stream and the recovery record.

The theorem concerns this one H6 position. The full opening result remains a separate obligation.

### Additional 6,188-start ordinary source

[Primary source003](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49149466634) is [independently accepted](https://github.com/vltanh/lean4-tic-tac-toe/blob/699c77506d2437713c6b3a61291c99ccec4dee97/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source003/recovery001/recovered_receipt.json). Its literal domain is disjoint from the previously accepted 53,262 starts, raising the accepted primary-source total to **59,450**.

The complete cold gate includes **686,868 native counter interfaces**, with 680,680 actual O-win deviations, plus **6,188 Python pure handoffs and 6,188 actual O-win samples**. All 23 public batches, four runtime batches, 31 managed phases and 72 complete exports passed. The authenticated input closure finishes at **69**. The gate took 665.19 seconds and reported 43,992 KiB RSS.

The [151-file archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/699c77506d2437713c6b3a61291c99ccec4dee97/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source003/recovery001/archive_delivery.json) preserves all 72 original files, 72 original gzip objects and the accepted default boundary. An initial recovery invocation supplied the authentic completion values under the wrong status-field names and returned diagnostics. That diagnostic is retained; mapping the already-fetched metadata to the frozen receiver's required field names produced the accepted result. The original log was retrieved once, and neither the receiver nor original bytes changed.

The preceding source002 failure remains diagnostic-only. Acceptance comes from this new, complete source003 execution.

### Two earlier-defense ordinary controllers

[Parent106's cold gate](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49150749319) and [independent recovery](https://github.com/vltanh/lean4-tic-tac-toe/blob/699c77506d2437713c6b3a61291c99ccec4dee97/exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent106_source001/recovery001/recovered_receipt.json) accept these exact H6 positions, with O5={4,31,33,62,91}:

| H6 index | X6 | O6 |
| --- | --- | --- |
| 158351 | {0,1,20,60,106,120} | 104 |
| 131292 | {0,1,46,60,100,120} | 24 |

The second position is the XY reflection of the first. All **102 retained supports and 330 bindings per root** passed their required checks. The gate verifies **226 first-reply interfaces**, preserves the exact issued canonical state under reflection and uses actual remaining-cell rank, initially 113. Each root exercises the two endpoint, 69 equal-preview and 40 unequal-preview counter cases, including 4,400 safe-next checks and 4,360 pending callbacks.

All 111 ordinary-game fixtures for each root ended in actual O wins. The six managed phases, 22 exports and **43-input default boundary** completed. The gate took 140.76 seconds and reported 31,664 KiB RSS. The [49-file archive](https://github.com/vltanh/lean4-tic-tac-toe/blob/699c77506d2437713c6b3a61291c99ccec4dee97/exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent106_source001/recovery001/archive_delivery.json) preserves the original evidence. These are accepted ordinary controllers; their concrete local Lean books remain to be generated.

## New launches

### Fresh validation of the exact public proof candidate

The detached [public candidate](https://github.com/vltanh/lean4-tic-tac-toe/commit/82ac553eb4abf36be4be70161c848879faa3a5ce) has exactly **56 changes: 53 additions and three reviewed replacements**. It retains all 51 accepted Lean sources, adds the certificate manifest and explanatory note, and updates the aggregate import, compiler arguments and public CI audit.

Root rechecks the candidate against the current public base: all **22 existing foundation modules** and five stable configuration files are preserved, including the three newer public foundation versions. The [bound validation package](https://github.com/vltanh/lean4-tic-tac-toe/blob/699c77506d2437713c6b3a61291c99ccec4dee97/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_public_validation001/review/launch_delivery.json) authenticates **83 public inputs**, the candidate commit/tree and every expected Git change.

The new workflow performs a fresh whole-`FiveCube` build and the five-declaration axiom audit in an isolated checkout. Its [frozen receiver](https://github.com/vltanh/lean4-tic-tac-toe/blob/699c77506d2437713c6b3a61291c99ccec4dee97/exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_public_validation001/recovery001/receiver_delivery.json) requires all three phases and all five original evidence files. Fifty author cases, eight independent focused cases and three root cases with the actual authority have passed. Root reproduces the exact authority and workflow binding. The public PR ref will advance to this exact candidate only after independent acceptance of that fresh build and a public-base lease check.

### Bounded search for parent116

The [parent116 search](https://github.com/vltanh/lean4-tic-tac-toe/blob/699c77506d2437713c6b3a61291c99ccec4dee97/exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent116_discovery001/review/launch_delivery.json) starts from **294/330 freshly checked candidate bindings**, leaving 36 gaps: 15 direct, 17 left-book and four right-book. It imports 77 proposals and retains the existing 128-query passes, 40-second import slices within 170-second frame deadlines, and 210-second process watchdogs.

Root reproduces all 28 runtime pins, 23 basis-path readbacks, 164 local games, 217,650 states and 11,258 crossing checks. The receiver's exact 30-group/46-substitution port and 11 focused/root binding cases pass. This launch discovers candidates; ordinary verification remains required before acceptance.

## Next work and publication boundary

The **3,100-root H6 composition** can now bind to the accepted source003 default boundary. Its 350,300 legal first interfaces and eight child sources still require their own cold composition gate. The bounded parent92 package is also ready for root review; its two difficult sixth-move branches could close a complete fifth-move continuation, conditional on the remaining accepted dependencies.

Discovery020 and021 report **525 further candidate hits** beyond the newly accepted primary domain, with **420 unknown targets** remaining. Fresh combined matching and an updated predecessor census are being prepared.

Checkpoint166 adds **364 files in three commits**, with no modifications to previously published research paths. All **95 original gzip objects, totaling 1,119,478 bytes**, were read back from the staged Git tree and matched byte-for-byte. Root checked all **142 old workflow filters** against the complete change set; none is triggered. Only public validation and parent116 discovery are newly launched, with numeric binding required before original output access.

**The empty-board game remains unresolved. PR #3 remains open.**
