# Complete endpoint continuation when X already owns31

O has a permanent ordinary defense from every position immediately after
X6 with

\[
X_6=\{1,4,31,57\}\cup T,\qquad O_5=\{0,33,62,91,124\},
\]

where T is any two-element subset of the other 116 legal cells. These are
**6,670 positions**. O reaches a permanent full-board defense by O8 against
every subsequent legal X move.

This closes the early occupation of31 excluded from the
[earlier endpoint continuation](../endpoint_eight/README.md). Together the
two certificates cover all 260,130 positions immediately after X6 with
X's fixed marks `{1,4,57}`, any three additional X marks, and the stated O5.
Earlier occupation of124 is handled by the
[early-124 continuation](../endpoint_early124/README.md). The preceding
interception at0 is covered by the [early-0 controller](../endpoint_zero/README.md).
The [endpoint composition](../endpoint_four/README.md) joins all these cases
into a complete defense from every X4={1,4,57,a}, O3={33,62,91}.
The empty-board outcome remains open.

Cells use the index `25*x + 5*y + z`, with coordinates in `0..4`. All 109
ordinary five-cell straight lines are winning lines. These certificates are
independently checked in Python/C++ and are not yet formalized in Lean.

## The sixth reply

Write B={1,4,31,57}. The only O5-live line containing more than one mark of B
is `{5,31,57,83,109}`. O6 takes the first free cell in the order **83,5,109**.

At most two additional X marks are present, so a choice is always available.
If X6 has made a four, it must be on this line, and the selected reply blocks
its unique remaining cell. X6 cannot already have won.

If an earlier choice is unavailable, it is X-owned and becomes part of the
fixed X base for the appropriate continuation. After O6, each live line
contains at most one fixed X mark. The verifier checks these incidence
statements directly against all 109 lines.

## The seventh reply and complete O8 families

If X7 creates no four, O7 takes the first free cell in the order
**120,24,104,100**. The nine complete tables below cover every X8 reply.
Skipped choices are included among the fixed X marks.

| O6 | Preferred O7 | Additional fixed X beyond B | Variable X cells at X8 | Entries |
|---:|---:|---|---:|---:|
|83|120|None|4|6,672,865|
|83|24|120|3|234,136|
|83|104|120,24|2|6,216|
|83|100|120,24,104|1|111|
|5|120|83|3|234,136|
|5|24|83,120|2|6,216|
|5|104|83,120,24|1|111|
|109|120|83,5|2|6,216|
|109|24|83,5,120|1|111|

The tables contain **7,160,118 nonwinning positions**. The largest table
also contains 11 genuine already-winning X exclusions. Because X7 had no
live four in this part of the strategy, X8 cannot be one of those exclusions.

## A four forces a different O7

There are exactly 44 seventh-move occupied sets with a live X four. All occur
after O6=83. Each has only one missing cell, y, and O must play O7=y.
Every other live line has at most two X marks before X8, so X8 cannot win
before O responds.

After seeing X8, choose a free preferred cell q from 120,24,104,100 and
consult the corresponding table as if O7 had been q. This virtual move is
used only to select a certificate; the actual O7 was already y.

- If q=y, the occupied sets already agree. Follow the table's O8 reply.
- If q differs from y, the virtual position still contains the unblocked
  X four. Its permanent-defense certificate must occupy y at O8. The actual
  game instead plays q at O8. Both orders reach exactly the same occupied
  sets, and therefore the same checked permanent defense.

The verifier checks every actual X8 choice, the selected table token, its
required reply, legal move order, and equality of the final occupied sets.
In these forced cases, a free preferred cell always exists. This includes
X8 occupying a preferred cell that would otherwise have been used at O7.

## Independent verification

Run from the repository root with Python 3.10 or later and a C++20 compiler:

```sh
python3 ordinary-5x5x5/endpoint_inner/verify.py
```

The replay checks all nine complete tables. Python solves their local games
by exact minimax; the independent C++ bulk verifier reconstructs a matching
of disjoint spare pairs for every remaining crossing line at every entry.
These components prevent X from completing any line in all later play.
No discovery program, SAT solver, stored matching, or support catalog is
trusted.

The controller then covers all **753,710 X6/X7 histories** from the 6,670
starting positions. The 44 forced occupied sets represent 132 histories,
each with 111 X8 choices: all **14,652 later histories** are checked
explicitly. Other histories enter a complete universal table after a
checked no-four guard.

`tables.tar.gz` contains exactly nine JSON tables and nine little-endian
32-bit coverage arrays. Positive coverage tokens select a support row;
`0xffffffff` marks a genuine X win. Zero tokens are rejected. The verifier
regenerates every domain and exclusion from the board geometry. The manifest
records the exact file sizes and SHA-256 hashes.
