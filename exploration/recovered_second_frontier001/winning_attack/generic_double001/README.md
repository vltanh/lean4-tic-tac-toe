# Generic both-endpoint H7 source

This completed source covers every X7 containing `{1,4,93,120}`, disjoint from the fixed before-O6 set `{0,31,33,62,91,124}`. The three additional X cells range over 115 cells in degree-three colex order: **246,905 positions**, comprising 246,849 quiet positions and 56 single fours. There are no X-win or double-four exclusions and no quiet forks.

Every position has an actual legal O7 reply and a flat pure certificate. All 56 current fours receive their unique forced reply. No finite books are used; `max_reply_remaining` is zero. The pure continuation ignores virtual O winning lines and ends only at the full-board DRAW boundary when no O reply remains.

## API

Import `exploration.recovered_second_frontier001.winning_attack.generic_double001.source_proof.source`. `Family().reply(x7)` returns `(q7, policy)`; `Family.step(policy, xp)` continues the exact pure policy. Module and family proof-input methods bind the completed receipt. Missing or changed data, code, or receipts fail closed.

## Independent gate

The gate freshly replayed all 4,400 retained original local games, a fresh matching at every one of the 246,905 actual positions, every runtime lookup and forced reply, sampled pure continuations, and a full-board DRAW. Independent Python/native geometry agreed. Runtime limits and caches were restored after normal execution and nested exceptions. The full replay took 34.785 seconds in the recorded environment.

Run from the repository root:

```sh
python3 -B -u exploration/recovered_second_frontier001/winning_attack/generic_double001/source_proof/verify.py
```

`source_proof/release.json` pins the exact proof package and its transitive public primitives. The completed source stands on this fresh gate. The separate candidate catalog and selectors do not supply a proof premise. Old both_inner and 121/123 double allocations were used only as fresh-checked proposals; the exact transported subfamilies cover 25,090 roots and do not by themselves establish this larger source.

This is an H7 source contract. It makes no complete normal, second-move, first-move, or empty-board claim.
