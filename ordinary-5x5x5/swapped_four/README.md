# A complete defense from the swapped fourth-move branch

Consider this ordinary 5×5×5 position immediately after X's fourth move:

| Player | Marks |
|---|---|
| X | 1, 4, 57, 91 |
| O | 0, 33, 62 |

**O moves next and can prevent every future X win.** The strategy plays
O4=31. Every continuation either gives O an ordinary win or reaches a
permanent full-board defense by O's ninth move. Cells are indexed by
`25*x + 5*y + z`, with each coordinate from 0 through 4.

This proves the displayed continuation. It does not prove that O can force
this position from the empty board. The unrestricted ordinary five-cube
outcome remains open in this repository. This result is independently checked
in Python and is not yet formalized in Lean.

## The move-order reduction

After O4=31, the strategy distinguishes three cases:

| X5 | O5 and continuation |
|---|---|
| 124 | O5=24, followed by the complete exceptional strategy below. |
| 93 | O5=124, reaching a symmetry image of the public critical five-round book. |
| Any other legal cell | O5=124 creates an O four on `{0,31,62,93,124}`. X6 must take93; otherwise O6 wins there. The forced reply reaches the critical book after one additional X move. |

The symmetry relabels every coordinate value by `(0 1)(3 4)` and then
reflects the last coordinate. It maps
`X={1,4,57,91,93}, O={0,31,33,62,124}` to the position proved in
[`critical_five`](../critical_five/README.md).

The verifier checks all 117 legal X5 choices and all 13,225 X6 choices in the
115 nonexceptional forcing branches. It verifies that X cannot win before
the prescribed O reply. Playing31 before124 prevents the former exceptional
X5=31 branch from occurring.

## The exceptional five-round strategy

The exceptional root, with X to move, is

```
X = {1,4,57,91,124}
O = {0,24,31,33,62}
```

All 115 legal X6 moves and all 113 subsequent X7 moves are covered. Their
12,995 ordered combinations split into three explicitly verified cases:

| Continuation | Ordered X6/X7 combinations |
|---|---:|
| Main body-diagonal counterthreat | 12,426 |
| Early interruptions, handled by complete response books | 563 |
| An X four requiring an immediate block | 6 |

In the main case, O6=100 and O7=43 produce an O four on
`{24,43,62,81,100}`. X has no immediate winning move. Taking81 is therefore
forced; any other move permits O8=81 to win. A table supplies a permanent
defense after each of the 6,213 required unordered X6/X7 pairs.

The table's three other pair indices are `{34,64}`, `{34,94}`, and `{64,94}`.
These make an X four before the proposed counterthreat, so the strategy
instead blocks immediately and uses a separate complete response book.
The verifier checks this branch distinction before using the main table.

The early-interruption books handle X6=43,81,100 and the equivalent states
obtained by exchanging the two X moves. Almost all continuations reach a
defense by round eight. Five distinct positions use a final ninth-round
response book, each covering all 109 legal X9 moves. Both possible orders
of the relevant X moves are checked.

## Certificate and independent replay

From the repository root, with Python 3.10 or later:

```sh
python ordinary-5x5x5/swapped_four/verify.py
```

The package consists of `strategy.json.gz` and the verifier. It also uses the
public [`critical_five/strategy.json.gz`](../critical_five/strategy.json.gz)
and the existing independent Python solvers in `three_round/` and
`four_round/`. It imports no discovery code and requires no compiled search
library, SAT solver, or support catalogue.

The gzip file contains ordinary JSON. The main table records five planar
support masks and an O reply for each selected certificate, together with
an array of certificate IDs indexed by `C(i,1)+C(j,2)`, where `i<j` are
the ranks of the two variable cells. Early and tactical branches contain
complete nested response books.

Replay regenerates the 109 winning lines, checks exact occupied sets and
legal replies, checks every required X-move domain, and rejects any X win
before an O response. Every terminal handoff is checked by exact planar
minimax and a fresh matching assigning two disjoint free cells to every
remaining crossing line. These local games and pairs prevent all future
X wins.

The complete replay checks 6,213 main handoffs and 393 nested response
positions containing 43,301 terminal replies. Its maximum round is nine.
The ordinary forcing arguments and the complete opening branch reduction
are checked in the same run.
