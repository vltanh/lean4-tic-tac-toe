## Ordinary 5 × 5 × 5: verified progress, full game still open

This PR develops defensive strategies for the remaining ordinary five-cube case. **It does not prove the empty-board outcome or close a complete first-move class.** The formal Lean results below concern exact later positions. The larger executable research certificates have their own independent recovery gates.

### New Lean proof on this PR

[c25e1dc](https://github.com/vltanh/lean4-tic-tac-toe/commit/c25e1dc94b30fa4d6bcf3ee89fa85c52475c43e2) adds `FiveCube.AdaptiveTenH7.family_before_O7`: ordinary nonloss for every finite horizon at ten literal positions, with

- X7 = {0,1,20,60,100,120,v}, for **v = 23,38,43,58,63,68,83,88,93,103**;
- O6 = {4,30,31,33,62,91}, followed by O7 = 32.

The ten boards are disjoint from the earlier families:

| Formal H7 family | Distinct literal positions |
| --- | ---: |
| Primary006 | 150 |
| Primary009010 | 10 |
| AdaptiveFive | 5 |
| AdaptiveTen | 10 |
| **Combined scope** | **175** |

Each new position has a complete 109-reply adaptive book. The proof supplies **1,090 explicit leaf embeddings and 1,267 local proofs**, preserving X-before-O timing through the unchanged one-endpoint lemma.

The [isolated kernel run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49357813076) and independent recovery passed. The build and audit checked **51 generated Lean files**, and the axiom audit checked **13,199 declarations**, including all eight required entries. Permitted axioms remain `propext`, `Classical.choice` and `Quot.sound`. All **23 foundations and 33 previously promoted AdaptiveFive files are unchanged**. Every promoted source matches the accepted original archive, whose compressed envelope was also preserved and read back exactly.

The PR adds the new theorem to the normal aggregate import and its CI axiom audit. **Integration CI is pending after the allocator fix.** At c25e1dc, the unchanged `third163124` job exceeded its 393,216 KiB lifetime-peak limit by 124 KiB; one unchanged retry exceeded it by 8 KiB. Both failures remain preserved. The [frozen diagnostic](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49385724711) passed with `MALLOC_MMAP_THRESHOLD_=131072`, reproducing the exact receipt after all 1,429 input checks, all 119 bindings and all four full-play fixtures. Peak RSS was **342,292 KiB**, leaving **50,924 KiB** below the unchanged cap. [Commit 5f6d651](https://github.com/vltanh/lean4-tic-tac-toe/commit/5f6d651e533919a5211c7e12a5342cb3c76c57c7) applies only that environment line; proof source, receipt, timeout and memory checks are unchanged. The normal PR workflow must still pass at this new head. All 13 workflows passed at the preceding formal head 78e6107. [Exact domain, proof, provenance and reproduction](https://github.com/vltanh/lean4-tic-tac-toe/blob/c25e1dc94b30fa4d6bcf3ee89fa85c52475c43e2/ordinary-5x5x5/FiveCube/AdaptiveTenH7/README.md).

### Accepted executable research scope

These counts refer to the stated local frames on the [research checkpoint branch](https://github.com/vltanh/lean4-tic-tac-toe/tree/research/five-cube-recovery-checkpoint), and are not percentages of the full game.

| Family | Accepted / total | Remaining |
| --- | ---: | --- |
| Primary H7 | **60,254 / 60,395** | **141: 68 regular, 73 hard** |
| Fixed-O6=30 H6 | 6,308 / 6,555 | 247 |
| H5 after X4={0,1,60,120}, O4={4,31,33,62} | **35 / 117** | **82** |

The accepted H5 values are **9,14,19,29,30,32,34,37,39,40,41,44,47,49,54,57,59,61,64,69,74,79,80,81,84,89,90,92,93,94,107,109,114,121,123**. H5=30 uses O5=90; H5=90 uses O5=30; the other 33 use O5=91.

The corrected eight-H5 controller for **14,19,54,69,74,79,89,114** passed its [fresh actual run](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49350958360) and independent recovery: **920 first replies, 103,960 next-move checks, all 392 ordinary-game fixtures, both completed constructors and the provider-lifetime checks**. Peak RSS was **202,460 KiB** under the unchanged **245,760 KiB** cap; total time was **3,543.98 seconds** under 7,200 seconds. Its 861-input default boundary and all original exports are archived. The earlier failed source at **426,540 KiB** and diagnostic replay at **425,480 KiB** remain failed and preserved; the accepted result comes from the separately reviewed material memory repair.

The opening inventory remains **659 third-position continuations and 52,749 standard fourth-position continuations**. Twelve second-X choices are complete in the stated X1=1/O1=62 frame; no whole first-move class is complete.

### Newly accepted research sources and current work

- **H5=49 and 109:** the [fresh executable gate](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49372992310) passed all **230 first replies, 25,990 next interfaces and 282 ordinary-game fixtures**, with both constructors and provider-lifetime checks. Reported source RSS was **148,076 KiB** under the unchanged 245,760 KiB cap; total time was **3,034.72 seconds**. Independent recovery accepted the source, and all 45 original compressed outputs were read back exactly from the staged archive. These two parents are included in the 35 accepted H5 cases above.
- **Regular H7 roots 2251 and 142514:** the [fresh native gate](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49379797470) passed all six phases, **440 callbacks, 218 pure leaves and 82 ordinary-game fixtures**. All five independent reference hashes matched. The source completed in **98.03 seconds**, with reported RSS **35,796 KiB** under the unchanged 245,760 KiB cap. All 20 original compressed outputs were read back exactly. These two positions reduce the primary residual to **141**. Their Lean translation and matched receiver are being prepared; they are not yet included in the public 175 formal positions.
- **Next four H7 candidates: 52621, 142524, 240757 and 244563.** Both symmetric pairs now have independently checked complete 109-reply books. The combined candidate model has **880 callbacks, 436 pure leaves, 178 selected supports and eight finite nodes**. Its native producer and receiver are being prepared under the existing budgets. These four candidates are not included in the accepted counts.

[Accepted scope and immutable recovery checkpoint](https://github.com/vltanh/lean4-tic-tac-toe/blob/6aa345cc1a1950716aa896790a26d2cbb4f99133/exploration/recovery_checkpoint/progress204/accepted_scope.json).

### Reproduce the new formal result

Using the repository's pinned toolchain:

```sh
cd ordinary-5x5x5
LEAN_NUM_THREADS=1 lake build FiveCube.AdaptiveTenH7.Strategy
LEAN_NUM_THREADS=1 lake env lean -j1 -s65536 scripts/AuditAdaptiveTenH7.lean
```

The public aggregate build, independent source recovery and original-output archives remain separate checks. PR #3 stays open while the ordinary five-cube outcome is unresolved.
