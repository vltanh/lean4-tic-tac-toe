# Complete continuation from one initial0 fifth-move root

This package proves an ordinary-game continuation from the exact position

```text
X5 = {0, 1, 24, 104, 120}
O4 = {4, 33, 62, 91}
O to move
```

Cells use `25*x + 5*y + z`, with each coordinate from 0 through 4. O can
prevent an X win against every subsequent legal X move. By O8, O has
either won or reached a permanent Maker–Breaker defense. No assumption is
made about how this position was reached. This is one conditional root;
it does not settle the empty-board game.

## Ordinary move order

O plays **124 at O5**. After X6, O plays **100**, except that if X6 was 100,
O instead plays **20**. The exceptional branch is normalized by swapping
the first two coordinates. This symmetry fixes the initial X set and
`O5 = {4, 33, 62, 91, 124}`, and exchanges 100 with 20.

Thus every X7 reaches the same canonical source:

```text
X7 contains {0, 1, 24, 104, 120}, plus any two free cells
O6 = {4, 33, 62, 91, 100, 124}
O to move
```

There are 114 source variables and `C(114, 2) = 6,441` source positions.
All are nonwinning for X. Exactly 18 contain a current X four, each with
one finishing hole. The fixed five X marks meet every line still live
after O5 in at most two places, so X6 cannot create a four and X7 cannot
already win. Consequently the two setup moves require no omitted threat
or interception branch.

The source has 6,431 direct O7 handoffs using 582 original allocations.
The remaining ten positions require their unique blocking O7 move, then
have complete books for all 111 legal X8 replies. Every book leaf is a
direct permanent-defense certificate at O8; there are no nested books or
ordinary-win shortcuts in those reserves.

## Independent verification

From the repository root, run:

```sh
python3 -B ordinary-5x5x5/initial0_startup_small/verify.py
```

The default command performs the complete proof. It verifies the exact
compressed and decompressed input hashes, checks every local planar game
with the standard-library exact solver, and freshly compiles the public
matching checker. That checker regenerates the 109 board lines and checks
the actual crossing matching at each of the 6,431 direct positions.

Each raw-zero table entry must decode to a unique current four and exactly
one matching reserve book. The checker independently replays all 1,110
reserve replies before introducing temporary deferred tokens for the
native direct-table pass. The saved coverage bytes are never modified,
and neither a zero nor an unbound sentinel is accepted as a certificate.

Finally, it enumerates all 115 actual X6 choices and all 12,995 actual
X6/X7 histories, including the coordinate-swap exception. It checks the
actual occupied sets, move legality, transported allocations, and all
2,220 actual X8 replies from deferred histories. The complete controller
replay makes 15,195 terminal adapter calls. The report is written to
`verified.json` and binds every input and proof source by SHA-256.

Verification requires Python 3 and a C++20 compiler. It rejects optimized
Python execution (`-O`) and runs within a 512 MiB address-space limit. No
discovery library, solver binary, saved matching, or search checkpoint is
trusted. Its only code dependencies are the public exact local-game and
matching implementations in `three_round`, `four_round`, `bulk_verify`,
and `matching_reduction`; their theorems need not be imported because the
actual certificates are replayed afresh.

## Constructive interface

Add `ordinary-5x5x5` to the Python import path, then use:

```python
from initial0_startup_small import domains, strategy

family = strategy.Family()
reply, node = strategy.start(domains.BASE, domains.K, family)
reply, node = strategy.advance(node, next_x_move, family)
```

Continue calling `advance` until `node["kind"] == "handoff"`. A terminal
node contains the exact actual X/O sets and its plane-support certificate.
Input hashes are checked when the family is loaded; the full mathematical
verification is the default command above.
