# Nonstar four-line continuations

This package proves an ordinary nonloss continuation from **30,240 exact
positions after O7**. Every legal later X move is covered. O reaches a
permanent defensive certificate or wins by **O10**. The two subfamilies in
which X already owns 31 or 93 finish by **O8**.

This is a finite, independently replayed certificate theorem. It is not a
Lean theorem and does not establish the empty-board outcome.

## Exact position family

Cells use `25*x + 5*y + z`, with coordinates 0 through 4. Set

```
A = {1,120}
C = {0,4,33,62,91,124}
Q = C ∪ {31}
```

Choose an ordinary winning line L disjoint from `A∪C∪{31,93}`, and a
cell h in L. Let p be any free cell distinct from h after placing
`A∪(L−{h})` for X and C for O. The actual post-O7 position is

```
X7 = A ∪ (L−{h}) ∪ {p}
O7 = C ∪ {h}
```

There are 54 eligible lines, five holes per line, and 112 choices of p:
54×5×112 = **30,240 distinct roots**. Before O7, the unique live X four
has hole h, so O7=h is the forced defensive reply. After it, X has no
winning line or live four.

| X ownership of the counter endpoints | Roots | Maximum handoff round |
|---|---:|---:|
| Neither 31 nor 93 | 29,700 | O10 |
|31 only |270 | O8 |
|93 only |270 | O8 |

Both endpoints cannot be present: only one variable mark p was added to
the six fixed X marks. No other earlier opening policy is asserted here.

## What the archive proves

`proof.json.gz` contains original planar support masks, coverage indices,
and 270 literal collision certificates. It contains no saved matchings,
search answers, native executables, or trusted local-game outcomes.

The companion position has eight X marks and seven O marks:

```
X8 = A ∪ {31} ∪ (L−{h}) ∪ {t}
virtual O7 = C ∪ {93}
```

For each of the 270 line/hole frames, there are 111 legal t values. The
choice t=h already wins for X and is explicitly excluded. Every one of
the other 110 positions has a pure defensive certificate after O8=h:
**29,700 actual companion positions**.

The common coordinate-rank permutation `(0,3,2,1,4)` preserves all 109
winning lines, fixes C and swaps 31/93. It maps the companion frame to
fixed X cells `{3,93,120}` and O7=Q. Swapping the first two coordinates
then reduces the 270 frames to **137 representatives**, including **four
fixed frames**. There are 15,070 valid representative entries and 137
genuine X-win exclusions. The verifier regenerates this domain rather
than trusting the archive's indices.

The 270 literal collision positions are

```
X8 = A ∪ {31,93} ∪ (L−{h})
O7 = C ∪ {h}
```

Each has a checked legal O8 response. Their discovery used the
`both_inner` theorem, but the resulting literal certificates are included
here and checked directly. **The released proof does not depend on
`both_inner`.**

Every certificate reserves five disjoint planar supports, checks their
local Maker–Breaker games by exact minimax, and reconstructs a fresh
two-cell-per-line matching for the remaining transverse targets. These
are permanent defenses against arbitrary later X play.

## Ordinary move order

The additional source premise is the completed `normal_universal`
theorem: every nonwinning X8 containing `{1,93,120}`, disjoint from Q,
has a pure defensive O8 response. The default verifier binds every use
to that exact domain; `--full-source` also reruns its full proof.

If X7 already owns 31, every X8 other than 93 is one of the archive's
companions. Its virtual response must be h. Actual O7=h followed by
O8=93 reaches the same final occupied sets. If X8=93, use the literal
collision certificate. The case where X7 owns 93 is the same retiming
using `normal_universal`, with the shared collision certificate for
X8=31. All legal X8 moves in these subfamilies are nonwinning because
each live line meets X7 in at most two cells after O7.

When both endpoints are free, two completed defensive positions are
available:

| Added X mark | Added O mark | Defensive source |
|---|---|---|
|93 |31 | `normal_universal`, whose virtual reply is forced to h |
|31 |93 | The companion archive, whose virtual reply is forced to h |

They share the actual root X7/O7. The public `delayed_counter.response`
adapter maintains both pure defensive completions while handling actual
play. Taking either endpoint immediately selects its completion. After
any other X move, a live four has the same unique required block in both
completions, so O makes that block and preserves both defenses. If X is
quiet, O plays 31, threatening 93 on `{0,31,62,93,124}`. X must take 93 or
O wins there; after X takes 93, the recorded pure defensive response
completes the handoff. A virtual O win never substitutes for an actual
defensive response.

The full geometric census gives a short bound: **29,148** endpoint-free
roots permit no further four-creating move; **552** permit one forced
block, accounting for **1,104** actual X/block transitions. After each
such block, every remaining live line meets X in at most two cells.
Thus no second forced block is possible. The worst sequence is O8
blocks, O9 starts the counter, and O10 wins or hands off.

## Reproduce

From the repository root:

```bash
python3 -B ordinary-5x5x5/nonstar_companions/verify.py
```

The default gate checks all original local games, all 29,700 actual
companion matchings, all 270 literal collision leaves, all 30,240 ordinary
root bindings, every forced-block transition, and representative actual
response calls through the latest round. Geometry and crossing matchings
are rebuilt independently of discovery. Memory is limited to 512 MiB; the
previous resource limit and exact-game solver are restored afterward.

To rerun the complete universal source premise as well:

```bash
python3 -B ordinary-5x5x5/nonstar_companions/verify.py --full-source
```

This optional source replay needs a C++20 compiler and checks all
153,474,984 nonwinning source positions from original masks. Neither
command imports the discovery oracle. A resource failure or an assertion
failure rejects the proof.

## Response interface

Add `ordinary-5x5x5` to Python's module path:

```python
from nonstar_companions.strategy import Family, block, advance

family = Family()
o7, node = block(x7, family)  # Exact pre-O7 family; returns forced h.
o8, node = advance(node, x8_cell, family)
```

Alternatively, `start(x7,h,family)` adopts the already-played actual
post-O7 position without making another move. Continue `advance` after
each actual X move while the mode is `dual`, `counter`, `only31`, or
`only93`. It returns a legal actual O reply and a new state. Terminal
modes are `handoff` with a checked permanent certificate, `OWIN` with
an actual O winning line, or the generic adapter's `DRAW` mode; this
family finishes by O10.
