# Two second-position continuations

This adapter composes the completed broad route for 120 third positions
with the separate last4 continuation. It starts after X has marked `{0,1}`
and O has marked `{62}`, and plays O2=33. On the next X move it uses:

| Canonical X3 | Actual O3 | Required completed provider |
|---|---:|---|
| `{0,1,4}` | 3 | `last4_controller.controller` |
| Every other legal X3 | 4 | `broad_counter_openings.strategy` |

The completion gate requires the last4 completed composition receipt. `Family()` also requires this adapter's own completed
gate receipt. Neither constructor accepts conditional geometry as a source
proof. There is no whole-first-position or empty-board claim.

## Exact symmetry scope

The verified coordinate/rank group has 192 line-preserving motions. Its
stabilizer of the first X mark at 1 has four motions and yields exactly two
physical second positions against the first O mark at 62:

| X2 | O2 |
|---|---:|
| `{0,1}` | 33 |
| `{1,4}` | 93 |

The second mapping applies the common rank permutation `(0,3,2,1,4)` and
reverses the final coordinate. It fixes 1 and 62, exchanges 0 with 4 and
33 with 93, and preserves every one of the 109 winning lines. It is an
allowed game symmetry, although it is not a rigid rotation of the cube.

The unrestricted pair orbit under those 192 motions has **96** members.
The count of two refers specifically to the fixed first mark at 1. This
adapter deliberately exposes only those two positions. It does not add
an unqualified count of two to an unrestricted board census.

## Runtime and proof boundary

The adapter translates only the outer occupied sets, incoming X cell and
outgoing O reply. It preserves the source node unchanged, including every
historical reply, finite child book and internal certificate. Subsequent
moves call that exact source's `advance` method. Actual O wins and exact
63-X/62-O full-board draws retain their ordinary meanings.

All third-provider receipts and their transitive source pins are explicit
premises. The new gate does not repeat the source minimax archives. It
executes all 242 third entries and all 28,798 immediate fourth interfaces
across the two physical positions, then exercises complete ordinary play
and terminal-shape fixtures. The completed source contracts supply every
later history; the sample playouts are interface checks. No uniform early
handoff round or concrete Lean theorem for this adapter is claimed.

The combined replay checks both current and peak resident memory against a
384 MiB budget. The shared exact runtime keeps its existing 512 MiB address-space
limit, and each earlier source gate retains its own resource limits.

Independent conditional geometry:

```sh
python3 -B ordinary-5x5x5/second0_openings/verify.py --geometry-only \
  --report ordinary-5x5x5/second0_openings/conditional_geometry.json
```

Complete source-dependent replay:

```sh
python3 -B -u ordinary-5x5x5/second0_openings/verify.py
```

Only the latter command can write `verified.json`. Existing receipts must
match byte for byte; elapsed time and memory are printed separately. The
public interface is `strategy.Family().start(x2)` followed
by `family.advance(state, actual_X_move)` until an actual O win or draw.
