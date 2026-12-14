# All eighteen current fours in the small outer source are complete

**Theorem.** Let X have seven marks containing
`B={19,20,24,120,124}`, let O6=`{0,4,33,62,91,100}`, and suppose X has a
current four. O can establish a permanent full-board defense by **O8**,
against every later X choice. Sixteen roots finish at O7; the other two
have complete one-round response books.

This proves precisely the current-four branch of this outer source. The
other quiet X7 roots, the larger conditional initial-zero prefix, and the
empty-board game are not thereby solved.

## Six carriers replace a pair census

The four corner marks `{20,24,120,124}` lie in the face `y=4`; the fifth
fixed mark is 19. Every O6-live cube line contains at most two fixed B
marks. Exactly six contain two:

| Four carrier | Possible forced O7 holes |
|---|---|
| `{20,21,22,23,24}` | 21, 22, 23 |
| `{20,45,70,95,120}` | 45, 70, 95 |
| `{24,49,74,99,124}` | 49, 74, 99 |
| `{120,121,122,123,124}` | 121, 122, 123 |
| `{20,46,72,98,124}` | 46, 72, 98 |
| `{24,48,72,96,120}` | 48, 72, 96 |

X has only two marks outside B. Therefore any current four must contain
both added marks and two fixed marks, on one of these six carriers. Each
carrier gives exactly three roots, obtained by choosing its missing
non-B point. Distinct cube lines share at most one cell, so no root has
two current fours. This proves the exact eighteen-root domain without
enumerating all 6,441 two-variable source positions.

The forced block is legal, and X has no other four afterward. Hence the
next X move cannot win before O responds.

## Sixteen immediate defenses

For sixteen of the roots, the forced O7 reply itself admits a permanent
five-slice defense. Each certificate gives one reserved local support in
each of five parallel planes. O plays a checked local Maker–Breaker
strategy within each support and uses disjoint pairs for every surviving
line crossing the planes.

The verifier freshly solves each reserved local game and reconstructs
the crossing matching. These are permanent defenses against all future
X play, with no restriction on how X chooses subsequent moves.

## The two remaining roots share one reply rule

The deferred roots have:

| Added X cells | Forced O7 |
|---|---:|
| `{72,96}` | 48 |
| `{48,72}` | 96 |

After either block, the only live X triple lies on
`{20,46,72,98,124}`. Every other live line has at most two X marks. Thus
every legal X8 is nonwinning and can create at most one four.

Use the same actual reply in both roots:

```
O8 = 98 if X8=46;
O8 = 46 otherwise.
```

If X8 is 46 or 98, this blocks the unique new four. Otherwise it blocks
the existing triple before it can become a four. The response books
supply permanent defenses at every one of the **111 legal X8 moves**
in each root. All four later forced-block branches are included. There
is no ninth-round deferral.

## Small, independent certificate replay

The complete proof input is
[`initial0_outer_forced.json`](initial0_outer_forced.json), **11,476 bytes**.
It contains sixteen direct allocations and 107 allocations shared across
the two later books, for **123 literal allocations** in total. The
largest reserved local game has fifteen cells.

From the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/initial0_outer_forced.py
```

The default gate independently regenerates the eighteen-root domain,
checks the forced-hole and triple geometry, solves the local games,
constructs fresh crossing matchings, and executes all **222 actual X8
replies**. It accepts no saved local-game verdict, matching, source
coverage flag, or discovery optimizer output as proof. The development
search is not imported by the verifier.

The script uses Python's standard library and the repository's existing
exact local-game and matching checker. It is an executable finite proof,
not a Lean kernel theorem.

## Constructive interface

With `strategy_extensions` and the case directory on the Python path:

```python
from initial0_outer_forced import start, advance

o7, state = start(x7)
if state['mode'] != 'handoff':
    o8, state = advance(state, next_x_move)
```

A `handoff` contains a freshly checked permanent certificate at the
actual occupied sets. `start` rejects every X7 outside the precise
eighteen-root domain; it does not silently treat a quiet root as defended.
