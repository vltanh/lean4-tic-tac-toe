# Remaining four forced parents: bounded H9 donor refinement

This proposal-only packet reduces the outstanding counter continuations from 18 to 8. Together with the 14 earlier checked proposals, it supplies 24 of the 32 H9 continuations for forced H7 parents 39460, 122063, 124058 and 169583.

| H7 parent | Required H8 continuations | Positive H9 proposals | Remaining historical X8 |
| --- | ---: | ---: | --- |
| 39460 | 12 | 11 | 100 |
| 122063 | 4 | 1 | 10, 15, 115 |
| 124058 | 4 | 1 | 50, 75, 95 |
| 169583 | 12 | 11 | 20 |

The eight remaining boards form four XY orbits. Both counter orientations remain legal and have live maximum three, with no current four or shared-tail fork, on every remaining H9 board.

## Exact ordinary timing

The actual H7 board has a unique X winning hole; O7 fills that forced hole. At each of the 32 specified subsequent X8 moves, choose O8=32 and force X9=34, except for parent122063/X8=119 and its XY image124058/X8=99, which use O8=34 and force X9=32. Every other legal X9 move permits the opposite endpoint as an actual O9 win. Fresh geometry verifies all 3,488 callbacks: 3,456 actual O9 wins and 32 forced H9 continuations. No X9 wins earlier.

The 24 positive continuations are literal rows on their actual post-X9 boards. The final derivation freshly rechecks each crossing matching and all five planar local games. It does not execute native code or the public Python checker, and does not construct a complete ordinary source, opening strategy, or Lean instance.

## Bounded donor screens

1. stage1.js crops the frozen016 compact pool after adding each actual forced O7 mark. It examines nine XY representatives and obtains eight new targets, including freshly checked XY images.
2. stage2.js adds the archived004 H9 leaves and extends the selected-row limit. It finds no further positive.
3. stage3.js uses each parent's retained H8 rows, the archived005 alternate pool, and retargeted016 proposals in the opposite counter orientation. It adds two targets from own-H8 row23 and its XY image.

Every occupancy exchange is a candidate transformation. Every admitted result has fresh matching and planar recurrence checks; no donor validity is inherited. A local FALSE rejects that exact cropped mask only. The remaining UNKNOWN targets are not impossibility claims.

Each screen uses at most 500,000 memoized states and 15 seconds in the planar checker. Stage1 tests at most64 matching rows per representative; stages2/3 at most256. The three completed screens made5,254 matching queries and608 local candidate checks. None hit the local budget. The final24-row audit used191,531 states and1,286,004 memo hits.

## Reproduction

All inputs and helper pins are in references.json. The four functions consume raw UTF8 input strings:
- screenRemainingFourWith016(u,g,makeLocal,{pool,four,audit})
- refineRemainingFourH9(u,g,makeLocal,{previous,pool,four,finite004})
- screenRemainingFourOtherDonors(u,g,makeLocal,{previous,pool,four,alternate})
- deriveRemainingFourH9ContinuationCandidates(u,g,makeLocal,{four,old_positive,stage1,stage3})

Here previous is the exact preceding result, g=remainingBroadGeometry(), and makeLocal=boundedPlanarVerifier. Use the pinned shared u helpers; u.same is Boolean and must be asserted. The outputs have canonical JSON/newline encoding. Run bounded stages separately. The final stage1 bytes were replayed after its pin/count-label correction and matched exactly.

All 24 row origins are preserved. The only new selected opposite-orientation row is parent122063/X8=119, originating from retained own-H8 row23 after cropping one X cell; its XY image is checked independently.

The next concrete discovery scope is the eight literal boards in pending_targets.json, preferably four XY representatives. No new workflow or remote ref was created by this packet. Existing H8 coverage412/444 remains a separate candidate corpus; a future complete gate must recheck it along with all selected H9 continuations.
