# Three fifth roots with X already owning zero

This package proves an ordinary nonlosing O strategy from each of the following
positions. Cells use `25*x + 5*y + z`, with each coordinate in `0..4`.

| X has just played its fifth move | O's four occupied cells |
|---|---|
| `{0,1,20,24,120}` | `{4,33,62,91}` |
| `{0,1,20,100,120}` | `{4,33,62,91}` |
| `{0,1,100,104,120}` | `{4,33,62,91}` |

Every legal continuation reaches a certified defensive component strategy, or
an O win, by O's eighth move. The component certificate then supplies a defense
against all future X moves. This is a conditional position theorem; it does
not determine the outcome from the empty board and is not a Lean proof.

## Strategy and finite proof

O first takes cell 60. For the first two listed roots, O then takes 124 unless
X has just taken 124. In that interception, O instead takes 72 for the first
root and 112 for the second. The third root is the coordinate swap
`(x,y,z) -> (y,x,z)` of the first, including its replies and certificates.

After the normal reply 124, the two variable X moves range over all 6,441
unordered pairs outside the fixed five X cells and six O cells. Two complete
tables cover these domains. Some entries use a complete 111-response book
through the following round. The early-124 branches each have a complete
113-response book, with the same option of continuing for one further round.
All such books contain literal certificates for their actual final positions.

The verifier independently regenerates all 109 winning lines. It checks that
the fixed fifth roots have at most two marks on each line still live after
O takes 60. Consequently, no sixth-X threat requires a different O response,
and no seventh-X move can win before the table or book response. The exact
routing covers all `3 * 115 * 113 = 38,985` physical sixth/seventh-X histories.

## Complete default verification

From the repository root, run:

```sh
python3 -B ordinary-5x5x5/initial0_corner_roots/verify.py
```

The default gate checks the archive and checker hashes, solves every original
local game with the independent Python minimax verifier, and compiles the
public C++ matching checker freshly. It replays every direct table position
with fresh transverse matchings. Each zero token must be bound exactly to a
complete actual response book, which is independently replayed before the
native checker accepts its deferred token. No discovery executable, search
catalogue, partial checkpoint, or incoming proof result is trusted.

The gate also executes the physical controller over every stated prefix and
every distinct deferred actual continuation, including the reflected third
root. It restores the process resource limits and exact-solver wrapper on
exit. Assertions must remain enabled. The optional `--report PATH` writes a
machine-readable receipt; it does not skip any check.

## Constructive interface

Add `ordinary-5x5x5` to Python's import path, then use:

```python
from initial0_corner_roots import strategy

family = strategy.Family()
reply, node = strategy.fifth({0, 1, 20, 24, 120})
reply, node = strategy.advance(node, next_x_cell, family)
```

Continue `advance` until `node['mode']` is `handoff` or `OWIN`.
`strategy.actual_state(node)` returns the physical occupied sets. A handoff
includes `node['actual_certificate']`, expressed in the physical coordinates.
The archive contains only the two original-mask tables and the complete finite
books needed by this interface. `manifest.json` binds every package file and
the exact public checker dependencies.
