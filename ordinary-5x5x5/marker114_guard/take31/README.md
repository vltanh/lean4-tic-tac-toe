# Marker 114: the take31 source

The exact source is after seven X moves and six O moves:

- fixed X: `{0,1,91,104,114}`;
- fixed O: `{4,20,31,33,43,62}`;
- two further X cells chosen from the 114 unoccupied cells.

There are 6,441 positions: 6,435 quiet positions and six positions with one forced reply. There are no X wins, double immediate threats, or quiet triple forks in this domain. `domains.py` regenerates this census from the public 109-line geometry.

The completed source supplies an actual legal O7 reply at every entry: 6,438 replies reach flat pure Maker–Breaker certificates and three reach complete books of all 111 legal X8 moves. Each book child has an actual O8 reply and a flat pure certificate. The source retains 828 original allocations and 333 book leaves. Ordinary O-win leaves are not used as substitutes for the pure source contract. This source alone does not prove an earlier fifth, fourth, or third position.

## Reader API

With `ordinary-5x5x5` on Python's import path:

```python
from marker114_guard.take31.source import Family
q7, policy = Family().reply(x7)
```

The policy is exactly one of:

```python
{"mode": "pure", "x": [...], "o": [...], "certificate": [axis, masks]}
{"mode": "book", "x": [...], "o": [...],
 "node": {"x": [...], "o": [...], "book": {...}, "unknown": []}}
```

The occupied sets are the actual position after O7. A book maps each legal X8 cell to `[O8_reply, flat_certificate]`. Callers must preserve these exact sets when adopting or retiming a source. `Family` rejects a missing, incomplete, or stale receipt.

## Independent full gate

From the repository root, with assertions enabled:

```sh
python3 -B ordinary-5x5x5/marker114_guard/take31/verify.py
```

The published export contains only used original rows and retains books at exactly the three zero tokens in `source.coverage`. The verifier regenerates all 6,441 positions, checks each actual O7 reply and each forced hole, replays every direct certificate and every actual book child, and constructs fresh crossing matchings. Only completed exact local games are memoized within the fresh run. Public aliases, counters, caches and address-space limits are restored afterward.

`verified.json` records the completed independent gate and binds all proof inputs by repository-relative hashes. Performance is printed separately. Discovery code, saved matchings and optimizer results are not proof inputs; an unsuccessful bounded search was treated as UNKNOWN throughout discovery.
