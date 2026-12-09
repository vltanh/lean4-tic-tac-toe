# Permanent defense from a four-round ordinary position

On the full 109-line board, O can prevent an X win from the following legal position. Cell coordinates are encoded as $25x+5y+z$.

| Player | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|
| X | 13 | 14 | 30 | 54 |
| O | 4 | 33 | 62 | 91 |

On move five, X must play 120 or O completes the body diagonal 4, 33, 62, 91, 120. X has at most two marks on any line before this decision. After the forced block, O plays 124. From here O can prevent any X line even under Maker–Breaker rules, with no further use of O's own winning threats.

There are 115 legal sixth choices for X. A permanent five-slice defense is available immediately after O's sixth reply in 109 of them. If X chooses 34, 39, 59, 69, 89, or 94, O instead plays 0. Every one of the 113 legal seventh choices after each of those six moves has a permanent defense following a reply at 21, 23, or 31. X's five-mark set has at most two points on any line, so X cannot complete a line before the prescribed handoff. Together the 109 short branches and 678 longer branches cover every continuation from the displayed four-round ordinary position.

Each certificate splits the board into five planar components and disjoint two-cell pairs covering the surviving lines that cross the slices. The slicing direction, local board masks and O reply may vary with the history. Inside a component the checker evaluates each possible attacking move and looks for a defending reply leaving another winning local position. It stops when every target is blocked, or when the attacker has a surviving target with at most one free cell. Projecting the surviving lines onto the five components and using the disjoint matching gives a defense through the end of play by the argument in [the five-slice proof](SLICES.md).

The table groups move histories sharing the same seven integers for the reply, axis, and five 25-cell masks. For round seven a pair of moves is recorded as $125X_6+X_7$. The independent checker reconstructs all 109 lines, verifies the ordinary forced block and all legal continuations, solves each local game by exact minimax and finds every required crossing pair by bipartite matching. Run it from this directory with Python 3.10 or later.

```sh
python3 four_round/verify.py
```

[Verifier](four_round/verify.py) · [Grouped certificates](four_round/handoffs.txt)
