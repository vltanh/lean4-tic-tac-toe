# Marker114 finite source guards

This directory supplies the finite source obligations used by the marker114
controller. The fixed marks are

```text
F = {0,1,91,114}
D = {4,20,33,43,62}
```

The source theorem becomes available only after `verify.py` writes its complete,
byte-bound `verified.json`. Candidate search results and partial books do not
enable the public `Family` constructor.

| Entry | Exact scope | Position before its response |
| --- | --- | --- |
| `selected104(x7)` | Six regenerated selected X7 sets | Equal-turn O7 = D ∪ {41,83} |
| `small_reply(x7)` | 113 shared sets containing F ∪ {41,83}, plus six literal41 and six literal83 sets | O6 = D ∪ {104} |
| `owns31_reply(x7)` | All 113 legal insertions into X6 = F ∪ {31,104} | O6 = D ∪ {78} |

The selected domain and the two ordinary source domains are regenerated in
`domains.py`. Every ordinary entry preserves the unique forced reply when a
current four exists. None of these finite domains is enlarged by a coverage
bitmap or a discovery report.

## Runtime contract

```python
from marker114_guard.literals.source import Family

family = Family()
policy = family.selected104(x7)
q7, policy = family.small_reply(x7)
q7, policy = family.owns31_reply(x7)
```

Each policy contains its exact equal-turn `x` and `o` sets. A `pure` policy
contains a flat planar-support and crossing-pair certificate. A `book` policy
contains all 111 legal next X moves and an actual O response with a flat pure
certificate for every child. There is no further deferral. Thus these sources
provide permanent pure defense at O7 or O8.

The policies deliberately contain no ordinary `OWIN` shortcut. They may be
used as virtual sources only at their exact occupied sets, with a separately
proved move-order argument in the calling controller. This package does not
claim an earlier fifth-, fourth-, or third-move strategy.

## Independent verification

From the repository root:

```bash
python3 -B ordinary-5x5x5/marker114_guard/literals/verify.py
```

The verifier regenerates all 244 source entries, checks every response domain
and forced hole, reruns the published exact local games, and constructs a fresh
crossing matching for every terminal certificate. It accepts only flat pure
leaves. The whole source is rejected if any entry or response is missing.

Only the current source bytes and the published checking primitives are proof
inputs. Discovery programs, old truth caches, earlier source receipts and saved
matchings are not imported. Original public allocations and newly found masks
were candidate hints; every retained final leaf is independently replayed.

The runtime uses a restorable 512 MiB soft address-space limit and bounded
memoization of completed exact games. It restores verifier aliases, counters,
cache objects and the prior resource limit. Timings are printed separately from
the deterministic receipt. Assertions are required.

Discovery scripts, journals, snapshots and copied input books are not needed
to replay the published `source.json`. The completed receipt checks 233 direct
entries and eleven complete books, with 1,454 terminal certificate checks.
