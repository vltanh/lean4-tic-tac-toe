# Checkpoint 179

## Status

The ordinary **5×5×5 game remains unresolved**. PR #3 is open and unmerged. No complete first-move class or empty-board theorem is claimed.

### Public Lean increment: 150 exact positions

The public head is [070076c](https://github.com/vltanh/lean4-tic-tac-toe/commit/070076c597aa1afeeb16bad3fa11d9f3d53c2f05). `FiveCube.Primary006H7.family_before_O7` proves nonloss for every finite horizon from each of 150 literal X7 positions. Each contains {0,1,60,120}; O6={4,30,31,33,62,91}, and the defense chooses O7=32.

The exact source bundle compiled 46 modules and audited 27,367 declarations, including all six required entry declarations. It supplies 3,589 local proofs. The PR adds 45 generated family modules, the reusable one-endpoint lemma and an axiom audit: 47 Lean files. Their bytes match the accepted original archive. All 22 foundations remain unchanged; allowed axioms are `propext`, `Classical.choice` and `Quot.sound`. [Scope and reproduction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/ordinary-5x5x5/FiveCube/Primary006H7/README.md) · [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/64945dcfeb2047050fd0f74fcb1367d5766d9b1c/exploration/recovered_second_frontier001/root_shared_early0_001/primary006_h7_lean001/recovery003/recovered_receipt.json)

Eleven of the 13 normal PR checks have passed on the new head; two are running. The exact isolated source build and axiom audit passed before integration. The previous public head passed all 13 checks. The earlier `Hard131268Early24.nonloss_before_O6` theorem remains unchanged.

### Checkpoint 179: 18 alternate defenses accepted

The **nine shared families** passed their fresh ordinary-source gate. They supply18 before-O6 defenses for families41,61,64,79,81,84,93,121,123, using canonical O6=104 and XY O6=24. All 540 supports,2,862 shared bindings,18 phases,46 original files and the 55-input default closure passed recovery.

The 540 pure fixtures produced529 OWIN and 11 DRAW results. Each orientation's999 ordinary counter fixtures produced994 OWIN and 5 DRAW results. The gate checked 46,107 pending callbacks per orientation, including 45,684 actual OWIN deviations and 423 pure handoffs. Runtime 629.79 s, peak RSS 51,624 KiB. All 46 original gzip objects were read back exactly. [Receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/64945dcfeb2047050fd0f74fcb1367d5766d9b1c/exploration/recovered_second_frontier001/root_shared_early0_001/early104_shared9_source001/recovery001/recovery_receipt.json)

These are alternate replies, so the fixed-O6=30 count is unchanged. The seven proposed H5 parents—41,61,64,81,93,121,123—still need their own composition gate.

| Accepted scope | Accepted | Remaining |
|---|---:|---|
| Targeted primary H7 family |60,191 of 60,395|204 ordinary-source obligations|
| Fixed-O6=30 H6 family |6,250 of 6,555|305 roots under that fixed reply|
| Additional alternate-O6 family |18 defenses|Parent compositions pending|
| H5 after X4={0,1,60,120}, O4={4,31,33,62}|12 of 117|105 fifth moves|
| Opening after X1=1, O1=62|12 second-X moves in 6 of 46 classes|111 physical moves in 40 classes|

Accepted H5 moves remain **9,29,32,34,37,39,47,57,59,92,94,107**. Opening totals remain 659 third moves and 52,749 standard fourth moves.

### Exceptional search:only two candidate gaps

The four-book search returned137 retained rows covering **447 of 449 boards and 450 of 452 literal callbacks**. Three books are candidate-complete: `H5_30_X6_91`, `H5_91_X6_32` and `H5_91_X6_34`. The two uncovered boards are in `H5_90_X6_91`.

All 22 original members and 380 attempt events are preserved. These are candidate results; fresh local-game, matching and journal replay precedes any ordinary-source admission. The earlier113-child forced branch and deeper6,327-board alternative remain separate. [Candidate receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/64945dcfeb2047050fd0f74fcb1367d5766d9b1c/exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_discovery001/recovery001/recovered_receipt.json)

### 40/80 memory failure and repair

The first 40/80 gate passed geometry, runtime, four fixture batches and mutation guards, then failed final aggregation: 302,656 KiB peak RSS exceeded the unchanged245,760 KiB cap. **Moves40/80 remain unaccepted.** All 18 diagnostic files and 18 original gzip objects are preserved. [Diagnostics](https://github.com/vltanh/lean4-tic-tac-toe/blob/64945dcfeb2047050fd0f74fcb1367d5766d9b1c/exploration/recovered_second_frontier001/root_shared_early0_001/h5_pair40_80_controller001/recovery001/archive_index.json)

The prepared controller002 repair explicitly disposes rejected constructor objects, releases the aggregate verifier before loading phase receipts, and reduces receipt envelopes sequentially. Static independent review preserves the 640 child inputs,92 fixtures, mathematical checks, both real completed constructors and memory cap. Fresh execution is required.

### Next verification work

- **Source008:** the 34 Discovery025 candidates require their ordinary gate. The search leaves170 uncovered targets: 70 regular and 100 hard. Accepted primary coverage stays60,191 until the 34 are admitted.
- **Family44:** a complete119-support candidate now covers its330 canonical branches and XY projection. Its separate two-root ordinary gate can support later H5 moves44/84.
- **Seven H5 parents:** the accepted Shared9 closure is available for binding; these parents retain all 805 first replies and need their own full execution.
- **Exceptional books:** freshly rederive the 137-row candidate result and address the last two boards.

### Why five is harder for this method

The [six-cube proof](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/README.md#proof-outline) reaches positions whose surviving lines can be defended on disjoint components. Five has shorter winning lines, and some remaining branches exceed the cell capacity of the flat decompositions tried so far. That excludes those constructions, not all possible defenses. The current work uses reply-dependent books for the difficult branches.

Every original job log is requested at most once after its exact source binding and identity tests, then immediately journaled. This checkpoint preserves the successful formal bundle, accepted ordinary-source evidence and failed-run diagnostics separately. No native receipt or synthetic test is used as a Lean premise.

[Checkpoint status](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress179/STATUS.md) · [Accepted scope](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress179/review/accepted_scope.json)
