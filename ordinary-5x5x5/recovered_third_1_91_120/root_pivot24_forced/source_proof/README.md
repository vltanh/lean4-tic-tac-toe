# Pivot24 forced sixth guards

This package proves only the listed actual forced sixth positions. A default
`Family(branch)` refuses missing or changed complete receipts. It does not claim
an earlier fifth, third, second, first, or empty-board result.

`owned124` has three roots and `early0` has six. Each starts before O6 at the
independently regenerated unique X-four hole. `Family.start(x6)` returns the
forced actual O6 and an opaque ordinary node. `Family.step(node, xp)` returns the
next actual O reply and its exact continuation. `advance` returns that node alone.

After a normal X7, O7 is 100 and the two pure virtual endpoints are 43 and 81.
For an intercepted endpoint `p`, O7 is `max({43,81,100} - {p})`. The remaining
endpoint is then played, unless X intercepts it as well. In `owned124`, these
double interceptions require exactly the two pairs 43/81 and 43/100 per root;
pair 81/100 is unreachable. Its source domain is 990 pure virtual H8 positions
and six distinct actual literals.

In `early0`, X7=100 uses an adaptive actual O8 source. This source has 111 entries
per root, including the X8=43 interception. The branch requires 1,320 pure virtual
43/81 positions, 666 adaptive actual entries, and six 43/81 literals. Actual
sources may retain a complete finite pure book. Their exact depth is derived
from all legal children and is bounded by the number of remaining O turns.
These actual finite policies never enter the generic counter's virtual-policy
shape restriction.

The verifier freshly checks every source certificate at its actual occupied
sets, exhausts every finite source child, and runs all 1,017 X7 and 112,887 X8
setup interfaces across the two branches. Every pure counter preview uses the
unchanged public `defensive_response`, which freshly checks the resulting
certificate. Later counter play is covered by the pinned generic two-LocalBook
nonloss theorem and the matching runtime invariant. This is an external finite
source proof; the concrete allocations are not claimed as Lean declarations.

Actual O lines terminate ordinary play. Virtual O lines do not terminate pure
source play. The pure fixtures continue to a full 63-X/62-O DRAW, and ordinary
fixtures preserve endpoint, pending, and literal payloads until an actual O win
or full board. No early ordinary handoff bound is claimed.

Normalization accepts candidate reports and emits no theorem. Full verification
uses the bounded public runtime, restores all aliases and address limits, binds
all loaded repository Python inputs, and writes a receipt only after every
source and actual setup check passes. `--geometry-only` produces a conditional
census and can never satisfy the default constructor.

```sh
python3 -B source_proof/finalize.py --branch owned124 \
  --virtual owned124_seed001/report.json --literals owned_literals001/report.json
python3 -B -u source_proof/verify.py --branch owned124
python3 -B -u source_proof/verify.py --branch early0
```
