# A complete counter81 collision defense

This package closes the exact ordinary-game position

- X6 = `{0,1,31,78,91,104}`;
- O5 = `{4,20,33,43,62}`;
- O plays **81** on move six.

Cells use `25*x + 5*y + z`. Every legal continuation reaches an actual O
win or a permanent Maker–Breaker defense by **O10**. This package provides
the executable strategy and finite bound. A separate
[Lean proof](../FiveCube/Counter81Collision/README.md) establishes ordinary
nonloss from the same root and four retimed entries for every fuel; its
2,944 declarations pass the axiom audit. The O10 bound remains a JavaScript
finite check. The larger opening family and the empty-board game remain open. The published
opening inventory is unchanged at **45,827 fourths and 301 thirds**.

## Why the counter needs forced blocks

O uses the genuine winning line `{24,43,62,81,100}`. Its two endpoint
sources are:

| X's reserved endpoint | O's reserved endpoint | Local support cells | Crossing matching slots |
|---|---|---:|---:|
| 24 | 100 | 59 | 50 |
| 100 | 24 | 62 | 46 |

Each source consists of five disjoint planar games and a fresh matching
assigning two other cells to every live crossing line. The verifier checks the
planar games by the literal first-player-first minimax recurrence from
[`four_round/verify.py`](../four_round/verify.py). It does not load saved
minimax answers, accept search timeouts, or use a virtual O win.

There are already three X marks on each of
`{0,26,52,78,104}` and `{1,31,61,91,121}`.
Consequently, starting the counter without first handling X's immediate
threat would be unsound. The strategy first answers moves **26/52** and
**61/121** with their complementary cells. Both endpoint certificates contain
those exact crossing pairs. Each such reply blocks a whole line; at most two
common blocks are possible.

The strategy then handles the next X move as follows:

1. If X takes 24 or 100, O takes the other endpoint and adopts its checked
   pure defense.
2. For any other move that creates a four, O makes the common forced block
   and repeats.
3. For a quiet move, O takes 24. If X declines 100, O wins there immediately.
   If X takes 100, the strategy applies the checked endpoint-100 defense to
   the earlier quiet move. The resulting reply and certificate are checked
   on the actual board, with the two X moves commuted explicitly.

The last case does not assume an unexplained later defense. The verifier
constructs a legal O response and a fresh pure certificate for every actual
handoff board.

## Complete finite gate

| Check | Count |
|---|---:|
| Distinct boards after common forced blocks | 9 |
| Common forced-block transitions | 12 |
| Direct endpoint handoffs | 18 |
| Quiet handoffs with concrete O replies | 963 |
| Actual counter wins after X declines the endpoint | 103,362 |
| Actual controller calls through the finite gate | 105,318 |
| Maximum O move at a win or pure handoff | 10 |

All ordered common-block histories are covered: 13 history nodes, 1,391
quiet choices and 26 endpoint choices. These histories reduce to the nine
distinct boards above. The gate also binds six reversed-order histories to
four exact X7/O6 entries: X7 adds one of 26, 52, 61 or 121 to X6, while O6
adds its complementary block to O5. Playing O7=81 reaches an already checked
board.

The controller keeps playing after a pure handoff. Each later response
updates the local masks and recomputes a valid crossing matching. A full
board with no X line returns a draw; actual O wins terminate immediately.

## Run and use

From the repository root:

```sh
node ordinary-5x5x5/counter81_collision/strategy.js
```

The command reruns the entire gate and prints its deterministic JSON report.
[`verified.json`](verified.json) records the checked result;
[`independent_review.json`](independent_review.json) records a separate
geometry, literal-minimax and actual-handoff replay. These reports are
evidence, not semantic input to the verifier.

The CommonJS API exports:

- `start(x6, o5)`: validates the exact initial position and returns O6=81.
- `startRetimed(x7, o6)`: validates one of the four reversed-order entries
  and returns O7=81.
- `advance(node, xMove)`: takes one legal X move and returns the actual O
  reply, next state, pure handoff, actual O win, or full-board draw.
- `verify()`: clears its within-run local-game cache and checks the complete
  finite domain afresh.

An application must stop at `OWIN` or `DRAW`. A `handoff` remains an
executable state accepted by `advance`.
