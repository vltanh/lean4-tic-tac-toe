# Early104 own100 guard sources

Ghost63 is complete. Ghost123 is not supplied, and its default constructor fails
closed. This package proves a source guard only; it does not claim the complete
early104 source, a complete third position, or a Lean-kernel proof of these data.

For ghost63, the original frame is X5={0,1,4,63,104},
O6={3,20,33,62,93,123}. The guard handles all113 H7 positions additionally
containing100. If91 is free it plays O7=91; if91 is already owned it plays O7=31.
The pair branch contains6,216 unordered H8 positions and12,432 ordered H7/H8
bindings. Its data give6,202 pure H8 defenses and14 complete finite books,
with1,524 pure H9 leaves and214 H10 leaf occurrences. The separate owned91
book has111 pure H8 leaves. Permanent pure defense is reached by O10.

The finite-book schema is independent of the listed indices and their depth.
Every node has exact equal-turn occupied sets, every legal next X move, a legal
O reply blocking any current unique X finishing cell, and either a flat pure
certificate or a complete child node. Both occupied sets grow on each edge.
The stored remaining depth is computed from the tree, and runtime lookup binds
the complete policy payload. Virtual O wins never terminate a source. An
ordinary caller may separately recognize an actual O win.

The independent gate reconstructs all109 lines and all6,216 H8 positions. It
freshly checks every direct certificate and every finite terminal, checks the
node/terminal counts at every round, and executes all ordered finite callbacks.
Shared subtrees count separately for each incoming history. Pure continuations
are also exercised through full-board DRAW. Cached local-game answers use the
unchanged exact recurrence; bounded caches and memory limits are restored.

Run the full source and wrapper gate from the repository root:

```sh
python ordinary-5x5x5/last4_early104_guards/verify.py --ghost 63
```

The optional `--reuse-completed-pair` requires an existing complete pair receipt
with exact current pins. The default `GuardFamily(ghost)` requires complete pair
and wrapper receipts. Candidate selectors and the finalizers are never proof
premises.

The public API is `GuardFamily.reply(x7)`, `reply_own100_h8(x8)`,
`step(policy,xp)`, `proof_inputs()`, and `pin_check()`. Module
`completed_receipt(ghost)` and `proof_inputs(ghost=None)` expose checked source
pins. The receipt derives `max_reply_remaining` after O7 and the pair-only
`max_own100_h8_remaining` after O8. These are3 and2 for ghost63. The same finite
schema permits later ghost123 data without index-specific code exceptions.
