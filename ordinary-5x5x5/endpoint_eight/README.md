# Complete endpoint core through round eight

This package proves a nonlosing ordinary-game continuation for O from every
position immediately before O7 of the form

```
X7 = {1,4,57,93} union T
O6 = {0,31,33,62,91,124}
```

`T` is any three-element subset of the 115 other cells. All **246,905**
predecessors are covered. O either reaches a permanent defensive handoff
after O7, or chooses O7 and responds to every legal X8 move with a handoff
after O8. A handoff defends every subsequent X move; it is not a claim that
the board is already full or that O has won by move eight.

Coordinates are `p = 25*x + 5*y + z`. The game uses all 109 ordinary
five-cell straight lines, and stops immediately when either player wins.

## Verified counts

| Part | Exhaustive domain |
| --- | ---: |
| Direct H7 handoffs | 246,264 predecessors |
| O7 continuations requiring explicit X8 replies | 641 predecessors |
| Legal X8 replies in those continuations | 71,151 |
| Unresolved predecessors | 0 |
| Maximum handoff round | 8 |

The explicit late responses include 4,385 component responses constructed
from earlier handoffs with the X moves in a different order. Every such
response is stored as an actual O8 move and residual certificate. The
verifier checks the actual occupied sets and does not trust a retiming claim.

## Early-four module and the covered earlier route

The package also includes the 32 cases where X creates a four before the
default O6 move. In each case O6 blocks its unique finisher. The included
controller then covers all 113 X7 choices and all 111 following X8 choices:
3,616 X7 branches and 401,376 X7/X8 continuations, all through round eight.

Together, these modules cover all **253,460** six-X predecessors

```
X6 = {1,4,57} union T
O5 = {0,33,62,91,124}
31 not in X6
```

where `T` has three cells outside the fixed occupied sets and cell 31. The
controller blocks the 32 exceptional fours. Otherwise it plays O6=31.
When X already owns 93, the next X move enters the complete core directly.
When 93 is free, O6 creates a four on `{0,31,62,93,124}`: X7=93 enters the
core, and every other X7 permits an immediate O7 win at 93. The checker
verifies the incidence bounds that exclude an earlier X win.

### Earlier opening interceptions

Starting from `X4={1,4,57,a}`, `O3={33,62,91}`, the earlier default moves
are O4=0, O5=124 and O6=31. The [complete endpoint composition](../endpoint_four/README.md)
now handles every interception of those moves through the separate
certificates below.

| First unavailable default move | Complete continuation |
| --- | --- |
| O4=0 because `a=0` | O4=3 and the [early-0 controller](../endpoint_zero/README.md), through O9 |

Early ownership of124 is covered by the separate
[early-124 continuation](../endpoint_early124/README.md), for all117
positions `X5={1,4,57,124,a}`, `O4={0,33,62,91}`, through O8.

Early ownership of31 is covered by the separate
[endpoint-inner continuation](../endpoint_inner/README.md). That certificate
handles all6,670 complementary six-X positions. Together the two packages
cover all260,130 positions with the displayed fixed X marks and O5 set,
without requiring31 to be free.

These conditions are stated in order, so the rows do not double-count a
branch already excluded earlier. Earlier X ownership of 93 creates no additional exception once the
displayed O5 position has been reached and cell 31 is still free. The statement also assumes the displayed O3 set was legally
reached; it makes no claim about an earlier attempt to occupy an X-owned 91.

The unrestricted empty-board game remains open in this work. These
Python/C++ certificates are not yet formalized in Lean.

## Replay

From the repository root:

```
python ordinary-5x5x5/endpoint_eight/verify.py
```

Only Python's standard library, a C++20 compiler, and the public
`three_round`/`bulk_verify` proof code are used. No discovery library,
support catalog, SAT solver, or choice-closure bitset is loaded.

Python checks the schema and solves the local games. A freshly compiled
C++ program regenerates all 109 lines, enumerates every core predecessor,
checks the exact parent/child states, and reconstructs each matching from
scratch. It rejects illegal O moves, X wins before an O reply, missing X8
choices, invalid support IDs, and mismatched continuation metadata. The
early-four controller is then replayed with the public exact Python checker.

`strategy.json.gz` and `strategy.coverage.gz` contain the complete core.
`early.json.gz` contains the 64 normal/swapped virtual books behind the 32
early interventions. The root coverage uses colex order: positive tokens
below `2^31` name direct supports, and `2^31+k` names explicit continuation k.
Zero is prohibited by the complete verifier.
