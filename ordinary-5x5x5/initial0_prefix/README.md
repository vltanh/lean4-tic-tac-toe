# Initially owned 0 fifth-root defense

This package proves an ordinary nonlosing continuation for all **6,783**
fifth-X positions satisfying `{0,1,120} ⊆ X5`, `|X5|=5`, `124 ∉ X5`,
and `O4={4,33,62,91}`, provided X has neither an existing winning line nor
four marks on a line unblocked by O4. A terminal result or certified permanent
defense is reached by **O10**. This is a conditional position theorem; it does
not determine the empty-board outcome, and its policy is not Lean-formalized.

Cells use `25*x+5*y+z`, with each coordinate from 0 through 4. The maps G and J
in `domains.py` normalize 6,779 roots to the canonical base `{19,24,120}`.
The corresponding physical O5 replies are 24 and 104. Three remaining roots
use `initial0_corner_roots` at O5=60; the final root uses
`initial0_startup_small` at O5=124. J is not an involution, so all replies and
certificates are pulled back with its explicitly checked inverse.

## New source and actual timing

The new source covers all nonwinning X7 containing `{19,24,120,124}` with
`O6={0,4,33,62,91,100}`: 246,905 raw positions with exactly 3 genuine X-win
exclusions. The archive has 246,371 direct H7 entries,
11 literal H8 books and 520 parents delegated to
9 complete shared H8 tables. The shared tables have 4
explicit H9 reserve books. Every reserve is bound to its exact actual X/O
state and every legal next X move; no uncovered entry is silently omitted.

The outer source's O9 bound does not add a turn to the prefix. An earlier
forced block is exchanged with a later corner move only when both histories
reach the identical occupied sets. The independent geometry checks all 372
forced sixth positions and their 42,036 seventh-move histories, including
the 9 separate both-corner exchanges. Actual quiet callers cannot reach any
of the three source X wins.

## Verification and interface

From the repository root:

```sh
python3 ordinary-5x5x5/initial0_prefix/verify.py
```

The default gate regenerates the 109 winning lines and the complete root
domain, replays every new local game and every assigned crossing matching,
checks every literal/shared late book, and exhausts all 780,045 actual X5/X6
setup histories. It then checks forced exchanges, actual continuation calls,
and both coordinate pullbacks. It fails on any missing, malformed or changed
source. The archive contains only original allocation masks, explicit
coverage tokens and actual finite response books; discovery programs and
search checkpoints are not imported.

The published `initial0_normal`, `corner_prefix`, `initial0_corner_roots`
and `initial0_startup_small` theorems are explicit hash-bound premises.
`--full-sources` additionally reruns their full source gates.
`--composition-only` and `--geometry-only` are labeled partial checks and
do not establish the complete package theorem.

```python
from initial0_prefix.strategy import Family, start, advance
family = Family()
reply, node = start(x5, family)
reply, node = advance(node, next_x_cell, family)
```

Nodes retain the physical occupied sets. A `handoff` node carries a checked
certificate; ordinary terminal nodes are checked directly. Other nodes
continue through `advance` until the certified handoff or terminal result.
