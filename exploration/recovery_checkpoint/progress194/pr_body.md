## Status

**The ordinary 5×5×5 game remains unresolved.** PR #3 is open and unmerged. No complete first-move class or empty-board theorem is claimed.

### New Lean proof on this PR

[fd47cbe](https://github.com/vltanh/lean4-tic-tac-toe/commit/fd47cbeec25f5da128af810bcade5753e4b17ed9) adds `FiveCube.Primary009010H7.family_before_O7`: nonloss for every finite horizon at **ten literal X7 positions**. These are disjoint from the earlier 150-position family, bringing those two families to **160 positions**. Both use O6={4,30,31,33,62,91} and O7=32 in their stated frame.

A fresh isolated source run compiled all six new modules, supplied **191 explicit local proofs**, and audited **1,145 declarations**, including all six required entries. Four supports provide 280 component uses and 230 crossing pairs. All 23 foundations are unchanged; all six promoted Lean files match the accepted archive exactly. Permitted axioms remain `propext`, `Classical.choice` and `Quot.sound`.

The earlier 150-position theorem and `Hard131268Early24.nonloss_before_O6` remain intact. [New theorem, exact domain and reproduction](https://github.com/vltanh/lean4-tic-tac-toe/blob/fd47cbeec25f5da128af810bcade5753e4b17ed9/ordinary-5x5x5/FiveCube/Primary009010H7/README.md) · [Accepted kernel run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49281849550).

All **13 repository PR workflows passed** at fd47cbe, including Lean Action CI. One third-position replay initially exceeded its 384 MiB RSS gate by 280 KiB, then passed its single diagnostic rerun with code, receipt and limit unchanged. The failed log remains archived; no allocator change was applied.

### Accepted ordinary scope

| Targeted family | Accepted | Remaining |
|---|---:|---:|
|Primary H7|60,237 / 60,395|158: 70 regular, 88 hard|
|Fixed-O6=30 H6|6,308 / 6,555|247|
|Shared9 and Family44 alternate-O6 roots|20|Separate from other alternate sources|
|Exceptional H6 books in distinct O5 frames|8|H5=91 remains incomplete|
|H5 after X4={0,1,60,120}, O4={4,31,33,62}|25 / 117|92|
|Opening after X1=1, O1=62|12 second-X moves in 6 / 46 classes|111 physical moves in 40 classes|

Accepted H5 values are **9,29,30,32,34,37,39,40,41,44,47,57,59,61,64,80,81,84,90,92,93,94,107,121,123**. H5=30 uses O5=90; H5=90 uses O5=30; the other 23 use O5=91. The eight exceptional books cover 904 first callbacks and 883 distinct boards across their stated O5 frames. Opening totals remain 659 thirds and 52,749 standard fourths. These later-position counts are not a percentage of the full game.

### Checkpoint 194

Sources009 and010 supplied ten accepted primary leaves. Each passed all four independently reproduced transcript hashes, its full native counter census and exact archived compressed-byte readback.

The **20-H6 controller has now passed its actual source run**. It binds all 2,260 first continuations to 15 accepted child providers, with 1,286 forced counter handoffs, 20 ordinary OWIN fixtures, 50 mutation guards and 552 default inputs. Peak RSS was 93,352 KiB under the unchanged 245,760 KiB cap. All 15 compressed exports passed staged exact readback. This raises fixed-O6 coverage from 6,284 to **6,304**. [Accepted controller run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49281849778).

The eight-H5 controller for **14,19,54,69,74,79,89,114** completed its geometry, runtime, all 22 fixture batches and guards, but its [actual run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49296735246) failed the final aggregate RSS check: **426,540 KiB** against the unchanged **245,760 KiB** cap. Its 54 diagnostic exports and compressed bytes are archived exactly. **These eight H5 cases remain unaccepted; H5 stays 25/117.** A material memory repair and a fresh reviewed gate are required. Checkpoint194 launches a [diagnostic-only aggregate replay](https://github.com/vltanh/lean4-tic-tac-toe/actions/workflows/h5_eight20_memory_diagnostic001.yml) with bounded RSS checkpoints. It authenticates the 20 unchanged production files and 54 archived outputs, keeps the same peak cap and removes temporary completion files. Its job status cannot admit the failed source.

**Source011 has passed its actual source gate** for H7 indices 122405 and 165812. All four independently reproduced exported transcript hashes matched. It checked all 222 native counter timings, including 220 immediate OWIN deviations and two live handoffs; independent supplemental references also checked 222 complete ordinary OWIN games. All 22 compressed exports passed exact staged readback. Primary coverage is now **60,237/60,395**, leaving **158**. The four additional H6 roots have since passed; H5 parents **49 and 109** still need their own controller gates. [Accepted Source011 run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49285256584).

The **four-H6 controller** for roots **27198,131295,173202,176033** passed its [actual source run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49308041678) and independent recovery. All **452 first replies**, ten ordinary OWIN fixtures, 25 mutation guards and both completed constructors passed. Its 578-input default boundary and all 15 compressed exports were archived and read back exactly. The run took **77.21 seconds**, with **95,220 KiB** peak RSS under the **245,760 KiB** cap. Fixed-O6 H6 coverage is now **6,308/6,555**, leaving **247**. This supplies the remaining child roots for H5 **49 and 109**, whose parent controllers are next.

A new **adaptive five-position certificate candidate** covers X7={0,1,20,60,100,120,v} for **v=67,87,92,99,119**. Independent replays checked all **555** first-X8 choices (550 immediate OWIN deviations and five live handoffs) and all **545** subsequent X9 continuations, with fresh exact local-game solutions and explicit crossing-pair witnesses. O7=32 forces X8=34; the live O8 is24 or104, then O9 depends on X9. The finite-source implementation passed **14 producer controls and 92 independent-validator controls**. Root reproduced the 73-input audit, all **9,286** donor-priority checks, exact receiver ports, 119 receipt fields, and 101 ordinary OWIN references totaling 3,232 steps. Checkpoint194 launches the [fresh adaptive source gate](https://github.com/vltanh/lean4-tic-tac-toe/actions/workflows/adaptive_h7_source001.yml); successful original recovery and all eight independent transcript-hash comparisons remain required. These five positions are **not yet added to accepted counts or claimed as Lean instances**.

Separate complete adaptive candidates now cover **v=23,63,68,88,93,103** as well. Root independently checked both projected reply books, all legal X timings and fresh local-game recurrences. They remain outside the frozen five-position source and outside accepted counts. A Lean package for the original five is being prepared from all 545 pure leaf embeddings, using existing move-book composition and all 23 unchanged foundations.

All completed original endpoints were read once and immediately journaled. Failed source revisions remain failed in the archived records. Bounded negative searches exclude only their stated certificate choices.

### Why five is harder here

The [six-cube construction](https://github.com/vltanh/lean4-tic-tac-toe/blob/fd47cbeec25f5da128af810bcade5753e4b17ed9/README.md#proof-outline) reaches positions defended by disjoint components after two or three defensive replies. Five has shorter winning lines, and some remaining branches exceed the available cell capacity of the flat decompositions tried. The current work uses reply-dependent books and explicit counter-threats to address those branches. Failure of one construction does not prove ordinary-game impossibility.
