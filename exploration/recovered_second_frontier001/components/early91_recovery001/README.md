# Early91 continuation for the second123 frontier

This package covers all 6,670 actual X6 boards containing `{1,91,93,123}`, with O occupying `{0,31,33,62,124}`. Its five source gates and ordinary controller gate are complete. It is an ingredient for a larger opening argument; it does not establish that larger argument by itself.

## Source contracts

The four compact sources are `corner` (113 H7 positions), `force90`, `force92` and `force94` (6,216 H8 positions each). The main24 source has 246,568 required H7 positions. Its one genuine X-win position and 336 carrier-four positions are excluded from that source; the ordinary controller blocks and dispatches the carrier cases to the compact sources.

Each source returns an actual O reply and a pure certificate or a finite response book whose depth is computed from its complete tree. Finite terminal leaves are pure certificates. Virtual O wins never substitute for a pure source contract.

The independent source checker regenerates all 109 winning lines and every colex state. It freshly checks all used local games, every direct actual matching, every finite terminal and all runtime lookup bindings. Candidate coverage and previous source receipts are not proof premises.

## Ordinary controller

`controller_proof.controller.Family()` exposes `start(x6)` and `step(state,xp)`, each returning `(actual_reply,next_state)`. The module also exposes `BASE`, `BEFORE`, `completed_receipt()` and `proof_inputs()`. States retain actual `x` and `o`, a `kind`, and a derived `remaining` count. Only actual O wins end at `OWIN`; `DRAW` requires a full board.

The controller uses O6=24 when available and O6=104 through the x/y coordinate swap when 24 is occupied. This swap fixes the new base and prior O set. The single 24/104 interception uses O6=20 and the corner source. Three initial current fours receive their unique forced blocks. Later carrier fours use the same completed forced source frames.

The ordinary gate covers all 753,710 X7 histories. It deduplicates only identical pending dispatch states, including their full actual marks, source frame, orientation and depth; there are 339 such states and 37,629 corresponding X8 calls. Permanent pure handoff occurs by O8 unless an actual O win ends play earlier. Six complete ordinary fixtures reached actual O wins; a separate pure-source continuation reached a full-board draw. The default constructor requires its completed receipt to match every current source and code input.

## Replay

From the repository root, run each source gate before the controller gate:

```sh
python3 -B -u exploration/recovered_second_frontier001/components/early91_recovery001/source_proof/verify.py --frame corner
python3 -B -u exploration/recovered_second_frontier001/components/early91_recovery001/source_proof/verify.py --frame force90
python3 -B -u exploration/recovered_second_frontier001/components/early91_recovery001/source_proof/verify.py --frame force92
python3 -B -u exploration/recovered_second_frontier001/components/early91_recovery001/source_proof/verify.py --frame force94
python3 -B -u exploration/recovered_second_frontier001/components/early91_recovery001/source_proof/verify.py --frame main24
python3 -B -u exploration/recovered_second_frontier001/components/early91_recovery001/controller_proof/verify.py
```

These are external Python/C++ certificate and ordinary-interface checks. No new Lean-kernel replay or full second-position completion is claimed by this package. Geometry-only reports, discovery snapshots and unreceipted normalized data are incomplete artifacts.

