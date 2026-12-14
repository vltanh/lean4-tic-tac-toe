# Checkpoint 180

## Status

The ordinary **5×5×5 game remains unresolved**. PR #3 is open and unmerged. No complete first-move class or empty-board theorem is claimed.

### Public Lean result

At [070076c](https://github.com/vltanh/lean4-tic-tac-toe/commit/070076c597aa1afeeb16bad3fa11d9f3d53c2f05), `FiveCube.Primary006H7.family_before_O7` proves nonloss at every finite horizon for **150 literal X7 positions**. Each contains {0,1,60,120}; O6={4,30,31,33,62,91}, and the defense chooses O7=32.

The exact source build compiled 46 modules and audited 27,367 declarations, including all six required entry declarations. It supplies 3,589 local proofs. The public increment contains 47 Lean files whose bytes match the accepted original archive. All 22 foundations remain unchanged; permitted axioms are `propext`, `Classical.choice` and `Quot.sound`. The earlier `Hard131268Early24.nonloss_before_O6` theorem remains intact.

[Scope and reproduction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/ordinary-5x5x5/FiveCube/Primary006H7/README.md). Eleven of the 13 normal PR checks have passed; two are running. The isolated source build and axiom audit passed before integration.

### Accepted ordinary scope

| Targeted family | Accepted | Remaining in that family |
|---|---:|---:|
| Primary H7 |60,191 / 60,395|204|
| Fixed-O6=30 H6 |6,250 / 6,555|305|
| Additional alternate-O6 defenses |18|Parent compositions pending|
| H5 after X4={0,1,60,120}, O4={4,31,33,62}|12 / 117|105|
| Opening after X1=1, O1=62|12 second-X moves in 6 / 46 classes|111 physical moves in 40 classes|

Accepted H5 values are **9,29,32,34,37,39,47,57,59,92,94,107**. Opening totals remain 659 third moves and 52,749 standard fourth moves. These are bounded local scopes, not percentages of the full game.

The nine-family source accepted 18 alternate replies for families 41,61,64,79,81,84,93,121,123, using canonical O6=104 and XY O6=24. Its 540 supports, 2,862 shared bindings, 18 phases, 46 original files and 55-input default closure passed recovery. Runtime was 629.79 s; peak RSS was 51,624 KiB. These alternate replies do not increase the fixed-O6=30 count. [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/fc7fb1c06535dcc088e9cdb841a6868080dc062c/exploration/recovered_second_frontier001/root_shared_early0_001/early104_shared9_source001/recovery001/recovery_receipt.json).

### Checkpoint 180: three prepared gates

- **Source008:** 34 new primary candidates. Independent replay checked 55 local games, 51,898 states, 595 first-fit matchings and 3,774 actual callbacks. The fresh ordinary gate is still required; accepted primary coverage remains 60,191.
- **Family 44:** two alternate-O6 roots backed by 119 proposed supports and 330 shared branches. Independent review reproduced all 13,094 row-board checks, 449 mirrored assignments/witnesses and the complete receiver port. It can support later H5 moves 44/84.
- **40/80 controller002:** repair the failed aggregate without changing the 245,760 KiB memory cap, 640 child inputs, 92 fixtures or ordinary source. The receiver requires all three cleanup checks in both completion records. All 22 focused synthetic cases and three identity cases passed. Moves 40/80 remain unaccepted until a complete new run.

The first 40/80 run reached 302,656 KiB in aggregation after its earlier phases passed. Its 18 surviving files remain diagnostics; no completed default was synthesized.

[Launch plan](https://github.com/vltanh/lean4-tic-tac-toe/blob/494a74a670ed9f8f2eabc54997b1444d5420ac54/exploration/recovery_checkpoint/progress180/review/launch_plan.json). Every original job log is requested at most once after freezing its actual numeric source binding and identity tests, then immediately preserved. Synthetic tests and native receipts are not Lean premises.

### Exceptional books and next compositions

Fresh replay reproduced **137 proposed rows**, 380 journal events, 278 local games / 707,175 states, and 515,195 matchings. Coverage remains **447 of 449 boards and 450 of 452 callbacks**.

Three books are candidate-complete: `H5_30_X6_91`, `H5_91_X6_32` and `H5_91_X6_34`. Their extracted domain has 339 callbacks over 338 distinct boards. A separate ordinary source is being prepared. The two uncovered boards remain in `H5_90_X6_91`.

The seven H5 parents **41,61,64,81,93,121,123** are being composed from accepted children. They require their own gate over 805 first replies and 90,965 geometric interfaces. The primary search has 170 uncovered candidates left: 70 regular and 100 hard; its other 34 outstanding obligations are the Source008 proposals.

### Why five is harder here

The [six-cube construction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/README.md#proof-outline) reaches positions defended by disjoint components. Five has shorter winning lines, and some remaining branches exceed the cell capacity of the flat decompositions tried. Those failures exclude particular constructions, not all defenses. The difficult branches now use reply-dependent books.

[Checkpoint status](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress180/STATUS.md) · [Accepted scope](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress180/review/accepted_scope.json)
