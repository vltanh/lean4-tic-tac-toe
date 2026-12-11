# Broad counter opening route

This package checks ordinary nonloss at all 120 third positions
`X3={0,1,t}` against `O2={33,62}`, except `t=4`. Its actual reply is
`O3=4`. The omitted third `{0,1,4}` remains a separate obligation.
No entire second-move class or empty-board result is claimed.

The default player requires the complete, byte-matching `verified.json`
receipt. Its premises are the completed [broad counter guard](../broad_counter_guard/README.md),
the earlier general43 guard, and the published initial0, corner and
forced-face continuations. These are explicit prior source theorems.
This gate checks the new opening moves and their exact source bindings;
it does not repeat the large earlier source archives.

## Actual opening replies

After O3=4, O plays 91 when X has left that cell free. This creates the
counter-line `{4,33,62,91,120}`. If X next leaves 120 free, O takes 120
and actually wins. Otherwise the board enters the completed initial0,
corner or forced-face continuation.

If X owns 91, the fixed X marks are `{0,1,91}`. O plays 20, or its
coordinate-transposed version 100 when required. In canonical coordinates,
X's next mark at 43 enters the completed general43 guard. Every quiet
fifth position otherwise enters the broad guard after O5=43.

Three fifth positions already give X a current four. O first blocks at
31, 61 or 121. On the next turn, exchanging the order of O's two replies
gives the exact broad or general43 source board. The adapter preserves
the continuing source state, including its historical reply, and records
the actual outer reply separately.

## Exhaustive finite gate

The gate regenerates all 109 winning lines independently and executes:

| Obligation | Checked histories |
|---|---:|
| Fourth replies | 14,280 |
| Fifth replies | 1,670,760 |
| Actual O5 wins | 1,601,496 |
| Broad fifth-source entries | 27,596 |
| General43 fifth-source entries | 238 |
| Initial0 fifth-source entries | 40,698 |
| Corner fifth-source entries | 702 |
| Forced-face fifth-source entries | 18 |
| Forced fifth histories | 12 |
| Retimed sixth bindings after those histories | 1,380 |

The 1,380 retimed bindings have 345 distinct canonical boards. Each
source entry is checked on its actual X/O sets and orientation. Additional
interface calls exercise each delegation kind, and both orientations
preserve the legal full-board draw with 63 X marks and 62 O marks.

The broad guard provides nonloss for all finite play. This opening route
does not assert a uniform early permanent-defense round. Its runtime
recognizes O wins only on actual occupied cells. No concrete Lean theorem
for these external opening archives is claimed.

## Exact inventory

The checked union retains all 45,827 prior fourth positions and all 303
prior third positions. Of this route's 120 thirds, 15 were already in
that union. The other 105 give **408 third positions**. The earlier
fixed-O3=91 subfamily remains at 289, and all earlier policies remain
available. This inventory is a union of completed source theorems; it is
not a claim that the new player supplies every earlier policy by default.

## Run

From the repository root, first complete the broad guard gate, then run:

```sh
python3 -B -u ordinary-5x5x5/broad_counter_guard/verify.py
python3 -B -u ordinary-5x5x5/broad_counter_openings/verify.py
```

The opening gate emits a deterministic receipt. Existing receipts must
match exactly. Timing and memory are printed separately. All source
receipts, proof code, certificate data and transitive premises are pinned
and checked again at the end.

The original final-path replay passed in 295.70 seconds with 186,740 KiB peak RSS.
It executed 1,686,433 actual calls and checked 14,381 distinct source
boundaries. Its 510 pinned proof inputs match the completed guard and
all named earlier premises. The cache-only guard revision changes its
transitive code/receipt pins; every other opening receipt field is unchanged. Receipt SHA-256:
`ec2432897ef78eacfc6f76f3b45cfe11b8650a4b1dcb473dcdb66329ed6c1960`.

```python
from broad_counter_openings.strategy import Family

family = Family()
state = family.start([0, 1, 2])
state = family.advance(state, 91)
```

`state["reply"]` is O's actual move. A continuing state is executable by
the same `advance` method until an actual O win or full-board draw.
