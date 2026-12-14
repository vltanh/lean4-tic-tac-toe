# Closing the endpoint-20 fifth-move interception

This is a complete ordinary continuation from

\[
X_5=\{1,4,20,120,124\},\qquad O_4=\{0,33,62,91\}.
\]

O plays **24**, normally follows with **100**, and uses the counter pair
**43,81** on the line `{24,43,62,81,100}`. The continuation reaches a
permanent Maker–Breaker defense, or an actual O win, by **O9**. The case in
which X takes 100 before O can play it is also complete.

The new proof input is 87 literal slice allocations in
`endpoint20_interception.json` (4,694 bytes). The checker reconstructs all
338 source positions from those allocations. It accepts no saved coverage,
crossing pairs, optimizer result, or large source archive. The largest
local game has 14 cells. This proves the stated fifth root; it does not
claim an empty-board solution or a Lean formalization.

## Why one exterior block is enough

Let `B={1,4,20,120,124}` and let
`C={0,24,33,62,91,100}` be the normal post-O6 marks. Exactly five live
carriers contain two fixed B marks:

| Carrier | Fixed X marks |
| --- | --- |
| `{4,8,12,16,20}` | `4,20` |
| `{4,34,64,94,124}` | `4,124` |
| `{20,45,70,95,120}` | `20,120` |
| `{20,46,72,98,124}` | `20,124` |
| `{120,121,122,123,124}` | `120,124` |

Every other live carrier contains at most one fixed X mark. Neither 43 nor 81
lies on a listed carrier. The same incidence bound holds before O5 and
after O5, so X6 cannot make a four and X7 cannot win.

A four at X7 therefore uses both variable X marks on one listed carrier.
It is unique: two distinct winning lines meet in at most one cell, whereas
two fours here would have to share both variable marks. O blocks its last
cell.

The five listed carriers intersect each other only at fixed B cells. Thus
the two variable marks on the blocked carrier add no marks to another
listed carrier. Any unlisted carrier meets that blocked carrier in at most
one cell, so its original incidence of at most one rises to at most two.
**After the first block every surviving carrier contains at most two X
marks.** Consequently the next X move makes no four, and O can activate the
counter pair immediately. A second exterior block is unnecessary.

There are five choices of the first carrier and three choices of its two
variable marks: 15 occupied X7 states, or 30 ordered X6/X7 histories. This
incidence argument replaces a later ordinary game-tree search.

## Turning the two completions into an ordinary strategy

For each of 112 cells `a` outside `B∪C∪{43,81}`, the literal books prove both
permanent defensive positions:

| Book | X7 | O7 | Allocations |
| --- | --- | --- | ---: |
| `virtual43` | `B∪{a,43}` | `C∪{81}` | 19 |
| `virtual81` | `B∪{a,81}` | `C∪{43}` | 24 |

After actual X6=`a`, O6=100, the endpoints 43 and 81 remain free. The existing
`global_quiet_double_counter_pair` adapter maintains these two opposite
virtual assignments and their full permanent policies.

If X takes either endpoint, O takes the other and adopts the corresponding
policy. If X makes a four outside the pair, both virtual defenses must
give the same forced block, so that response is real and both simulations
continue. The geometric argument above permits this only once.

On a quiet move O takes 81. X must then take 43, because O already owns the
other four cells of the counter line. O subsequently executes the pending
reply from the `virtual43` policy. If X refuses 43, O wins there with actual
marks. The adapter never treats a virtual O win as an actual win; the
virtual policies remain full Maker–Breaker defenses throughout.

The other arrival orders are covered explicitly:

| Earlier interception | Actual continuation |
| --- | --- |
| X6=43 or 81, X7 outside the pair | O6=100; use the corresponding 112-position book at O7 |
| X6/X7 take both 43 and 81 | O6=100; a separate literal allocation plays O7=72 |
| X6=100 | O6=72; a complete 113-position book supplies O7 |

The early100 book has 43 allocations. It normally plays 104; when X7=104 it
plays 112 instead. Every position is checked anew after the literal reply.

## The small local repair behind the early100 book

One useful common slice has O at opposite planar corners. Its remaining
targets are three rows, three columns, and one diagonal. The 3×3 row/column
intersection is the nine-cell `K3,3` game. A private cell appended to one
row or column yields a ten-cell defense: the buffered-core lemma from
`square_buffer.py` protects that core together with the two diagonal cells
in the other rows or columns. The third diagonal cell only enlarges that
target.

This explains why a small buffer repairs the otherwise costly planar
allocation. When X occupies a core cell, the accepted ten/eleven-cell
replacements are separately checked local games. The checker also handles
the remaining larger slice directly; every local game in the final data
has at most 14 cells. Discovery menus and optimization are absent from the
published verifier.

## Executable policy and exact gate

```python
import endpoint20_interception as strategy

state = strategy.initial()          # Actual O5=24 has been made.
state = strategy.advance(state, xp) # Exactly one actual X/O round.
```

The controller continues after the handoff through the permanent
component policy. Each state records actual X/O marks and the actual O
reply. A `Family()` construction independently verifies the complete
literal source before exposing its lookup.

Run from the repository root:

```sh
python ordinary-5x5x5/strategy_extensions/endpoint20_interception.py
```

The gate checks every source local game and reconstructs a fresh disjoint
crossing matching for all 112+112+113+1=338 source positions. It classifies
all 115×113=12,995 ordered actual X6/X7 histories:

| Route | Histories |
| --- | ---: |
| Early100 O7 handoff | 113 |
| Single endpoint O7 handoff | 224 |
| Both endpoints O7 handoff | 2 |
| Voluntary endpoint O7 handoff | 224 |
| First exterior O7 block | 30 |
| Quiet counter activation at O7 | 12,402 |

All direct handoffs and all 30 forced blocks are executed through the
actual controller. The gate additionally exercises a quiet pending turn
and an actual refusal win for each of the 112 main X6 choices. After each
forced block it checks all 111 possible X8 cells: 60 endpoint handoffs reach
O8 across the ordered histories, and 3,270 quiet continuations reach O9.
One quiet pending continuation per forced history is executed, together
with later permanent-policy moves. The incidence bound proves the whole
quiet family, rather than treating these execution fixtures as its proof.

Literal SHA-256:

```text
556283ee101757ece0be66e3cf258d953f02dcc820f53d88eab4b7d417484219
```
