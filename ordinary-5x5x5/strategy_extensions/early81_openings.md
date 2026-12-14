# Two third positions from a reordered early81 guard

O has an ordinary nonlosing continuation from either

- X3=`{0,1,81}`, O2=`{33,62}`; or
- X3=`{0,1,41}`, O2=`{33,62}`.

O plays4. Every subsequent legal X continuation reaches an actual O win
or a permanent defensive certificate by O10. The controller supports
continued play after the certificate is reached. Cell indices are
`25*x + 5*y + z`; exchanging x and y exchanges these two positions.

These two policies increase the exact third-position inventory from 297
to 299. The standard O3=`{33,62,91}` fourth inventory remains 45,827, and
its fixed-O3=91 third subfamily remains 289. No complete earlier move class
or empty-board outcome follows. This composition is an external Python
proof; it does not add a Lean theorem.

## Why the move order helps

Consider the first orientation, with X3=`{0,1,81}`.

| X continuation | Actual O strategy | Complete premise |
|---|---|---|
| X4 differs from 91 and neither X4 nor X5 is 120 | O4=91, O5=120 completes `{4,33,62,91,120}` | A real O win; the three fixed X marks cannot lie on a winning line |
| X4 differs from 91 and X owns120 by X5 | O4=91, then enter the actual fifth strategy | The published [initially-owned0](../initial0_prefix/README.md) or [both-corner](../corner_prefix/README.md) continuation |
| X4=91, X5 differs from 43 | O4=20, O5=43 | The [complete early81 guard](../early81_guard/README.md), entered at identical occupied sets |
| X4=91, X5=43 | O4=20, O5=104 | The [swapped exception](../early81_swapped43/README.md), complete by O7 |

The main guard was proved in the order O4=43, O5=20. Reversing those
two moves leaves the same X and O sets for all 116 ordinary entries.
The executable adapter preserves the original inner node, including its
historical reply 20, and exposes the actual outer reply 43. This distinction
matters because the inner controller validates its exact starting state.

The one new exception has X5=`{0,1,43,81,91}` against
O4=`{4,20,33,62}`. O5=104 creates a counter on
`{20,41,62,83,104}`. Its two actual endpoint books cover all 113 X7
replies each, with no omitted branch or unresolved search entry. Every
leaf is a pure defensive certificate for the actual occupied sets.

## What is checked

For each third position, all 119 X4 choices and 13,923 X4/X5 histories
are bound to complete continuations:

- 13,572 histories end in the immediate real O5 win;
- 234 enter published fifth continuations, including 232 initially-owned0
  entries and 2 both-corner entries;
- 116 enter the reordered early81 guard;
- one enters the new exception.

Across both orientations there are 468 prior-source entries into 233
distinct actual fifth roots, 232 reordered guard entries, and 2 exception
entries. The opening gate also follows every nonterminal fifth entry to
a terminal cut, checks the actual XY transport, and exercises continued
responses after permanent handoffs. Its receipt records the exact calls
and trace digest.

The completed composition gate executes 30,422 actual wrapper calls,
finishes all 702 nonterminal fifth-entry traces, and checks 468 continued
permanent responses. A separate boundary probe also exercises both
swapped-exception endpoint books in both orientations, with a continued
response after each actual O7 handoff.

The new guard packages separately replay their complete source domains
and ordinary controllers. Large older source archives are explicit,
byte-pinned proved premises; the opening gate does not repeat their full
enumeration. Saved candidate search results, saved game truth, and saved
matchings are not substituted for the independent source checks.

## Replay and API

```sh
python3 -B ordinary-5x5x5/strategy_extensions/early81_openings.py \
  --report ordinary-5x5x5/strategy_extensions/early81_openings_replay.json
```

The default command freshly runs both new guard packages before checking
the composition. When their full gates have already completed at the
current exact bytes, `--reuse-completed-sources` checks those complete
receipts and avoids rerunning the same source proofs. Optional
`--metrics PATH` records timing and memory separately from the deterministic
composition receipt. Assertions must remain enabled.

`Family.start(x3)` returns the actual O3 response. Continue with
`Family.advance(node, x_move)`. Every node contains actual `x`, `o`, and
`reply` fields. `permanent`, `OWIN`, and `DRAW` are terminal cuts;
`permanent` nodes also support further legal play. This API covers exactly
the two stated third roots, while the aggregate inventory preserves the
previous policies as explicit premises.
