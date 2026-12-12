# Shared early33 midpoint_collision source

This exact H7 source is complete and independently replayed. It does not by itself complete the shared quiet-fifth controller or any opening.

Fixed X: `[1, 24, 33, 63, 93, 104]`. Before O6: `[0, 3, 4, 31, 62, 124]`. The domain has 113 legal H7 boards, all quiet. Every entry returns an actual legal O7 and a pure certificate; maximum remaining finite depth is zero. Virtual O wins never truncate this source.

The cold gate freshly checked every actual initial certificate, 110 continued pure certificates, and two full-board DRAW fixtures. Default construction requires the exact completed receipt and transitive input pins.

API: `source_proof.source.Family().reply(x7)`, `.step(policy, xp)`, `.pin_check()`, and `.proof_inputs()`.

Replay from the repository root:

```sh
python3 -B -u exploration/recovered_second_frontier001/winning_attack/shared_early33_001/midpoint_collision/source_proof/verify.py --frame collision
```

`release.json` binds the frozen data, proof code, review and completed receipt.
