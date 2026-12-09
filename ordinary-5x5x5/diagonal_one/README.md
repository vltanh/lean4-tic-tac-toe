# Complete ordinary defense on the second unused body diagonal

This certificate proves a nonlosing ordinary-game strategy for O from

\[
X_5=\{19,63,120,p,a\},\qquad O_5=\{0,4,33,62,91\},
\]

where `p` is one of `{24,43,81,100}` and `a` is any cell outside the
occupied set and `{31,93,124}`. X moves next. There are 113 choices of `a`
for each `p`: 452 root descriptions, representing 446 distinct positions.

Every subsequent legal X move is allowed. O either wins or reaches a
permanent Maker–Breaker defense by round ten. The checker covers all
115 choices of X6 and all 113 choices of X7 from every listed root:
5,873,740 ordered histories, together with every later response used by
the strategy.

Cells are indexed by `25*x + 5*y + z`, with coordinates in `0..4`.
All 109 ordinary five-cell straight winning lines are included.
The empty-board outcome remains open in this project. This conditional
certificate has not yet been formalized in Lean.

## Physical and canonical coordinates

The package uses the involution

\[
g(x,y,z)=(x,\ 4-z,\ 4-y).
\]

The verifier checks that it preserves the winning-line family and fixes
the O4 set `{4,33,62,91}`.

In physical coordinates this branch applies after X5 has the form
`{1,57,120,b,c}`, where `b` is in `{0,31,93,124}` and `c` is another legal
cell outside `{24,43,81,100}`. The first unused body diagonal is blocked
by X, while the second remains free. O5 takes physical cell 24.

Under g, the fixed X marks become `{19,63,120}`, `b` becomes `p`, and
`c` becomes `a`. The normal continuation transforms as follows:

| Move | Physical cell | Canonical cell |
|---|---:|---:|
| O5 |24|0|
| O6 |100|124|
| O7 |43|31|
| Forced X8 |81|93|

All exceptional replies use the same coordinate transformation.

## Strategy composition

In canonical coordinates, O first blocks any four created at X6. There
are nine possible six-mark configurations requiring such a block. Each
has a universal continuation table; the exceptional next move X7=124
has an explicit response book.

Otherwise O6 is 124, except that X6=124 is answered with 31. After the
normal O6=124, the strategy distinguishes X's occupation of 31 and 93:

- Occupation of 93 uses family A.
- Occupation of 31 uses family B after exchanging coordinate ranks 1 and 3.
- Occupation of both uses a complete ordinary response book.
- If neither is occupied, O7=31 forces X8=93 whenever X has no surviving
  four. A different X8 move permits O8=93 to win immediately.

Every surviving X four receives a legal forced block. Nine small pair
tables and 162 explicit singleton replies cover these earlier tactical
branches. The checker proves that the forcing move never lets X win first.

When X6=124, O6=31 and the usual O7=93 continuation is family C. The
collision X7=93 has an explicit book. Surviving fours are handled by
moving the required block one turn earlier and replaying the universal
table with the two O replies exchanged. Each exceptional X8 move that
would occupy the delayed reply has its own verified continuation.

The remaining family-C table gaps use complete ordinary books through
round nine or ten. Selected round-nine positions use complete round-ten
continuations. Each such book checks all 107 legal next X moves.

## Certificate scope

| Part | Independently checked entries |
|---|---:|
| A: four full post-X8 tables |936,539|
| B: four full post-X8 tables |936,539|
| C: four full post-X8 tables |936,535|
| Nine early-four pair tables |55,944|
| Total post-X8 table entries |2,865,557|
| Singleton O7 response states |162|
| Inner/end-point collision roots |8|
| Early-four corner collisions |9|
| Forced-O7 commutation states |57|

The body tables contain 19 genuine X-win exclusions in total. The selected
earlier blocking moves make these exclusions unreachable; the composition
checker verifies this using the absence of a live X four before the next
move. The nine pair tables have no winning exclusions.

Each terminal handoff reserves five planar supports and pairs of distinct
spare cells for the crossing lines. The independent checker solves every
finite planar game by exact minimax and reconstructs the crossing-line
matching. The resulting strategy prevents all later X wins.

## Reproduce the verification

Run from the repository root with Python 3.10 or later:

```sh
python3 ordinary-5x5x5/diagonal_one/verify.py
```

The verifier uses only the Python standard library and the public proof
code in `three_round/verify.py` and `four_round/verify.py`. It is read-only
and does not load discovery programs, native libraries, or search
catalogues. Python assertions must remain enabled.

The final line reports 452 root descriptions, 446 distinct positions,
5,873,740 ordered histories, and a maximum replayed round of 10.

## Files

- `verify.py` checks the complete ordinary strategy composition.
- `verify_post8.py` checks all 21 universal tables and their continuation books.
- `storage.py` strictly reads the compressed certificate files.
- `tables/` contains each JSON table and its coverage array.
- The five top-level compressed JSON files contain the ordinary response
  books and the metadata needed for forced-reply commutation.
- `manifest.json` records file sizes and SHA-256 hashes.

Coverage arrays contain little-endian 32-bit unsigned integers. Ordinary
positive indices select handoff rows; `0xffffffff` marks a genuine X win;
`0xfffffffe` selects a fully quantified later-response book. The verifier
reconstructs and checks every entry's meaning.
