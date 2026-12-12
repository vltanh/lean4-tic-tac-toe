# Normal fifth continuations after O3=31

This adapter addresses exactly the 6,786 five-X sets containing `{1,91,120}`
and disjoint from `{0,31,33,62,124}`. Before its first move O owns
`{0,31,33,62}`; the actual fifth reply is 124.

If X6 does not own 93, O6=93 completes the actual body diagonal. Otherwise
the controller chooses the first unoccupied cell in `(90,94,92)` and adopts
the matching completed main, early90, or owned94 source after X7. Finite
source policies remain opaque and retain their exact occupied sets.

`SourceBoundFamily` is used only by the finite composition gate and still
requires all three completed source receipts. Default `Family` additionally
requires this adapter's complete receipt. No incomplete discovery archive is
an input, and this module does not assert a complete third-move strategy.

Run `python3 verify.py --geometry-only` for the finite setup census, or
`python3 verify.py` for the complete actual-interface gate once all source
receipts exist. Source certificate replays belong to the three independent
provider gates; this gate exhausts their actual move-order bindings.
