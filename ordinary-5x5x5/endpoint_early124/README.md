# Early-124 endpoint defense

This module certifies O nonloss in ordinary 5×5×5 tic-tac-toe from every
post-X5 position in the exact family

```
X5 = {1,4,57,124,a}
O4 = {0,33,62,91}
```

Here `a` ranges over all 117 cells outside
`{0,1,4,33,57,62,91,124}`. Every subsequent legal X move is included.
O wins or reaches a permanent defense by O8. The strategy depends on
the occupied sets, independently of the order in which X reached them.
Equivalently, it defends the post-O4 position with
`X4={1,4,57,124}` and these same O4 marks against every X5 choice.
Cells use `p=25x+5y+z`, with each coordinate in `{0,1,2,3,4}`.

This is a finite certificate checked by independent Python code. It is not
a Lean theorem and does not settle the unrestricted empty-board game.

## Replay

From the repository root, run:

```sh
python ordinary-5x5x5/endpoint_early124/verify.py
```

The verifier uses the Python standard library and the existing pure
`three_round` and `four_round` verification modules. It imports no discovery
oracle, compiled search library, learned catalog, or SAT solver. Assertions
must be enabled.

## Ordinary controller

Write `S={1,4,57,124}`. After X5 adds `a`, O5 plays 64, except that if
`a=64`, O5 plays 34. After X6 adds `b`, choose O6 by this table, in order:

| Condition | O6 | Continuation |
|---|---:|---|
| `a=64` and `b=120` |100| `early64_120` |
| `a=64` and `b≠120` |120| `early64` |
| `a≠64` and X does not own 120 |120| `main` |
| `a≠64`, X owns 120, and X does not own 100 |100| `pinned120` |
| X owns both 100 and 120 |20| `collision120100` |

For every X7 move, the selected table gives a legal O7 response followed
by a permanent defense or a complete later response book. The verifier
checks each response at its actual occupied sets, including forced blocks.

The only line containing two cells of `S` and no O4 mark is
`{4,34,64,94,124}`. O5 blocks it. In the exceptional `a=64` branch,
every line surviving O5 contains at most one cell of `S∪{64}`; in every
other branch it contains at most one cell of `S`. Consequently X cannot
complete a line before the table response at O7. The code checks this
incidence bound and every intervening move's legality.

## Complete domains

The tables use colexicographic indexing over all subsets of the stated
degree from the complete unoccupied variable universe. No X-winning
position is omitted in these domains. A zero table entry is permitted only
when the same index has a complete independently checked later repair.

| Table | Degree | Positions | Direct H7 entries | Later-repair entries |
|---|---:|---:|---:|---:|
| `main` | 3 | 246,905 | 246,895 | 10 |
| `pinned120` | 2 | 6,441 | 6,441 | 0 |
| `collision120100` | 1 | 113 | 113 | 0 |
| `early64` | 2 | 6,441 | 6,441 | 0 |
| `early64_120` | 1 | 113 | 113 | 0 |

Together the five domains contain 260,013 distinct table positions. The
ordinary controller exhaustively composes them over 117 X5 choices,
13,455 ordered X5/X6 histories, and 1,520,415 ordered X5/X6/X7 histories.
It verifies the exact table selected for each history.

Each permanent-defense certificate reserves five disjoint planar local
games and assigns disjoint pairs to the remaining transverse lines. The
verifier solves each finite local game exactly and independently rebuilds
the transverse matching for every occupied set. A later response book
enumerates every legal next X move, checks that X has not already won,
and validates the recorded legal O reply and resulting defense.
