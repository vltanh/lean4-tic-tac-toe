# Ordinary early0 continuation

This package starts at the actual third position `X={0,1,30}` and
`O={31,62}`. It plays `O3=4`, then uses the literal prefix rules in
`domains.py` and the completed source interfaces in the sibling
`h7_preemptive` package.

The controller is fail closed. `Family()` requires this package's completed
`verified.json`, all 13 pure-source receipts, and the completed
`ordinary_union` receipt. A conditional geometry report does not satisfy
that requirement. This package makes no complete-second, first-position,
or empty-board claim.

## Interface

```python
family = source.Family()
q3, state = family.start({0, 1, 30})  # q3 == 4
q, state = family.step(state, actual_next_X)
family.pin_check()
family.close()
```

Each state contains the exact actual `x`, `o`, and `reply`. Delegated source
payloads remain opaque and unchanged; their finite `remaining` value is
preserved and decreases on each finite response. The ordinary union keeps
its dispatch policy until its actual pure handoff. Only a winning line in
the actual O set produces `OWIN`. `DRAW` is reserved for the full board
after the final legal X move.

## Exact proof boundary

Independent Python and C++ geometry regenerate all 109 winning lines and
the following finite domains:

| Domain | Exact count |
|---|---:|
| Legal fourth moves | 119 |
| Ordered fourth/fifth histories | 13,923 |
| Ordered fourth/fifth/sixth histories | 1,601,145 |
| Histories ending in an actual O6 win | 1,520,760 |
| Distinct nonterminal H6 interfaces | 20,469 |
| Ordered H6-to-H7 arrivals | 2,312,997 |
| Distinct H7 source roots | 773,598 |
| Forced H7 replies | 154 |

The 13 pure-source frames contribute 526,693 H7 roots. The separately
completed ordinary union contributes 246,905. Every frame is reached by an
actual prefix. The genuine winning H6 carrier completion is excluded only
after verifying that each preceding history already blocks its missing
cell.

The full gate binds every H6 and H7 interface to its exact source policy,
checks forced replies and finite first-response bindings, and plays real
ordinary fixtures through every source route, occupied-reply corner, and
finite mode. Source receipts supply the complete deeper pure/finite
continuation theorems. A separately labelled, freshly checked full-board
fixture exercises the `DRAW` API branch; it is not claimed to be a generated
opening play. No uniform early handoff round is asserted.

## Verification

Run from the repository root with assertions enabled:

```sh
python3 -B -u exploration/recovered_second_frontier001/b30/root_early0/controller_proof/verify.py --geometry-only
python3 -B -u exploration/recovered_second_frontier001/b30/root_early0/controller_proof/verify.py
```

The first command writes `conditional_geometry.json`. The second requires
all completed child receipts, reruns the independent geometry, performs
the actual composition checks, restores bounded runtime state, rehashes
every input, and only then installs `verified.json`. `--report PATH` writes
the deterministic result to a separate file. Existing different receipt
bytes are rejected.

`code_release001.json` freezes the reviewed implementation and conditional
preflight. It is not a completed ordinary proof. A final release will bind
the completed receipt after the full gate passes.
