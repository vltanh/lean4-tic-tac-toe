# Ordinary second30 composition

This package composes a defense at X2={1,30}, O2={31,62}. Its complete
receipt is not installed until all three child contracts and the exhaustive
outer gate pass. Geometry alone is not a completed defense.

For X3=0, it plays O3=4 and delegates to the early0 controller. For each
other third move, it plays O3=0. At the fourth move it chooses:

| Actual X4 condition | O4 | Completed child interface |
| --- | ---: | --- |
| 124 is free | 124 | Normal fourth family, same coordinates |
| 124 is owned and 93 is free | 93 | Normal fourth family through M52 |
| Both 93 and 124 are owned | 24 | Exact fourth-collision controller |

M52 maps `(x,y,z)` to `(r(y),r(x),r(z))`, where `r=(1,0,2,4,3)`.
It is an involution preserving all 109 winning lines, the unordered pair
{1,30}, and the O3 set {0,31,62}. The wrapper transforms actual moves and
occupied sets while preserving each child's internal state unchanged.

The independent Python/C++ census has 121 third choices and 14,399
ordered fourth continuations. The 120 nonzero thirds produce 14,280
histories: 7,021 distinct normal fourths, 118 transformed fourths and one
collision fourth, each reached twice. The early0 third supplies the other
119 histories.

The full gate calls the actual outer controller on every entry and runs
ten separate ordinary-game fixtures. An O win must occur on the actual
board; a draw requires all 125 cells to be occupied. The default public
constructor requires the completed outer receipt, and the private verifier
constructor still requires every completed child receipt.

From the repository root:

```sh
python3 -B -u exploration/recovered_second_frontier001/b30/root_opening30/verify.py --geometry-only --report exploration/recovered_second_frontier001/b30/root_opening30/conditional_geometry.json
python3 -B -u exploration/recovered_second_frontier001/b30/root_opening30/verify.py
```

This is an external Python/C++ composition proof with completed child
theorems as explicit premises. It adds no concrete kernel-checked Lean
instance and claims no uniform early permanent-handoff round. The
empty-board game and complete first-move classes remain unresolved.
