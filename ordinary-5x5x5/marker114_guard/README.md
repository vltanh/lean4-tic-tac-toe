# The marker114 ordinary guard

Cells are indexed by `25*x + 5*y + z`. This package starts with

```text
F  = {0,1,91,114}
O4 = {4,33,43,62}
X5 = F plus a
```

The domain contains all **116** choices of `a` outside
`F ∪ O4 ∪ {20}`. O plays **O5=20**. The complete controller reaches an
actual O win or a permanent pure defense by **O9**. The omitted legal
fifth move is exactly `a=20`; this guard alone is not a whole fourth-move
or empty-board theorem.

The proof is an independently replayed Python certificate. It is not a
Lean formalization. Each pure handoff remains playable through the exported
controller, including the full-board draw boundary.

## Source premises

Write `D={4,20,33,43,62}` and `R={41,83,104}`. The counter line is
`{20,41,62,83,104}`.

| Source | Exact scope | Checked continuation |
|---|---|---|
| `ghost41` | X7 contains `F ∪ {41}`, O7=`D ∪ {83,104}` | All 6,322 safe positions have pure defenses; exactly six current-four positions are excluded |
| `ghost83` | X7 contains `F ∪ {83}`, O7=`D ∪ {41,104}` | All 6,322 safe positions have pure defenses; exactly six current-four positions are excluded |
| Selected104 | Six exact X7 positions, O7=`D ∪ {41,83}` | One pure defense and five complete 111-response books |
| Small interceptions | 125 exact X7 positions, before O6=`D ∪ {104}` | 121 direct O7 defenses and four complete O8 books |
| Owns31 | All 113 X7 replies after X6=`F ∪ {31,104}`, O6=`D ∪ {78}` | 111 direct O7 defenses and two complete O8 books |
| Take31 | All 6,441 X7 positions containing `F ∪ {104}`, before O6=`D ∪ {31}` | 6,438 direct O7 defenses and three complete 111-response O8 books |

Every leaf is a pure certificate for its actual occupied sets. A virtual
O winning line is never substituted for a defensive response. The source
gates reconstruct all geometric domains and exclusions, solve every local
game, and compute a fresh crossing matching at every terminal position.
Saved matching results, discovery programs and timeout answers are not
proof inputs.

The two pure ghost sources retain 751 and 851 original allocations. The
three literal families together contain 244 entries and 1,454 terminal
checks. The take31 family retains 828 original allocations and 333 pure
O8 leaves. All four source gates have completed at the published paths.

## Ordinary timing

A current four is blocked before O starts the counter. Owning one or two
of its planned endpoints selects the corresponding checked interception
source. A quiet sixth-move position normally uses O6=104; the six positions
where that choice would require an unsafe endpoint source instead use 41
or 83 and the selected104 books.

A source that needs one further response is consumed once before entering
the permanent two-endpoint strategy. After a quiet X move, O threatens the
remaining endpoint. X either takes it, reaching the already constructed
pure leaf at identical occupied sets, or allows an actual O win. Common
forced blocks preserve both endpoint defenses.

The actual gate checks all **13,340 ordered X5/X6 histories**, their
**6,670 distinct X6 positions**, and all **38,985 guard X7 replies**.
It executes **88,102 actual controller calls**, including all 1,554
responses in the fourteen literal O8 books.
An independent geometric census gives **6,691 counter boards**: 6,325
after O6 and 366 after O7. It binds 768 common forced-block transitions
and 741,201 quiet arrivals. Every board awaiting the two-endpoint choice
occurs by O7, so a quiet settlement or declining move ends the finite
phase by O9.

All counter endpoint and forced transitions are executed. Quiet moves
are covered by the checked pure-source response theorem, exact occupied-set
equalities and exhaustive geometry; one settlement and one declining
move are exercised per counter board. The receipt explicitly states
`all_quiet_counter_callbacks_replayed: false`. It does not claim to execute
all 741,201 quiet callbacks.

## Reproduction and API

From the repository root, with assertions enabled:

```sh
python3 -B ordinary-5x5x5/marker114_guard/verify.py
```

This freshly replays all four source packages, then checks the ordinary
controller. The proof uses the Python standard library. Resource limits
and bounded within-run local-game caches are restored after each gate.

When the source gates have already passed at their exact current bytes,
`--reuse-source-receipts` checks those receipts and freshly reruns the
ordinary controller. `--reuse-completed` checks the completed whole-guard
receipt and all pinned inputs; it does not claim a new source replay.

With `ordinary-5x5x5` on Python's import path:

```python
from marker114_guard.controller import Family

family = Family()
node = family.start([0, 1, 2, 91, 114])  # actual O5=20
node = family.advance(node, x_move)
```

Every state contains the actual `x`, `o` and `reply`. Stop at `OWIN` or
`DRAW`. A `handoff` remains executable through `advance`.

## Two earlier third positions

`openings.py` composes this guard with the completed older opening
strategies. It starts at either X3=`{0,1,114}` or X3=`{0,1,74}`, against
O2=`{33,62}`, and plays O3=4. Exchanging x and y transports the two roots.
The following description uses the 114 orientation.

If X4 differs from 91, O4=91 threatens the genuine line
`{4,33,62,91,120}`. X's occupation of 120 enters the already proved
initially-owned-zero or both-corner source. Otherwise O wins at 120.
When X4=91, O4=20 and O5=43 reverse the guard's setup order. The exact
exception X5=43 enters the existing generalized43 guard. The adapter
preserves the original inner state while exposing the actual outer reply.

The opening gate binds all 238 fourth and 27,846 fifth replies across
both orientations, continues every nonterminal fifth entry to a proved
terminal cut, and tests subsequent permanent responses. Its overall bound
is O10 because the older source strategies retain that bound. The old
large source archives remain explicit, byte-pinned proved premises.

```sh
python3 -B ordinary-5x5x5/marker114_guard/openings.py \
  --reuse-completed-sources \
  --report ordinary-5x5x5/marker114_guard/openings_verified.json
```

The exact inventory becomes **45,827 fourths and 303 thirds**, retaining
all earlier policies and the 289 fixed-O3=91 thirds. No new complete
second-move class or empty-board outcome is claimed.

The deterministic third-inventory digest is
`e8654fd336bd6f52b9bd638fccc597e4168d67468fbb200bc07a348347d55416`.
The opening receipt records 702 completed nonterminal entry traces and
240 subsequent permanent responses, alongside all immediate O5 wins.
