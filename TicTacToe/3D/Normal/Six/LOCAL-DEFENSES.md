# Local reply certificates

The outer strategy assigns every live line to a disjoint set of free cells. A local goal is the intersection of an assigned line with those cells. Breaker secures the line by securing that local goal.

A position is the family of goals Maker could still complete. A goal that contains another can be discarded. Cells in the remaining goals are numbered consecutively, in increasing order of their preceding labels. For the roots, original labels are indices in the component's cell list. Original root families are sorted by increasing number of entries, then lexicographically by their sorted integer masks. Each interior state uses its own local numbering.

The gzip-compressed JSON contains two lists. Entry `roots[t]` names the node for original family number `t`. Entries of `nodes` use these three formats.

- `[]` certifies an empty family.
- `[a,b,k]` reserves a pair. On its two-cell board, reply to a move in the pair by claiming its mate. This secures every goal containing both cells. Delete both cells from each other goal, normalize the resulting family, and handle it on the disjoint remaining board using node `k`.
- `[[b0,k0,b1,k1,...]]` records all replies. If Maker chooses cell `a`, Breaker chooses `b_a` and enters node `k_a`. Delete all goals containing the reply, remove the Maker cell from every remaining goal, and normalize.

All children precede their parents. At a pair split, both policies may run concurrently on their disjoint cell sets, responding locally to Maker's move. A move outside the remaining boards may be answered in any free cell. An extra Breaker mark can be treated as available in the simulated strategy. If the simulated strategy names an already claimed Breaker cell, play another free cell and continue the simulation. The real Breaker always owns at least the cells needed by that simulation.

The checker validates all move and response indices, compares the full family on every reused node, tests every listed pair against the actual goals, and rejects any nonempty board with an immediate Maker win. It requires a defense for every relevant Maker choice. It uses only Python's standard library.
