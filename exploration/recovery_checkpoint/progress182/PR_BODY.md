## Status

The ordinary **5×5×5 game remains unresolved**. PR #3 is open and unmerged. No complete first-move class or empty-board theorem is claimed.

### Public Lean result

At [070076c](https://github.com/vltanh/lean4-tic-tac-toe/commit/070076c597aa1afeeb16bad3fa11d9f3d53c2f05), `FiveCube.Primary006H7.family_before_O7` proves nonloss at every finite horizon for **150 literal X7 positions**. Each contains {0,1,60,120}; O6={4,30,31,33,62,91}, and the defense chooses O7=32.

The exact source build compiled 46 modules and audited 27,367 declarations, including all six required entry declarations. It supplies 3,589 local proofs. The public increment contains 47 Lean files whose bytes match the accepted original archive. All 22 foundations remain unchanged; permitted axioms are `propext`, `Classical.choice` and `Quot.sound`. The earlier `Hard131268Early24.nonloss_before_O6` theorem remains intact.

**All 13 normal PR checks passed, including Lean CI.** [Scope and reproduction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/ordinary-5x5x5/FiveCube/Primary006H7/README.md).

### Accepted ordinary scope

| Targeted family | Accepted | Remaining in that family |
|---|---:|---:|
| Primary H7 | 60,225 / 60,395 | 170: 70 regular, 100 hard |
| Fixed-O6=30 H6 | 6,250 / 6,555 | 305 |
| Shared9 and Family44 alternate-O6 roots | 20 | Separate from other alternate sources |
| Exceptional H6 books in distinct O5 frames | 3 | Fourth book awaiting its fresh gate |
| H5 after X4={0,1,60,120}, O4={4,31,33,62} | **21 / 117** | **96** |
| Opening after X1=1, O1=62 | 12 second-X moves in 6 / 46 classes | 111 physical moves in 40 classes |

Accepted H5 values are **9,29,32,34,37,39,40,41,47,57,59,61,64,80,81,92,93,94,107,121,123**. All currently accepted H5 parents use O5=91. Opening totals remain 659 third moves and 52,749 standard fourth moves. These are local families, not a complete first-move result.

### Three new accepted executions

**Seven H5 parents passed:** 41,61,64,81,93,121,123. The original execution and recovery checked 805 first replies, 90,965 geometric interfaces, 213 ordinary fixtures, all 20 phases and a 577-input default closure. Runtime was 1,046.69 s; RSS was 197,280 KiB under the unchanged 245,760 KiB cap. [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/a4c6517dff1617855635d34a352b11b3512a743b/exploration/recovered_second_frontier001/root_shared_early0_001/h5_shared9_seven_controller001/recovery001/recovery_receipt.json).

**H5 positions 40/80 passed controller003:** 230 first interfaces, 92 fixtures, all eight phases and 665 default inputs. Runtime was 670.37 s; peak RSS was 300,248 KiB under the explicit revised **393,216 KiB (384 MiB)** cap. The earlier controller001 and controller002 runs remain failed at 302,656 and 299,028 KiB against their original 245,760 KiB cap. Their diagnostic archives were not promoted. All 640 child inputs and the mathematical and disposal checks were retained. [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/a4c6517dff1617855635d34a352b11b3512a743b/exploration/recovered_second_frontier001/root_shared_early0_001/h5_pair40_80_controller003/recovery001/recovery_receipt.json).

**Three exceptional H6 books passed:** `H5_30_X6_91`, `H5_91_X6_32`, `H5_91_X6_34`, using O6=20. All 339 initial callbacks, 112 pure fixtures and 339 complete ordinary fixtures passed; the latter ended in 336 OWIN and three DRAW. All three actual runtime transcript hashes match the independently replayed reference. These books use different O5 frames and are counted separately from the 20 Shared9/Family44 alternates. [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/a4c6517dff1617855635d34a352b11b3512a743b/exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive3_source001/recovery001/recovery_receipt.json).

All 88 gzip objects from these three original jobs were preserved and independently read back byte-exact. Each original numeric job endpoint was requested once after freezing its actual source identity.

### Checkpoint 182: next gates

- **34 additional fixed-O6=30 H6 parents:** compose accepted Source008 with 12 other accepted providers. The fresh gate checks 3,842 first interfaces, 444 finite callbacks, 24 ordinary fixtures and 500 default inputs. Acceptance would raise this family from 6,250 to 6,284.
- **Fourth exceptional book, `H5_90_X6_91`:** 112 X7 replies use direct pure certificates. At X7=93, O7=32 forces X8=34; every other legal X8 allows O8=34 to win immediately. The forced branch uses O8=41 and a fresh pure certificate. Independent root replay reproduced all 111 counter replies, 41 pure fixtures / 2,295 steps, and 223 ordinary fixtures / 3,106 steps. All four transcript hashes are frozen for comparison with the original execution. Source admission remains pending.
- **Discovery026:** two bounded endpoint-search passes over the 70 regular H7 gaps. All 170 targets remain in the output domain; the 100 hard targets must remain unknown. Candidate intake checks current query journals and never admits an ordinary source. Any successful candidates still need fresh certificate rederivation and their own ordinary execution gate.

The fourth-book result completes **candidate** coverage of 449/449 exceptional boards and 452/452 first callbacks using mixed direct and counter strategies. Direct coverage alone remains 448/449 boards and 451/452 callbacks.

A separate census identifies a prospective H5 composition for positions 30 and 90. Each has 114 ordinary branches that can reuse accepted providers after an exact move-order check, plus one exceptional branch. Neither H5 parent is counted as accepted yet.

[Launch plan](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress182/review/launch_plan.json) · [Accepted scope](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress182/accepted_scope.json) · [Checkpoint status](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress182/STATUS.md).

Synthetic fixtures are receiver tests. External runtime receipts are not Lean premises. The public Lean theorem remains limited to its stated 150-position family.

### Why five is harder here

The [six-cube construction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/README.md#proof-outline) reaches positions defended by disjoint components after two or three defensive replies. Five has shorter winning lines, and some remaining branches exceed the available cell capacity of the flat decompositions tried. Those failures exclude particular constructions, not all defenses. The remaining branches require reply-dependent books and explicit counter-threats.
