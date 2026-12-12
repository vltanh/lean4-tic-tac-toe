# Completed early0 ordinary controller

This package supplies the actual third position `X={0,1,30}`, before
`O={31,62}`, with `O3=4`. The completed receipt is `verified.json`.
It does not claim a complete second position or an empty-board strategy.

The unchanged full gate passed all 119 fourth moves, 13,923 fourth/fifth
histories, 1,601,145 histories through the sixth X move, 20,469 distinct H6
interfaces and 773,598 distinct H7 source roots. It also checked 19,536 finite
first-response bindings and 40 ordinary full games: 15 full-board draws and
25 actual O wins. The separate final-board boundary fixture does not assert
reachability from the opening.

The 13 completed finite/pure source contracts and the completed ordinary
union adapter are explicit premises. The controller retains their opaque
policies, including ordinary dispatch states. No uniform early handoff round
is inferred. Default construction requires this receipt and every child
receipt, with exact transitive input pins.

From the repository root:

```sh
python3 -B -u exploration/recovered_second_frontier001/b30/root_early0/controller_proof/verify.py
```

`Family().start({0,1,30})` returns `(4,state)`; `Family.step(state,xp)` returns
the actual reply and next state. `completed_receipt()`, `proof_inputs()` and
the family pin check bind the exact completed contracts. `None` is reserved
for a full-board draw; O wins are tested on the actual board.

`code_release001.json` and `README.md` preserve the earlier conditional
snapshot. `complete_release001.json` records the completed receipt and
default-constructor check without changing any frozen proof input.
