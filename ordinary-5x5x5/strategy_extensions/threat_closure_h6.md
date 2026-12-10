# Complete continuations at early holes 6 and 26

The ordinary second-player continuation is now complete at both of these
post-O5 roots. It reaches an actual O win or a permanent defense by O10.
Every corner interception already reaches permanent defense at O7, using
only two small source families. This result closes two whole reset roots;
it does not claim the other
30 roots or the empty-board game.

At hole 6 the starting position is

```
X5 = {1,11,16,21,120}
O5 = {4,6,33,62,91}.
```

The original four lies on `{1,6,11,16,21}` and its forced block 6 is already
owned by O. Every surviving winning line meets X5 at most once. Thus two
further X moves cannot win before O reaches its seventh move.

## Complete routing

| Actual X choices | O response and continuation |
|---|---|
| X6=0 | Play O6=31; the complete `threat_closure_x0` family supplies O7. |
| X6 other than 0, with 124 among X6 and X7 | Play O6=0; the new 43-allocation family supplies O7. |
| X6 other than 0, with neither X6 nor X7 equal to 124 | Play O6=0 and O7=124; adopt `clean_forced_companions` at the actual position. |

All responses are legal in their stated cases. The new corner-124 family
has fixed sets

```
X = {1,11,16,21,120,124}
O = {0,4,6,33,62,91},
```

and permits every one of the 113 remaining cells as the other X move.
Whether X plays 124 first or second, O6=0 gives exactly the same occupied
sets before O7. One family therefore covers both arrival orders. Its 43
allocations use O7 in `{20,100,104}`. Every allocation specifies five
disjoint local supports. The checker solves their actual planar target
games and freshly matches two separate cells to each remaining crossing
line. The resulting disjoint component strategy protects all 109 lines
for the rest of the ordinary game. No later X choice is restricted.

In the last row of the routing table, let
`C={0,4,33,62,91,124}`. The actual O7 set is exactly `C+{6}` and the actual
X7 set is X5 plus two arbitrary cells outside X5 and `C+{6}`. These are
exactly the 6,328 roots of the published clean source for hole 6. Both move
orders lead to the same source position. Adopting that controller makes
no extra move and needs no unused endpoint assumption: its theorem
already allows X to own 31, 93, both or neither.

This source binding replaces a larger proposed direct O7 table. There is
no need to compute a fresh continuation for each possible seventh-move
position: only two 113-position interception families are required,
and the early-0 family was already proved. The full root proof uses 81
planar allocations and no general component repairs. It does not depend
on the separate published `threat_closure_x124` result. The new proof input
is 2,681 bytes,
including four independently checked source-interface fixtures.

## The second root uses the same data

Exchanging x and y preserves the board, all 109 winning lines and O4.
It fixes 0,31,120,124 and sends hole 6 to hole 26. The transformed root is

```
X5 = {1,51,76,101,120}
O5 = {4,26,33,62,91}.
```

The same controller and allocations therefore close hole 26. Actual
returned moves and every component target are transformed back to the
played board before they are accepted.

## Independent gate and exact dependency

Run with Python assertions enabled:

```
python3 -B ordinary-5x5x5/strategy_extensions/threat_closure_h6.py
```

The gate reads the new literal allocations and the existing small early-0
package. It reconstructs every local target game and every
crossing matching. It then checks all 230 legal X6 choices and all 25,990
ordered X6/X7 continuations across the two roots. Exactly 678 continuations
reach a direct permanent O7 defense: 226 distinct early-0 positions each
have one arrival order, and 226 distinct corner-124 positions each have
two. Thus there are 452 distinct direct positions, obtained from two
canonical 113-position families by coordinate exchange. The other 25,312
histories bind to all 12,656 distinct clean source positions, each with
exactly two arrival orders.

The gate also checks 444 subsequent direct-policy replies and 236 genuine
calls through the clean source API, including both counter endpoints,
a second forced block, both one-endpoint arrivals and actual O wins.
Those interface checks use explicit,
freshly checked certificates; they do not pretend to replay the source's
complete archive. No saved matching, supplied coverage array, optimizer,
discovery catalog or large source archive is loaded by this gate.

The prior theorem dependency is the complete public
`clean_forced_companions` verification, including its own source
dependencies. Its full gate is documented in that package. This new gate
establishes the complete opening-domain binding and checks the additional
interception input; it explicitly reports that it has not rerun the full
clean source proof. The result remains a checked computational proof,
not a Lean theorem.

## Actual controller API

```python
from threat_closure_h6 import start, advance

state = start(6)  # O5=6 has already been played.
reply, state = advance(state, next_x_move)
```

Continue calling `advance` for actual X moves. Permanent component states
remain playable through the same API. `OWIN` and `DRAW` states are terminal.
For a clean source continuation, the published source family is loaded
only when it is first needed. Its initialization plays no move. An
immediate source handoff is converted to a permanent policy before the
next actual X move is consumed, so no turn is skipped or duplicated.
