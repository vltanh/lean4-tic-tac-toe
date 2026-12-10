# Larger fixed-X100 normal continuation

This package proves a conditional ordinary-game continuation from every
nonwinning seventh-move position

```
{19,100,120} ⊆ X7
O6 = {0,4,33,62,91,124}.
```

Cells use `25*x + 5*y + z`. The raw domain has 7,160,245 positions; exactly
120 already contain an X line. For all **7,160,125 nonwinning positions**, O
can win or reach a permanent defensive certificate by **O12**. The statement
does not provide the earlier opening that reaches this domain and does not
settle the empty-board game. This is an executable finite proof in Python and
C++20, not a Lean kernel theorem.

## Replies and source families

Write `C={0,4,33,62,91,124}` and `Q=C∪{31}`. The two inner counter cells are
31 and 93. The complete source families are:

| Source | Fixed X cells | O before replying | Nonwinning positions |
|---|---|---|---:|
| Primary H8 | `{19,93,100,120}` | Q | 6,672,754 |
| Companion H8 | `{9,93,100,120}` | Q | 6,672,754 |
| Both-inner H7 | `{19,31,93,100,120}` | C | 6,441 |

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

## Why O12 is sufficient

After an outside block with both inner cells free, the two H8 sources give
permanent defenses for both possible endpoint completions. The independent
`delayed_counter.response` adapter maintains those defenses. An endpoint
interception adopts one immediately. A new outside four forces the same
reply in both virtual defenses. At a quiet move, O sets the counter and
adopts its pending defensive response after X blocks it. Virtual O wins are
never accepted as wins on the actual board.

The adapter stores every historical outside four-line and its O hole. Each
later line avoids earlier holes because it was live. A new hole cannot lie
on an earlier line, whose five cells were already occupied. Thus the holes
are private among the selected lines.

A checked board automorphism sends the prohibited set `Q∪{93}` to the
prohibited set in `delayed_counter/five_blocks.cpp`. A fresh census of all
**5,461,512** five-line sets proves that five such historical fours require
at least twelve X marks. Including the initial block, a fifth block at X11
is therefore impossible. There can be at most three additional common
blocks; the final counter, if needed, finishes at O12.

## Full verification

From the repository root:

```sh
python3 ordinary-5x5x5/alternate_corner_normal/verify.py
```

The default gate regenerates the geometry and exact winning exclusions,
replays every original local game in **78,251 support rows**, and checks
**13,351,949 source positions** using both exact Hall tests and fresh
crossing-line matchings. It also checks all 393 literal leaves, all source
bindings and retimings, the five-block census, and the actual reply adapter.
No discovery library or saved matching is used.

The archive contains original masks and little-endian uint32 colex coverage.
It is stored in nine numbered parts of at most 2 MiB. The reader concatenates
those parts in the fixed order and checks the complete archive's length and
SHA256 before parsing it. Its exact member set, lengths and hashes are also
checked. Runtime lookup uses
compact integer arrays rather than Python tuples of millions of integers.
The checker bounds its address space to approximately 512 MiB and restores
the caller's resource limit and exact-game solver afterward.

`--composition-only` omits the complete source coverage replays and reports
an explicitly partial result. Only the default full gate establishes the
complete copied package.

## Actual interface

With `ordinary-5x5x5` on the Python import path:

```python
from alternate_corner_normal.strategy import Family, start, advance

family = Family()
o7, node = start(x7, family)
reply, node = advance(node, next_x_move, family)
```

The returned nodes contain actual occupied sets. A `handoff` node supplies
the permanent certificate; `OWIN` is an actual O line. For an earlier
controller that has already played the forced O7 block,
`blocked_start(x7, hole, family)` adopts that exact post-block position
without adding a move. It also handles both-inner and inner-hole cases.
