# Complete literal forced123 fifth

This package completes an ordinary nonloss continuation from
X5={1,3,33,63,93}, O4={0,31,62,124}. X has four cells on
{3,33,63,93,123}, so the actual fifth O reply is123.

After the block, O6 is120 if X6=4, and4 otherwise. The next reply enters a
pure defensive source. The main H7 source contains all6,441 positions with
X including {1,3,33,63,93} and O6={0,4,31,62,123,124}. The intercepted4
source contains all113 positions with X additionally including4 and
O6={0,31,62,120,123,124}. Neither source excludes any position in its
specified frame.

The independent source gate freshly checks all6,554 actual certificates,
using799 distinct original allocations, then runs four full pure-defense
continuations. The ordinary composition checks all115 sixth entries and
12,995 ordered seventh interfaces. Its four ordinary full-game checks
ended in three full-board draws and one actual O win. Input hashes,
source-domain equality and the runtime restoration checks all passed.

`controller_proof.source.Family().start(x5,before_o4)` returns the forced
reply and actual state; `step(state,xp)` returns the next reply and state.
`proof_inputs()`, `pin_check()` and `close()` expose the completed contract.
Source policies remain opaque. Ordinary play stops on a verified actual
O win; a `DRAW` state requires all125 cells occupied and neither player
having already won.

The lower `source_proof.source.Family(name)` interface accepts `main` or
`intercept4`. Its pure policy ignores virtual O lines and preserves no-X-win
defense to the full board. Both public constructors require completed
receipts with current input hashes.

Replay from the repository root:

```sh
python3 -B -u exploration/recovered_second_frontier001/root_earlier_fours001/literal123/source_proof/verify.py --report /tmp/literal123-source.json
python3 -B -u exploration/recovered_second_frontier001/root_earlier_fours001/literal123/controller_proof/verify.py --report /tmp/literal123-controller.json
```

Each replay receipt is deterministic. The other earlier forced roots have
separate conditional reductions; this package does not claim their
completion or an empty-board outcome. These are external Python
certificate proofs, not a new kernel-checked Lean instance.
