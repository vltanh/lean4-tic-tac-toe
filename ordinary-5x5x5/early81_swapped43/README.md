# The swapped early81 exception

This package supplies an actual ordinary defense for the single fifth position

- X = `{0,1,43,81,91}`;
- O = `{4,20,33,62}`, with O to move.

Cells use `25*x + 5*y + z`. This is a conditional continuation, not an
empty-board solution or a new Lean theorem.

O plays 104, creating three O marks on `{20,41,62,83,104}`. On X6=83,
O plays 41; otherwise O plays 83. If X has occupied either counter endpoint,
the appropriate literal response table supplies O7. If neither endpoint
was occupied at X6, X7=41 enters the same actual table, and every other X7
allows the real O7=41 win. The fixed X marks have live-line incidence at
most two, so X cannot win before this reply.

Both tables cover all 113 legal X7 moves. Every leaf contains a pure
Maker–Breaker certificate checked against its actual X and O sets. The
controller reaches an O win or permanent defense by O7 and supports
continued play after that handoff.

## Independent replay

```sh
python3 -B ordinary-5x5x5/early81_swapped43/guard43_verify.py
```

The gate regenerates all 109 winning lines, recomputes the 226 local-game
certificates and their actual crossing matchings, and executes all 115 X6
prefixes and 12,995 X7 histories. They split into 339 actual certificate
entries and 12,656 O wins. It also checks six further responses after two
permanent handoffs. It imports no discovery program, candidate native
library, saved game truth, or saved matching.

`guard43_verified.json` is deterministic and pins every proof input.
Optional `--report PATH` writes timing and memory statistics separately.
The exact recurrence uses bounded memoization under a 512 MiB address-space
limit and restores its runtime state afterward. Run with assertions enabled.

The default `Family()` requires the complete matching receipt. The public
API is `Family.start(x5)` followed by `Family.advance(node, x_move)`.
Nodes state the actual occupied sets and O reply; terminal kinds are
`handoff`, `OWIN`, and `DRAW`.
