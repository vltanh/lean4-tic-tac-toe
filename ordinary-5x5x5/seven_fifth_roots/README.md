# Seven additional complete fifth-move roots

At O's fifth turn, with

```
O4 = {4,33,62,91},
```

this package supplies an ordinary nonloss strategy from each of these
seven exact X5 positions:

| X5 | First reply |
|---|---:|
|`{0,1,120,121,122}`|24|
|`{0,1,120,121,123}`|24|
|`{0,1,120,122,123}`|24|
|`{1,9,20,104,120}`|0|
|`{1,19,20,104,120}`|0|
|`{1,24,29,100,120}`|0|
|`{1,24,79,100,120}`|0|

Every later legal X choice is covered. O reaches an actual win or a
permanent defensive certificate by **O10**. Coordinates use
`25*x+5*y+z`, with x,y,z in0 through4.

This is a finite certificate composition, not a Lean kernel theorem or
an empty-board solution. It does not change the existing quiet-setup
dispatcher's accepted domain. The completed published
[`initial0_normal`](../initial0_normal/README.md) and
[`normal_six`](../normal_six/README.md) theorems are explicit premises;
no lost or unpublished source table is assumed.

## Three initially owned-0 row roots

The involution

```
G(x,y,z) = (x,4-z,4-y)
```

preserves every winning line and O4. It sends O5=24 to canonical0 and
the three roots to

```
F={19,24,110,115,120}
F={19,24,105,115,120}
F={19,24,105,110,120}.
```

Each F has exactly one live triple, on
`L={100,105,110,115,120}`. Its holes are100 and h, with h=105,110,115
respectively. All other live lines meet F in at most two cells.

The canonical O6 policy is:

| X6 move | O6 | Continuation |
|---|---:|---|
|100|h|Forced-block exchange; one outer collision|
|h|100|Forced-block exchange; one reordered book entry|
|124|100|Complete113-response H7 book|
|Any other legal move|124|Published fixed-X24 normal theorem|

The incidence bound proves that no X6 wins and that only the first two
rows create a four. After either forced block, every other live line has
at most two X6 marks. Thus X7 is nonwinning.

When X7 is not124, actual O7=124 exchanges with the normal source's
uniquely forced virtual O7=h or100. The post-O7 occupied sets are equal;
no extra move is inserted. If X6=h and X7=124, the two X moves commute
into the same H7 book. If X6=100 and X7=124, O7=112 reaches a complete
111-response H8 book. That last fixed board has at most two X marks on
every surviving line, so no following X8 wins before O's reply.

The checker binds all38,985 X6/X7 histories for these three roots:
37,968 direct normal-source routes,672 forced exchanges,339 ordinary
H7-book routes, three reordered H7 routes and three H8 collisions.

## Four roots with a single early-corner interception

The last two roots are the x/y images of the fourth and fifth. This
reflection fixes O4,0,1,120 and124. Each fixed X5 meets every
O4+{0}-live line in at most two cells. After O5=0, every X6 is therefore
nonwinning and has no four.

If X6 does not take124, O6=124 reaches the exact published `normal_six`
domain at every following X7. If X6 takes124, O6=24 in canonical
coordinates reaches one of two complete113-response H7 books. The
reflected reply is104. Replies and every reserved support cell are
transported back to the actual board.

All51,980 X6/X7 histories partition into51,528 normal-source bindings
and452 physical book bindings. No delayed forced-block branch is omitted.

## Data and verification

The archive contains exactly eight finite response books: five H7 books
and three H8 books, with **898** total complete responses. It contains
original planar allocations, not discovery solver caches or precomputed
matching witnesses. Every new response is checked with the published
exact local-game solver and a fresh crossing matching.

From the repository root:

```sh
python3 -B ordinary-5x5x5/seven_fifth_roots/verify.py
```

The default pure-Python gate checks:

* the exact archive member schema and all package/source hashes;
* a fresh construction of all109 winning lines and both coordinate maps;
* all **90,965** actual X6/X7 prefix bindings;
* every complete new response book, including all physical pullbacks;
* actual source adapters and the unified public entry points.

The full later-play quantifier and O10 bound follow from the complete
books and the named, previously proved normal theorems. Interface
examples do not replace those premises. Their existing source files are
hash-bound; this small gate does not repeat their large source replays.
Those remain available through the respective public verifier commands.
The exact-game wrapper and prior resource limit are restored on exit.

To retain a machine-readable report outside the package:

```sh
python3 -B ordinary-5x5x5/seven_fifth_roots/verify.py --report /tmp/seven-fifth-roots.json
```

## Actual response interface

With `ordinary-5x5x5` on Python's module path:

```python
from seven_fifth_roots.strategy import Family, start, advance

family = Family()
o5, node = start(x5)
while node["mode"] == "seven_fifth_roots":
    x_move = ...  # A legal actual X move.
    o_move, node = advance(node, x_move, family)
```

Replies, occupied sets and terminal certificates use actual coordinates.
A `handoff` node supplies the permanent defense; an `OWIN` node contains
an actual O winning line.
