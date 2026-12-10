# Earlier third replies from existing complete sources

The selector now contains **267 complete third-move entries**, from the
physical frame

```
X3 contains 1 and has exactly three marks
O2 = {33,62}
O moves next.
```

This frame has 7,381 legal X3 sets. The new selector retains the earlier
21 entries and adds 246: 245 source reuses and the new complete
`endpoint_third_bypass` root. It chooses actual O3=4 at 241 entries, O3=91
at 25 entries, and O3=0 at one entry. Each selected continuation reaches an actual O win or a
permanent full-board defense by O10, subject to the already completed
source-policy theorems explicitly listed below.

Most additions were already implicit in the public two-round theorems.
These are new entries in the cumulative selector, **not 246 new independent
game classes**. The empty-board game remains unresolved. The source-policy
composition is not a Lean theorem.

## The move-order shortcut

The earlier selector has 697 third roots whose only missing fourth child,
after the prescribed O3=91, is X4=4. For 236 of them, use this reply order:

1. Play **O3=4**.
2. If X4 is not 91, play **O4=91**.
3. If X4=91, enter a complete transported early source.

In step 2, the earlier complete fourth source would have answered O4=4
after O3=91. Both orders reach exactly

```
the same four X marks
O4 = {4,33,62,91}.
```

Both O moves are legal in the corresponding order. No earlier terminal
position can intervene: neither player has five marks during these two
rounds. Thus **the original source's entire post-O4 controller state can be
retained unchanged**, including its private mode and bookkeeping. There
is no need to rebuild its subsequent game tree, or to alter its choices.

`retimeFourthAnswer(x3, x4_move, [4, inner_state])` implements exactly this
last step for a client that has called the original checked controller. It
checks the occupied sets and returns `[91, inner_state]`, preserving the
same state object. It does not turn an arbitrary callback into a checked
source policy.

The 236 exceptional X4=91 branches split as follows:

| Existing complete source | New third entries |
|---|---:|
| `early91` and its separate X4=31 exception | 233 |
| `early124_121` under an exact carrier-preserving map | 3 |
| **Total** | **236** |

The gate checks all **27,848** nonexceptional branches by exact occupied-set
equality, and all 236 exceptional source bindings. It does not enumerate
later game histories whose source theorem already supplies the defense.

## Three useful early-124 transports

The three entries below do not follow from a two-round source with the same
O2 set. They use the move-order shortcut and then the published
`early124_121` fourth-move theorem.

| Actual X3 | Actual exceptional X4 | Source X4 | Actual O4 |
|---|---:|---|---:|
| `{1,8,16}` | 91 | `{1,46,121,124}` | 41 |
| `{1,28,76}` | 91 | `{1,46,121,124}` | 81 |
| `{1,34,94}` | 91 | `{1,34,121,124}` | 93 |

The source has O3={0,31,62}, fixed X={1,121,124}, and answers O4=120.
Every displayed source X4 is in its complete 118-root domain.

For example, let rho exchange 0 with 1 and 3 with 4, fixing 2. The map

```
g(x,y,z) = (rho(x), rho(y), 4-rho(z))
```

sends source O3={0,31,62} to actual O3={4,33,62}, sends source
X4={1,34,121,124} to {1,34,91,94}, and sends source reply120 to93.
It preserves every winning carrier. Permuting its input axes gives the
other two rows. The checker verifies the actual 125-cell maps, their
inverses, all 109 carriers, and each source occupied set.

## Reuse without preserving the historical first X move

A conditional continuation depends on the occupied sets and whose turn it
is. The source's first X mark need not be the actual first X mark.

For example, an image of the complete `two_round_121` source has
X2={3,123}, O2={33,62}. Treating actual cell1 as the source's next X move
gives a complete continuation at actual X3={1,3,123}. This is the same
post-X3 game, even though actual X1 was1. It needs no extra O move and no
fictional occupied cell.

All 192 standard carrier-preserving permutations give twelve distinct
O2={33,62} images of `two_round` and three of `two_round_121`.

| Reused family | Exact third-root contribution |
|---|---:|
| All roots containing 37 or57, from `two_round` and its x/y image | 241 |
| Other `two_round` images: `{1,19,63}`, `{1,63,79}`, `{1,63,95}`, `{1,63,115}` | 4 |
| `two_round_121` images: `{1,3,123}`, `{1,9,105}`, `{1,29,45}` | 3 |
| Three early-124 move-order entries above | 3 |
| Previously selected entries outside these families | 15 |
| New complete `endpoint_third_bypass` root `{1,4,120}` | 1 |
| **Union** | **267** |

The 241-root union includes the two direct early-X91 thirds
{1,37,91}, {1,57,91}, and the two direct endpoint thirds
{1,4,37}, {1,4,57}. These four use the complete `early91`/exception or
`endpoint_four` families. They are admitted by the full physical post-X3
domain, rather than being artificially excluded by a fixed O3=91 choice.

The new `{1,4,120}` entry chooses O3=0. Its 118 replies other than X4=91
commute into the completed uniform endpoint source. The exceptional reply
uses O4=124 and the two new complete counter books. The separate
`endpoint_third_bypass` gate freshly replayed the child sources, all 119
fourth moves, 13,806 retimed fifth histories, 13,455 exceptional fifth/sixth
histories, and 25,990 actual seventh-round handoffs. Its complete
`Family.start` / `Family.advance` controller remains the selected policy.

## Replay and constructive bindings

From the repository root:

```sh
node ordinary-5x5x5/strategy_extensions/early_third_bypass.cjs
python -B ordinary-5x5x5/strategy_extensions/early_third_bypass_check.py
```

The JavaScript gate reconstructs the frozen
`uniform_endpoint_prefix_reuse` selector, verifies the source bytes, and
regenerates the geometric maps. It checks all **31,773** selected third/fourth
histories: 2,499 retained histories, 27,848 retimings, and 1,426 additional
direct source bindings. It retains all earlier fourth and fifth selectors;
their existing counts remain 45,242 and 41,821 respectively.

The independent Python gate constructs the 267-root union from the source
families rather than importing the JavaScript implementation. It agrees on
the exact root-set hash and exercises all **357** actual fourth replies of
the three `two_round_121` source entries and all **351** actual fifth replies
of the three early-124 entries.

`buildEarlyThirdBypass()` exposes `thirdSource`, `thirdChildSource`, and
`retimeFourthAnswer`, together with the retained earlier selectors.
Each transported binding gives the source X/O sets, the actual reply, and
both directions of the board map. The complete source policy supplies the
later moves. The older `early91` package exposes verified routing and
tables rather than a standalone `start`/`advance` interface, so this module
does not claim to export an autonomous game-playing controller for all
267 entries.

`early_third_bypass.inputs.json` pins 410 source files, including the full
early books and the relevant public proof dependencies. The source
archives are not replayed by this selector: their complete theorems are
explicit premises, and byte checking is not a replacement for those
theorems. Their original gates remain available at `early91/verify.py`,
`early91_exception/verify.py`, `early124_121/verify.py`,
`endpoint_four/verify.py`, `two_round/verify.py`, and
`two_round_121/verify.py`, and `endpoint_third_bypass.py`.

The source-set SHA256 is

```
2eabef8e1fb6e0f31288514388b5e276d90461e085d4661934e21011c05cdc3b
```

No unselected root is asserted to be losing. The added selector entries do
not provide a complete first-move strategy or an empty-board solution.
