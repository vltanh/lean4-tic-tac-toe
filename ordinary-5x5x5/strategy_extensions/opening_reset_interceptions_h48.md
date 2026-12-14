# Complete early-reset roots at 48 and 108

This package closes the ordinary game from the forced O5 blocks at
**48** and **108**. Every later legal X move is covered, and O reaches an
actual win or a permanent full-board defense by **O10**.

The proof uses **78 original slice allocations and two literal defensive
cores in 5,320 bytes**. Fresh pair matchings complete the two cores at
the actual position, replacing five separate exceptional allocations.
The regular route uses the completed
[`clean_forced_companions`](../clean_forced_companions/README.md) theorem.
This is a conditional opening result, not an empty-board solution or a
Lean theorem.

## Exact roots

With O4={4,33,62,91}, the canonical first four has line
L={24,48,72,96,120}. After its forced block:

```
X5 = {1,24,72,96,120}
O5 = {4,33,48,62,91}.
```

Swapping x and y gives the second root:

```
X5 = {1,104,112,116,120}
O5 = {4,33,62,91,108}.
```

The verifier checks this automorphism against all 109 winning lines.

## Two complete corner sources

The controller replies O6=31 when X6=0, and O6=0 otherwise. On the
following turn it uses the appropriate direct source if X owns 124;
when 124 remains free, O7=124 reaches the clean-position theorem.

| Canonical source | Fixed X6 | Fixed O6 | Proof inputs |
|---|---|---|---|
| Early X6=0 | {0,1,24,72,96,120} | {4,31,33,48,62,91} | 44 slice allocations |
| X owns 124 by X7 | {1,24,72,96,120,124} | {0,4,33,48,62,91} | 34 slice allocations and two defensive cores |

Each book covers all **113** legal seventh X cells. The early-zero book
has no exception; in particular X7=124 is answered by O7=20.

The shared book applies in both arrival orders. X6=124 followed by X7=q
and X6=q followed by X7=124 have identical occupied sets after O6=0.
Thus one source closes both the early and late interception.

## Five exceptions from two cores

The shared book's slice allocations cover 108 seventh-X positions. The
remaining cells are **106, 108, 112, 116 and 118**.

The input stores two sets of six disjoint local components. Each local
game is checked by exact minimax. Those components protect part of the
live-line family; every remaining live line must receive two distinct
free cells in a new matching.

For each actual seventh X mark, the reader removes occupied cells,
keeps the core only if all its reserved cells are free, and constructs
that matching from scratch. One core supplies four of the five missing
positions; the other supplies the fifth. Both use actual O7=20.
No source pairing is treated as fixed across different X choices.

After a successful matching, the literal local games and the newly
reserved pairs form a permanent Maker–Breaker defense of all surviving
winning lines. This proves every later move, rather than recording a
single next reply. The data contain neither saved pairs nor a five-case
response table.

## Full opening closure

The first block leaves at most one fixed X mark on every surviving line.
Adding X6 and X7 therefore cannot produce an X win before O's response.

The shared
[`threat_closure_corner_family`](threat_closure_corner_family.py) controller
checks the two direct source domains, their two arrival orders, and the
coordinate swap. It binds the remaining route to the exact clean cut

```
X7 = X5 plus two legal extra cells
O7 = O4+{h,0,124}.
```

The complete clean-position source allows every endpoint ownership case
and all later forced blocks. No additional interception is left open in
these two roots.

Per root, the three branches account for 113 early-zero histories,
2×113 shared-124 histories, and 2×C(113,2) clean histories. The verifier
derives these set counts from the incidence bound and arrival-order
identities. It does not enumerate the clean pairs.

Across the two roots this covers **25,990 ordered X6/X7 histories**,
with **452 distinct direct positions** and **12,656 distinct clean source
positions**.

## Replay and interface

The JSON file contains only actual source cells, reply cells, slicing
axes, planar masks, and literal local targets. The reader rebuilds local
game outcomes, coverage, and crossing matchings.

From the repository root:

```bash
python3 -B ordinary-5x5x5/strategy_extensions/opening_reset_interceptions_h48.py
```

The report explicitly retains `clean_forced_companions` as a completed
prior theorem; this small gate does not rerun its larger source archive.
The full source replay remains available separately:

```bash
python3 -B ordinary-5x5x5/clean_forced_companions/verify.py
```

For actual play, use `start(48)` or `start(108)`, then
`advance(state, next_x_cell)`. Each call returns one legal actual O move.
Only an actual O winning line can end the ordinary game as an O win;
virtual source play never substitutes for that condition.

