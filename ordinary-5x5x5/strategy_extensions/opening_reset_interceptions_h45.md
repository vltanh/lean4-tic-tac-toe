# Complete early-reset roots at 45 and 105

This package proves complete ordinary continuations after the forced O5
blocks at **45** and **105**. Every later legal X move is covered; O reaches
an actual win or a permanent defense by **O10**.

The input consists of **74 original slice allocations and two literal
component allocations**, occupying **5,660 bytes**. A single common
component allocation handles all three difficult early-zero exceptions.
The regular setup route uses the completed
[`clean_forced_companions`](../clean_forced_companions/README.md) theorem.
This result does not settle the empty-board game and is not formalized in Lean.

## Roots and controller

Write B={1,120} and O4={4,33,62,91}. The canonical first four lies on
L={20,45,70,95,120}. After its forced block:

```
X5 = {1,20,70,95,120}
O5 = {4,33,45,62,91}.
```

The coordinate swap (x,y,z)↦(y,x,z) gives:

```
X5 = {1,100,110,115,120}
O5 = {4,33,62,91,105}.
```

For the canonical root, O replies 31 to X6=0. Otherwise O6=0. On the next
turn, the two direct books handle an intercepted setup corner; when 124
remains free, O7=124 reaches the completed clean-position source.

| Direct source | Fixed X6 | Fixed O6 | Proof inputs |
|---|---|---|---|
| X6=0 | {0,1,20,70,95,120} | {4,31,33,45,62,91} | 36 slice allocations and one common component allocation |
| X owns 124 by X7 | {1,20,70,95,120,124} | {0,4,33,45,62,91} | 38 slice allocations and one component allocation |

Each source covers all **113** legal seventh X cells. The second source
applies equally when X takes 124 on move six or move seven: the actual
occupied sets agree. Every policy and cell is swapped for h=105.

## One common defense for three exceptions

The first book's slice allocations cover 110 positions. Its remaining
X7 cells are **51, 77 and 100**. In each case, O7=24 works.

The same literal allocation reserves its cells outside

```
fixed X6 ∪ {51,77,100} ∪ (fixed O6 ∪ {24}).
```

It uses 109 cells in 27 disjoint local components and protects every
winning line not already blocked by O. Each component's target game is
checked by exact minimax.

Consequently, whichever one of the three cells X actually takes, all
reserved cells remain free and the entire defense remains valid. The
three possible moves are excluded from the common support together;
they are never treated as three actual X moves. This closes all three
exceptions with one allocation and no response-history enumeration.

In the shared-124 book, the only slice exception is X7=24. Its literal
component allocation proves O7=100. Every other seventh X move is covered
by the original slice allocations.

## Complete opening-domain binding

The initial block leaves at most one fixed X mark on each surviving line.
Thus neither X6 nor X7 can win before the controller's reply.

The shared
[`threat_closure_corner_family`](threat_closure_corner_family.py) module
checks the three opening cases by occupied-set equality. Per root they
account for

```
113 early-zero histories
+ 2×113 shared-124 histories
+ 2×C(113,2) clean histories
= 12,995 ordered histories.
```

The complete two-root binding therefore covers **25,990** ordered X6/X7
histories, while the clean-pair count follows symbolically. There are
**452 distinct direct positions** and **12,656 distinct clean source
positions** across both orientations.

The clean route reaches exactly X7=X5 plus two legal extra cells and
O7=O4+{h,0,124}. The previously completed clean-position theorem handles
every later move, including ownership of 31 or 93 and further forced
blocks.

## Independent replay

`opening_reset_interceptions_h45.json` contains only source cells,
reply cells, slicing axes, planar masks, and literal target sets. It has
no saved coverage array, matching, optimizer state, or local-game answer.

The generic reader solves the local games afresh and reconstructs every
source's 113 positions. It checks fresh crossing matchings, the coordinate
bijection, both corner-arrival orders, and actual later responses.

From the repository root:

```bash
python3 -B ordinary-5x5x5/strategy_extensions/opening_reset_interceptions_h45.py
```

This small gate explicitly retains the completed
`clean_forced_companions` theorem as a prior proof dependency. It does
not rerun that theorem's larger archive. To replay that source as well:

```bash
python3 -B ordinary-5x5x5/clean_forced_companions/verify.py
```

For actual play, use `start(45)` or `start(105)`, then call
`advance(state, next_x_cell)`. Each call makes exactly one legal actual
O move; source adoption does not replay an already-made move.

