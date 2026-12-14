## Status

**The ordinary 5×5×5 game remains unresolved.** PR #3 is open and unmerged. No complete first-move class or empty-board theorem is claimed.

### New Lean proof on this PR

[78e6107](https://github.com/vltanh/lean4-tic-tac-toe/commit/78e61077415feb6cdcbc80a04d3dcd526d3af6f6) adds `FiveCube.AdaptiveFiveH7.family_before_O7`: ordinary nonloss for every finite horizon at **five literal X7 positions**, with X7={0,1,20,60,100,120,v}, **v=67,87,92,99,119**, O6={4,30,31,33,62,91}, and O7=32. These boards are disjoint from the earlier 150- and ten-position families, bringing their combined formal scope to **165 literal positions**.

The [fresh isolated kernel run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49327165168) compiled **33 modules** and supplied **1,188 explicit local proofs** for **545 leaf embeddings** and five complete **109-reply books**. Its audit checked **10,552 declarations**, including all eight required entries. All **23 foundations are unchanged**; every promoted Lean file matches the accepted original archive, including exact compressed-byte readback. Permitted axioms remain `propext`, `Classical.choice` and `Quot.sound`. The new theorem is included in the normal aggregate build and CI axiom audit. [Exact domain, proof and reproduction](https://github.com/vltanh/lean4-tic-tac-toe/blob/78e61077415feb6cdcbc80a04d3dcd526d3af6f6/ordinary-5x5x5/FiveCube/AdaptiveFiveH7/README.md).

The earlier 150- and ten-position theorems and `Hard131268Early24.nonloss_before_O6` remain intact. **All 13 PR workflows now pass at head 78e6107**, including the normal aggregate Lean build and axiom audit for the new five-position family. The archived earlier RSS failure at the previous head and its single unchanged diagnostic retry remain recorded.

### Accepted ordinary scope

| Targeted family | Accepted | Remaining |
|---|---:|---:|
|Primary H7|60,252 / 60,395|143: 70 regular, 73 hard|
|Fixed-O6=30 H6|6,308 / 6,555|247|
|Shared9 and Family44 alternate-O6 roots|20|Separate from other alternate sources|
|Exceptional H6 books in distinct O5 frames|8|H5=91 remains incomplete|
|H5 after X4={0,1,60,120}, O4={4,31,33,62}|25 / 117|92|
|Opening after X1=1, O1=62|12 second-X moves in 6 / 46 classes|111 physical moves in 40 classes|

Accepted H5 values are **9,29,30,32,34,37,39,40,41,44,47,57,59,61,64,80,81,84,90,92,93,94,107,121,123**. H5=30 uses O5=90; H5=90 uses O5=30; the other 23 use O5=91. The eight exceptional books cover 904 first callbacks and 883 distinct boards across their stated O5 frames. Opening totals remain 659 thirds and 52,749 standard fourths. These later-position counts are not a percentage of the full game.

### Checkpoint 198

Sources009 and010 supplied ten accepted primary leaves. Each passed all four independently reproduced transcript hashes, its full native counter census and exact archived compressed-byte readback.

The **20-H6 controller has now passed its actual source run**. It binds all 2,260 first continuations to 15 accepted child providers, with 1,286 forced counter handoffs, 20 ordinary OWIN fixtures, 50 mutation guards and 552 default inputs. Peak RSS was 93,352 KiB under the unchanged 245,760 KiB cap. All 15 compressed exports passed staged exact readback. This raises fixed-O6 coverage from 6,284 to **6,304**. [Accepted controller run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49281849778).

The eight-H5 controller for **14,19,54,69,74,79,89,114** completed its geometry, runtime, all 22 fixture batches and guards, but its [actual run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49296735246) failed the final aggregate RSS check: **426,540 KiB** against the unchanged **245,760 KiB** cap. Its 54 diagnostic exports and compressed bytes are archived exactly. **These eight H5 cases remain unaccepted; H5 stays 25/117.** A material memory repair and a fresh reviewed gate are required. The [diagnostic-only aggregate replay](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49323595126) then reproduced the limit failure at **425,480 KiB**, with all 74 inputs unchanged and 1,816 authenticated checkpoints. Its first constructor alone reached **412,988 KiB** while loading the same large primary child index seven times. This identifies simultaneous duplicated provider graphs as the first repair target. Temporary completion files were removed; the diagnostic cannot admit the failed source. The material repair now gives each issued state ownership of its provider, releases inactive provider graphs and verifies all nine provider constructors sequentially. All 102 old mutation probes are preserved, with ten new handle probes and six static-contract probes. Redundant constructor reopening was removed during review. Prelaunch review also corrected a premise-format mismatch while preserving all nine accepted dependency descriptors. The corrected source and receiver are frozen and their matched controls are running; actual memory and time fit are still unverified.

**Source011 has passed its actual source gate** for H7 indices 122405 and 165812. All four independently reproduced exported transcript hashes matched. It checked all 222 native counter timings, including 220 immediate OWIN deviations and two live handoffs; independent supplemental references also checked 222 complete ordinary OWIN games. All 22 compressed exports passed exact staged readback. Primary coverage is now **60,237/60,395**, leaving **158**. The four additional H6 roots have since passed; H5 parents **49 and 109** still need their own controller gates. [Accepted Source011 run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49285256584).

The **four-H6 controller** for roots **27198,131295,173202,176033** passed its [actual source run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49308041678) and independent recovery. All **452 first replies**, ten ordinary OWIN fixtures, 25 mutation guards and both completed constructors passed. Its 578-input default boundary and all 15 compressed exports were archived and read back exactly. The run took **77.21 seconds**, with **95,220 KiB** peak RSS under the **245,760 KiB** cap. Fixed-O6 H6 coverage is now **6,308/6,555**, leaving **247**. This supplies the remaining child roots for H5 **49 and 109**, whose parent controllers are next.

The **adaptive five-position source has now passed** its [actual run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49323594972) and independent recovery for **v=67,87,92,99,119**, where X7={0,1,20,60,100,120,v}. All **555** X8 choices and **545** X9 continuations passed, including 550 immediate OWIN deviations. Every one of the **eight independent transcript hashes** matched; all **26 compressed exports** passed exact staged readback. The run took **57.27 seconds**; aggregate peak RSS was **28,292 KiB** under the unchanged **245,760 KiB** limit. That raised primary coverage to **60,242/60,395** before the ten-position extension below.

The corresponding Lean source is now accepted and promoted as described above. All four producer phases completed normally, all **40 original exported members** were preserved, and the **196,097-byte** original compressed envelope passed exact staged readback. Generation and compilation took **574.85 seconds** in total.

The **ten additional adaptive positions are now accepted** for **v=23,38,43,58,63,68,83,88,93,103** after their [actual source run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49339177147). All **14 phases**, **1,110 X8 choices**, **1,090 X9 continuations**, 1,100 immediate OWIN deviations and both real completed constructors passed. Independent recovery matched all **13 required hashes**, including **142 reference games, 4,547 steps, 140 O wins and two exact full-board draws**. All **36 original compressed exports**, totalling **70,342 bytes**, passed exact staged readback. The run took **98.12 seconds**; aggregate peak RSS was **30,796 KiB** under the unchanged 245,760 KiB limit. Primary coverage is **60,252/60,395**, leaving **143: 70 regular and 73 hard**. A Lean family for these ten roots is the next formalization step; they are not included in the current 165-position Lean count.

For regular root **2251**, two independently replayed partial policies use **O8=92** or **O8=2**. Each still has **109 explicitly unresolved responses**: two endpoint branches and 107 forced tails. The 107 tail boards are shared, so the alternative reply changes the endpoint cases. These partial policies do not add any accepted regular position.

All completed original endpoints were read once and immediately journaled. Failed source revisions remain failed in the archived records. Bounded negative searches exclude only their stated certificate choices.

### Why five is harder here

The [six-cube construction](https://github.com/vltanh/lean4-tic-tac-toe/blob/fd47cbeec25f5da128af810bcade5753e4b17ed9/README.md#proof-outline) reaches positions defended by disjoint components after two or three defensive replies. Five has shorter winning lines, and some remaining branches exceed the available cell capacity of the flat decompositions tried. The current work uses reply-dependent books and explicit counter-threats to address those branches. Failure of one construction does not prove ordinary-game impossibility.
