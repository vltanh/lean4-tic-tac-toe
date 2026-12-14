# A complete conditional defense for the fork at 102

This package proves an ordinary-game O nonloss strategy from **108 exact post-X8 positions**. Every later legal X move is covered. The supplied strategy reaches a permanent defensive certificate by O12 at the latest.

Cells use `25*x + 5*y + z`, with coordinates from 0 through 4. Define

```
B  = {2,22,27,42,52,62,101}
O7 = {0,4,21,41,61,72,81}
```

The starting positions have `X8 = B ∪ {t}`, where `t` ranges over every board cell outside `B ∪ O7 ∪ {77,82,102}`. There are 108 such cells. O is to move and plays **O8=102**.

The theorem begins at these listed positions. It supplies no earlier opening policy and does not determine the empty-board outcome. The proof is an independent exhaustive computation. No Lean theorem is included.

## Why 102 is the guard

X already owns three cells on each of

```
{2,27,52,77,102}
{22,42,62,82,102}.
```

Taking 102 blocks both lines. The checker verifies for every permitted filler that the initial position is nonwinning, has no live four, and has exactly this one fork. After O8=102, every legal X9 is considered. The 108 starting positions have 11,772 legal X9 continuations and 5,994 distinct post-X9 occupied sets; the only absent unordered pair is `{77,82}`.

## The continuation and its proof

Write `T = X9 − B`. The ordinary O9 policy is explicit:

| Condition on `T` | O9 reply |
|---|---|
| `{32,37}` | 47 |
| `{32,47}` | 37 |
| `{32,92}` | 122 |
| Any other pair containing 32 | 92 |
| A pair contained in `{7,12,17}` | The remaining cell of that set |
| Every other pair | 32 |

Three finite auxiliary tables cover every subsequent X10. Their complete domains are:

| Table | Entries | Direct handoffs | Complete later books |
|---|---:|---:|---:|
| main32 | 209934 | 209616 | 317 |
| occupied32 | 5778 | 5667 | 110 |
| collision92 | 107 | 105 | 2 |

The domains total 215,819 entries. Two entries are already-winning X sets in these larger auxiliary domains: the extra triple `{7,12,17}` in main32 and the extra pair `{37,47}` in occupied32. The ordinary routing proof checks that neither is reached. Every other entry is a direct permanent-defense certificate or a complete response book. Later books enumerate all 105 legal X11 moves and, where needed, all 103 legal X12 moves.

Some auxiliary tables use the opposite order for two O replies. The checker reconstructs the actual position at every such use. It verifies the forced finishing cell, the legality of the actual reply, and exact equality of the final X/O occupied sets. It checks all 641,358 actual X10 continuations, including 535 such retimings.

A permanent certificate reserves separate cells for five exact planar games and assigns two other distinct cells to every surviving transverse winning line. The Python checker solves the planar games exactly and checks later-book handoffs using an independent matching implementation. For every direct table entry, the C++ checker separately regenerates the 109 geometric winning lines and builds its matching afresh. These disjoint resources give O a defense against arbitrary subsequent play.

The proof files contain original support masks, complete later response books, and coverage indices. They contain no search executable, learned truth cache, saved matching, or saved decision diagram. Every zero coverage entry must be bound to exactly one fully replayed later book. A winning-X sentinel is accepted only for an independently regenerated winning set.

## Reproduce the complete check

From the repository root, in a Unix environment with Python 3 and a C++20 compiler:

```sh
python3 ordinary-5x5x5/center_fork102/verify.py
```

The verifier unpacks the fixed proof files into a temporary directory, validates every local game and full later book, compiles the existing [bulk matching checker](../bulk_verify/check.cpp), and performs a fresh matching replay of all three domains. It then enumerates the complete ordinary routing. The check accepts no discovery-library or native-search result as proof.

Each checker process has a 512 MiB address-space limit. Resource exhaustion or an incomplete proof is a failure. Successful output ends with `FULL GUARDED FAMILY VERIFIED` and `PACKAGE VERIFIED`, and reports a maximum round of at most 12.

The shared proof primitives are the [ordinary response-book verifier](../three_round/verify.py), the [exact planar game and matching definitions](../four_round/verify.py), and the [bulk schema checker](../bulk_verify/verify.py).
