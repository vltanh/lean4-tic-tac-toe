# Ordinary early90 reply sources

This package supplies exact ordinary H7 reply families in the 5×5×5 game.
The package concerns source entries only. It does not prove an earlier third,
fifth, or whole opening.

| Family | Fixed X marks | Before O6 | Variable X marks | H7 positions |
| --- | --- | --- | ---: | ---: |
| `early90` | 1,90,91,93,120 | 0,31,33,62,94,124 | 2 | 6,441 |
| `owned94` | 1,90,91,93,94,120 | 0,31,33,62,92,124 | 1 | 113 |

All positions in both domains are quiet. There are no excluded positions.
Both families have passed their full cold gates. All 6,554 entries are pure
after O7, with 1,249 retained originals in `early90` and 49 in `owned94`.
Neither family needs an extension book. The two gates also freshly checked
220 continued pure certificates and completed four full-board draws.

## Runtime interface

`source.Family(name)` requires the exact completed receipt and all current
proof-input hashes. `reply(x7)` returns the actual O7 cell and a policy with
exact `x`, `o`, `mode`, and `remaining` fields. `step(policy, xp)` consumes a
legal next X move. A pure policy has remaining depth zero and remains a pure
certificate after each response. A finite policy has a strict decreasing
depth, with only pure certificates at its terminals.

Finite policy payloads are opaque and belong to the family that returned them.
Callers must preserve their source index and path. No virtual O win is accepted
as a source terminal. A `None` response is returned only for the last legal
X move filling the board, with a `DRAW` policy.

`source.completed_receipt(name)` checks the full receipt.
`source.proof_inputs(name)` includes that receipt. Family instances also expose
`frame`, `BASE`, `BEFORE`, `receipt`, `max_reply_remaining`, `pin_check()`, and
`proof_inputs()`.

## Independent replay

From the repository root:

```sh
python3 -B -u exploration/recovered_third_1_91_120/peer_early90/source_proof/verify.py --frame owned94
python3 -B -u exploration/recovered_third_1_91_120/peer_early90/source_proof/verify.py --frame early90
```

The verifier regenerates all 109 lines and every source position independently,
checks every actual direct certificate and every finite terminal through the
public exact local recurrence and fresh crossing matching, and binds every
source callback to the same actual occupied sets. It also plays complete
deterministic continuations to the final full-board draw. Resource and callback
aliases are restored, including on a nested exception, before the deterministic
receipt is installed. Timing and memory measurements are printed only.

The loader requires a one-to-one direct-or-finite partition. A zero selector is
accepted only at an explicit complete finite node. Candidate coverage files,
discovery journals, and old source receipts supply no proof premise.

`finalize.py` merely normalizes candidate originals and selectors. It cannot
create a completed receipt, and default runtime construction fails closed
before the cold gate succeeds.
