# Complete guard after the generalized 43 opening

This package defends every fifth X move after
`X4={0,1,43,91}`, `O4={4,20,33,62}`. All **117** legal fifth
continuations reach an actual O win or a permanent defensive certificate
by **O8**. The controller also answers subsequent legal moves after a
permanent handoff. Cell indices are `25*x + 5*y + z`.

The [opening composition](../strategy_extensions/general43_openings.md)
uses this guard to complete the two third positions `{0,1,43}` and
`{0,1,83}`, against O2=`{33,62}`, after O3=4. The latter is the image
under exchange of the first two coordinates. Earlier opening obligations
and the empty-board game remain separate. This package is an external
Python/C++ proof and adds no Lean theorem.

## Actual responses

For the 116 fifth moves leaving 104 free, O plays104. The counter line is
`{20,41,62,83,104}`. The response to X6 is determined by the actual
position:

| X6 position | O6 and continuation |
| --- | --- |
| X has a current four | Play its unique hole and use one of six complete 113-response books |
| X owns both 41 and 83 | Play31 and use the seventh 113-response book |
| X owns exactly one of 41 and 83 | Play the other and enter its complete seven-mark source |
| X owns neither 41 nor 83 | Play83; X7=41 enters the same source, and any other X7 permits the actual O7=41 win |

The two seven-mark source families each have exactly 6,441 positions.
The [41 source](h7_ghost41/README.md) has 6,432 direct O7 certificates
and nine complete O8 response books. The [83 source](h7_ghost83/README.md)
has 6,436 direct certificates and five complete O8 books. The fourteen
books contain 1,554 pure terminal certificates. The seven earlier literal
books contain another 791 pure O7 certificates.

The fifth move X5=104 uses the separate
[special continuation](special104_main/README.md). O plays41, followed
by O6=31 unless X6=31, in which case O plays83. Its main source covers
all 6,441 seven-mark X positions; the early31 response book covers all
113 X7 replies. Its complete source and actual-play gates also end by O8.

All source handoffs are checked against their actual occupied sets. The
normal controller's immediate O7 victories are actual completed lines;
the certificate sources use no virtual O-win shortcut.

## Proof boundaries and replay

```sh
python3 -B ordinary-5x5x5/general43_guard/verify.py
```

The default command freshly runs the normal and special fifth-controller
gates. The normal gate in turn runs both seven-mark sources and all seven
literal books. Each bulk source replays every original local game,
reconstructs every direct crossing matching, and compares the independent
Hall calculation. Each later book checks every legal X reply and its
actual final certificate. The verifiers import no discovery program or
saved solver answer.

The normal controller gate checks all 13,340 ordered X6 histories,
753,710 X6/X7 callbacks after deduplicating identical X6 states, and all
1,554 distinct reserve replies. It executes 768,731 actual API calls,
including continued handoffs. The special controller checks all 115 X6
prefixes and 12,995 X6/X7 histories, every later reserve reply, and
continued handoffs. The final routing gate binds all 117 starts and
13,455 X6 replies to those exact completed controllers.

After the complete source gates have passed at the current exact bytes,
`--reuse-completed-sources` verifies their receipts and reruns the routing
gate. `--reuse-completed` checks the complete package receipt and every
input hash. Optional `--metrics PATH` writes runtime measurements
separately. Proof receipts are deterministic and assertions must remain
enabled. The exact recurrence uses bounded memoization under a 512 MiB
address-space limit; verifiers restore their temporary runtime state.

The public API is `general43_guard.strategy.Family().start(x5)`, followed
by `Family.advance(node, x_move)`. Every state exposes actual `x`, `o`,
and `reply` fields. `handoff`, `OWIN`, and `DRAW` are terminal cuts;
`handoff` supports continued play. `Family()` fails closed without the
complete receipt matching every proof-input byte.
