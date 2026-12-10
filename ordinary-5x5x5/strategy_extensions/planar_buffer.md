# Eight carriers defended by ten cells

A new local defense protects eight full winning lines using ten cells.
Seven local targets are triples; the eighth has four cells. The second
player reaches ordinary disjoint response pairs by its third local reply.
The same strategy also prevents X from taking a specified pair of its cells.

This component extends the earlier catalogue restricted to three-cell
targets. It is not a full-board opening strategy.

## The component

Label ten points in a 5-by-5 plane as follows, with coordinates from 0 to 4:

| Label | Coordinates | Label | Coordinates |
|---:|---|---:|---|
| 0 | (0,0) | 5 | (2,2) |
| 1 | (1,0) | 6 | (2,3) |
| 2 | (1,1) | 7 | (3,0) |
| 3 | (1,3) | 8 | (3,1) |
| 4 | (2,1) | 9 | (3,3) |

The eight targets are

```
{1,2,3}    {4,5,6}    {7,8,9}
{0,1,7}    {2,4,8}    {3,6,9}
{0,2,5,9}  {3,5,8}.
```

They lie on three rows, three columns, and both diagonals. Every full
winning line contains its target. Preventing the target therefore prevents
the full line, independently of play outside these ten cells.

## A short defensive proof

O's first reply is 3, unless X first took 3, when O replies 8. The involution

```
(1 7)(2 9)(3 8)(4 6)
```

fixing 0 and 5 preserves every target. It transports the second case to the
first, so it suffices to analyze O at 3. This reply also blocks the additional
target `{3,8}`, which is useful when composing overlapping defenses.

There are only 36 unordered choices of the first two X marks among the
other nine cells. In 32 cases O has a reply after which every surviving
target contains a pair from one disjoint collection of empty pairs. The
checker constructs each collection and checks its incidence directly.

The four remaining cases have a uniquely forced block:

| First two X marks | O's second reply |
|---|---:|
| {0,7} | 1 |
| {2,8} | 4 |
| {4,5} | 6 |
| {8,9} | 7 |

Each leaves six free cells. Every possible third X move has a reply and
a residual disjoint-pair certificate. Thus these four cases need only
24 further leaf checks. An X win before a reply is explicitly rejected;
every pair is checked to be empty and disjoint from all other pairs.
After reaching a leaf, O answers the first X move in a pair by taking its
mate forever.

The proof uses a fixed first move and a two-level response certificate.
It does not infer correctness from sampled play or a heuristic search.
The program recomputes the small pair certificates, with no outcome archive.

## Geometric copies

Simultaneous permutation of the five coordinate levels preserving reversal,
coordinate interchange, and coordinate reflections give 16 distinct planar
copies. Each of the 21 full 5-by-5 grid planes of the cube admits all 16,
giving 336 distinct embedded components. The checker validates every carrier
against the independently generated 109 cube lines.

Within a coordinate plane, a full component protects six axis lines and
two diagonals. Its weighted incidence is `3*6 + 2*2 = 22`, whereas twice
its cell count is 20. It consequently lies outside the family in the earlier
[weighted component bound](global_kernel.md). That earlier bound continues
to apply to its stated three-cell families; it does not rule out covers
using this new component.

Run the independent local and geometric checks with

```sh
python3 -B ordinary-5x5x5/strategy_extensions/planar_buffer.py
```

The return value contains the local sizes, 36 second-move cases, 24 third-move
leaves, 16 planar images, and 336 cube images. No claim about the empty-board
outcome or a forced earlier handoff follows merely from these counts.
