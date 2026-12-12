# Endpoint-zero source reuse: 45,807 fourth and 284 third roots

This selector combines the published
[283-third union](opening_complete_union.md) with the complete
[endpoint-zero continuation](../endpoint0_120/README.md). It adds the exact
fourth root `X4={0,1,4,120}`, `O3={33,62,91}`, whose first reply is O4=3.
The result is **45,807 complete fourth roots and 284 complete third roots**
in the same anchor-1 domains as the earlier selector.

The new combined third root is **`X3={0,1,120}`, `O2={33,62}`**. Play O3=91.
Its 119 legal X4 replies use 118 existing fourth entries and the new endpoint
entry at X4=4. The new endpoint's 117 legal fifth replies are bound to its
actual public dispatcher. It reaches an O win or a permanent defense by O9;
the combined older source families retain their O10 bound.

## Exact scope and retained priority

| Domain | Before | After | New roots |
|---|---:|---:|---|
| Fourth roots under O3=`{33,62,91}` | 45,806 | 45,807 | `{0,1,4,120}` |
| Third roots using fixed O3=91 | 274 | 276 | `{0,1,120}`, `{1,4,120}` |
| Third roots allowing the prior source policies | 283 | 284 | `{0,1,120}` |

The prior policy for `{1,4,120}` already starts with O3=0 and remains the
selected policy. It is not counted again as a new combined third result.
All 283 previous third entries retain their original move order. Selected
O3 replies are 0 for one root, 4 for eight roots, and 91 for 275 roots.

The 24 checked line automorphisms preserving O3 send the new fourth root to
12 distinct physical roots. Exactly one contains the anchor cell 1, so this
orbit adds only one root to the stated fourth domain. The inventory has
472 positions with one missing child under the fixed O3=91 policy. After
excluding roots already covered by the older alternate policies, 468 remain:
452 miss X4=4 and 16 miss X4=120.

These are conditional ordinary-position theorems. They do not establish a
complete second-move class or an empty-board strategy, and their source-policy
bridge is not a Lean theorem.

## Proof boundary and reproducible gate

```sh
python3 -B ordinary-5x5x5/strategy_extensions/endpoint0_120_reuse.py
```

The finite gate reconstructs the prior fourth inventory in bounded Python,
combines its exact third set with the byte-bound published 267/283 source
inventories, and verifies the resulting sets and digests. It checks all 119
new fourth bindings and calls the endpoint's real dispatcher on all 117 new
fifth bindings. It also verifies prior-policy priority and rejection of a
missing prior executable policy.

The endpoint theorem's original allocations, books, manifest, controller,
verifier and seven primitive dependencies are pinned. The earlier union's
code, data, report, documentation and transitive source pins remain explicit
premises. This gate does **not** repeat their source archives or the older V8
inventory. The endpoint package's separate default gate supplies its complete
fresh source and actual-controller proof.

The 33,796 combined third-child obligations consist of 33,677 obligations in
the pinned prior theorem and 119 new bindings checked here. A successful
finite gate is a source-entry union, not a claim that every historical source
has a default executable callback in this module.

## Actual policy interface

```python
family = endpoint0_120_reuse.Family()
reply, state = family.third_entry({0, 1, 120})  # actual O3=91
reply, state = endpoint0_120_reuse.advance(state, 4, family)  # actual O4=3
reply, state = endpoint0_120_reuse.advance(state, x5, family)
```

The new endpoint route uses its real `endpoint0_120.strategy.Family` and
`advance` API. An optional `endpoint_policy` argument can supply an already
loaded instance. Every wrapper preserves actual occupied sets and the
unchanged inner continuation state.

For a previously selected third root, pass an actual
`opening_complete_union.Family` as `prior_policy`, together with any source
callbacks that it needs in `prior_options`. No verified source object is
manufactured. Without that policy, continuation raises `MissingSourcePolicy`.
Older fourth routes delegate to `opening_frontier_union.advance`; its callback
arguments can be supplied in `frontier_options`. Permanent handoffs retain
the complete source certificate or component policy and do not assert that
the ordinary game has already ended.
