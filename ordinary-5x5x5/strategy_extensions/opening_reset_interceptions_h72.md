# Complete early-reset roots at 72 and 112

This package proves complete ordinary nonlosing continuations after the
forced O5 blocks at **72** and **112**. Every later legal X move is allowed.
O reaches an actual win or a permanent full-board defense by **O10**.

The new input is **83 original five-slice allocations in 4,574 bytes**.
There are no exceptional component allocations, saved pairings, or coverage
arrays. The regular route uses the completed
[`clean_forced_companions`](../clean_forced_companions/README.md) theorem.
The result is conditional on these opening roots and is not a Lean theorem.

## Exact positions

The canonical first four lies on L={24,48,72,96,120}. After its forced block:

```
X5 = {1,24,48,96,120}
O5 = {4,33,62,72,91}.
```

Swapping the first two coordinates gives the other proved position:

```
X5 = {1,104,108,116,120}
O5 = {4,33,62,91,112}.
```

Every live line contains at most one fixed X mark after the block.
Therefore neither of the next two X marks can win before O responds.

## Controller and two complete sources

For the canonical root, O responds 31 to X6=0 and otherwise responds 0.
The two direct books are:

| Source | Fixed X6 | Fixed O6 | Allocations |
|---|---|---|---:|
| Early X6=0 | {0,1,24,48,96,120} | {4,31,33,62,72,91} | 38 |
| X owns 124 by X7 | {1,24,48,96,120,124} | {0,4,33,62,72,91} | 45 |

Each book covers all **113** legal seventh X marks by a permanent O7
defense. In the early-zero book, X7=124 is answered by O7=100.

The second book handles both arrival orders of 124. If X6=124 and X7=q,
or X6=q and X7=124, O6=0 leaves the same occupied sets. This reuses one
complete family instead of adding a separate late-interception book.

If neither setup corner is intercepted, O7=124 gives exactly

```
X7 = X5 plus any two cells outside X5 and O4+{h,0,124}
O7 = O4+{h,0,124},
where O4={4,33,62,91}.
```

This is the complete clean-position theorem's domain. It allows every
ownership case for 31 and 93 and all later forced blocks. The h=112
policy follows by the checked coordinate swap.

## Logical reduction and independent gate

The shared
[`threat_closure_corner_family`](threat_closure_corner_family.py) checker
binds the entire domain using the one-mark incidence bound and the
arrival-order equality. Per root, the counts are

```
113 early-zero histories
+ 2×113 shared-124 histories
+ 2×C(113,2) clean histories
= 12,995 ordered X6/X7 histories.
```

Thus the two-root proof covers **25,990 ordered histories**, with
**452 distinct direct positions** and **12,656 distinct clean source
positions**. The clean pair domains are counted symbolically, without
enumerating the 6,328 pairs in either root.

Only original O reply cells, axes, and planar support masks are read.
Every local target game is solved afresh, and each source's 113
positions gets a fresh crossing-line matching. The controller checks
actual ordinary turn order and can continue its permanent defense.

Run from the repository root:

```bash
python3 -B ordinary-5x5x5/strategy_extensions/opening_reset_interceptions_h72.py
```

This small replay explicitly retains `clean_forced_companions` as a
completed prior theorem and does not rerun its larger source archive.
That theorem's full independent gate is:

```bash
python3 -B ordinary-5x5x5/clean_forced_companions/verify.py
```

For actual play, use `start(72)` or `start(112)`, followed by
`advance(state, next_x_cell)`. Each call returns one legal actual O
move. Source adoption makes no hidden move, and only an actual O
winning line can terminate play as an O win.

This does not establish the perfect-play outcome from the empty board.

