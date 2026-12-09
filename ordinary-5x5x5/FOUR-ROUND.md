# O can force a six-round handoff against every sixth move

On the full 109-line board, the earliest possible five-slice defense is round six. A legal round-five position lets O attain this bound against **every** sixth X move. Its round-four predecessor in ordinary tic-tac-toe is already non-losing. Cell IDs are $25x+5y+z$.

| Player | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|
| X | 1 | 57 | 67 | 90 | 120 |
| O | 4 | 33 | 62 | 91 | 0 |

On move five, X must take 120 or O completes the body diagonal 4, 33, 62, 91, 120. X cannot win on that move. After X blocks, O plays 0. For each of X's **115** legal sixth moves, the table gives O a reply and a permanent five-slice defense. X may play anywhere for the remainder of the game. From the round-five position the strategy also works under Maker–Breaker rules, where O's own lines have no effect. [Sixth-move handoffs](four_round/sixth-move-handoffs.txt) · [Six-round lower bound](SLICES.md)

## A second four-round position

| Player | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|
| X | 13 | 14 | 30 | 54 | 120 |
| O | 4 | 33 | 62 | 91 | 124 |

The same body diagonal forces X's fifth move in the ordinary game. After O plays 124, a permanent defense is available at round six for 109 sixth moves. If X plays 34, 39, 59, 69, 89, or 94, O takes 0. Every one of the 113 legal seventh choices in each of those six positions then has a permanent defense following a reply at 21, 23, or 31. X's five-mark set has at most two points on any line, so X cannot complete a line before the handoff. [Sixth- and seventh-move handoffs](four_round/handoffs.txt)

## Verification

Each table groups move histories that share an O reply, a slicing axis, and five 25-cell local board masks. For round seven a pair of moves is recorded as $125X_6+X_7$. The checker reconstructs all 109 lines, verifies the forced ordinary block and enumerates every legal continuation to the handoff. In each plane it solves the surviving targets by exact minimax. A bipartite matching supplies a pair of distinct empty cells for every surviving line across slices. The five local boards and all pairs are disjoint, so answering moves in their own components prevents any future X line as in the [five-slice proof](SLICES.md).

Run the independent checker from this directory with Python 3.10 or later.

```sh
python3 four_round/verify.py
```

[Verifier](four_round/verify.py)
