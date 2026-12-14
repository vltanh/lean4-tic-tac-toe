# A one-cell buffer protects an additional pair

A three-by-three row/column core can protect an additional pair of cells
if one unaffected row has a single private buffer cell. The resulting
ten-cell game has a particularly short defense: one O move followed by
four disjoint permanent response pairs.

This is the local shortcut used in the new X72-owned square-source repairs.
It explains their ten-cell slice without minimax. It is not a whole-board
strategy, and no minimality or classification is claimed.

## The abstract game

Number the nine core cells row by row from 0 to 8, and add buffer cell 9.
Protect these seven targets:

| Target | Cells |
|---|---|
| First row, extended by the buffer | `{0,1,2,9}` |
| Other rows | `{3,4,5}`, `{6,7,8}` |
| Three columns | `{0,3,6}`, `{1,4,7}`, `{2,5,8}` |
| Additional protected pair | `{5,6}` |

The pair occupies two different rows and columns. The buffer extends the
third row. Independent row/column permutations give the corresponding
statement for any such pair and either complementary row or column.

After X's first move, O plays 5 unless X has taken 5, in which case O plays
6. The following four pairs then protect every target not already hit by O:

| First X | O reply | Permanent pairs |
|---:|---:|---|
| 0 | 5 | `{3,6}`, `{7,8}`, `{1,4}`, `{2,9}` |
| 1 | 5 | `{4,7}`, `{6,8}`, `{0,3}`, `{2,9}` |
| 2 | 5 | `{0,9}`, `{3,6}`, `{7,8}`, `{1,4}` |
| 3 | 5 | `{0,6}`, `{7,8}`, `{1,4}`, `{2,9}` |
| 4 | 5 | `{1,7}`, `{6,8}`, `{0,3}`, `{2,9}` |
| 5 | 6 | `{3,4}`, `{2,8}`, `{0,9}`, `{1,7}` |
| 6 | 5 | `{7,8}`, `{0,3}`, `{1,4}`, `{2,9}` |
| 7 | 5 | `{6,8}`, `{1,4}`, `{0,3}`, `{2,9}` |
| 8 | 5 | `{6,7}`, `{0,3}`, `{1,4}`, `{2,9}` |
| 9 | 5 | `{0,2}`, `{7,8}`, `{3,6}`, `{1,4}` |

Every row of this table partitions the eight remaining cells into pairs.
Each target either contains the O reply or contains one of those pairs.
O thereafter answers the first X move in a pair by claiming its mate. This
prevents every target forever. The table is the complete proof: no second
local game search is needed.

## The actual slice used by the square source

For the O7 reply 46, slice the cube perpendicular to z. In slice z=1, use
local coordinate `5*x+y`. Its O cells are 9 and 18, corresponding to actual
O46 and O91. The surviving carriers are rows 0,2,4, columns 0,1,2, and the
antidiagonal. Their three-by-three core is

```
{0,1,2,10,11,12,20,21,22}.
```

The antidiagonal meets that core at `{12,20}`. Three ten-cell masks used
in the successful repairs are therefore covered by the abstract lemma:

| Local support mask | Extra buffer cell | Extended carrier |
|---:|---:|---|
| `7347215` | 3 | Row 0 |
| `7347271` | 6 | Column 1 |
| `7412743` | 16 | Column 1 |

For the first mask, the antidiagonal target is exactly `{12,20}`. The same
holds for the second. For the third it enlarges to `{12,16,20}`, so preventing
the stronger pair `{12,20}` still suffices. The checker gives an explicit
injective cell map for each support and checks target containment on all
seven live carriers. These independent local maps need not preserve the
entire five-by-five plane.

These masks reduce that slice's support from eleven cells to ten. Combined
with the other slices, the successful minimum menus used support sizes
`(11,10,12,13,13)`. The separate full-board certificates still have to avoid
every occupied cell and supply disjoint pairs for every crossing line.

## Check and interface

```sh
python3 -B ordinary-5x5x5/strategy_extensions/square_buffer.py
```

`first_reply(xp)` returns the abstract first O move and its four permanent
pairs. `checked_embedding(mask,mapping,local_o)` checks transport and target
enlargement for a stated slice. The gate checks the ten table entries and
the three exact geometric embeddings using only finite set operations.

The local result and its table are mathematical/executable proof data.
They are not yet a Lean theorem.
