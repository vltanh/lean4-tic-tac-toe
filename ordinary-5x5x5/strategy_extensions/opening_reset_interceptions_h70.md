# Complete early-reset roots at 70 and 110

This package proves complete ordinary nonlosing continuations after the
forced O5 blocks at **70** and **110**. Every later legal X move is
allowed. O reaches an actual win or a permanent defense by **O10**.

The new input is **80 original slice allocations and two literal component
allocations in 5,976 bytes**. The regular route uses the completed
[`clean_forced_companions`](../clean_forced_companions/README.md) theorem.
This conditional result does not settle the empty-board game and is not a Lean theorem.

## Exact roots and the two-source reduction

Write O4={4,33,62,91}. The canonical old four lies on
L={20,45,70,95,120}. After its forced block:

```
X5 = {1,20,45,95,120}
O5 = {4,33,62,70,91}.
```

The coordinate swap (x,y,z)↦(y,x,z) gives the second proved root:

```
X5 = {1,100,105,115,120}
O5 = {4,33,62,91,110}.
```

For the canonical root, O replies 31 to X6=0 and otherwise replies 0.
These two direct books each handle all **113** possible seventh X marks:

| Source | Fixed X6 | Fixed O6 | Proof input |
|---|---|---|---|
| Early X6=0 | {0,1,20,45,95,120} | {4,31,33,62,70,91} | 38 slice allocations and one component allocation |
| X owns 124 by X7 | {1,20,45,95,120,124} | {0,4,33,62,70,91} | 42 slice allocations and one component allocation |

The second source applies to both orders X6=124, X7=q and X6=q, X7=124:
after O6=0 the actual occupied sets agree. Every direct branch reaches a
permanent defense at O7. When neither setup corner is intercepted, O7=124
reaches the completed clean-position theorem directly.

## Compact exceptional allocations

In the early-zero book, the slice exceptions are **53 and 100**. O7=24
works using one literal allocation with **108 reserved cells in 28 disjoint
local components**. The same allocation avoids both possible extra cells together, so either actual seventh X move leaves its entire support free. It does not treat both extras as actual X moves.

The shared-124 book has just one slice exception, X7=24. Its literal
component allocation proves O7=31. All local target games are solved
again by the independent reader, and every surviving full winning line
must contain a protected target or a freshly constructed defensive pair.

## Complete ordinary binding

After the old four is blocked, every surviving line contains at most
one fixed X mark. Thus neither X6 nor X7 can win before the stated reply.
The shared [`threat_closure_corner_family`](threat_closure_corner_family.py)
checker verifies that incidence bound and the equality of both corner
arrival orders. For each root the symbolic partition is

```
113 early-zero histories
+ 2×113 shared-124 histories
+ 2×C(113,2) clean histories
= 12,995 ordered X6/X7 histories.
```

The two-root proof therefore covers **25,990 ordered histories**, with
**452 distinct direct positions** and **12,656 distinct clean source
positions**. No enumeration of the 6,328 clean X pairs per root is needed.

The clean source has exactly X7=X5 plus two legal extra cells and
O7=O4+{h,0,124}. Its completed theorem handles every subsequent move,
including ownership of 31 and 93 and later forced blocks. The checked
coordinate automorphism transports the controller to h=110.

## Independent replay and use

The JSON stores only fixed source cells, O replies, axes, planar support
masks, and literal target sets. It stores no coverage arrays, pair
matchings, numerical optimization state, or local-game answers.
The reader reconstructs all 113 positions of each source, solves local
games afresh, and checks fresh remaining-line matchings.

Run from the repository root:

```bash
python3 -B ordinary-5x5x5/strategy_extensions/opening_reset_interceptions_h70.py
```

The full gate passed, including the symbolic ordinary-history binding
and **888 actual later-X reply fixtures** in both orientations. This gate
uses the completed clean source as a prior theorem. To rerun that source's
larger archive as well:

```bash
python3 -B ordinary-5x5x5/clean_forced_companions/verify.py
```

For actual play, use `start(70)` or `start(110)`, followed by
`advance(state, next_x_cell)`. Each call returns one legal actual O move;
source adoption makes no hidden move, and only an actual O winning line
can terminate play as an O win.
