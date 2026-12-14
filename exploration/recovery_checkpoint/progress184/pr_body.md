## Status

The ordinary **5×5×5 game remains unresolved**. PR #3 is open and unmerged. No complete first-move class or empty-board theorem is claimed.

### Public Lean result

At [070076c](https://github.com/vltanh/lean4-tic-tac-toe/commit/070076c597aa1afeeb16bad3fa11d9f3d53c2f05), `FiveCube.Primary006H7.family_before_O7` proves nonloss at every finite horizon for **150 literal X7 positions**. Each contains {0,1,60,120}; O6={4,30,31,33,62,91}, and the defense chooses O7=32.

The exact source build compiled 46 modules and audited 27,367 declarations, including all six required entry declarations. It supplies 3,589 local proofs. The public increment contains 47 Lean files whose bytes match the accepted original archive. All 22 foundations remain unchanged; permitted axioms are `propext`, `Classical.choice` and `Quot.sound`. The earlier `Hard131268Early24.nonloss_before_O6` theorem remains intact.

**All 13 normal PR checks passed, including Lean CI.** [Scope and reproduction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/ordinary-5x5x5/FiveCube/Primary006H7/README.md).

### Accepted ordinary scope

| Targeted family | Accepted | Remaining |
|---|---:|---:|
| Primary H7 | 60,225 / 60,395 | 170: 70 regular, 100 hard |
| Fixed-O6=30 H6 | **6,284 / 6,555** | **271** |
| Shared9 and Family44 alternate-O6 roots | 20 | Separate from other alternate sources |
| Exceptional H6 books in distinct O5 frames | **4** | Their original four-book family is complete |
| H5 after X4={0,1,60,120}, O4={4,31,33,62} | **21 / 117** | **96** |
| Opening after X1=1, O1=62 | 12 second-X moves in 6 / 46 classes | 111 physical moves in 40 classes |

Accepted H5 values are **9,29,32,34,37,39,40,41,47,57,59,61,64,80,81,92,93,94,107,121,123**, currently all using O5=91. Opening totals remain 659 third moves and 52,749 standard fourth moves. No complete first-move class is proved.

### Checkpoint 182 results

**34 additional fixed-O6=30 H6 parents passed.** The original execution checked 3,842 first interfaces, 444 finite callbacks, 24 ordinary fixtures and 500 default inputs. Runtime was 54.93 s; current resident RSS was 92,816 KiB under the unchanged 245,760 KiB cap. [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/b64277d5e208276647fc5931e83baa5a2076c3c9/exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional34_controller001/recovery001/recovery_receipt.json).

**The fourth exceptional book, `H5_90_X6_91`, passed.** At X7=93, O7=32 forces X8=34; all 110 deviations allow O8=34 to win. The forced branch uses O8=41 and a pure certificate. All 41 pure fixtures / 2,295 steps and 223 ordinary fixtures / 3,106 steps passed, and all four actual transcript hashes matched independent replay. Runtime was 83.56 s; RSS was 36,172 KiB under 245,760 KiB. The four accepted books cover 449 distinct boards and 452 first callbacks across their stated O5 frames. [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/b64277d5e208276647fc5931e83baa5a2076c3c9/exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_source001/recovery001/recovery_receipt.json).

**Discovery026 found zero new candidates in 140 bounded queries.** All 170 H7 gaps remain unknown; 134 queries reported resource cutoffs. These results do not establish impossibility. [Candidate intake](https://github.com/vltanh/lean4-tic-tac-toe/blob/b64277d5e208276647fc5931e83baa5a2076c3c9/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery026/recovery001/recovery_receipt.json).

All three original endpoints were requested once after freezing their source identities, immediately journaled and archived. All 38 compressed objects passed staged byte-for-byte readback. Earlier H5=40/80 controller001/002 resource failures remain failed; accepted controller003 retains its explicit 393,216 KiB cap and all mathematical checks.

### Checkpoint 184: fresh gates and next compositions

**The first H5=30/90 execution failed its strict geometry equality check.** It remains unaccepted. Independent replay isolated a JSON key-ordering mismatch in one finite certificate hash and four fixture pins. Revision002 corrects those expected hashes while retaining the Python equality assertion, all controller semantics, 351 full ordinary plays, 22 phases, 49 exports and the 245,760 KiB cap. Its new execution must pass before either parent is admitted. [Failure and diagnosis](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress184/STATUS.md).

**The three-book source for H5=91, X6=9/40/57 is frozen for a fresh gate.** It uses canonical O5=30/O6=20, equal to the post-O6 boards discovered with O5=20/O6=30. Independent preparation checks all 339 first callbacks, 333 counter replies and 119 framed supports. All 119 pure fixtures / 6,661 virtual steps and 669 ordinary fixtures / 9,777 steps passed independent replay. The actual source must reproduce all four frozen transcript hashes, complete all six phases and 22 exports, and satisfy the unchanged resource cap. These three books remain unaccepted pending that execution.

A separate fresh certificate completes the **candidate X6=109 book**, with 107 direct replies and six counter branches. Its six forced continuations passed independent local-game and timing replay. The candidate child roster for H5=91 is now **{9,30,32,34,40,57,90,109}**; the complete H5=91 parent remains unresolved.

A routing census found complete **candidate H5=44/84 compositions** from existing accepted child sources: 230 first callbacks, 25,990 literal next-move timing checks and 229 distinct post-O6 boards. Their fresh parent wrapper is being prepared. H5=19/79 each have one uncovered child in this provider union; those two children are related by coordinate symmetry and are the next search target.

[Launch plan](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress184/review/launch_plan.json) · [Accepted scope](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress184/accepted_scope.json) · [Checkpoint status](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress184/STATUS.md).

Synthetic fixtures are receiver tests. External runtime receipts are not Lean premises. The public Lean theorem remains limited to its stated 150-position family.

### Why five is harder here

The [six-cube construction](https://github.com/vltanh/lean4-tic-tac-toe/blob/070076c597aa1afeeb16bad3fa11d9f3d53c2f05/README.md#proof-outline) reaches positions defended by disjoint components after two or three defensive replies. Five has shorter winning lines, and some remaining branches exceed the available cell capacity of the flat decompositions tried. Those failures exclude particular constructions, not all defenses. The current work uses reply-dependent books and explicit counter-threats to address those branches.
