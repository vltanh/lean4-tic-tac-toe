# A sparse proof of the early-91 core routes

The early-91 controller's core and prefix routing checks are now covered by
**185 explicit positions and 27 symbolic priority families**, replacing loops
over **1,007,630 positions**. The explicit positions are 148 core threats,
36 prefix threats, and one already-winning X witness. The same 147
exceptional response books and the same continuation tables are used. Both
reductions are the default implementations in `early91.routing`.

This is a reduction of the routing proof. It neither proves new opening
positions nor removes the separate obligation to replay the continuation
tables. In particular, the empty-board game remains open.

## The logical argument

Let `A` be the fixed X set, `D` the fixed O set, and `V` the unoccupied
cells. Suppose X owns `A union S`, where `S` is any `d`-element subset of
`V`. A live line is a winning line disjoint from `D`.

**Sparse-threat lemma.** Every such X position having at least four marks
on a live line can be generated as follows. Choose a live line `L`, put
`r = max(0, 4 - |L intersect A|)`, choose `r` cells of `L minus A`, and
complete that choice by any `d-r` remaining cells of `V`. Take the union
of the generated positions over all live lines, removing duplicates.

Indeed, a position with four marks on `L` contains an `r`-cell seed of
this form. Conversely, every generated position contains the seed and
therefore has at least four marks on its generating line. Thus positions
outside the generated set have neither a completed line nor a live four.
The conclusion quantifies over all omitted positions; it is not a sample
or a heuristic search cutoff.

**Priority-family lemma.** Suppose O chooses the first unoccupied cell
in a distinct ordered list `q0,...,q(m-1)`, all outside `A union D`.
The family using reply `qi` consists exactly of the positions which
contain `q0,...,q(i-1)` and omit `qi`. These families are disjoint. With
`|S|=d`, the size of family `i` is

`binomial(|V|-i-1, d-i)` for `i <= d`; later branches are empty.

If `m>d`, the families cover every position. If `m<=d`, the only
remaining family contains every priority cell. For the one three-cell
priority list in this application, that remaining family is a single
already-winning X position and is explicitly checked.

**Guarded-line lemma.** If a live line's cells outside the fixed X set
are exactly the priority cells, every legal first-free priority reply
blocks that line. If all priorities are occupied, X already owns the
whole line. Thus that line can be omitted from the sparse threat
generation, provided the exhausted-priority case is accounted for.

For each priority family, the verifier checks once that its fixed X
subset is exactly the named continuation table's fixed X subset and
that its O set is exactly the fixed O set plus the selected reply.
Consequently every position in that family meets the table's occupancy
requirements. Outside the sparse threat set, X has no unguarded live four;
O's priority reply blocks the guarded line. This proves the table-entry
precondition for the entire family at once.

Only the remaining sparse threat set needs individual inspection. The checker
recomputes its completed lines and threat holes. A single hole equal
to the priority reply is blocked immediately; every other hole must
match a fully replayed exceptional response book. Multiple distinct
holes would cause rejection. All 147 exceptions must be used.

## Exact application

Each core fixes four X cells and six O cells, leaving 115 variables.
X adds three cells, giving `binomial(115,3) = 246,905` positions per core.

| Core | Priority families | Threats before guard reduction | Guarded four blocked automatically | Remaining explicit threats | Already-winning X witnesses |
|---|---:|---:|---:|---:|---:|
| force93 | 3 | 385 | 336 | 48 | 1 |
| force124 | 4 | 52 | 4 | 48 | 0 |
| early0 | 4 | 52 | 0 | 52 | 0 |
| **Total** | **11** | **489** | **340** | **148** | **1** |

The force93 guard is `{90,91,92,93,94}`: X already owns 91 and 93,
and O's priorities are 92,94,90. The force124 guard is
`{120,121,122,123,124}`: X already owns 124, and O's priorities are
120,122,123,121. The remaining 148 threat positions contain147 exceptional
book routes and one direct block. Checking the exhausted force93 priority
list supplies the single already-winning witness. The other **740,566
positions** are covered by the lemmas. The full
route counts are unchanged:

| Core | Immediate table routes | Exceptional-book routes | Already-winning exclusions |
|---|---:|---:|---:|
| force93 | 246,856 | 48 | 1 |
| force124 | 246,857 | 48 | 0 |
| early0 | 246,854 | 51 | 0 |

## Prefix reduction: three families and nine lines

Put `B={1,57,91}` and `D={4,31,33,62}`. After the arbitrary fourth and
fifth X moves, O plays 104 if X owns both 0 and 124, plays124 if X owns 0
alone, and plays0 otherwise. Immediately after X6, the entire position
domain is the disjoint union of the following three families:

| O5 set | Fixed X cells | Further X cells | Distinct positions | Ordered X4/X5/X6 histories per position |
|---|---|---:|---:|---:|
| `D union {0}` | `B` | 3 of 117 | 260,130 | 6 |
| `D union {124}` | `B union {0}` | 2 of 116 | 6,670 | 4 |
| `D union {104}` | `B union {0,124}` | 1 of 115 | 115 | 2 |

For the first family, any of the three added X cells can be X6, leaving
two orders for X4/X5. For the second, X5 must already contain0, so either
of the other two added cells can be X6, again leaving two orders. For
the third, X4/X5 are exactly0 and 124 in either order. These constructions
prove both coverage and the multiplicities; no history is discarded.
The weighted total is 1,587,690 histories.

Before O5, every live line meets `B` in at most one cell, so X5 cannot
have won. Every one of the three fixed O5 sets is nonwinning. In the
last two families, their fixed X set meets every live line in at most
one cell; adding two or one cells cannot create a live four. In the
first family only these nine live lines meet `B`:

