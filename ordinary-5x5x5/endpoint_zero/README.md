# Endpoint-zero ordinary-game defense

This certificate proves an O defense in unrestricted ordinary 5×5×5
tic-tac-toe from the position

```
X4 = {0, 1, 4, 57}
O3 = {33, 62, 91}
O to move
```

O plays **3**. Every legal continuation then reaches a permanent defense by
O's ninth move, or an actual earlier O win. Cells are numbered `25*x+5*y+z`.
The game uses all 109 axis, face-diagonal, and body-diagonal winning lines.
X may play any legal free cell at every turn.

This is a theorem about the stated four-X position. It does not by itself
settle the unrestricted empty-board game or prove that this position can be
forced from an earlier opening.
The [endpoint composition](../endpoint_four/README.md) connects this result
to the other endpoint continuations. These certificates are independently
checked in Python/C++ and are not yet formalized in Lean.

## Replay

From the repository root:

```sh
python ordinary-5x5x5/endpoint_zero/verify.py
```

Python assertions must be enabled. The dependencies are Python's standard
library, a C++20 compiler, and the public `bulk_verify/`, `three_round/`, and
`four_round/` checkers. No search library, SAT solver, learned catalog, or
saved matching is loaded.

The checker verifies eight full-universe response tables, two explicit small
response books, and the ordinary move-order controller. It checks all 117
X5 choices, 13,455 X5/X6 histories, and 1,520,415 X5/X6/X7 histories.
The early-four cases additionally reconstruct every delayed component reply.
An optional `--tables` argument checks selected tables only; it does not
claim the complete controller.

## Controller

O4=3 blocks X's triple on `{0,1,2,3,4}`. After that move, every surviving
winning line contains at most one of the four fixed X marks, so X cannot
win before the next planned O moves.

| Situation | O's continuation |
| --- | --- |
| X5 is not 24 | Play O5=24. If 100 stays free through X6, play O6=100. |
| X owns 100 by X6, with 120 free | Play O6=120 and use `early100`. |
| X owns both 100 and 120 by X6 | Play O6=104 and use the complete 113-response book. |
| X5=24 | Play O5=104. If X6 is not 20, play O6=20. |
| X5=24 and X6=20 | Play O6=120 and use the other complete 113-response book. |

The main counter uses `{24,43,62,81,100}`. Once O owns 24 and 100,
O7=43 threatens 81. The alternative after X5=24 uses
`{20,41,62,83,104}`: O7=41 threatens 83. The controller handles an X
preemption of either inner cell by reversing their roles. If X already owns
both inner cells, a separate collision table applies. Every proposed move is
checked for legality at the actual occupied sets.

There are exactly 44 early-four positions in the main branch and 6 in the
alternative. Each has one forced block. After that block, every remaining
live line has at most two X marks. O can therefore delay the body counter
by one move without permitting an intervening X win. The checker validates
100 immediate retimed continuations, materializes 5,450 actual O9 responses,
and checks 588,600 nonblocking X9 replies that permit an actual O9 win.
An O9 response comes either from the earlier permanent H8 defense or from
the explicit H9 book at the same occupied sets. The source and actual
occupied sets must agree after each move-order transposition.

## Data and proof checks

The eight tables contain 493,583 positions in total:

| Table | Positions | Handoff round |
| --- | ---: | ---: |
| `main81` | 234,136 | 8–9 |
| `main43` | 234,136 | 8 |
| `innercollision` | 6,216 | 8 |
| `innercollision120` | 111 | 8 |
| `early100` | 6,441 | 7–8 |
| `alt24_force83` | 6,216 | 8 |
| `alt24_force41` | 6,216 | 8 |
| `alt24_innercollision` | 111 | 8 |

Each `.json.gz` table is in the public bulk-verifier format. Its companion
`.coverage.gz` contains one little-endian uint32 support identifier for every
combination in colex order. A zero entry is accepted only when the corresponding
`_late.json.gz` file provides a complete explicit ordinary response book for
that exact position. Its next-move domain and every final certificate are
checked independently. Unproved entries and already-winning X positions are
rejected.

For every support, the independent Python minimax solver verifies all five
local planar games. A newly compiled standalone C++ checker independently
regenerates the 109 lines and enumerates every direct-only table position.
It derives exact component Hall conditions once per support to prove that
two disjoint free cells can be reserved for every crossing line, with fresh
matching as a fallback. See the [matching proof](../matching_reduction/README.md). Tables with explicit later continuations receive the same full-enumeration
and fresh-matching checks in the independent Python checker, including every
ordinary branch of their later books. These local games and pairs give a permanent Maker–Breaker defense
against X, hence an ordinary-game defense; an O win may terminate play earlier.

The two small files `alt24_outer20.json.gz` and
`collision100120.json.gz` each contain a full 113-response ordinary book.
The public recursive checker verifies their exact roots and every legal X7
reply. `domains.py` derives the early-four sets from geometry; `verify.py`
checks the controller and materializes its retimed responses. Neither file
imports any discovery code.
