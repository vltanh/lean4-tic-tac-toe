## Status

The ordinary **5×5×5 game remains unresolved**. PR #3 is open and unmerged. No complete first-move class or empty-board theorem is claimed.

### Public Lean result

At [070076c](https://github.com/vltanh/lean4-tic-tac-toe/commit/070076c597aa1afeeb16bad3fa11d9f3d53c2f05), `FiveCube.Primary006H7.family_before_O7` proves nonloss at every finite horizon for **150 literal X7 positions**. Each contains {0,1,60,120}; O6={4,30,31,33,62,91}, and the defense chooses O7=32.

The exact source build compiled 46 modules and audited 27,367 declarations, including all six required entry declarations. It supplies 3,589 local proofs. The public increment contains 47 Lean files whose bytes match the accepted original archive. All 22 foundations remain unchanged; permitted axioms are `propext`, `Classical.choice` and `Quot.sound`. The earlier `Hard131268Early24.nonloss_before_O6` theorem remains intact.

**All 13 normal PR checks passed, including Lean CI.** [Scope and reproduction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/ordinary-5x5x5/FiveCube/Primary006H7/README.md).

### Accepted ordinary scope

| Targeted family | Accepted | Remaining |
|---|---:|---:|
| Primary H7 |60,230 / 60,395|165: 70 regular, 95 hard|
| Fixed-O6=30 H6 |6,284 / 6,555|271|
| Shared9 and Family44 alternate-O6 roots |20|Separate from other alternate sources|
| Exceptional H6 books in distinct O5 frames |**8**|H5=91 remains incomplete|
| H5 after X4={0,1,60,120}, O4={4,31,33,62} |**25 / 117**|**92**|
| Opening after X1=1, O1=62 |12 second-X moves in 6 / 46 classes|111 physical moves in 40 classes|

Accepted H5 values are **9,29,30,32,34,37,39,40,41,44,47,57,59,61,64,80,81,84,90,92,93,94,107,121,123**. H5=30 uses O5=90; H5=90 uses O5=30; the other 23 use O5=91. Opening totals remain 659 third moves and 52,749 standard fourth moves. No complete first-move class is proved.

### Checkpoint 184: both fresh runs accepted

**The three exceptional books at H5=91, X6=9,40,57 passed.** Their canonical prefix uses O5=30/O6=20. The source completed 339 first callbacks, 333 counter replies, 119 pure fixtures / 6,661 virtual steps and 669 ordinary fixtures / 9,777 steps. All 669 ordinary fixtures ended in OWIN. All four actual transcript hashes matched independently completed references, including 3,801 virtual steps after earlier actual wins. Runtime was 195.57 s; resident RSS was 37,996 KiB under 245,760 KiB. At checkpoint 184, seven accepted exceptional books covered 791 first callbacks and 776 distinct boards across their stated O5 frames. [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/2ca64d397cd751b462d48c99b120f30ebaa8c3a5/exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive5_source001/recovery001/recovery_receipt.json).

**The corrected H5=30/90 controller passed.** It checked 230 first interfaces, 25,990 next interfaces and 351 ordinary fixtures: 350 OWIN and 1 DRAW. All 22 phases, 49 exports, 436 default inputs, 60 state/descendant mutations and 6 retiming negatives passed. Runtime was 619.14 s; resident RSS was 87,708 KiB under the unchanged 245,760 KiB cap. The controller authenticates each canonical provider reply before exposing the legal actual reply, with separate outer and provider ranks. [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/e7b08cc5c6ba50e2a02f54a5feb7dc55fd9b35e1/exploration/recovered_second_frontier001/root_shared_early0_001/h5_30_90_pair_controller002/recovery001/recovery_receipt.json).

Pair001 remains failed. Revision 002 corrected one expected JSON row hash and four fixture pins; it retained the strict Python geometry equality and all controller checks. Both new original endpoints were read once, immediately journaled and archived. All 71 compressed objects passed staged byte-for-byte readback. Earlier H5=40/80 controller001/002 failures also remain failed; accepted controller003 retains its explicit 393,216 KiB cap.

### Checkpoint 188: five hard primary positions accepted; next five frozen

**Source009 passed its fresh source run.** It adds H7 indices **121637,123332,123987,124742,125072**, raising accepted primary coverage to **60,230/60,395**, with **165 remaining**. The source checked 555 native counter callbacks: 550 actual OWIN deviations and five forced handoffs. Both public support fixtures, ten runtime callback samples, six phases, 22 exports and 45 default inputs passed. All four exported transcript hashes matched the independent references. Resident RSS was 26,468 KiB under 245,760 KiB. [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/571ffddd97777d55788a90186c42ce5f00c0bc7b/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source009/recovery001/recovery_receipt.json).

The original endpoint was read once and immediately journaled. All 22 compressed objects, 34,408 bytes, passed staged exact readback. The earlier eighth exceptional book, H5=91/X6=109, also remains accepted; the eight books cover 904 first callbacks and 883 distinct boards across their stated O5 frames. H5=91 remains incomplete.

**Source010 is frozen for a fresh five-position run.** Its exact H7 indices are **121632,122630,123042,123647,191572**, disjoint from Source009. Producer controls passed 30/30 and receiver controls 88/88. Root independently replayed 340 matching checks, ten literal local slices, 555 counter timings, 30 earlier-prefix histories, both public fixtures and all 555 supplemental ordinary games. Its four mandatory hashes are fixed before execution. These five leaves are not yet counted; acceptance would raise primary coverage to **60,235/60,395**, leaving 160.

The accepted H5 total remains **25/117**. The combined ten leaves can enable 20 new fixed-O6 H6 roots and eight new H5 parents: **14,19,54,69,74,79,89,114**. Those parent controllers are being prepared and require their own verification. Separate Lean work is generating explicit proofs for the ten positions; the public Lean theorem remains the existing 150-position family until a fresh kernel build passes.

[Launch plan](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress188/review/launch_plan.json) · [Accepted scope](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress188/accepted_scope.json) · [Checkpoint status](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress188/STATUS.md).

Synthetic fixtures test recovery. External runtime receipts are separate from concrete Lean premises. The public Lean theorem remains limited to its stated 150-position family.

### Why five is harder here

The [six-cube construction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/README.md#proof-outline) reaches positions defended by disjoint components after two or three defensive replies. Five has shorter winning lines, and some remaining branches exceed the available cell capacity of the flat decompositions tried. Those failures exclude particular constructions, not all defenses. The current work uses reply-dependent books and explicit counter-threats to address those branches.
