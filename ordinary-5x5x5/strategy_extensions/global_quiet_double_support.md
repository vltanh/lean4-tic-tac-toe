# A larger family from the same six uniform covers

The [pair-extension argument](global_quiet_double.md) works whenever the
two extra X6 marks avoid a uniform cover's support. They do not have to
lie on its distinguished line. This gives **196 permanent six-round
defenses**, whose next-move continuations include **20,547 quiet X7 sets**.
No new local kernel, support mask, or response archive is required.

Keep the same fixed sets

```
B = {1,4,93,120}
C = {0,31,33,62,91,124}.
```

Let a uniform cover defend every C-live line except L, with support S
disjoint from `B union C union L`. Choose any two free cells E outside S,
and put `X6 = B union E`. Every existing local component remains free and
defensible. L contains only one point of B, so at least two of its four
other cells remain free, regardless of where E lies. Adjoin any pair of
those remaining cells. The pair is disjoint from S and defends L; the
existing components defend all other live lines. This is a permanent
defense after O6=C.

Taking the union over the twelve source lines, including coordinate
exchange, gives the following exact counts:

| Domain | Count |
|---|---:|
| Distinct permanent X6/O6 roots | 196 |
| Root/next-X histories | 22,148 |
| Distinct resulting X7 sets | 20,595 |
| Quiet resulting X7 sets | 20,547 |
| Resulting X7 sets with a four | 48 |

The existing disjoint-component reply rule handles every third X mark
and all later play. The proof depends only on the free supports and the
local games, so the count of next-move histories is not a replacement for
the permanent-strategy argument.

Run:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/global_quiet_double_support.py
```

The default gate checks all 196 literal starting defenses, regenerates the
entire next-move domain, and exercises 392 actual replies, including a move
in the newly adjoined pair at every root. The shared reply adapter was
already exhaustively exercised by the narrower theorem. To additionally
exercise all 22,148 first replies, pass `--all-replies`.

`six_round_handoff(x6)` returns the actual occupied sets and component
targets for one of these 196 roots. `respond(x7)` selects a contained extra
pair, executes the actual O7 response to the third mark, and returns a
permanent residual handoff. The largest local game still has 19 cells.

This enlarges a conditional family. The remaining quiet double-interception
positions and the empty-board opening are separate obligations. The proof
is not yet Lean formalized.
