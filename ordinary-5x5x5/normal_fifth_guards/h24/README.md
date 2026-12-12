# The h24 and h104 early-X124 guards

The canonical input is

```
X6 = {1,48,72,96,120,124}
O5 = {0,24,33,62,91}
```

Play **O6=100**. The three O marks 24, 62, 100 lie on the line
`{24,43,62,81,100}`. At X7, play O7=43 unless X took 43, in which case
play 81. An already-owned endpoint enters its corresponding complete H8
source. Otherwise O threatens 81: X8=81 enters the source and every other
legal X8 permits the actual O8=81 win. Every surviving line has at most two
fixed X marks, so X cannot win during these setup moves.

The two original books each contain all 111 legal X8 replies and a flat
permanent certificate for actual O8. They were replayed from scratch with
the public exact local-game solver and fresh actual-position matchings.
The ordinary binding gate checks all 113 X7 branches and 12,543 X7/X8
histories. There are 333 source uses and 12,210 immediate O8 wins.

The checked coordinate swap `(x,y,z) -> (y,x,z)` gives the h104 guard:

```
X6 = {1,108,112,116,120,124}
O5 = {0,33,62,91,104}
O6 = 20
```

Both physical guards finish by **O8**. The fresh canonical/XY gate passed
in 12.282 seconds with 87,808 KiB peak RSS: 222 source leaves, 226 actual O7
calls, 25,086 actual O8 calls, 666 permanent handoffs and 24,420 O wins.

## Interface and proof boundary

`Family()` checks the hash-bound completed receipt. `start(x6)` returns a
node containing the actual O6 reply and occupied sets. `advance(node,xp,
family)` consumes one actual X move and returns the actual O reply and
next node. A permanent node contains the reconstructed complete defensive
components and can be continued by the same interface. The XY wrapper
keeps the canonical child unchanged and transports the actual component
targets back to physical coordinates.

Run `python3 -B verify.py` in this directory to replay both original books
and every canonical/XY ordinary binding. The verifier imports no discovery
code. It uses `endpoint0_120.proof.bounded_runtime` only for the exact
bounded minimax recurrence and restored verifier state; no endpoint source
archive is a premise of these guards. Its primitive dependencies are
listed by exact path and hash in `verified.json`.

The earlier O6=4 search remains a separate incomplete experiment. Its
66/113 direct replies are not consumed by this complete guard. No earlier
root or empty-board result is asserted here.
