# Complete ordinary continuation after the early interception of 33

**Theorem.** Before O's fifth reply, suppose

```
X5 = {1,33,93,121,a}
O4 = {0,31,62,124}.
```

For all **117** legal choices of `a`, O can win or establish a permanent
full-board defense by **O8**, against every later legal X move. The game
need not end by O8. Cells use `25*x + 5*y + z`, with coordinates from 0 to 4.

This closes the early-33 branch of the pair-1,121 opening plan. It is a
conditional occupied-set theorem. Earlier opening reachability and the
empty-board perfect-play outcome remain separate obligations. This result
uses independently replayed Python/C++ certificates and is not formalized
in Lean.

## Verification

From the repository root, run:

```sh
python3 -B ordinary-5x5x5/early33_121/verify.py
```

Python's standard library and a C++20 compiler suffice. `--compiler` selects
the compiler and `--report PATH` saves fresh counts. Assertions must remain
enabled. The default command checks all proof inputs, solves every local
game, compares exact Hall conditions with a fresh matching at every direct
table entry, replays every later reply, and independently enumerates all
**1,520,415** fifth/sixth/seventh-move histories. It imports no discovery
solver, SAT library, private search file, or learned search catalogue.

## The ordinary controller

Let `B={1,33,93,121}`. The only O4-live line containing two points of B is
`{3,33,63,93,123}`.

If `a` is not 63, play **O5=63**. Before O6, take 4 if it is free; otherwise
take 120 if it is free. If X already owns both 4 and 120, play 24.

If `a=63`, play **O5=3** to block the fixed triple. Before O6, take 24 if
free, otherwise take 104. X6 has only one mark outside `B∪{63}`, so it
cannot have occupied both choices.

After O5 every live line has at most two X marks. Thus X6 leaves at most
three on any live line, and no X7 move can win before the next O reply.
The following three tables cover every resulting seventh-move position.

| Table | Fixed X marks | O6 | Variable X marks | Positions | Direct O7 defenses | Complete O8 books |
|---|---|---|---:|---:|---:|---:|
| Main | `{1,33,93,121}` | `{0,4,31,62,63,124}` | 3 | 246,905 | 246,873 | 32 |
| Midpoint collision | `{1,33,63,93,121}` | `{0,3,24,31,62,124}` | 2 | 6,441 | 6,441 | 0 |
| Endpoint collision | `{1,4,33,93,120,121}` | `{0,24,31,62,63,124}` | 1 | 113 | 113 | 0 |

Each variable set ranges over every subset of the stated size outside the
fixed occupied cells. There are **no already-winning X exclusions**: the
fixed X marks meet each O6-live line at most once, and there are at most
three further X marks.

When O6=120, normalize to the main table using
`g(x,y,z)=(rho(y),rho(x),rho(z))`, where rho exchanges ranks 0 and 4 and
fixes 1,2,3. It preserves B and the preceding O5 and exchanges 120 with 4.
When O6=104, exchange x and y to normalize to 24. Both maps are involutions;
the independent census checks that they preserve all 109 winning lines.

## The 32 later books

Every deferred main-table entry has a unique live X four. O7 takes its
missing cell. The four used one fixed B point and all three variable X
marks. After blocking it, any surviving line meets those three variable
marks at most once and B at most once. Every live line therefore has at
most two X marks, so the next X8 cannot win or create a four.

Each of the **32** actual post-O7 positions has a complete book covering all
**111** legal X8 moves, with a permanent defensive certificate for the actual
O8 reply. All **3,552** replies are independently replayed. The public
verification uses those explicit actual positions and certificates; it does
not assume the search-time move transpositions that helped discover them.

The mixed table marks precisely those 32 indices as deferred. The Python
verifier binds every marker to its exact occupied sets and complete book.
The native checker rejects every other missing token, checks all direct
entries, and permits no winning-position sentinel in these domains.

## Exact opening census

| Destination | Ordered X5/X6 histories | Ordered X5/X6/X7 histories |
|---|---:|---:|
| Main | 13,338 | 1,507,194 |
| Midpoint collision | 115 | 12,995 |
| Endpoint collision | 2 | 226 |
| **Total** | **13,455** | **1,520,415** |

[routing.cpp](routing.cpp) regenerates the board lines and checks every
ordinary transition, legal reply, symmetry, and table-domain binding. The
table checks and this opening census together prove the theorem.

## Data and constructive replies

The seven compressed proof inputs total **425,530 bytes**. They contain
**6,430** original support rows, three arrays of support indices, and the
32 complete later books. [manifest.json](manifest.json) records exact
counts and hashes. The saved indices supply no unchecked conclusion: every
entry is checked against newly reconstructed local games and matchings.

[strategy.py](strategy.py) exposes `start(x5)` and `advance(node, xp)`.
They return actual O moves and continuation nodes. A `handoff` node contains
an independently checked permanent-defense certificate; an `OWIN` node
records an actual win. The interface transforms certificates back to the
actual board orientation. Its execution checks supplement the exhaustive
proof domains and do not replace their universal quantifiers.
