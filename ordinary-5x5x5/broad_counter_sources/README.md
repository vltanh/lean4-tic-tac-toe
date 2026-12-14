# Broad counter sources

This package supplies finite defense sources for the exact occupied boards below. It makes no earlier-opening or empty-board claim. All public family constructors require completion receipts bound to their executable and certificate inputs.

The separate [complete broad guard](../broad_counter_guard/README.md) now
composes these sources into an ordinary strategy. Its
[opening adapter](../broad_counter_openings/README.md) completes 120 specified
third positions and raises the combined inventory to 408 thirds. The
source bounds in this package do not imply a uniform early bound for that
ordinary two-sided composition.

Let
`F = {0,1,91}`, `D = {4,20,33,43,62}`, and `R = {41,83,104}`.
Every X set is disjoint from the stated O set.

| Source | Entry | Required positions | Result |
| --- | --- | ---: | --- |
| `ghost41/extension` | Equal-turn X7 contains `F + {41}`; O7 is `D + {83,104}` | 239,738 | Pure defense immediately or after one X8/O8 response |
| `ghost83/extension` | Equal-turn X7 contains `F + {83}`; O7 is `D + {41,104}` | 239,750 | Pure defense immediately or after one X8/O8 response |
| `owns31` | X7 contains `F + {31,104}`; before O7, O6 is `D + {78}` | 6,440 | Actual O7 reply; pure defense by O8 |
| `owns31_forced61` | X8 contains `F + {31,104,121}`; O7 is `D + {78,61}` | 6,216 | Actual O8 reply with a pure certificate |
| `owns31_forced121` | X8 contains `F + {31,104,61}`; O7 is `D + {78,121}` | 6,216 | Actual O8 reply with a pure certificate |
| [`small7877`](small7877/README.md) | Exact shared-endpoint and unsafe-primary X7 domain; O6 is `D + {104}` | 7,877 | Actual O7 reply; pure defense by O8 |
| [`take31`](take31/README.md) | X7 contains `F + {104}`; O6 is `D + {31}` | 246,904 | Actual O7 reply; pure defense by O8 |

Each ghost envelope has 240,464 raw X7 sets. Ghost41 excludes exactly two already-won X sets, 706 current-four sets and 18 quiet-fork sets. Ghost83 excludes two, 706 and six, respectively. The geometry code regenerates these exclusions. The owns31 domain excludes its single already-won X7 set.

The owns31 controller additionally covers all 112 quiet X6 starts containing `F + {31,104}`, against O5=`D`, by playing O6=78. Its gate checks every finite actual branch through the pure handoff. Its source consists of 6,194 direct O7 certificates, 150 forced-block books and 96 quiet books, each book containing all 111 legal X8 responses.

## Proof boundary

The checkers replay exact planar games and fresh crossing matchings on actual occupied boards. Saved coverage tokens select original allocations; they do not replace verification. One-response projection uses a checked pure source or the explicitly pinned completed fixed81 policy. Newly projected roots are never used recursively as seeds. A virtual O win does not replace the required pure response.

Ghost41, small7877 and take31 have no prior source-theorem premise. Ghost83 uses its separately replayed pure core and the completed public `early81_guard` fixed81 subfamily as explicit pinned premises. Its extension gate does not repeat the older public archive replay. Owns31 freshly replays both forced subfamilies in its default gate. Shared public exact-game primitives remain pinned dependencies.

These are executable Python/C++ certificate checks. This package adds no Lean theorem.

## Fresh verification

Run from the repository root with Python assertions enabled and a C++20-capable `g++`:

```sh
python3 -B -u ordinary-5x5x5/broad_counter_sources/ghost41/extension/verify.py
python3 -B -u ordinary-5x5x5/broad_counter_sources/ghost83/extension/verify_core.py --report ordinary-5x5x5/broad_counter_sources/ghost83/extension/core_verified.json
python3 -B -u ordinary-5x5x5/broad_counter_sources/ghost83/extension/verify.py
python3 -B -u ordinary-5x5x5/broad_counter_sources/owns31/verify.py
python3 -B -u ordinary-5x5x5/broad_counter_sources/small7877/verify_combined.py --root ordinary-5x5x5/broad_counter_sources/small7877/complete
python3 -B -u ordinary-5x5x5/broad_counter_sources/take31/verify.py
```

The owns31 command also runs both forced-source gates. The eight deterministic receipts must be generated at these paths; receipts from a differently located copy do not satisfy the input pins. Elapsed time and peak memory stay outside the pinned completion reports. Verification uses bounded exact caches and restores inherited runtime state and address-space limits.

## Runtime entry points

With `ordinary-5x5x5` on `sys.path`, import the modules through `broad_counter_sources`.

- Each ghost `extension.source.Family()` provides `policy(x7)` and `step(policy, xp)`. An initial one-response step returns a flat pure policy; later pure play may terminate in a draw. Preserve the returned policy rather than constructing one from a token, and classify ordinary O wins only on the actual board.
- `owns31.source.Family().reply(x7)` returns O7 and its pure or complete one-response policy.
- `owns31.controller.Family()` provides `start(x6)` and `advance(node, xp)`, including playable permanent handoffs and actual win/draw outcomes.
- Each forced source provides `source.Family().reply(x8)`.
- `small7877.combined_contract.Family()` provides `reply(x7)` and `step(policy,xp)`, with complete one-response books and permanent pure continuations.
- `take31.source.Family()` provides `reply(x7)` and `step(policy,xp)`; `take31.controller.Family()` supplies the earlier quiet X6 entry through `start(x6)` and `advance(node,xp)`.

The bound concerns when a permanent defense is established, not when the ordinary game necessarily ends.
