# Broad take31 source

This complete source supplies the actual O7 response after O6=31 in the broad
counter construction. All **246,904 required positions** and their actual
setup bindings have passed the independent gate. A completed `verified.json`
receipt is required before the runtime accepts the source. The replay establishes a
permanent pure defense by **O8**, rather than a bound on when ordinary play
must end.

## Exact domain

Use cell index `25*x+5*y+z`. Let
`F={0,1,91,104}` and `B={4,20,31,33,43,62}`.
The source consists of every nonwinning X7 set containing `F` and disjoint
from `B`, with O6 exactly `B`.

| Domain component | Positions |
| --- | ---: |
| Quiet X7 positions | 246,510 |
| Current fours | 388 |
| Quiet forks | 6 |
| Required nonwinning positions | 246,904 |
| Excluded already-won X7 set | 1 |

The excluded set is `{0,1,26,52,78,91,104}`, at colex index 55,752.
The verifier independently regenerates all 246,905 raw positions and all
109 winning lines, with matching Python and C++ classifications.

## Response data

There are **246,888 direct O7 certificates**, selected from 11,240 original
allocations. The other **16 current-four positions** choose their forced O7
block and supply a complete 111-response X8/O8 book. Those books contain
**1,776 ordered actual leaves**. Every leaf is a flat pure certificate;
there are no unresolved entries, recursive book placeholders, or virtual
O-win substitutes.

The initial controller plays actual O6=31 from all **6,551 quiet X6 starts**
containing `F`, against O5=`{4,20,33,43,62}`. Its finite gate executes all
**740,263 legal X6/X7 histories** and every subsequent book response. Every
required X7 source position occurs in at least one of those histories.

## Independent proof gate

Run from the repository root with assertions enabled:

```sh
python3 -B -u ordinary-5x5x5/broad_counter_sources/take31/verify.py
```

The gate freshly solves the local games for every retained allocation.
Those games depend on the fixed O set and local support; all actual X marks
are checked to lie outside that support. An independent C++ checker then
constructs a fresh crossing matching for **each of the 246,888 actual direct
positions**, checks every required forced reply, and cross-checks supported
Hall conditions. The Python gate separately checks all 1,776 book leaves
and binds every actual controller transition.

Complete sample plays exercise permanent continuation, including ordinary
win/draw outcomes. The pure-defense theorem supplies the guarantee for all
later play; sample play alone is not the proof.

The deterministic receipt pins the source data, executable code, package
initializers, and shared exact-game primitives. It records separately the
fresh local games, fresh per-position matchings, fresh book leaves, and
actual setup bindings. No discovery module, saved matching, saved minimax
answer, or previous source receipt is used. The candidate export manifest
is assembly provenance only.

## Runtime

With `ordinary-5x5x5` on `sys.path`:

```python
from broad_counter_sources.take31 import source, controller

family = source.Family()
o7, policy = family.reply(x7)
o8, policy = family.step(policy, x8)
```

`controller.Family()` supplies `start(x6)` and `advance(node, xp)` for the
earlier quiet X6 entry. The source API ignores virtual O wins and retains a
pure defensive continuation. The ordinary controller may stop when its
actual O marks form a winning line.

This is an executable Python/C++ source proof. It adds no concrete Lean
source theorem and does not by itself complete the broad opening controller
or the empty-board game. The earlier opening inventory is unchanged.
