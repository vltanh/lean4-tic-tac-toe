# Owned124 pure primary source boundary

This package is an independent proof boundary for two post-O7 source frames.
It contains no completed source theorem until the corresponding `ghost41/` or
`ghost83/` data and fresh `verified.json` receipt exist. The code-readiness check
never creates that receipt.

For ghost `g` in `{41,83}`, the fixed X marks are `{1,120,124,g}` and the final O
marks are `{0,20,33,62,91,104,124-g}`. Three further X marks are chosen from the
113 free variables, with cell 4 excluded from this source domain. There are
234,136 raw colex positions. Exactly 233,764 are safe; 371 current-four positions
and one X win are outside the contract. There are no quiet forks in either frame.
The excluded positions must have zero tokens, and every safe position must have
a positive token.

## Independent proof

The finalizer trims unused originals, deduplicates identical allocations, and
remaps the complete token array. It rejects incomplete candidates before writing
the output directory. It does not certify any allocation.

The cold gate first checks every retained original with the public exact local
game solver at its first actual witness. Local games depend only on the fixed O
set and reserved masks. The native checker then reconstructs all 234,136 actual
positions from zero. It checks actual support disjointness and a fresh crossing
matching at every safe position. A supported Hall template is only a redundant
comparison with that fresh matching. No saved matching, discovery truth cache,
candidate library or candidate bitmap is accepted as proof.

The Python runtime lookup is checked against every native-checked token. Every
excluded state is rejected. A deterministic sample spans the domain and every
used slice axis, followed by a pure full-board continuation to DRAW. Virtual O
wins do not terminate the source. Both normal and nested-exception exits restore
all patched verifier aliases, counters, cache identities and address-space limits.

The receipt contains only deterministic proof fields and repository-relative
input pins. Timing and peak RSS are printed separately. Replaying into an existing
receipt requires byte equality. Source data and all transitive executable package
initializers are pinned.

## Commands

Run from the repository root, with assertions enabled:

```bash
python exploration/recovered_next_global/owned124_work/main_proof/boundary_check.py
python exploration/recovered_next_global/owned124_work/main_proof/finalize.py --ghost 41 --table FROZEN_TABLE --coverage FROZEN_COVERAGE
python exploration/recovered_next_global/owned124_work/main_proof/verify.py --ghost 41
```

The same commands apply to ghost 83. The finalizer accepts only a complete frozen
table/coverage pair. `boundary_check.py` uses the two immutable partial seeds only
to verify rejection; it performs no certificate replay.

## Runtime API

`source.Family(g)` requires a completed exact receipt. `policy(x7)` returns a pure
policy with exact X/O sets, `remaining: 0`, and a copied flat certificate.
`lookup(x7)` returns that certificate alone. `step(policy,xp)` returns an actual
legal reply and another pure policy, or the exact 63-X/62-O full-board DRAW.
`proof_inputs()` includes the family's receipt, and `pin_check()` revalidates its
inputs. This source package makes no whole-fifth, fourth, third or opening claim.