| Fixed X cell | Live lines containing it |
|---|---|
| 1 | `{1,6,11,16,21}`, `{1,26,51,76,101}` |
| 57 | `{55,56,57,58,59}`, `{7,32,57,82,107}` |
| 91 | `{90,91,92,93,94}`, `{79,83,87,91,95}`, `{76,81,86,91,96}`, `{19,43,67,91,115}`, `{16,41,66,91,116}` |

To make a four on one of these lines, the three variable X cells must
be three of its four remaining cells. Thus only **nine times four =36**
positions need explicit geometry. All omit124. Exactly three contain93;
they come from the first listed line through91. The other33 omit93.
After the unique forced O6 block, the maximum X occupancy of every live
line is at most two. The checker verifies these small incidence claims.

All other positions split into the following families. Each fixed O6
set and core containment is checked once.

| O5 reply | X6 occupancy | Nonthreat positions | O6 reply and continuation |
|---|---|---:|---|
| 0 | Neither93 nor124 | 246,872 | 124; O threatens93, forcing that X7 move or winning |
| 0 | 93, but not124 | 6,552 | 124; every X7 enters force93 |
| 0 | 124, but not93 | 6,555 | 93; every X7 enters force124 |
| 0 | Both93 and 124 | 115 | First free92 or94; paired continuation |
| 124 | Not93 | 6,555 | 93; every X7 enters early0 |
| 124 | 93 | 115 | First free92 or94; paired continuation |
| 104 | Any remaining legal X6 cell | 115 | 20 unless X6=20, when O plays83 |

The first two counts are `binomial(115,3)-33` and
`binomial(115,2)-3`. The other counts follow directly from the fixed-cell
requirements. Their sum plus36 is 266,915. Since these positions have no
live four before O6, adding the O mark preserves that fact and X7 cannot
win before the core controller acts. This also excludes the core's single
already-winning table position along actual ordinary play.

For a paired continuation, X6 owns `B`, a corner `r` in `{0,124}`, and 93.
Only its sixth cell is arbitrary. If it is 92, O6=94; otherwise O6=92.
In the latter case, X6/X7 give two arbitrary distinct cells in 114
available cells, with two orders for each unordered pair. The three
priority families for O7 therefore have sizes
`binomial(113,2)`, `112`, and `1`. In the O6=94 case, X7 gives one cell
in 113, with two priority-family sizes112 and 1. There are five families
for each corner, hence ten in total. Their fixed live-line occupancy
plus the number of arbitrary cells is at most three, so every table
entry is safe without enumerating those arbitrary cells.

For the doublecorner continuation, O5=104 and X6 either equals20 or
differs from 20. If it differs, O6=20 and X6/X7 again supply two unordered
variables, each with two orders. Split on whether83 and 41 are X-owned;
this gives four cases. If83 is absent, O7=83. When41 is also absent,
that reply threatens41 and forces X8=41 or gives O an immediate win.
The maximum X occupancy is at most three before X8, so X cannot win
first. If X6=20, O6=83 and the two cases depend only on whether X7=41.
These six cases are checked against the named table domains, including
the virtual extra X mark in the forced case. Their binomial counts give
all 25,990 corresponding ordered X4/X5/X6/X7 histories.

## The 36 early threats also have a short universal response argument

Of the 36 early-threat positions,32 arise on the eight lines not containing93.
Let `q` be the forced O6 block. Then both 93 and 124 are free. X7=93 enters
the force93 repair after O7=124, and X7=124 enters the force124 repair
after O7=93. For every other X7=p, play O7=93, threatening124.

After O6, X has at most two cells on each live line. Hence X7 has at most
three and X8 has at most four, so X cannot win before O's threatened reply.
If X8 differs from 124, O8 wins there. If X8=124, the resulting X set is

`(X6 union {p}) union {124} = (X6 union {124}) union {p}`.

The O sets also agree with the force124 repair, and the allowed generic
`p` set is exactly that repair book's next-move domain. The verifier checks
the equality of these entire free-cell sets once per early threat. Thus
all 111 generic choices of `p` are covered simultaneously by the already
verified book. This is valid move commutation: the occupancy bound rules
out a win during the exchanged moves, and the O threat forces the delayed
move. It does not assume X follows a preferred order voluntarily.

The other four threats arise on`{90,91,92,93,94}`. If the hole is 93,
O6=93 threatens124, leaving only X7=124 to pass into the force124 core.
In the other three positions X already owns 93. X7 differing from 124
permits O7=124 and enters the corresponding universal table. The single
collision X7=124 is checked explicitly. Again the live occupancy bound
proves safety for all the omitted choices at once.

All branch counts, all small-table counts, and the subsequent X8 win and
handoff counts agree exactly with the original position-by-position loop.

## Scope of the saving

The 179,408,970 histories reported by the broader controller are its
coverage count. The prior prefix checker already aggregates histories
sharing an occupied position and counts many continuations algebraically;
it does not individually visit all 179 million histories. The reductions
above replace the former740,715-position core and 266,915-position prefix
loops while preserving that complete history coverage.

## Reproduction and independent audit

From the repository root:

```sh
python3 -B ordinary-5x5x5/routing_quotient/verify.py
python3 -B ordinary-5x5x5/routing_quotient/verify.py --compare-exhaustive
```

The second command also runs the original exhaustive core loop with the
original literal priority policy, and the original prefix loop. It compares
every returned route count, small-frame count, and later-move count with the
symbolic checker, in addition to the fixed expected core values. The JSON
summary reports measured times. Neither command needs the large archive.

The complete certificate replay remains:

```sh
python3 -B ordinary-5x5x5/early91/verify.py
```

That command still verifies every table certificate and every exceptional
response book before invoking the sparse routing proof. The reduction
does not infer the correctness of those certificates from their names.
