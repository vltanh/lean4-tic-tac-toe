# Research checkpoint 181

## Status

The ordinary **5×5×5 game remains unresolved**. PR #3 is open and unmerged. No complete first-move class or empty-board theorem is claimed.

### Public Lean result

At [070076c](https://github.com/vltanh/lean4-tic-tac-toe/commit/070076c597aa1afeeb16bad3fa11d9f3d53c2f05), `FiveCube.Primary006H7.family_before_O7` proves nonloss at every finite horizon for **150 literal X7 positions**. Each contains {0,1,60,120}; O6={4,30,31,33,62,91}, and the defense chooses O7=32.

The exact source build compiled 46 modules and audited 27,367 declarations, including all six required entry declarations. It supplies 3,589 local proofs. The public increment contains 47 Lean files whose bytes match the accepted original archive. All 22 foundations remain unchanged; permitted axioms are `propext`, `Classical.choice` and `Quot.sound`. The earlier `Hard131268Early24.nonloss_before_O6` theorem remains intact.

**All 13 normal PR checks passed, including Lean CI.** [Scope and reproduction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/ordinary-5x5x5/FiveCube/Primary006H7/README.md).

### Accepted ordinary scope

| Targeted family | Accepted | Remaining in that family |
|---|---:|---:|
| Primary H7 |60,225 / 60,395|170: 70 regular, 100 hard|
| Fixed-O6=30 H6 |6,250 / 6,555|305|
| Additional alternate-O6 defenses |20|Parent compositions pending|
| H5 after X4={0,1,60,120}, O4={4,31,33,62}|12 / 117|105|
| Opening after X1=1, O1=62|12 second-X moves in 6 / 46 classes|111 physical moves in 40 classes|

Accepted H5 values are **9,29,32,34,37,39,47,57,59,92,94,107**. Opening totals remain 659 third moves and 52,749 standard fourth moves. These counts describe particular local families.

**Source008 passed**, adding 34 primary H7 defenses, with 34 supports and 3,774 actual callbacks. Its six-phase original execution, 22 recovered files and 44-input default closure passed identity-bound recovery. The related 34 H6 parents still require their own composition gate. [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/f3e3e7b1afacbb44c12b2eeba0da6f295b9f0c0f/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source008/recovery001/recovery_receipt.json).

**Family44 passed**, adding two alternate-O6 roots, supported by 119 rows and 330 pure bindings. Its six phases, 22 original files and 43-input default closure passed; runtime was 147.81 s and peak RSS 34,740 KiB. These two roots join the 18 accepted Shared9 alternates and can support later H5 compositions for 44/84. [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/f3e3e7b1afacbb44c12b2eeba0da6f295b9f0c0f/exploration/recovered_second_frontier001/root_shared_early0_001/early104_family44_source001/recovery001/recovery_receipt.json).

### Checkpoint 181: three independently reviewed gates

- **Seven H5 parents:** 41,61,64,81,93,121,123, composed from accepted children. The gate checks 805 first replies, 90,965 geometric interfaces, 213 ordinary fixtures and a 577-input default closure.
- **Three exceptional H6 books:** `H5_30_X6_91`, `H5_91_X6_32`, `H5_91_X6_34`, using O6=20. Independent replay checked all 232 distinct local games and every transition in 112 pure fixtures and 339 ordinary fixtures. The ordinary replays ended in 336 OWIN and three genuine DRAW. Their three transcript hashes are frozen for comparison with the fresh source execution.
- **40/80 controller003:** a separately authorized **393,216 KiB (384 MiB)** aggregate RSS budget. All 640 child inputs, 92 fixtures, 665 default inputs, mathematical checks and disposal checks remain intact. The revision adds diagnostic memory observations. The seven-parent and exceptional-book caps remain 245,760 KiB.

The 40/80 controller001 and controller002 executions remain **failed**: their final aggregate peaks were 302,656 and 299,028 KiB, above the original 245,760 KiB cap. Their surviving files are diagnostics; neither supplied an accepted completed default. Controller003 needs a fresh successful execution and recovery.

[Launch plan](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress181/review/launch_plan.json). The new gates are prepared, with no source acceptance claimed here. Each original job log is requested at most once after freezing its actual numeric source binding and identity tests, then immediately preserved. Synthetic fixtures and ordinary runtime receipts do not constitute Lean premises.

### Remaining exceptional candidate

A new independently checked row covers X7=83 in `H5_90_X6_91`. The candidate union now has **138 rows**, covering **448 of 449 boards and 451 of 452 callbacks**. The remaining board has X7=93. Failed bounded searches do not prove that board lost.

The three complete books are being gated separately; they do not depend on solving the final fourth-book gap. The next primary search targets the 70 regular outstanding roots, and composition of Source008's 34 H6 parents is being prepared.

### Why five is harder here

The [six-cube construction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/README.md#proof-outline) reaches positions defended by disjoint components. Five has shorter winning lines, and some remaining branches exceed the cell capacity of the flat decompositions tried. Those failures exclude particular constructions, not all defenses. The difficult branches now use reply-dependent books.

[Checkpoint status](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress181/STATUS.md) · [Accepted scope](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress181/review/accepted_scope.json)
