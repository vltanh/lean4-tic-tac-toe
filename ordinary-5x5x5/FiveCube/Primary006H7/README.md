# A kernel-checked family of 150 ordinary H7 defenses

For every one of the 150 literal X7 positions in [Positions.lean](Positions.lean), O can prevent X from winning for every finite horizon. Each X position contains `{0,1,60,120}`; the other three marks are fixed by that file's `admitted` list. O has already marked `{4,30,31,33,62,91}` and replies O7=32.

The exported theorem is:

```lean
FiveCube.Primary006H7.family_before_O7
```

It quantifies over every `fuel : Nat` and every `entry : Nat × Nat` belonging to `admitted`. The first component is the source index; the second is the literal X bitboard. `scope_size`, `scope_unique` and `positions_unique` establish exactly 150 distinct indices and positions. The corresponding `family_after_O7` theorem starts after O marks 32.

## Construction

O7=32 threatens the line through 30,31,32,33,34. The reusable [one-endpoint counter lemma](../OneEndpointDefense.lean) handles every legal X reply. For the blocking reply X8=34, the selected O8 reply reaches an explicit local defense book. The generator retains 116 distinct supports, supplying 4,200 component uses and 3,450 crossing pairs across the 150 books. All local strategies are represented by Lean terms.

The family contains 45 generated Lean modules: 33 local-proof modules, 10 leaf modules, `Positions.lean` and `Strategy.lean`. Together with the reusable lemma and [axiom audit](../../scripts/AuditPrimary006H7.lean), this change adds 47 Lean files. The audit script is also part of the 46-file generated source roster checked by the original build. There are 3,589 local proofs; the largest local board has 17 cells.

## Verification and provenance

The exact sources in this directory were freshly generated, compiled and audited in [Actions run 49205149534](https://github.com/vltanh/lean4-tic-tac-toe/actions/runs/49205149534), job 151371584077, using Lean 4.36.0. The build used the public parent `82ac553eb4abf36be4be70161c848879faa3a5ce` and preserved its 22 foundation files. It compiled 46 module objects and audited 27,367 declarations, including all six required entry declarations. The only allowed axioms are `propext`, `Classical.choice` and `Quot.sound`.

The independent [recovery receipt](https://github.com/vltanh/lean4-tic-tac-toe/blob/b076f2ab6197a2217a5b9ca335c51c5b36032698/exploration/recovered_second_frontier001/root_shared_early0_001/primary006_h7_lean001/recovery003/recovered_receipt.json) checks the exact generated position and strategy bytes, all generated file hashes, compilation roster, source identity and axiom-audit results. The [archive index](https://github.com/vltanh/lean4-tic-tac-toe/blob/b076f2ab6197a2217a5b9ca335c51c5b36032698/exploration/recovered_second_frontier001/root_shared_early0_001/primary006_h7_lean001/recovery003/archive_index.json) preserves all 53 original files and the original compressed envelope. The original log was retrieved once and immediately journaled; its compressed envelope was read back exactly from the immutable archive. [Machine-readable provenance](provenance.json) records the accepted source and exact file roster.

From `ordinary-5x5x5`:

```sh
LEAN_NUM_THREADS=1 lake build FiveCube
lake env lean -j1 -s65536 scripts/AuditPrimary006H7.lean
```

The umbrella module imports this strategy, and the normal Lean CI runs the audit. Python and native search outputs are provenance, not logical premises of these Lean theorems. The proofs use kernel evaluation and explicit terms.

## Scope

This result covers exactly the listed 150 later-game positions. It does not complete a first-move class or settle the empty-board 5×5×5 game. Existing opening counts remain unchanged.
