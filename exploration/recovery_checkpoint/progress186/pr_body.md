## Status

The ordinary **5×5×5 game remains unresolved**. PR #3 is open and unmerged. No complete first-move class or empty-board theorem is claimed.

### Public Lean result

At [070076c](https://github.com/vltanh/lean4-tic-tac-toe/commit/070076c597aa1afeeb16bad3fa11d9f3d53c2f05), `FiveCube.Primary006H7.family_before_O7` proves nonloss at every finite horizon for **150 literal X7 positions**. Each contains {0,1,60,120}; O6={4,30,31,33,62,91}, and the defense chooses O7=32.

The exact source build compiled 46 modules and audited 27,367 declarations, including all six required entry declarations. It supplies 3,589 local proofs. The public increment contains 47 Lean files whose bytes match the accepted original archive. All 22 foundations remain unchanged; permitted axioms are `propext`, `Classical.choice` and `Quot.sound`. The earlier `Hard131268Early24.nonloss_before_O6` theorem remains intact.

**All 13 normal PR checks passed, including Lean CI.** [Scope and reproduction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/ordinary-5x5x5/FiveCube/Primary006H7/README.md).

### Accepted ordinary scope

| Targeted family | Accepted | Remaining |
|---|---:|---:|
| Primary H7 |60,225 / 60,395|170: 70 regular, 100 hard|
| Fixed-O6=30 H6 |6,284 / 6,555|271|
| Shared9 and Family44 alternate-O6 roots |20|Separate from other alternate sources|
| Exceptional H6 books in distinct O5 frames |**7**|H5=91 remains incomplete|
| H5 after X4={0,1,60,120}, O4={4,31,33,62} |**25 / 117**|**92**|
| Opening after X1=1, O1=62 |12 second-X moves in 6 / 46 classes|111 physical moves in 40 classes|

Accepted H5 values are **9,29,30,32,34,37,39,40,41,44,47,57,59,61,64,80,81,84,90,92,93,94,107,121,123**. H5=30 uses O5=90; H5=90 uses O5=30; the other 23 use O5=91. Opening totals remain 659 third moves and 52,749 standard fourth moves. No complete first-move class is proved.

### Checkpoint 184: both fresh runs accepted

**The three exceptional books at H5=91, X6=9,40,57 passed.** Their canonical prefix uses O5=30/O6=20. The source completed 339 first callbacks, 333 counter replies, 119 pure fixtures / 6,661 virtual steps and 669 ordinary fixtures / 9,777 steps. All 669 ordinary fixtures ended in OWIN. All four actual transcript hashes matched independently completed references, including 3,801 virtual steps after earlier actual wins. Runtime was 195.57 s; resident RSS was 37,996 KiB under 245,760 KiB. The seven accepted exceptional books now cover 791 first callbacks and 776 distinct boards across their stated O5 frames. [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/2ca64d397cd751b462d48c99b120f30ebaa8c3a5/exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive5_source001/recovery001/recovery_receipt.json).

**The corrected H5=30/90 controller passed.** It checked 230 first interfaces, 25,990 next interfaces and 351 ordinary fixtures: 350 OWIN and 1 DRAW. All 22 phases, 49 exports, 436 default inputs, 60 state/descendant mutations and 6 retiming negatives passed. Runtime was 619.14 s; resident RSS was 87,708 KiB under the unchanged 245,760 KiB cap. The controller authenticates each canonical provider reply before exposing the legal actual reply, with separate outer and provider ranks. [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/e7b08cc5c6ba50e2a02f54a5feb7dc55fd9b35e1/exploration/recovered_second_frontier001/root_shared_early0_001/h5_30_90_pair_controller002/recovery001/recovery_receipt.json).

Pair001 remains failed. Revision 002 corrected one expected JSON row hash and four fixture pins; it retained the strict Python geometry equality and all controller checks. Both new original endpoints were read once, immediately journaled and archived. All 71 compressed objects passed staged byte-for-byte readback. Earlier H5=40/80 controller001/002 failures also remain failed; accepted controller003 retains its explicit 393,216 KiB cap.

### Checkpoint 186: 44/84 accepted; 109 gate and five new candidates

**The H5=44/84 controller passed.** It checked 230 first interfaces, 25,990 next interfaces and 50 ordinary fixtures: **49 OWIN and 1 DRAW**, with 1,039 X callbacks and 1,038 O replies. All 8 phases, 21 exports, 530 default inputs and 107 state mutations passed. Runtime was 403.64 s; resident RSS was 145,412 KiB under 245,760 KiB. The original endpoint was read once and immediately journaled; all 21 archived compressed objects passed exact staged readback. [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/97e576080ae492c963d7e91676e958ea219bde98/exploration/recovered_second_frontier001/root_shared_early0_001/h5_44_84_pair_controller001/recovery001/recovery_receipt.json).

The **H5=91/X6=109 source** is frozen for a fresh gate. Producer checks passed **50/50**, receiver checks **226/226**. Root independently reproduced 110 local games, 113 bindings, all 37 pure fixtures / 2,066 virtual steps, and all 773 ordinary fixtures / 4,181 steps. The gate must match four independently frozen transcript hashes. Its six counter branches preserve **X7=53 → O8=43** and O8=41 for the other five. A stale assembly frame-roster assertion was corrected and rechecked before launch. This eighth exceptional book is not yet counted.

**Two new geometric rows cover five current hard primary positions**, including both single blockers for H5=19/79. The rows use a newly found local support mask that removes the old pool’s one-cell shortage. Fresh literal local checks and the full 170-position census passed, and independent scans agree. These are candidates pending a separate Source009 gate: accepted primary coverage remains **60,225/60,395**, with **170 unknown**. The candidate projection is 60,230 with 165 remaining. The 19/79 parent controllers also need completion after leaf admission. [Candidate census](https://github.com/vltanh/lean4-tic-tac-toe/blob/638618acfbe348d689a6c72e4a3c4959ce52d5a2/exploration/recovered_second_frontier001/root_shared_early0_001/family19_weighted_global001/primary170_coverage.json).

Replies 40/80 remain excluded only for the tested flat five-plane plus disjoint-pair format. That capacity result does not exclude other ordinary strategies. The adaptive H5=91 candidate child roster is **{9,30,32,34,40,57,90,109}**; the full parent remains unresolved.

[Launch plan](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress186/review/launch_plan.json) · [Accepted scope](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress186/accepted_scope.json) · [Checkpoint status](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress186/STATUS.md).

Synthetic fixtures test recovery. External runtime receipts are separate from concrete Lean premises. The public Lean theorem remains limited to its stated 150-position family.

### Why five is harder here

The [six-cube construction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/README.md#proof-outline) reaches positions defended by disjoint components after two or three defensive replies. Five has shorter winning lines, and some remaining branches exceed the available cell capacity of the flat decompositions tried. Those failures exclude particular constructions, not all defenses. The current work uses reply-dependent books and explicit counter-threats to address those branches.
