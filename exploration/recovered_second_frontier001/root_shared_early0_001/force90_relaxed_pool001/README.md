# Force90 candidate reuse after relaxing fixed X30

This is a candidate discovery record for X7 containing `{0,1,60,120}`, against O6 `{4,31,33,62,90,91}`. It is not a completed reply source, an earlier controller, an opening result, or a Lean instance.

## Result

The exact domain has 246,905 positions: 246,849 quiet positions and 56 current fours, with no prior X win or quiet fork. The screen finds an injective allocation of two free cells to every live crossing line for 116,349 positions (116,347 quiet and two fours). The remaining list contains 130,556 indices, including 54 fours.

All 6,441 positions whose X set also contains 30 receive a pure proposal. The published narrower frame already had a completed source for this subset; this observation does not enlarge published opening coverage.

The input is the published b30 early0 force90 book at `ordinary-5x5x5/recovered_second_1_30/root_early0/h7_preemptive/source_proof/complete/force90/source.json`: Git blob `e219d722ec81cc65b56befbe50546a692f1cd3a2`, 56,213 bytes, SHA-256 `eddc0afc4020ac16223d7679a8b74ef1cab0807bd42761d70340f8a52f095a2c`. Its 788 supports retain their final O positions. Relaxing fixed X30 adds a free variable; exchanging the first two coordinates yields another 788 distinct supports. The resulting pool has 1,576 rows, of which 1,566 are used by this selector.

## What was checked

The frozen V8 screen independently rebuilds all 109 winning lines and checks that the coordinate exchange preserves them. At every actual X set it checks reply freedom, local-support disjointness and any forced reply, then constructs a fresh matching assigning two distinct available cells to each live crossing line. There were 21,224,280 actual matching queries. A separate exhaustive regression compares the matching routine with Hall's condition on all 262,144 graphs consisting of three demand-two edges and six cells.

The original local-game validity and the public defensive runtime were not replayed here. A future cold source gate must check every used original planar game and actual matching using the pinned public checker, bind all finite or unresolved positions, and verify runtime behavior. The matching regression and source-book receipt are not substitutes for that gate.

## Files and reproduction

`candidate.json` stores the 1,576 unmodified or exactly coordinate-transformed supports and their donor row identities. `candidate.coverage` is a little-endian uint32 selector in colex order; zero marks a remaining obligation. `remaining.json` lists every zero index. `screen.json` contains the exact census, output pins and remaining-four details. Remove unused supports and renumber tokens before a source gate that requires every support to be used.

Evaluate `screen.js` as a function and supply the exact donor text, the common byte/hash helpers from the frozen whole-main60 recovery package, and an options object. Call with `{regression:true}` for the small-graph test or with `{}` for the domain screen. The returned candidate bytes and selector are deterministic; elapsed seconds are informational.

The helper package is `exploration/recovered_second_frontier001/winning_attack/main60_whole_source001/recovery001`; use its pinned `codec.js`, `helpers.js` and `common.js`. The script evaluates no Python and requires no external search package.
