# Complete early-reset roots at 96 and 116

Every legal continuation from the forced O5 blocks at **96** and **116**
leads to an actual O win or permanent defense by **O10**. Six exceptional
corner interceptions need one additional setup move before their permanent
handoff. Their complete replies are supplied by small one-variable books;
no later full-board game tree is searched.

The complete input occupies **17,455 bytes**. It contains 71 direct-source
slice allocations, three literal local component allocations, and 217
slice allocations for six extra-round books. Every local game, matching,
source domain and actual move interface is checked independently.

The proof uses the previously completed
[`clean_forced_companions`](../clean_forced_companions/README.md) theorem.
It is not an empty-board solution and is not yet formalized in Lean.

## Exact roots and first reply

Cell `(x,y,z)` has index `25*x+5*y+z`. The canonical root is

```
X5 = {1,24,48,72,120}
O5 = {4,33,62,91,96}.
```

The blocked line is `{24,48,72,96,120}`. Swapping x and y gives the root
with X5=`{1,104,108,112,120}` and O5=`{4,33,62,91,116}`.
The reader checks the map on all 125 cells and all 109 winning lines.

After canonical X6=0, play **O6=93**. Otherwise play **O6=0**.

The early-zero source then has fixed X6=`{0,1,24,48,72,120}` and
O6=`{4,33,62,91,93,96}`. Its 35 slice allocations cover 111 of the 113
possible X7 cells. The remaining two have direct component defenses:
X7=20 receives O7=124, and X7=106 receives O7=20. All cases are permanent
by O7. The reflected controller uses the reflected replies.

## One source for both arrivals of 124

When X owns 124 by its seventh move, write its other new mark as q. The
actual occupied sets before O7 are

```
X7 = {1,24,48,72,120,124,q}
O6 = {0,4,33,62,91,96}.
```

These sets are the same whether 124 was X6 or X7. Consequently one
113-position source handles both arrival orders.

There are 104 direct positions covered by 36 slice allocations. A single
fixed local core, followed by fresh pair matching, covers q=49,74,99 with
O7=20. The remaining six positions use the next argument.

### An extra quiet move resolves the six difficult positions

| q | Actual O7 setup | Complete next-X domain | O8 allocations |
|---|---:|---:|---:|
| 20 | 46 | 111 cells | 39 |
| 106 | 100 | 111 cells | 42 |
| 108 | 100 | 111 cells | 36 |
| 112 | 100 | 111 cells | 34 |
| 116 | 100 | 111 cells | 34 |
| 118 | 100 | 111 cells | 32 |

For the five choices other than 20, every surviving line contains at most
two X marks. With q=20, the only three-X line is
`{20,46,72,98,124}`; O7=46 blocks it. Thus after the displayed setup,
**every live line has at most two X marks in all six positions**.
No X8 can win or create a four before O's next reply.

Each seven-X/seven-O position has exactly 111 legal X8 choices. Its book
supplies a permanent O8 defense for every choice. These are complete
one-move families, not assumptions about favorable eighth moves. The
reader reconstructs all six domains and solves every used local target
game before accepting the earlier setup move.

The additional quiet turn converts a failed immediate-handoff approach
into six small complete response books. Much of the allocation input is
reused across those books, with all changed positions checked afresh.

## The remaining route enters the clean theorem

If neither corner is intercepted, O7=124 reaches exactly

```
X7 = X5 plus two legal extra cells
O7 = {0,4,33,62,91,96,124}.
```

This is the complete clean source's stated domain, including every
ownership case for 31 and 93 and every later forced block. Its bound is
O10. The new corner-interception branches close by O7 or O8, so O10
remains a bound for both full roots.

Per root, the two direct sources and the clean route partition the
12,995 ordered X6/X7 histories into 113 early-zero histories, 226
shared-124 histories and 12,656 clean histories. The clean count follows
from finite-set identities and the fixed-X incidence bound. It does not
require enumerating later response trees.

## Independent replay and actual interface

Run from the repository root:

```bash
python3 -B ordinary-5x5x5/strategy_extensions/opening_reset_interceptions_h96.py
```

The gate checks the complete parent sources, all six 111-position child
sources, both corner arrival orders, and the reflected orientation. It
then exercises all **1,332 actual O8 handoffs** from those child sources
and later permanent-policy responses. Every handoff uses the exact actual
occupied sets. The source data contain no saved coverage bitmap, saved
matching, optimizer answer or local-game outcome.

The version-two reader permits only one additional round. A child source
must contain seven X and seven O marks and a checked reply for every one
of its 111 possible next X moves; it cannot defer again. Version-one
sources retain their original immediate-handoff semantics.

Use `start(96)` or `start(116)`, then `advance(state, next_x_cell)`. Each
call returns one actual O move. A delayed source is adopted without
replaying its already-made O7 setup. Only an actual O winning line can
terminate play as an O win.

The standalone gate names `clean_forced_companions` as an explicit
previously completed proof dependency. It does not repeat that larger
source archive. Its separate complete replay remains
`python3 -B ordinary-5x5x5/clean_forced_companions/verify.py`.
