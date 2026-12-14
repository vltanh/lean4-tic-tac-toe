# Early104 own100 guard sources

Both ghost63 and ghost123 are complete. This package proves these guard
sources only. It does not by itself claim the complete early104 source, a
complete third position, or a Lean-kernel proof of these certificate data.

For ghost `g` in `{63,123}`, the original frame is
`X5={0,1,4,104,g}`, `O6={3,20,33,62,93,186-g}`. The guard handles all
113 H7 positions additionally containing 100. If 91 is free it plays O7=91;
if 91 is already owned it plays O7=31. The normal pair branch contains 6,216
unordered H8 positions and 12,432 ordered H7/H8 bindings.

| Source | Pure H8 roots | Finite H8 roots | Separate owned91 source | Latest pure handoff |
| --- | ---: | ---: | --- | --- |
| ghost63 | 6,202 | 14 | 111 pure H8 leaves | O10 |
| ghost123 | 5,442 | 774 | 106 pure H8 leaves and 545 pure H9 leaves | O13 |

These are source handoff bounds. A surrounding ordinary-game controller needs
its own composition argument and may make additional replies.

For ghost63, the finite pair roots have 1,524 pure H9 and 214 H10 terminal
occurrences. For ghost123, the pair source has 83,780 pure H9, 62,548 H10,
16,108 H11, 6,362 H12 and 2,424 H13 terminal occurrences. Shared subtrees
count separately for each incoming history.

Every finite node records exact equal-turn occupied sets, every legal next X
move, a legal O reply blocking any current unique X finishing cell, and either
a flat pure certificate or a complete child node. Both occupied sets grow on
every edge. Remaining depth is derived from the tree, and runtime lookup binds
the complete policy payload. Virtual O wins never terminate a source. An
ordinary caller may separately recognize an actual O win.

The independent gate reconstructs all 109 lines and all 6,216 H8 positions.
It freshly checks every direct certificate and every finite terminal, checks
node and terminal counts at each round, and executes every ordered finite
callback. Pure continuation fixtures reach full-board DRAW. Cached local-game
answers use the unchanged exact recurrence; bounded caches and memory limits
are restored.

Run each default full source and wrapper gate from the repository root:

```sh
python ordinary-5x5x5/last4_early104_guards/verify.py --ghost 63
python ordinary-5x5x5/last4_early104_guards/verify.py --ghost 123
```

The optional `--reuse-completed-pair` requires an existing complete pair
receipt with exact current pins. The default `GuardFamily(ghost)` requires
complete pair and wrapper receipts. Candidate selectors and finalizers are
not proof premises.

The public API is `GuardFamily.reply(x7)`, `reply_own100_h8(x8)`,
`step(policy,xp)`, `proof_inputs()`, and `pin_check()`. Module
`completed_receipt(ghost)` and `proof_inputs(ghost=None)` expose checked
source pins. The receipt derives `max_reply_remaining` after O7 and the
pair-only `max_own100_h8_remaining` after O8. Those values are 3 and 2 for
ghost63, and 6 and 5 for ghost123. The shared finite schema has no
index-specific exceptions.
