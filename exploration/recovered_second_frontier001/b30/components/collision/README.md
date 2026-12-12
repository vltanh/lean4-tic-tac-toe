# B30 fourth-collision family

This completed ordinary family starts at `X4={1,30,93,124}`, before `O3={0,31,62}`, and plays **O4=24**. Its gate covers all 117 legal fifth moves and all 13,455 following sixth histories. This is the both-93/124 collision contract used by the separate b30 opening composition.

The default runtime is `controller_proof.controller.Family()`. `start(x4)` returns `(24, state)`; `step(state, xp)` returns `(actual_reply, next_state)`. States expose exact actual `x`, `o`, `reply`, and `kind`. Their finite source payloads remain opaque. The module and family expose completed-receipt and proof-input checks. Missing or changed inputs fail closed.

## Completed sources

All five H7 source frames have six O marks before their response. Each source supplies an actual O7 and a pure continuation, or a complete one-response book with pure H8 terminals.

| Frame | Fixed X base | Before O6 | H7 roots | Direct | Finite H8 books |
| --- | --- | --- | ---: | ---: | ---: |
| ghost43 | 1,30,43,93,124 | 0,24,31,62,81,100 | 6,441 | 6,438 | 3 |
| ghost81 | 1,30,81,93,124 | 0,24,31,43,62,100 | 6,441 | 6,435 | 6 |
| ghost100 | 1,30,93,100,124 | 0,24,31,43,62,81 | 6,441 | 6,433 | 8 |
| both43_81 | 1,30,43,81,93,124 | 0,24,31,33,62,100 | 113 | 113 | 0 |
| both43_100 | 1,30,43,93,100,124 | 0,24,31,33,62,81 | 113 | 110 | 3 |

The five cold gates checked all 19,529 direct roots and all 2,220 finite terminal occurrences. They also checked continued pure responses and full-board DRAW behavior. The source interface is `source_proof.source.Family(frame).reply(x7)` and `.step(policy, xp)`. Returned remaining depth is zero or one.

## Ordinary composition

The counter carrier is `{24,43,62,81,100}`. With no endpoint owned at X5, O5=100 creates the two-endpoint counter at 43/81. An owned endpoint selects the corresponding pending route. If X6 takes the remaining endpoint, O6=33 enters one of the two actual collision sources above.

The full gate binds every ordered H6-to-H7 source call: 38,872 bindings in total. It also checks 25,112 continued dual-endpoint calls, both outcomes of every observed pending counter, and twelve full ordinary plays. All twelve plays ended in actual O wins. Source games ignore virtual O wins and retain their defensive continuation; actual OWIN and full-board DRAW are checked on the physical board.

The ordinary nonloss argument uses `FiveCube.CounterDefense.two_endpoint_nonloss_of_books`, with the exact finite LocalBook interfaces checked here. The concrete data are checked by the Python certificate and composition gates. No uniform early ordinary handoff round is asserted, and this package alone makes no complete-third or complete-second claim.

## Replay

Run these commands from the repository root, with assertions enabled:

```sh
SOURCE=exploration/recovered_second_frontier001/b30/components/collision/source_proof
for FRAME in ghost43 ghost81 ghost100 both43_81 both43_100; do
  python3 -B -u "$SOURCE/verify.py" --frame "$FRAME"
done
python3 -B -u exploration/recovered_second_frontier001/b30/components/collision/controller_proof/verify.py
```

The normalized source data, source receipts, controller receipt, and exact dependency pins are listed in `release001.json`. Discovery journals and saved candidate coverage are outside the completed runtime contract.
