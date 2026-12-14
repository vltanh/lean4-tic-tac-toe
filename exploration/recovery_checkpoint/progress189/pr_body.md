## Status

The ordinary **5×5×5 game remains unresolved**. PR #3 is open and unmerged. No complete first-move class or empty-board theorem is claimed.

### Public Lean result

At [070076c](https://github.com/vltanh/lean4-tic-tac-toe/commit/070076c597aa1afeeb16bad3fa11d9f3d53c2f05), `FiveCube.Primary006H7.family_before_O7` proves nonloss at every finite horizon for **150 literal X7 positions**. Each contains {0,1,60,120}; O6={4,30,31,33,62,91}, and the defense chooses O7=32.

The source build compiled 46 modules and audited 27,367 declarations, including all six required entry declarations. It supplies 3,589 local proofs. The public increment contains 47 Lean files whose bytes match the accepted archive. Permitted axioms are `propext`, `Classical.choice` and `Quot.sound`. The earlier `Hard131268Early24.nonloss_before_O6` theorem remains intact.

**All 13 normal PR checks passed, including Lean CI.** [Scope and reproduction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/ordinary-5x5x5/FiveCube/Primary006H7/README.md).

### Accepted ordinary scope

| Targeted family | Accepted | Remaining |
|---|---:|---:|
| Primary H7 |60,235 / 60,395|160: 70 regular, 90 hard|
| Fixed-O6=30 H6 |6,284 / 6,555|271|
| Shared9 and Family44 alternate-O6 roots |20|Separate from other alternate sources|
| Exceptional H6 books in distinct O5 frames |8|H5=91 remains incomplete|
| H5 after X4={0,1,60,120}, O4={4,31,33,62} |25 / 117|92|
| Opening after X1=1, O1=62 |12 second-X moves in 6 / 46 classes|111 physical moves in 40 classes|

Accepted H5 values are **9,29,30,32,34,37,39,40,41,44,47,57,59,61,64,80,81,84,90,92,93,94,107,121,123**. H5=30 uses O5=90; H5=90 uses O5=30; the other 23 use O5=91. The eight exceptional books cover 904 first callbacks and 883 distinct boards across their stated O5 frames. Opening totals remain 659 third moves and 52,749 standard fourth moves.

### Checkpoint 189: ten hard primary leaves accepted

**Sources009 and010 both passed their fresh source runs.** Their disjoint five-position sets increase primary coverage from 60,225 to **60,235**, leaving **160**.

Together they checked 1,110 native counter callbacks: 1,100 actual OWIN deviations and ten forced handoffs. Both sources completed their public support fixtures, runtime samples, six phases, 22 exports and 45 default inputs. All four exported transcript hashes from each source matched independently reproduced references. Peak resident RSS was 26,468 / 26,256 KiB, below the unchanged 245,760 KiB cap.

Each original endpoint was read once and immediately journaled. All 44 compressed objects, totaling 68,893 bytes, passed staged exact readback. [Source009 receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/571ffddd97777d55788a90186c42ce5f00c0bc7b/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source009/recovery001/recovery_receipt.json) · [Source010 receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/7718781aa8231d222aaad19bfc7a6fc5aab3030a/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source010/recovery001/recovery_receipt.json).

### Next source and kernel builds

The **20-H6 controller** composes these accepted leaves with the existing providers. Independent replay checked the full 6,555-pair census, all 2,260 interfaces, 518 inherited input identities and both new source boundaries. Its fresh gate is pending. Acceptance would raise fixed-O6 H6 coverage to **6,304/6,555**, leaving 251.

Those 20 roots can enable eight additional H5 parents: **14,19,54,69,74,79,89,114**. Their own controllers remain necessary; the accepted H5 count stays 25.

The **ten-position Lean family**, `FiveCube.Primary009010H7.family_before_O7`, is prepared for a fresh kernel build. It uses four supports, eight distinct local games, 280 component uses and 230 crossing pairs. All 23 foundations and 30 inherited inputs are unchanged. The build must generate explicit proof terms, compile every module and pass the six-declaration axiom audit before the family is added to the public Lean result.

### Further candidate progress

A third certificate family covers **two additional candidates**, H7 indices **122405 and165812**, drawn from the 160-position residual. Independent replay passed ten literal slices, 320 matching checks, 222 actual counter timings and 12 earlier-prefix histories. Its source package is being prepared. Acceptance could leave 158 primary positions and enable four further H6 roots and the H5 parents **49 and109**, after their controllers pass.

Failed bounded searches exclude only their searched certificate choices. Earlier failed source revisions remain failed in the archived records. Runtime receipts establish the stated ordinary source checks; concrete Lean claims require their separate kernel builds.

[Launch plan](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress189/review/launch_plan.json) · [Accepted scope](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress189/accepted_scope.json) · [Checkpoint status](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress189/STATUS.md).

### Why five is harder here

The [six-cube construction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/README.md#proof-outline) reaches positions defended by disjoint components after two or three defensive replies. Five has shorter winning lines, and some remaining branches exceed the available cell capacity of the flat decompositions tried. Those failures exclude particular constructions. The current work uses reply-dependent books and explicit counter-threats to address those branches.
