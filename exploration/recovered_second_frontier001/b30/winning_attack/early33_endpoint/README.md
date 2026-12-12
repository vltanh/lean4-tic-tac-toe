# Completed b30 early33 endpoint source

This source covers exactly the 113 legal H7 positions with
`X7 = {1,4,30,33,93,120} + one free cell` and
`O6 = {0,24,31,62,63,124}`. It chooses a legal O7 and returns a permanent pure
certificate at the actual resulting board. Every entry has remaining depth
zero; no finite reserve is needed.

The independent cold gate checked all 113 initial certificates, 110 further
pure responses and two full-board DRAW fixtures. It reconstructed all 109
winning lines and the exact quiet domain independently. The normalized table
uses 28 original allocations. Virtual O lines never discharge a pure source.

The former b123 endpoint and early33_121 rows were search hints only. Each
changed-board candidate was checked publicly before persistence, and the cold
gate imported neither discovery code nor old coverage. Discovery found 62
positions by checked donor cropping, 23 by native search and 28 by fresh
propagation of those new allocations. Five bounded native misses remained
UNKNOWN during the search; all final obligations were subsequently covered.

The API is `source_proof.source.Family()` with `reply(x7)`, `step(policy,xp)`,
`proof_inputs()` and `pin_check()`. Module-level `completed_receipt()` and
`proof_inputs()` also use this sole endpoint frame by default. Construction
requires the exact completed receipt and current transitive input pins.

Replay from the repository root:

```sh
python3 -m exploration.recovered_second_frontier001.b30.winning_attack.early33_endpoint.source_proof.verify --frame endpoint
```

This proves one finite source obligation. It does not complete the planned
b30 third/second strategy, a first position, or the empty board. The proof
boundary is the independent public Python certificate checker; no new
concrete Lean source theorem is claimed.
