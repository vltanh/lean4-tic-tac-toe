# Owned124 pure primary sources

This package supplies the exact post-O7 source contracts for ghosts 41 and 83. Each default `Family` requires its own completed, exact-input-bound `verified.json`; an unverified data directory cannot be used as a completed source.

## Scope

Let `B = {1,120,124}`, `D = {0,20,33,62,91}`, and `R = {41,83,104}`. For ghost `g` in `{41,83}`, the initial X set is `B | {g}` plus three distinct variable cells, and the final O7 set is `D | (R - {g})`. The 113 variable cells exclude these fixed marks and cell 4. Cell 4 may be played in later pure continuations.

Each frame contains 234,136 raw positions. Its contract covers all **233,764 safe positions** with a pure certificate after O7. Exactly 371 current-four positions and one X win are excluded; there are no quiet forks. The two source domains have 7,022 and 6,592 retained original allocations, respectively.

This is a source contract. The earlier moves, excluded states, and whole-fifth or earlier opening composition require their own proofs. These Python/C++ certificate replays are not a new Lean kernel theorem.

## Full cold replay

Run from the repository root with Python 3, a C++20 compiler, and assertions enabled:

```sh
python3 -B -u ordinary-5x5x5/owned124_sources/verify.py --ghost 41
python3 -B -u ordinary-5x5x5/owned124_sources/verify.py --ghost 83
```

Each command regenerates geometry, solves every retained original's exact planar games at an actual witness, computes a fresh matching at every safe position, and checks all runtime lookups and excluded-state rejections. The Hall comparison is redundant with the fresh matching. Continued policies and full-board DRAW are checked, including continuations past virtual O wins. Runtime aliases, counters, caches, and address-space limits are restored.

The corresponding `ghost41/verified.json` or `ghost83/verified.json` pins the normalized data, all local proof code, and the transitive published primitives. Existing receipts must match a replay byte for byte. Timing and peak RSS are printed separately. `source.coverage` is the normalized one-based selector array checked by the gate; it is not accepted as a discovery proof premise.

## Runtime

Add `ordinary-5x5x5` to Python's module path:

```python
from owned124_sources.source import Family

family = Family(41)  # or 83; requires its completed receipt
policy = family.policy(x7)
reply, policy = family.step(policy, next_x)
```

`lookup(x7)` returns the flat certificate alone. Pure policies carry exact X/O sets, `mode='pure'`, and `remaining=0`. `step` gives an actual legal O reply and another pure policy; the only no-reply outcome is a full-board DRAW with 63 X and 62 O marks. Virtual O wins do not stop this source policy. Preserve the returned policy unchanged.

The family exposes `receipt`, `proof_inputs()` including its receipt, and `pin_check()`. Module `completed_receipt(ghost)` validates the receipt; module `proof_inputs(ghost)` returns its code/data inputs. `finalize.py` is the candidate normalizer and is pinned by the gate; it never creates a completed proof receipt.
