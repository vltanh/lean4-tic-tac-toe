# Owned124 fourth: ordinary pivot24 composition

The intended scope is the ordinary game after

```
X4 = {1, 91, 120, 124}
O4 = {0, 31, 33, 62}
```

The default `controller.Family` requires `complete/verified.json` and every
transitive completed source receipt. Until that exact receipt exists and its
pins match, this directory makes no completed fourth claim. It makes no third,
second-position, or first-position claim.

## Interfaces

```python
family = controller.Family()
q5, state = family.start(x5)
q, state = family.step(state, next_x)
family.pin_check()
inputs = family.proof_inputs()
```

All state `x` and `o` fields describe the actual board. Terminal `kind` is
`OWIN` only for an actual completed O line, or `DRAW` only for the full board
with no legal O reply. The public module also exposes `completed_receipt()` and
`proof_inputs()`. `advance` returns just the next state. `after_sixth` accepts
canonical coordinates; physical callers use `start` and `step`.

All 117 legal fifth moves are included. The four initial moves 24, 43, 81, and
100 use the exact x/y coordinate involution, which fixes the starting X4/O4
sets. Their actual O5 is 104. Every other initial move uses actual O5=24.

## Completed source premises and new actual guards

The three sibling quiet sources cover exactly 6,322, 6,322, and 6,319 equal-turn
X7/O7 roots for markers 43, 81, and 100. Their actual maximum remaining finite
depths are 0, 1, and 1. Current-four exclusions remain outside those contracts.
This controller uses the independently completed owned124 initial forced-sixth
provider from `root_pivot24_forced/source_proof` for the three initial fours.

The additional `guards` contract has two ordinary 113-position H7 families,
with both X endpoints owned, plus twelve forced H7 entries. The first family
has base X6=`{1,43,81,91,120,124}` and O6=`{0,24,31,33,62,100}`; the second
has base X6=`{1,43,91,100,120,124}` and O6=`{0,24,31,33,62,81}`. Each H7
entry supplies an actual O7 followed by a pure certificate or a complete finite
book of pure terminal certificates.

Each of the twelve forced H7 entries plays its unique actual hole and supplies
all 111 subsequent X8 replies. The construction has 1,320 nonmate exchanges
from the completed quiet sources and twelve mate continuations, obtained by
both-endpoint exchanges or a separately checked actual certificate.
Every exported final actual certificate is checked again by the independent
guard gate. Nine other forced H7 entries retain exactly the completed initial
guard's returned ordinary state after commuting its two O replies.

## Verification boundary

`verify_guards.py` independently regenerates the 109 winning lines, exhausts
the exact two 113-position domains and all twelve 111-child domains, and runs
the public local minimax and matching checker on every actual pure terminal.
It also checks every finite runtime callback, continued pure play through
full-board draw, input pins, and restoration of bounded runtime aliases.
Discovery coverage and earlier candidate checks are not proof premises.

`verify.py` exhausts all 13,455 physical X5/X6 histories, all 38,307 canonical
endpoint-owned X6/X7 histories, and all 2,331 actual X8 callbacks after the
twenty-one distinct forced H7 entries. It checks all 226 both-endpoint H7
bindings and binds every quiet source entry used by the controller. All
6,325 distinct dual roots have the exact two completed LocalBook occupancies
and a real O counter line.

Universal dual continuation uses the pinned ordinary theorem
`FiveCube.CounterDefenseGeneral.two_endpoint_nonloss_of_books` and the exact
equal-preview recursion in `last4_controller.counter`. Finite child policies
remain unchanged through pending counter states. Concrete source certificates
are checked by Python/native public primitives; they are not claimed as new
Lean kernel-checked data theorems. Runtime fixtures exercise finite previews,
equal replies, pending compliance/decline, and ordinary complete plays. They do
not replace the exhaustive source gates or assert exhaustive Cartesian replay
of every possible future dual board.

No uniform early-round handoff bound is claimed for ordinary play. Every
ordinary nonterminal move adds the actual X mark and a legal O mark, so the
number of empty cells strictly decreases. The completed source contracts and
the generic counter theorem establish nonloss through the finite board.

## Replaying

From the repository root, after complete normalized inputs have been supplied:

```bash
python -m exploration.recovered_third_1_91_120.peer_pivot24_owned124.controller_proof.verify_guards
python -m exploration.recovered_third_1_91_120.peer_pivot24_owned124.controller_proof.verify
```

Both gates fail closed on missing data, missing completed premises, a changed
proof input, an unproved terminal, a wrong actual reply or occupancy, or an
incomplete child domain. Source and controller receipts are separate. The
final release whitelist is issued only after both gates have passed.
