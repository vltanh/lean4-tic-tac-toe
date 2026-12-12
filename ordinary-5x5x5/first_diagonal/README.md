# First unused body diagonal: ordinary continuation through round nine

This package covers the following **6,441 five-round positions**, with X
to move:

\[
X_5=\{1,57,120\}\cup T,\qquad O_5=\{0,4,33,62,91\},
\]

where T is any two-element set outside the fixed occupied cells and
`{31,93,124}`. O can either win or reach a permanent full-board defense by
O9 against every subsequent X move.

This is the continuation where the body diagonal `{0,31,62,93,124}` was
unblocked when O chose O5=0. Cells have index `25*x + 5*y + z`, with each
coordinate in `0..4`. All 109 ordinary five-cell straight lines are winning
lines. The game stops immediately when either player wins.

The empty-board outcome remains open in this project. The broader
two-round position also requires other continuations. These certificates
are independently checked in Python/C++ and are not yet formalized in Lean.

## First reply: O6

Write B={1,57,120}. If X6 makes a live four, O blocks its unique empty
cell. Otherwise, if X6 is 124, O takes the first free cell in the order
122,121,123. In all other cases O takes 124.

The three fixed X marks meet each O5-live line in at most one cell. The
checker verifies that X6 cannot already win, that every X6 four is unique,
and that the prescribed reply leaves no four. When X6 is 124, the only
possible four is on `{120,121,122,123,124}`; the same first-free rule gives
its forced block.

## Normal continuation after O6=124

If X7 makes a four, O7 blocks it. When its line contains one mark of B,
one of 36 complete two-variable tables covers the next X move. When its
line avoids B, one of 295 complete one-variable tables does so. The checker
derives both domains from the 109 lines and verifies every table.

If X7 has no four and already owns 31, O takes the first free cell among
83,5,109. This blocks X's line `{5,31,57,83,109}`. The three complete
[inner-diagonal tables](../inner_diagonal/README.md) cover every X8 reply.
Skipped choices are recorded as additional fixed X marks in the appropriate
table.

If X7 has no four and does not own 31, O7=31. When X already owns 93, every
X8 reply enters the complete [normal eighth-round family](../normal_eight/README.md).
Otherwise O threatens 93 on its body diagonal. X8 cannot win first because
X7 had no four. X8=93 enters the same family; every other X8 permits O8=93
to win immediately.

## X takes 124 before the normal reply

Let F={1,57,120,124}. O6 blocks the edge through 120 by taking the first free
cell among 122,121,123. The skipped choices are X-owned. O normally plays 31
at O7, using one of three complete tables:

| Fixed X beyond F | O6 | O7 | Additional X cells at X8 |
|---|---:|---:|---:|
| None |122|31|4|
|122|121|31|3|
|122 and121|123|31|2|

If X7 takes 31, O instead blocks `{5,31,57,83,109}` by taking the first free
cell among 83,5,109. Five complete O8 families handle the resulting occupied
sets. The remaining case uses the ninth-round continuation below.

If X7 makes a four whose missing cell is y≠31, O7 must be y. Such a case
can occur only when O6=122. For X8 other than31, consult the normal table as
if the two O moves had occurred in the opposite order: virtual O7=31 and
virtual O8=y. The virtual position still contains the four, so any permanent
defense must occupy y. The actual game has already occupied y and plays 31
at O8, reaching exactly the certified occupied sets.

The checker verifies that X cannot win during this exchange: all other
live lines have at most two X marks before X8, and the only missing cell
of the four is already O-owned in the actual game. The sole additional
X8 choice,31, has an explicit certificate in each of48 guarded cases.

### The ninth-round continuation

One collision has fixed X base S={1,31,57,83,120,124} and
O7={0,4,5,33,62,91,122}. After any X8, O takes the first free corner among
24,100,104. At most two additional X marks can occupy these choices, so
one is available.

Every subsequent X9 enters one of three complete O9 tables:

| O8 | Additional fixed X beyond S | Variable X cells at X9 | Table positions |
|---:|---|---:|---:|
|24|None|3|221,815|
|100|24|2|5,995|
|104|24 and100|1|109|

S meets every O7-live line in at most one cell. Thus X8 has no four and
X9 cannot win before O replies. The separate corner checker covers all
1,355,088 ordered X7/X8/X9 histories and connects them to all 227,919 table
positions. Every terminal O9 certificate is independently replayed.

## An earlier four changes O6

If X6 makes a four and its forced block is not 124, O takes that block.
Every other live line then has at most two X marks. X7 cannot win or make
another four.

When X7 is not 124, O7=124 reaches the appropriate two-variable tactical
table. When X7 is 124, O7=122 reaches the preceding edge analysis with O6
and O7 exchanged. Depending on the forced cell, the position belongs to a
normal table, a collision continuation, or one of the 48 guarded cases.
The checker verifies the occupied sets and legal move order explicitly.

## Independent verification

From the repository root, with Python 3.10 or later and a C++20 compiler:

```sh
python3 ordinary-5x5x5/first_diagonal/verify.py
```

The replay checks the shared normal and inner-diagonal families, then all
342 additional tables, all 48 exceptional leaves, and the ninth-round
corner continuation. A standalone C++ program independently generates the
109 lines and verifies all 83,700,795 ordered X5/X6/X7 histories. Equal
occupied sets are grouped only after their history multiplicities and
legal domains have been checked.

Python solves every finite planar support game by exact minimax. A fresh
C++ bulk checker enumerates every table entry and reconstructs every
crossing-line matching. No search library, SAT solver, support catalog,
or stored matching is trusted. The certificate supplies five planar
defenses and disjoint spare pairs for all other surviving lines; these
components give a defense against all future X play.

The new tables contain 7,638,341 nonwinning positions. Only the largest
new table has already-winning X exclusions, exactly 12; the ordinary guards
make them unreachable. The shared families are replayed as dependencies,
including their own checked exclusions.

The main table is stored separately as compressed JSON and a little-endian
32-bit coverage array. `small_tables.tar.gz` contains the other 341 tables
and coverage arrays. The verifier accepts exactly the expected regular
archive members and regenerates their domains from the geometry.
`guards.json.gz` contains the 48 exceptional replies. The manifest records
file sizes and SHA-256 hashes.
