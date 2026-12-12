# Complete continuation after a four with hole93

This package covers all **448 nonwinning positions after X7** satisfying

```
X7 contains {1,120}
O6 = {0,4,33,62,91,124}
X has a live four whose empty cell is93
```

O plays **O7=93**. Against every later legal X move, O wins or obtains a
permanent full-board defense by **O8**. The game need not finish by O8.
Cell indices are `25*x + 5*y + z` for coordinates from 0 through 4, and all
109 ordinary five-cell straight lines are winning lines.

The statement is a conditional occupied-set theorem. It supplies no earlier
opening controller or empty-board result. The certificates are checked by
Python exact minimax and matching; they are not yet formalized in Lean.

## The two ordinary routes

Write A={1,120}, C={0,4,33,62,91,124}, and O7=C∪{93}.

| X7 condition | Roots | Continuation after O7=93 |
|---|---:|---|
|31 is empty|444|X8=31 receives a direct O8 defense; every other X8 permits O8=31 to win.|
|31 is X-owned|4|Every X8 receives a direct O8 defense.|

The four at 93 is unique in each root. O7 blocks it, leaving no X four.
Consequently X cannot win before the indicated O8 reply. When 31 is still
empty, O's actual counter is the line `{0,31,62,93,124}`.

The verifier enumerates every one of the **49,728 legal X8 histories**.
Exactly 48,840 permit the immediate O win; the other 888 histories use
444 distinct permanent-defense certificates. The two move orders share
these certificates because they reach the same occupied sets.

## Four complete singleton families

Exactly four C-live lines contain 93:

```
{15,41,67,93,119}
{18,43,68,93,118}
{75,81,87,93,99}
{78,83,88,93,98}
```

For any such line L, set

```
S = A ∪ {31} ∪ (L − {93})
```

S has seven cells. For every cell p outside S∪O7, the eight-X position
`X8=S∪{p}` has a checked O8 defense. There are 111 choices of p for each
line, giving 444 distinct literal certificates. Every O7-live line meets
S in at most two cells, so none of these X8 positions is already winning.

For the 444 roots with 31 empty, X7 is `A∪(L−{93})∪{p}`. When X8 takes 31,
the certificate for S∪{p} applies. For the four roots with 31 already owned,
X7=S, and every legal X8=p enters the same complete family. This accounts
for every stated root and every subsequent move.

Sixteen of the 444 empty31 roots also lie in earlier marker or first-diagonal
families. This package proves its entire domain directly and does not
depend on those results or on the universal H8 theorem.

## Independent verification

From the repository root:

```sh
python3 -B ordinary-5x5x5/endpoint93/verify.py
```

The default gate uses Python's standard library and the existing
`three_round.verify` component checker. It independently regenerates the
109 lines, all four source lines, and every exact occupied-set domain. It
checks all 444 literal replies by exact local-game minimax and fresh
crossing-line matching. It then checks the ordinary move order and runs
the actual response interface on all 49,728 X8 histories. No discovery
library, support catalogue, saved matching, or coverage array is trusted.

The compressed archive is bounded, duplicate JSON keys and nonfinite values
are rejected, and the exact 444-entry domain is required. The verifier caps
address space at 512 MiB and restores the original exact-game solver on exit.
Use `--report PATH` to save its freshly checked counts. Assertions must
remain enabled.

## Actual response interface

[strategy.py](strategy.py) provides `EndpointFamily`, `start`, and `advance`:

```python
family = EndpointFamily()
o7, node = start(x7)
o8, final = advance(node, x8_cell, family)
```

`start` checks the stated root and returns the legal forced reply 93.
`advance` accepts any legal next X cell and returns either an actual O win
or an independently rechecked permanent-defense certificate at the actual
occupied sets. The permanent component strategies then cover all future
play.
