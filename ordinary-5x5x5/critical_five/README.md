# A complete defense from a critical five-round position

From the ordinary position

| Player | Marks |
|---|---|
| X | 31, 34, 52, 120, 124 |
| O | 0, 4, 33, 62, 91 |

O can prevent every future X win. X moves next. Against all 115 legal sixth
X moves, O reaches a permanent full-board defense by round seven. Cell IDs
are `25*x + 5*y + z`, with coordinates from 0 through 4.

The response book gives 78 immediate sixth-round handoffs. Each of the other
37 responses includes all 113 legal seventh X moves and a seventh O reply.
These 37 branches use O6=20. Across the complete root, O6=20 is prescribed
99 times and O6=24 is prescribed 16 times.

Each terminal certificate splits the free cells into five independently
defensible planar games and disjoint pairs protecting the remaining live
lines. The exact local-game solver and a fresh transversal matching check
verify this permanent defense against every subsequent X move.

This closes the displayed continuation. It does not establish an opening
strategy that forces it from the empty board. The unrestricted five-cube
outcome remains open, and this new result is not yet formalized in Lean.

## Independent replay

From the repository root, with Python 3.10 or later:

```sh
python ordinary-5x5x5/critical_five/verify.py
```

The verifier uses the existing independent Python checker, not the discovery
program, native libraries, or a SAT solver. It verifies all occupied cells,
legal replies, exact child positions, complete X-move domains, and the
absence of an earlier X win. The gzip file contains ordinary JSON.

The complete replay checks 38 response positions and 4,259 terminal replies,
with maximum round seven.
