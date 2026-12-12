# Complete defense from the opposite-corner position

**Theorem.** From the equal-turn position

```
X4 = {0,1,121,124}
O4 = {4,31,62,120},
```

O can win or establish a permanent full-board defense by **O7**, against
every later legal X move. The game need not end by O7. Cells use
`25*x + 5*y + z`, with coordinates from 0 to 4.

This is a conditional occupied-set theorem. It supplies the opposite-corner
guard for a revised pair-1,121 opening prefix; the empty-board outcome
remains open. The proof uses independently replayed Python/C++ certificates
and is not formalized in Lean.

## Verification

From the repository root:

```sh
python3 -B ordinary-5x5x5/opposite_121/verify.py
```

Python's standard library and a C++20 compiler suffice. `--compiler` selects
the compiler; `--report PATH` writes fresh counts. Assertions must remain
enabled. The default gate checks every local game and every table entry,
compares exact Hall conditions with fresh matchings, regenerates all 109
winning lines, and exhaustively checks the ordinary transitions. It imports
no discovery solver or private search file.

## Ordinary replies and safety

Let `R={0,1,121,124}`. Every line containing two points of R already meets
O4. Hence no live line contains more than one fixed X mark.

Play **O5=33**, except when X5 took 33; then play **O5=91**. These are the two
missing cells of O's line `{4,33,62,91,120}`. If O5=33 and X6 has not taken
91, **O6=91 wins**. X cannot win first: its first two extra marks leave at
most three X marks on any live line.

In the other cases, X6 contains R and either 33 or 91. Play **O6=20** if
free, otherwise **O6=100**. Only one of the two marks is outside the five
fixed X marks, so both corners cannot be occupied. When O6=100, exchange
the x and y coordinates to map the position to O6=20. This involution fixes
R, 33, 91 and O4, exchanges 20 with 100, and preserves all winning lines.

The two complete tables then supply the actual O7 response:

| Table | Fixed X marks | O6 | Variable X marks | Positions | Support rows |
|---|---|---|---:|---:|---:|
| Endpoint 33 | `{0,1,33,121,124}` | `{4,20,31,62,91,120}` | 2 | 6,441 | 584 |
| Endpoint 91 | `{0,1,91,121,124}` | `{4,20,31,33,62,120}` | 2 | 6,441 | 607 |

Each table covers every pair outside its fixed occupied sets. In both
domains each live line meets the five fixed X marks at most once. Thus
there are no already-winning X exclusions. All **12,882** entries give
direct permanent-defense certificates; no missing entries or later books
are admitted.

## Exhaustive ordinary census

There are **117** legal X5 moves and **13,455** ordered X5/X6 histories:

| Destination after O6 | Histories |
|---|---:|
| Actual O win | 13,110 |
| Endpoint-91 table | 230 |
| Endpoint-33 table | 115 |

The remaining 345 histories have **38,985** legal X7 continuations.
[routing.cpp](routing.cpp) checks each actual move, the absence of a prior
X win, and its exact table-domain binding. [verify.py](verify.py) separately
validates every canonical table entry, so the census and the table checks
together prove the stated universal continuation.

The four compressed proof inputs total **26,664 bytes** and contain
**1,191** support rows and two arrays of support indices.
[manifest.json](manifest.json) binds their exact hashes and counts.
[strategy.py](strategy.py) exposes `start(x5)` and `advance(node,xp)`,
returns actual ordinary replies, and transports each certificate back to
the actual board orientation. A `handoff` node records a checked permanent
defense; an `OWIN` node records an actual completed line.
