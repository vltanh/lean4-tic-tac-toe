# Ordinary counters backed by two complete source books

`CounterDefense.two_endpoint_nonloss` proves an ordinary defensive rule
for any marks `x`, `o` and two distinct free cells `a`, `b`.

The premises are explicit:

- Adding both `a` and `b` gives O a winning line.
- X cannot win during the next two legal X moves.
- There is a Lean-proved local book after X takes `a` and O takes `b`.
- There is a Lean-proved local book after X takes `b` and O takes `a`.

If X takes an endpoint, O takes the other endpoint and enters its proved
book. Otherwise O takes `a`. X must then take `b`: every other move lets
O finish the actual winning line. Taking `b` reaches exactly the other
source book after replaying the first X mark as that book's next X move.
The equality of occupied sets justifies this exchange; neither side gets
an extra physical move.

The theorem excludes `FiveCube.XWins` at every finite horizon. Its proof
handles immediate X wins, the legality of the actual O replies, and
ordinary termination when O wins. The two-X-move safety premise is
necessary: an earlier X win would take priority over the O counter.

## A small check for two-move safety

`common_iff` proves that the shared numeric five-cube geometry and the
tuple geometry in `FiveCube.Board` have exactly the same winning lines.
The two list-inclusion checks use `decide +kernel`; the equivalence itself
holds for every numeric board.

`across_safe` transports the existing, proved
`TicTacToe.Ordinary.checked_across_safe` theorem into the tuple game.
Its finite incidence check examines every line and the allowed first-X
cells. It excludes wins after two legal X moves without enumerating a
tree of complete games.

## Complete instance

The [h24/h104 guard](H24Guard/README.md) supplies both source books,
the actual O counter, the legal endpoint moves, and the finite safety
check. Its final nonloss theorems have no remaining source-policy or
external-certificate hypothesis. Other uses of the generic theorem must
supply their own premises.
