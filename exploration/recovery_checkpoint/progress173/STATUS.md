# Five-cube research checkpoint 173

The ordinary **5×5×5 game remains unresolved**. This PR is open and unmerged. The public branch contains a kernel-checked local nonloss theorem; the research branch contains the broader computational strategies and their evidence.

### Public Lean result

`FiveCube.Hard131268Early24.nonloss_before_O6` proves the local position X = {0,1,20,60,100,120}, O = {4,31,33,62,91}, with O6 = 24, for every finite horizon. It covers 113 first replies, 330 leaves and 2,964 local proofs in 51 generated Lean files. Its only axioms are `propext`, `Classical.choice` and `Quot.sound`. The public head remains [82ac553](https://github.com/vltanh/lean4-tic-tac-toe/commit/82ac553eb4abf36be4be70161c848879faa3a5ce); all 13 public CI checks passed.

### Research checkpoint 173

[Immutable evidence](https://github.com/vltanh/lean4-tic-tac-toe/tree/9f75beb4a16bed7009114db355cfab81213ac484) contains 292 added files in two verified staging commits. Five final status/review files bring the checkpoint to 297 additions, with no changes to existing files.

- **150 additional H7 positions are accepted.** Source006 completed all six phases, checking 116 retained supports, 16,650 actual-board counter callbacks and 16,500 OWIN deviations. Its 44-input default contract and all 22 original files passed the frozen receiver. Primary-family accepted coverage is now **60,125**. [Receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/9f75beb4a16bed7009114db355cfab81213ac484/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source006/recovery001/recovered_receipt.json)
- **H5 continuations 9 and 29 are accepted.** The retry passed all 230 immediate replies, 25,990 geometric next interfaces, 44 ordinary fixtures and 32 mutation probes. Its peak RSS was 187,732 KiB, below the unchanged 245,760 KiB limit; the previous run had failed at 298,844 KiB. Both explicit and no-argument constructors passed after sequential disposal of completed families. The run took 441.54 seconds. [Receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/9f75beb4a16bed7009114db355cfab81213ac484/exploration/recovered_second_frontier001/root_shared_early0_001/h5_pair9_29_controller002/recovery001/recovered_receipt.json)
- **The 30-position repair001 remains unaccepted and unread.** Its worker is stalled at checkout. A separate repair002 namespace and concurrency group now provide an isolated fresh gate. All 11 proof/runtime/driver/exporter files are byte-identical to repair001, with the same 30-position domain, 12 supports, 1+1 batch schedule, 44-input default and resource caps. The domain will receive credit once across retries. [Retry audit](https://github.com/vltanh/lean4-tic-tac-toe/blob/9f75beb4a16bed7009114db355cfab81213ac484/exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source005_repair002/review/root_input_audit.json)

The original Source006 and 9/29 endpoints were each read once, after frozen numeric bindings and three identity tests. All **37 original gzip objects, 284,874 bytes**, were read back exactly from the staged tree. The earlier failed9/29 original remains diagnostic: its frozen decoder rejected interleaved stderr, and the separately labelled archival projection supplied no acceptance.

### Fresh runs

| Gate | Scope | Review before launch |
|---|---|---|
| H5 92/94 controller | Two H5 roots; 230 replies; 25,990 next interfaces; 44 fixtures; 515-input default | All 494 basis identities and 660 accepted early bindings reproduced; root9 focused cases; independent40 focused cases plus3 IDs and three complete synthetic pipelines |
| Discovery024 | 240 unresolved targets, including 140 regular queries and 100 hard holdouts | Two bounded 512-query passes, 741 hints, zero imports; full input audit; root29 focused cases |
| Source005 repair002 | Same30 positions as the stalled repair001 | Full namespace/pin audit, 197 matching checks, exact receiver port and independent seven-case pipeline/scope/identity evidence |

The 92/94 controller uses actual free-cell rank115→113 while checking each child's own rank separately. Its fresh ordinary-play gate is still required. Discovery024 produces candidates; its design-time accepted59,975/pending180 annotations remain frozen provenance, and do not import those candidates as proof. Each new run must receive exact numeric bindings and identity checks before its original output is read. All 163 existing workflows are excluded by their push filters; the three new selfpaths lead the changed-file list.

### Accepted scope and remaining gaps

| Scope | Accepted now | Remaining work |
|---|---:|---|
| Primary H7 family | 60,125 positions | 30 pending repair positions and 240 unresolved targets |
| O6 = 30 H6 family | 6,014 of 6,555 roots | 541 roots outside the accepted domain |
| Local H5 continuations under X4 = {0, 1, 60, 120}, O4 = {4, 31, 33, 62}, O5 = 91 | X5 = 9, 29, 32, 34, 37, 57 | 92/94 gate and further continuations |
| Opening frontier after X1 = 1, O1 = 62 | 12 complete second-X moves in 6 of 46 classes | 111 physical moves in 40 classes |

The proposed184-root H6 extension remains conditional on accepted source005 and its own complete wrapper gate. It would raise H6 coverage to 6,198, leaving357 gaps. Its dependencies divide into 19 roots needing source005 only, 148 needing source006 only, and 17 needing both. The 39/47/59/107 H5 compositions also await the accepted wrapper. Accepted child data alone does not admit either parent layer.

The earlier-parent inventory has 117 legal fifth moves in 67 symmetry orbits. Even completing all 12 named H5 targets would leave105 literal moves in 59 orbits. No complete first-move class or empty-board result is claimed.

### Why six was easier for this proof method

The [six-cube proof outline](https://github.com/vltanh/lean4-tic-tac-toe/blob/82ac553eb4abf36be4be70161c848879faa3a5ce/README.md#proof-outline) uses a checked opening book to reach positions whose surviving lines admit defenses on disjoint components. Five has shorter winning lines, and the current opening branches do not yet all admit a certified decomposition of that kind. Fewer cells alone does not make this structural proof easier.

See [checkpoint status](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress173/STATUS.md) and [launch contracts](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress173/review/launch_readiness.json).

## Evidence commits

- Stage 1: `1c64e39305b209a932d68593ddac53a2e2c41e22` — 116 additions, accepted Source006 and H5 9/29 originals, plus the frozen unread repair001 binding.
- Stage 2: `9f75beb4a16bed7009114db355cfab81213ac484` — 176 additions, three reviewed launch packages and receivers.

The public Lean branch remains unchanged. The full ordinary 5×5×5 result remains open.
