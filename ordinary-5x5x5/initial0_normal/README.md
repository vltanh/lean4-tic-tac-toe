# Canonical fixed-X24 normal continuation

This package proves a conditional ordinary-game continuation from every
nonwinning seventh-move position

```
{19,24,120} ⊆ X7
O6 = {0,4,33,62,91,124}.
```

Cells use `25*x + 5*y + z` in the stated canonical coordinates. The package name records an intended application to an initially-X0-owned prefix; that earlier prefix is not part of this theorem. The fixed24 geometry and exclusions are regenerated directly, without assuming a symmetry to the fixed100 core. The raw domain has 7,160,245 positions; exactly
120 already contain an X line. For all **7,160,125 nonwinning positions**, O
can win or reach a permanent defensive certificate by **O10**. The statement
does not provide the earlier opening that reaches this domain and does not
settle the empty-board game. This is an executable finite proof in Python and
C++20, not a Lean kernel theorem.

## Replies and source families

Write `C={0,4,33,62,91,124}` and `Q=C∪{31}`. The two inner counter cells are
31 and 93. The complete source families are:

| Source | Fixed X cells | O before replying | Nonwinning positions |
|---|---|---|---:|
| Primary H8 | `{19,24,93,120}` | Q | 6,672,754 |
| Companion H8 | `{9,24,93,120}` | Q | 6,672,754 |
| Both-inner H7 | `{19,24,31,93,120}` | C | 6,441 |

Each H8 source has exactly 122 winning exclusions and no double-four
exclusions. The companion is transported by applying the rank permutation
`(0,3,2,1,4)` to all three coordinates. This involution fixes C, exchanges
31 and 93, and sends 19 to 9. It transports both the reply and every reserved
support cell.

If X owns both inner cells, the H7 source gives a direct reply. Otherwise,
O blocks any current four. At a quiet X7, O plays 93 if X owns 31 and plays
31 in the remaining cases. When the other inner cell is free, X must take it
next or O completes the counter line. When it is already X-owned, every next
X move enters the appropriate H8 source directly.

The exact current-four partition is:

| Class | Parents | Continuation |
|---|---:|---|
| Both inner cells X-owned | 3 | Direct H7 source |
| Hole is 31 or 93 | 8 | Block, then use the corresponding source/counter |
| Exactly one inner cell X-owned, outside hole | 754 | Commute the block and the free inner move |
| Neither inner cell X-owned, outside hole | 21,655 | Two-completion delayed counter |

For the one-inner case, all 82,940 noncollision replies have the same final
occupied sets as a source response. The other-inner interception produces
393 distinct actual X8/O7 states; every one has a literal certificate in the
archive. These are checked at their actual positions.

## Why O10 is sufficient

After an outside block with both inner cells free, the two H8 sources give
permanent defenses for both possible endpoint completions. The independent
`delayed_counter.response` adapter maintains those defenses. An endpoint
interception adopts one immediately. A new outside four forces the same
reply in both virtual defenses. At a quiet move, O sets the counter and
adopts its pending defensive response after X blocks it. Virtual O wins are
never accepted as wins on the actual board.

The adapter retains every historical four-X carrier after blocking its
remaining hole. Three distinct such carriers require at least ten X marks
whenever X contains `{19,120}` and O contains `{4,33,62,91}`. The extra
fixed X mark 24 and O marks 0/124 do not weaken this bound.

To prove it, first use the equivalent anchor pair `{1,120}`. Three
four-element subsets on distinct board lines have union of size at least
nine, since distinct lines meet at most once. Equality requires three
distinct pairwise intersections, giving a coplanar triangle. If at most
nine X marks include both anchors, the triangle's plane contains them.
The cross product of two winning-line directions has coordinates of
magnitude at most two. Its dot product with the anchor difference
`(4,4,-1)` vanishes, forcing its normal to be proportional to `(1,-1,0)`.
Thus the plane is `x=y`. Only two complete O4-live carriers remain there,
so a triangle is impossible.

The board automorphism

```
g(x,y,z) = (x,4-z,4-y)
```

preserves O4 and sends `{1,120}` to `{19,120}`. It therefore transports
the bound to this package. The finite geometric check uses only the
**78 pairs of winning-line directions** and the two surviving carriers;
the earlier census of 5,461,512 five-line sets is no longer required.

In the delayed-counter route, the forced O7 block is already the first
historical line. At most one further common block can occur, at X8/O8.
A new four at X9 would give three historical four-lines with only nine
X marks. Hence X9 is quiet: O9 sets the counter, and after the forced X10
endpoint move O10 plays the held permanent-defense reply. An endpoint
interception or refusal finishes sooner. Virtual O wins remain ignored
throughout the Maker–Breaker simulations; only actual O lines terminate
the ordinary game.

## Full verification

From the repository root:

```sh
python3 ordinary-5x5x5/initial0_normal/verify.py
```

The default gate regenerates the geometry and exact winning exclusions,
replays every original local game in **89,786 support rows**, and checks
**13,351,949 source positions** using both exact Hall tests and fresh
crossing-line matchings. It also checks all 393 literal leaves, all source
bindings and retimings, the three-carrier geometry, and the actual reply adapter.
No discovery library or saved matching is used.

The archive contains original masks and little-endian uint32 colex coverage.
It is stored in nine numbered parts of at most 2 MiB. The reader concatenates
those parts in the fixed order and checks the complete archive's length and
SHA256 before parsing it. Its exact member set, lengths and hashes are also
checked. Runtime lookup uses
compact integer arrays rather than Python tuples of millions of integers.
The checker bounds its address space to approximately 512 MiB and restores
the caller's resource limit and exact-game solver afterward.

The source archive and all three source domains are unchanged from this
package's completed full source replay, recorded verbatim in
`source_replay.json`. That report checked all 89,786 original support rows
and all 13,351,949 nonwinning source positions. Its former O12 bound is
superseded by the independent geometric argument above. The strengthened round bound can
be checked separately, without reading the nine archive parts:

```sh
python3 -B ordinary-5x5x5/initial0_normal/verify.py --bound-only
```

This small gate verifies the automorphism, all 78 direction pairs, a literal
two-block history, all 109 next X9 choices in that fixture, and the final
counter's actual move order. It checks the small code-file hashes and binds
the unchanged archive and its parts to the prior full replay by exact SHA256 hashes. It reports
the full source theorem as an explicit dependency, not as a fresh replay.

`--composition-only` additionally checks the source domains and actual
adapter using the archive, but omits the full source coverage replays. The
default gate freshly replays the complete package, including those sources.

## Actual interface

With `ordinary-5x5x5` on the Python import path:

```python
from initial0_normal.strategy import Family, start, advance

family = Family()
o7, node = start(x7, family)
reply, node = advance(node, next_x_move, family)
```

The returned nodes contain actual occupied sets. A `handoff` node supplies
the permanent certificate; `OWIN` is an actual O line. For an earlier
controller that has already played the forced O7 block,
`blocked_start(x7, hole, family)` adopts that exact post-block position
without adding a move. It also handles both-inner and inner-hole cases.

