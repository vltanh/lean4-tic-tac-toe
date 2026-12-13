# Five-cube research checkpoint 172

The ordinary **5×5×5 game remains unresolved**. This PR is open and unmerged. The public branch contains a kernel-checked local nonloss theorem; the research branch contains the broader computational strategy work and its evidence.

### Public Lean result

`FiveCube.Hard131268Early24.nonloss_before_O6` proves the local position with X = {0,1,20,60,100,120}, O = {4,31,33,62,91}, and O6 = 24 for every finite horizon. It covers 113 first replies, 330 leaves and 2,964 local proofs in 51 generated Lean files. The only axioms are `propext`, `Classical.choice` and `Quot.sound`. The public head remains [82ac553](https://github.com/vltanh/lean4-tic-tac-toe/commit/82ac553eb4abf36be4be70161c848879faa3a5ce); all 13 public CI checks passed.

### Research checkpoint 172

[Immutable evidence](https://github.com/vltanh/lean4-tic-tac-toe/tree/d75cb3e653d7ceb7f3086d96d3f0c9475bb38bcb) contains 418 added files across three verified staging commits. The final checkpoint adds five review/status files. Existing research files are unchanged.

- **Parent 92 and parent 94 source002 gates are accepted.** Each supplies two canonical/XY H6 roots and 226 H7 interfaces. The two gates checked 104 and 111 retained rows, respectively; each completed all six phases and preserved all 22 original export files. Their H5 composition gate is being prepared separately.
- **The old 30-position source005 run remains diagnostic only.** All six proof/runtime phases returned zero, but the driver and exporter still asserted four public batches instead of the declared one. Both postconditions now use the declared schedule; a complete fresh gate is required.
- **The old H5 9/29 run remains unaccepted.** Geometry, runtime, 44 ordinary fixtures and guards completed, but aggregation reached 298,844 KiB against the unchanged 245,760 KiB cap. Its frozen log decoder also rejected interleaved stderr. The original log is preserved; a separately labelled protocol projection was used only to archive diagnostics. The retry releases closed strategy families before constructing the next independent family and preserves both constructor checks.
- **Discovery023 supplies 150 additional candidates.** Root replay checked all 34 inputs and all 10 derived outputs, including 1,479,347 matching crossings and the local recurrences. Candidate rows do not establish an accepted source by themselves.

The three new workflows run the repaired 30-position source, the 150-position source006, and H5 9/29 controller002. Each has a frozen producer, independent receiver, exact input/port audits and focused adversarial checks. Numeric run/job bindings and identity checks must be frozen before each original result is read. Both run/export commands use one ordered output stream. All 160 existing workflows are excluded by their push filters; the three new workflow selfpaths are first in the changed-file list.

All **76 original gzip objects, 307,533 bytes**, were read back from the staged tree against their preserved byte/hash identities. Each original job endpoint was read once. Completed parent evidence, failed-run diagnostics, original logs and exact compressed objects are retained.

### What is proved, and what remains

| Scope | Accepted now | Still pending |
|---|---:|---|
| Primary H7 family | 59,975 positions | 30 repaired-source positions; 150 new candidates; 240 unresolved positions |
| O6 = 30 H6 family | 6,014 of 6,555 roots | 541 roots outside the accepted domain |
| Local H5 continuations under X4 = {0,1,60,120}, O4 = {4,31,33,62}, O5 = 91 | X5 = 32, 34, 37, 57 | 9/29 retry; 92/94 composition; further continuations |
| Opening frontier after X1 = 1, O1 = 62 | 12 complete second-X moves in 6 of 46 classes | 111 physical moves in 40 classes |

If the 30- and 150-position sources are accepted and their proposed wrapper passes, the conditional H6 union would reach 6,198 roots, leaving 357 gaps. The additional 184 roots depend on source005 only (19), source006 only (148), or both (17). They are not yet accepted. The later 39/47/59/107 controllers also remain conditional.

The earlier-parent inventory has 117 legal fifth moves in 67 symmetry orbits. Even completing all 12 named H5 targets would leave 105 literal moves in 59 orbits. No complete first-move class or empty-board result is claimed.

### Why six was easier for this proof method

The [six-cube proof outline](https://github.com/vltanh/lean4-tic-tac-toe/blob/82ac553eb4abf36be4be70161c848879faa3a5ce/README.md#proof-outline) uses a checked opening book to reach positions whose surviving lines admit defenses on disjoint components. Five has shorter winning lines, and the current opening branches do not yet all have a certified decomposition of that kind. Fewer cells alone does not make this structural proof easier.

See [checkpoint status](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress172/STATUS.md), [launch contracts](https://github.com/vltanh/lean4-tic-tac-toe/blob/research/five-cube-recovery-checkpoint/exploration/recovery_checkpoint/progress172/review/launch_readiness.json), [candidate union audit](https://github.com/vltanh/lean4-tic-tac-toe/blob/d75cb3e653d7ceb7f3086d96d3f0c9475bb38bcb/exploration/recovered_second_frontier001/root_shared_early0_001/primary023_fresh_union001/audit.json) and [earlier-parent incidence](https://github.com/vltanh/lean4-tic-tac-toe/blob/d75cb3e653d7ceb7f3086d96d3f0c9475bb38bcb/exploration/recovered_second_frontier001/root_shared_early0_001/earlier_h5_frontier023_assessment001/incidence.json).

## Evidence commits

- Stage 1: `d8eba27d1ade521d42e7c3c700f29db2eb403e62` — 170 additions, including both accepted parent source002 archives and the failed source005 archive.
- Stage 2: `0776b63a1fda781bf5305645198d499ab8f71c79` — 68 additions, including the failed 9/29 archive and checked Discovery023 frontier.
- Stage 3: `d75cb3e653d7ceb7f3086d96d3f0c9475bb38bcb` — 180 additions, including the three reviewed fresh gates and their receivers.

The public Lean branch is unchanged. The full ordinary 5×5×5 result is not closed.
