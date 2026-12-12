# Ordinary defense from a two-round position

O has a nonlosing ordinary strategy from

\[
X_2=\{1,57\},\qquad O_2=\{33,62\},
\]

with X to move. The result quantifies over every subsequent legal X move.
O wins or establishes a permanent full-board defense by round ten.

One legal prefix is X1=1, O1=62, X2=57, O2=33. Cell labels use
`25*x + 5*y + z`, with coordinates in `0..4`. Every full five-cell straight
line is a winning line; there are 109 such lines.

## The first two defensive choices

If X3 is not 91, play O3=91. After X4:

- If X does not own 4, play O4=4 and use the complete
  [7,021-position family](../generic_four/README.md).
- If X owns 4, use the complete
  [119-position endpoint family](../endpoint_four/README.md).

If X3=91, play O3=4. After X4:

- If X4 is not 31, play O4=31 and use the
  [early-91 controller](../early91/README.md).
- If X4=31, play O4=83 and use the
  [exceptional early-91 controller](../early91_exception/README.md).

All these replies are legal when selected. No win is possible before the
fourth-move handoff. The two fixed X cells do not lie on a common winning
line, which also rules out an X win on move five before the constituent
controllers act.

## Exhaustive composition

There are 121 legal third X moves and 14,399 legal X3/X4 histories under
the chosen O3 replies. The checker partitions every history:

| Continuation | Distinct fourth-move roots | X3/X4 histories | Latest defense or O win |
|---|---:|---:|---:|
| Cell4 free after O3=91 |7,021|14,042|Round 10|
| X owns 4 after O3=91 |119|238|Round 9|
| X3=91 and X4≠31 |118|118|Round 10|
| X3=91 and X4=31 |1|1|Round 9|

The first two rows contain 7,140 roots, each reached in exactly two orders
of the added X marks. The last two contain 119 further positions, each
reached once. The checker binds every position to the exact fixed occupied
sets required by its constituent theorem.

## Independent replay and scope

From the repository root, with Python 3.10+ and a C++20 compiler:

```sh
python3 ordinary-5x5x5/two_round/verify.py
```

The default command replays every constituent package before checking the
opening composition. `--routing-only` checks only the composition and does
not establish the result without the independently verified constituents.
The handoffs use exact local-game checks and disjoint matching certificates
to defend against arbitrary play for the remainder of the game.

The default replay now uses [symbolic routing and component Hall conditions](../LOGICAL-REDUCTIONS.md).
These reduce repeated verification while preserving the same complete
continuation domains. Exhaustive comparison modes remain available.

**The ordinary empty-board outcome remains open.** This theorem starts
after the specified two-round prefix. It does not supply a reply to every
possible second X move, nor a defense against the center opening. These
new certificates are independently checked in Python/C++ and are not yet
formalized in Lean.
