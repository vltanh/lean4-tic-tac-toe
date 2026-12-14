# Four complete defenses at the outer square fork

The four positions below have complete permanent defenses at **O7**.  This
is a small part of the pending outer source, not a solution of that source
or of the empty-board game.

Use cell index `25*x+5*y+z` and put

```
B  = {19,20,24,120,124}
O6 = {0,4,33,62,91,100}.
```

For each of

```
X7 = B + {46,48},  B + {46,96},  B + {48,98},  B + {96,98},
```

**O7=72** establishes a permanent Maker–Breaker defense.  Each literal
certificate consists of five planar support masks.  The reader solves the
small local games exactly and independently finds disjoint response pairs
on all surviving crossing lines.  No optimizer, support archive, or saved
crossing matching is needed for this theorem.

## Why there are exactly four quiet forks in this square family

Allow two arbitrary further X marks after B, with O6 fixed as above.  There
are `choose(114,2)=6,441` such positions.

The plane `y=4` contains the four X corners `{20,24,120,124}` and no O mark.
The fifth fixed X mark, 19, is outside that plane.  Exactly six O6-live
carriers contain two fixed X marks: the four sides and two diagonals of
this square.  Every other live carrier contains at most one fixed X mark.
These assertions are checked directly against the 109 geometric lines.

A live triple outside the plane must therefore use **both** additional X
marks.  Two distinct outside triples would share those two marks, which
distinct straight lines cannot do.  A mixed pair of an outside triple and
a planar triple cannot meet at an empty cell: the planar triple requires
an additional X mark in the plane, and the outside triple already contains
that mark as its unique intersection with the plane.

Consequently, any empty fork site must be the intersection of two of the
six planar carriers.  Their sides meet each other and the diagonals only
at the already-owned corners.  The two diagonals alone meet at a free
candidate, the face center `72=(2,4,2)`:

```
{20,46,72,98,124},   {24,48,72,96,120}.
```

Both are triples precisely when the two additional marks select one of
`{46,98}` and one of `{48,96}`.  These are the four positions proved here.
If X already owns 72, that intersection is not an empty fork site.

The same geometry classifies the current fours.  Each uses two of the
three noncorner cells of one of the six carriers, giving exactly
`6*choose(3,2)=18` positions with a unique forced block.  No X7 position
already wins, because every live carrier contains at most two fixed and
two additional marks.  Thus the square family has 6,423 quiet positions,
of which exactly four have an empty fork site.  This classification uses
six carriers and their fifteen pairs, rather than replaying 6,441 boards.
The [eighteen fours now have their own complete defenses](initial0_outer_forced.md).
This four-fork certificate alone does not defend the other 6,419 quiet positions.

## A small planar construction that frees two reserved cells

The six row and column targets of a 3×3 square admit a nine-cell
Maker–Breaker defense.  Diagonals are not targets in this local game.

Independent permutations of rows and columns send the first X move to
cell 0 in row-major numbering.  O answers at cell 1.  The following seven
leaves prescribe the next reply and disjoint pairs protecting every
remaining row or column:

| Second X move | Second O reply | Remaining pairs |
|---:|---:|---|
| 2 | 5 | `{3,6}`, `{7,8}` |
| 3 | 6 | `{4,5}`, `{2,8}` |
| 4 | 3 | `{6,7}`, `{2,5}` |
| 5 | 3 | `{6,7}`, `{2,8}` |
| 6 | 3 | `{7,8}`, `{2,5}` |
| 7 | 6 | `{3,4}`, `{2,8}` |
| 8 | 6 | `{3,4}`, `{2,5}` |

Each pair consists of free cells, and every target either already
contains O or contains one of these pairs.  Responding with the mate of
the first X mark in a pair completes the defense.  The checker verifies
all 63 actual first/second X histories under the stated normalization.

This yields a useful local allocation on a 5×5 plane.  Choose three live
rows and three live columns, reserve their nine intersections, and use
the preceding strategy there.  For every other live line, reserve a
disjoint pair outside the core.  The components use disjoint cells, so
their defensive strategies compose.

For the fork reply O7=72, this gives **29 eleven-cell allocations** in the
`x=0` plane, where local X is `{19,20,24}` and local O is `{0,4}`.  It gives
**40 eleven-cell allocations** in the `x=2` plane, where local O is
`{12,22}` and there is no local X mark in the four fork roots.  These
patterns each have seven surviving axis targets.  A 3×3 core handles six
and one disjoint pair handles the seventh.  This supplies smaller supports
than the old transported pools without solving a new local minimax game.
It is a sufficient construction; no minimum-size claim is made.

## Actual policies and checks

The accompanying [Python reader](initial0_outer_forks.py) exposes
`start(x7)`, which returns O7=72 and a full component policy for one of the
four roots.  `advance(state, xp)` accepts an arbitrary later legal X move
and returns O's reply.  It stops only for an actual O win or board
exhaustion; otherwise the permanent component defense remains available.

The independent gate checks the four complete certificates and **all
444 actual next-X replies**.  The generic component-strategy induction
then covers all later play.  It also checks one separate literal example,
`X7=B+{2,5}`, defended permanently by O7=23.  This example validates use of
the row reply when X already owns 20 and is not a universal row-reply book.

Run from the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/initial0_outer_forks.py
```

These are independently checked Python certificates and explicit
mathematical arguments, not Lean formalizations.  The complete 6,441-root
square family, the broader fixed-X24 outer source, and their earlier
opening obligations remain separate.
