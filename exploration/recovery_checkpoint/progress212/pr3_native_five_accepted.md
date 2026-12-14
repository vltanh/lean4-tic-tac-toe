## Ordinary 5 × 5 × 5: 177 formal positions; full game remains open

This PR develops defensive strategies for the remaining ordinary five-cube case. **It does not prove the empty-board outcome or complete a first-move class.** The Lean theorems concern exact later positions; executable research certificates pass separate recovery gates.

### Latest formal result

[Commit e3202c8](https://github.com/vltanh/lean4-tic-tac-toe/commit/e3202c88679b3ebacc2d52d37fa192ae7fa8f71d) adds `FiveCube.RegularTwoH7.family_before_O7`: ordinary nonloss for every finite horizon at the two regular H7 positions **2251 and 142514**, after the documented opening history. Each position has a complete 109-reply book.

The [isolated Lean gate](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49393683998) and frozen independent recovery both passed:

- **218 explicit leaf bindings, 222 X8 timing checks and 1,928 local proofs**.
- **29 generated Lean source files**, exactly matching the accepted original archive. The compiled census is **28 family modules plus the unchanged foundation module**; the audit script has no required `.olean`.
- **13,597 audited declarations**, including all eight required entries. Allowed axioms remain `propext`, `Classical.choice` and `Quot.sound`.
- All **23 foundations, 30 public compilation inputs, 84 prior adaptive sources and the four earlier family subtrees** are unchanged.
- All original outputs are archived; the compressed envelope passed exact staged byte readback. The run took **441.00 seconds**; build peak group RSS was **1,542,418,432 bytes**, below the unchanged 4 GiB group cap.

The two boards are disjoint from all previously promoted positions:

| Formal H7 family | Distinct literal positions |
| --- | ---: |
| Primary006 | 150 |
| Primary009010 | 10 |
| AdaptiveFive | 5 |
| AdaptiveTen | 10 |
| RegularTwo | 2 |
| **Combined scope** | **177** |

[Exact domain, theorem, provenance and reproduction](https://github.com/vltanh/lean4-tic-tac-toe/blob/e3202c88679b3ebacc2d52d37fa192ae7fa8f71d/ordinary-5x5x5/FiveCube/RegularTwoH7/README.md). The new theorem is included in the aggregate import and normal CI axiom audit. **All 13 integration CI jobs pass at this public head.**

### Integration resource fix

The unchanged `third163124` job previously exceeded its 393,216 KiB lifetime-peak limit by 124 KiB, then by 8 KiB on one unchanged retry. Both failures remain preserved. The [frozen diagnostic](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49385724711) passed with `MALLOC_MMAP_THRESHOLD_=131072`, reproducing the exact receipt after all **1,429 input checks, 119 bindings and four ordinary-game fixtures**. Peak RSS was **342,292 KiB**, leaving **50,924 KiB** below the unchanged cap.

[Commit 5f6d651](https://github.com/vltanh/lean4-tic-tac-toe/commit/5f6d651e533919a5211c7e12a5342cb3c76c57c7) adds only that environment line. The [normal PR workflow at that head](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49387181491) also passed. The latest formal promotion preserves the allocator workflow, proof source, receipt, timeouts and memory checks.

### Accepted executable research scope

These counts refer to the stated local frames on the [research checkpoint branch](https://github.com/vltanh/lean4-tic-tac-toe/tree/research/five-cube-recovery-checkpoint). They are not percentages of the whole game.

| Family | Accepted / total | Remaining |
| --- | ---: | --- |
| Primary H7 | **60,263 / 60,395** | **132: 64 regular, 68 hard** |
| Fixed-O6=30 H6 | 6,308 / 6,555 | 247 |
| H5 after X4={0,1,60,120}, O4={4,31,33,62} | **35 / 117** | **82** |

The accepted H5 values are **9,14,19,29,30,32,34,37,39,40,41,44,47,49,54,57,59,61,64,69,74,79,80,81,84,89,90,92,93,94,107,109,114,121,123**. H5=30 uses O5=90; H5=90 uses O5=30; the other 33 use O5=91.

The opening inventory remains **659 third-position continuations and 52,749 standard fourth-position continuations**. Twelve second-X choices are complete in the X1=1/O1=62 frame; **no whole first-move class is complete**.

### Recently accepted sources and current work

- **H5=49 and 109:** the [executable gate](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49372992310) passed all **230 first replies, 25,990 next interfaces and 282 ordinary-game fixtures**, both constructors and provider-lifetime checks. Independent recovery and exact readback of all 45 compressed outputs passed. These parents are included in the 35 accepted H5 cases.
- **Regular H7=2251 and 142514:** the [native gate](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49379797470) passed six phases, **440 callbacks, 218 pure leaves and 82 ordinary-game fixtures**. All five reference hashes and all 20 compressed-output readbacks passed. These positions are included in both the accepted primary count and the public 177-position Lean count.
- **Four additional regular H7 roots: 52621, 142524, 240757 and 244563.** Their [actual source gate](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49402731183) and independent recovery passed all **eight phases, 880 callbacks, 436 pure leaves and 178 ordinary-game fixtures**. All **seven original reference hashes** matched the independent replay's **4,707 moves**, all ending OWIN. Both completed constructors and all **24 original compressed-output readbacks** passed. The run took **263.48 seconds**, with reported RSS **36,388 KiB** under the unchanged 245,760 KiB cap. The frozen producer and receiver had passed **30 producer controls and 131 receiver controls**. These four positions reduced the primary residual to **137** before the hard-family result below. Their Lean package has passed **55 producer controls and 116 receiver controls**; compilation is pending, so they do not increase the public 177-position formal count.
- **Five hard H7 roots: 121673,122097,122933,124130,133878.** The [native gate](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49417093565), independent recovery and exact readback of all **26 compressed outputs** passed. All **nine phases, 1,100 callbacks, 545 pure leaves, 555 timing checks and 126 ordinary-game fixtures** completed. All **eight independent reference hashes** matched: **123 OWIN, three DRAW, 3,862 checked moves and 4,533 opaque payloads**. The original run took **97.60 seconds**, with reported RSS **29,772 KiB** under the unchanged 245,760 KiB cap. Both completed constructors passed the exact **47-input default boundary**. These five roots reduce the primary residual to **132**; they have no concrete Lean instance yet. The interrupted initial verifier batch remains explicitly recorded; all 126 ordinary reference games were preserved without recalculation.
- **Additional regular candidates:** pair **242827,244573** has independently checked complete reply books. Its review distinguishes **102 donor rows from 100 selected supports** and preserves the original stricter census failure. Pair **41957,180950** has a completed candidate search awaiting independent full review. These candidates have no native or Lean admission yet.

[Latest accepted four-position source and exact archive provenance](https://github.com/vltanh/lean4-tic-tac-toe/blob/892c5cbef265362947cb626ddfe598013d7abb43/exploration/recovery_checkpoint/progress208/review/regular_source002_accepted.json).

### Reproduce the latest formal result

Using the repository's pinned toolchain:

```sh
cd ordinary-5x5x5
LEAN_NUM_THREADS=1 lake build FiveCube.RegularTwoH7.Strategy
LEAN_NUM_THREADS=1 lake env lean -j1 -s65536 scripts/AuditRegularTwoH7.lean
```

PR #3 remains open while the ordinary five-cube outcome is unresolved.
