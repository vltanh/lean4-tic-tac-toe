# Ordinary third X3 = {1,33,63}

This adapter chooses **O3 = 0** after X3 = {1,33,63}, O2 = {31,62}.
Its default Family requires its own completed receipt and both completed
ordinary child contracts. The full gate must pass before this package
claims the third is complete.

## Complete routing boundary

There are 119 legal X4 arrivals. If X4 owns 124, play O4 = 93 and retain
the completed remaining_fourth124_001/controller_proof policy unchanged.

For the other 118 fourths, play O4 = 124. At the next X5, if 93 is free,
O5 = 93 completes the actual line {0,31,62,93,124}. If X5 already owns 93,
its occupied board is exactly a start_fifth entry of the completed
midpoint117_ordinary001 policy. Adopt that policy without changing its
reply or inner state.

These routes exhaust 13,923 ordered fifth histories: 13,572 actual O5
wins, 234 midpoint bindings and 117 remaining-fourth bindings. The 234
midpoint arrivals reach 117 distinct fifth boards, each twice. The
remaining fourth has its own complete 117-fifth contract.

## API

    family = source.Family()
    q3, state = family.start({1,33,63}, {31,62})
    q, state = family.step(state, next_x)

start_fourth(x4, before_o3) is also available for the exact 119 fourth
boards with before_o3 = {0,31,62}. States are opaque. The module exports
completed_receipt() and proof_inputs(); Family exports proof_inputs(),
pin_check() and close().

Only the outer wrapper decides actual terminals. An OWIN requires an
actual five-cell line. DRAW requires all 125 cells occupied, with 63 X
and 62 O marks and no winning line. Every child payload remains unchanged.

## Fresh composition gate

First install the fresh remaining-fourth ordinary receipt, then run:

    python3 -B -u exploration/recovered_second_frontier001/components/third_1_33_63_001/verify.py

The gate enumerates every fourth and fifth interface, checks each adopted
policy against its completed provider, rehashes the full transitive input
closure and runs nine ordinary full-game fixtures. Each fixture starts
from this third and uses a fresh process, including the immediate O win,
both arrival orders of the midpoint board, the literal123 and corner
collision paths, and all three routes of the remaining fourth.

--geometry-only produces a conditional diagnostic only. --report PATH
selects a different output path. The default receipt verified.json is
written only after the whole gate succeeds. Child source archives are
explicit completed premises; this gate does not replay them.

## Scope

A successful receipt completes this single ordinary third after the stated
O2 board. It does not assert a complete second-X orbit, first class, empty
board result or concrete Lean instance. The preceding midpoint117 receipt
correctly records its earlier 118/119 partial third inventory; this new
composition adds the separately completed remaining fourth.
