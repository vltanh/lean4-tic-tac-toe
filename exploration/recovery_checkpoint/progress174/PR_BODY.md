## Status

The ordinary **5×5×5 game remains unresolved**. PR #3 is open and unmerged. The public branch contains a kernel-checked local nonloss theorem; the research branch contains the broader computational strategies and their evidence.

### Public Lean result

`FiveCube.Hard131268Early24.nonloss_before_O6` proves the local position X = {0,1,20,60,100,120}, O = {4,31,33,62,91}, with O6 = 24, for every finite horizon. It covers 113 first replies, 330 leaves and 2,964 local proofs in 51 generated Lean files. Its only axioms are `propext`, `Classical.choice` and `Quot.sound`. The public head remains [82ac553](https://github.com/vltanh/lean4-tic-tac-toe/commit/82ac553eb4abf36be4be70161c848879faa3a5ce); all 13 public CI checks passed. A separate Lean build for the accepted 150-position Source006 family is being prepared.

### Research checkpoint 174

[Immutable evidence](https://github.com/vltanh/lean4-tic-tac-toe/tree/6ff3f9c6fdb92fad7424eefca82eb0f7d1da9ec4) contains 304 added files in three verified staging commits. Five final status/review files bring this checkpoint to **309 additions, with no changes to existing files**.

- **The 30-position Source005 repair002 is accepted.** Its fresh original passed all six phases, 12 retained supports, 3,330 actual-board counter callbacks and 3,300 OWIN deviations. All 22 original files and the 44-input default passed the frozen receiver. Primary-family accepted coverage is now **60,155**. The earlier repair001 job failed with checkout still recorded unfinished; its single original-log request yielded no usable payload and will not be retried. The 30 positions receive credit once. [Accepted receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/6ff3f9c6fdb92fad7424eefca82eb0f7d1da9ec4/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source005_repair002/recovery001/recovered_receipt.json)
- **H5 continuations 92 and 94 are accepted.** The controller passed 230 first replies, 25,990 next interfaces, 44 ordinary fixtures and 86 mutation probes. It uses actual free-cell rank 115→113 and retains each child’s rank separately. The run took 321.97 seconds with peak RSS 139,940 KiB, below the unchanged 245,760 KiB limit. Its 515-input default passed recovery. [Receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/6ff3f9c6fdb92fad7424eefca82eb0f7d1da9ec4/exploration/recovered_second_frontier001/root_shared_early0_001/h5_pair92_94_controller001/recovery001/recovered_receipt.json)
- **Discovery024 found candidates for 36 of 240 residual targets.** It retained 28 rows; 104 regular targets and all 100 hard holdouts remain unknown in that run. These are candidates pending a fresh union and ordinary-source verification. [Candidate recovery](https://github.com/vltanh/lean4-tic-tac-toe/blob/6ff3f9c6fdb92fad7424eefca82eb0f7d1da9ec4/exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery024/recovery001/recovered_receipt.json)

The three new original endpoints were each read once after frozen numeric bindings and identity tests. All **38 original gzip objects, 314,891 bytes**, were read back exactly from the staged tree. Earlier failed runs remain diagnostic.

### Fresh gates

| Gate | Scope | Review before launch |
|---|---|---|
| Additional184 H6 controller | 184 roots; 20,792 first interfaces; 11 accepted children; six phases; 17 outputs; 451-input default | Exact accepted Source005/006 binding; all 420 inherited files checked; independent peer; root 12 focused cases; author 30 focused cases plus three identity cases |
| Shared early104 discovery | 44 canonical families covering 88 H6 roots; 11,682 shared targets; 14,520 literal family leaves | Full input replay and producer peer; root 19 cases including three compressed pipelines; author 57 cases plus three identity cases |

The 184 controller still requires its own complete fresh run. If accepted, it would raise O6=30 H6 coverage from 6,014 to 6,198, leaving 357 gaps. The 39/47/59/107 H5 compositions await that accepted controller.

Shared early104 is candidate-only: three actual frames, six bounded search passes, one active coverage table and current-run reconstruction of all 44 family books. Stale first-pass snapshots retain diagnostics and receive no complete-family credit. Neither candidate matching nor synthetic tests supply ordinary strategy validity.

All 166 existing workflows are excluded by their push filters. The two new workflow selfpaths are the first two changed paths. Each new run receives exact numeric binding tests before original output access.

### Accepted scope and gaps

| Scope | Accepted now | Outside the accepted domain |
|---|---:|---|
| Targeted primary H7 family | 60,155 positions | 240 targets |
| O6=30 H6 family | 6,014 of 6,555 roots | 541 roots |
| Local H5 continuations under X4={0,1,60,120}, O4={4,31,33,62}, O5=91 | X5=9,29,32,34,37,57,92,94 | 109 of 117 legal fifth moves |
| Opening after X1=1, O1=62 | 12 complete second-X moves in 6 of 46 classes | 111 physical moves in 40 classes |

Even completing all 12 named H5 targets would leave 105 literal moves in 59 orbits. No complete first-move class or empty-board result is claimed.

### Why six was easier for this method

The [six-cube proof outline](https://github.com/vltanh/lean4-tic-tac-toe/blob/82ac553eb4abf36be4be70161c848879faa3a5ce/README.md#proof-outline) uses a checked opening book to reach surviving lines that can be defended on disjoint components. Five has shorter winning lines, and the remaining opening branches do not yet all admit certified decompositions. Fewer cells alone does not make this structural proof easier.

See [checkpoint status](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress174/STATUS.md) and [launch contracts](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress174/review/launch_readiness.json).
