# Complete defense against the exceptional fourth move 31

This package gives O a nonlosing ordinary strategy from the position
immediately after X4

\[
X_4=\{1,31,57,91\},\qquad O_3=\{4,33,62\}.
\]

O plays **O4=83**. Every subsequent legal X choice is covered, and O wins
or establishes a permanent full-board defense by O9. This is the exceptional
fourth move that prevents the usual O4=31 reply after the early interception
X3=91.

Cells use `25*x + 5*y + z`, with coordinates in `0..4`. All 109 ordinary
five-cell straight lines are winning lines. The empty-board outcome remains
open. This finite certificate is independently checked in Python/C++ and
is not yet formalized in Lean.

## First two replies

Write B={1,31,57,91}. O4=83 blocks the pair 31/57 on
`{5,31,57,83,109}` and occupies a useful body-diagonal cell before X can
intercept it. The remaining live triple lies on `{1,31,61,91,121}`.
X5 cannot already win. O5 takes 61, except that X5=61 forces O5=121.
This also blocks the four when X5=121.

After the selected O5, every live line meets the fixed X base in at most
one cell. The base is B in the normal branch, and B∪{61} in the exception.
O6 takes the first free cell in the order **20,104,41**. A free choice always
exists, and X6 cannot win or make a four before this reply.

## The body counter and complete tables

O already owns 62 and 83 on `{20,41,62,83,104}`. If X7 makes no four, O fills
a remaining free cell of `{20,41,104}`, preferring 41, then 104, then 20.

If X owns none of these three cells, O6=20 and O7=41 threaten 104. X8=104
enters a complete table; every other X8 permits O8=104 to win. The absence
of a four at X7 rules out an earlier X win.

If X already owns one of the three cells, its fixed inclusion selects the
corresponding complete O8 table. If X owns two, O6 occupies the third;
O7 instead takes 0, or 124 if 0 is X-owned. Complete collision tables handle
every subsequent X8 move.

The fifteen universal tables contain **740,368 nonwinning positions**:

| O5 | Family | Tables | Variable X cells at X8 | Nonwinning entries |
|---:|---|---:|---:|---:|
|61|One X body cell; O owns the other two|3|3|702,406|
|61|Two X body cells; O7=0|3|2|18,648|
|61|Two X body cells and X owns 0; O7=124|3|1|333|
|121|X owns 61 and one body cell|3|2|18,648|
|121|X owns 61 and two body cells; O7=0|3|1|333|

Only the normal fixed-X41 table has genuine X-win exclusions, exactly two.
The ordinary guards make them unreachable. `domains.py` specifies every
fixed occupied set and regenerates the complete variable universes.

There are **740,319 direct eighth-round certificates**. Three entries in
the normal X41/X104 collision table instead have complete ninth-round
books, each checking all 109 next X moves. Their variable pairs are
{26,36}, {26,46}, and {36,46}; O8 blocks the missing cell of
{26,31,36,41,46}. These books also apply when the two preceding O moves
are played in the opposite order, because the final occupied sets agree.
The normal fixed-X20 table has **46 further ninth-round books**, one for
each remaining forced-four position. Every one of the 49 books checks all
109 legal X9 replies, for 5,341 explicitly stored terminal responses.

The 46 books were constructed from the complete quiet portion of the same
table. Its fixed X base {1,20,31,57,91} is independent on every live line,
so all three variable X marks belong to the threatened line. After O8
blocks its hole, replacing one of those three marks by any legal X9 mark
produces a quiet virtual X8 position. A suitable checked virtual response
then gives the actual O9 reply by commuting the two O moves. The package
stores the final actual replies and certificates, and its public verifier
checks them directly; it does not rely on the construction or its search.

## Early fours and the delayed counter

There are exactly **44** seventh-move occupied sets with a live X four.
All occur after normal O5=61 and O6=20. Each has a unique missing cell y,
which O7 must occupy. Every other surviving line then has at most two X
marks, preventing an immediate X win and allowing the following replies.

Two sets have y=41. The forced O7 is already the normal body-counter move,
so O threatens 104 and uses the normal table if X takes it.

Six sets already contain X41. After actual O7=y, the verifier selects a
virtual seventh move from the appropriate normal or collision table.
That virtual position still has X's four, so its checked O8 reply must be y.
The actual game instead plays the virtual seventh move at O8. The final
occupied sets are identical. This is checked for every actual X8 choice.

The remaining **36 sets** require a delayed counter. Consult the table for
virtual O7=41 and virtual X8=104. Its checked reply is necessarily O8=y.
In the actual game O7 has already been y:

- X8=104 permits actual O8=41, reaching the certified position immediately.
- X8=41 uses the opposite body-cell table and actual O8=104.
- For any other X8=r, actual O8=41 threatens 104. Before this counter, every
  surviving X line has at most three marks, so X9 cannot win first. If X9
  is not 104, O9=104 wins. If X9=104, the occupied sets equal the certified
  virtual position with the extra X mark r. Its permanent defensive
  components provide the actual O9 response.

The checker constructs these last responses with the independent
`three_round/lift_response.py` implementation. It verifies the actual
occupied sets, legal O replies, residual planar games, and disjoint
crossing-line matchings. The virtual moves are a certificate lookup;
the actual reply never depends on an unplayed future X move.

## Independent replay

From the repository root, with Python 3.10 or later and a C++20 compiler:

```sh
python 3 ordinary-5x 5x 5/early 91_exception/verify.py
```

The replay checks every table entry, all local games, all fresh crossing-line
matchings, and the two genuine X-win exclusions. It then checks all
**1,520,415 X5/X6/X7 histories** from the original fourth-move position.
The 44 forced occupied sets represent 264 histories. The six already-X41
sets account for 3,996 explicit X8 histories; the 36 delayed-counter sets
account for 23,976, of which 23,544 use the constructed component response.

The archive contains fifteen JSON tables, their little-endian 32-bit
coverage arrays, and the 49 later books. Positive tokens select support
rows; `0xffffffff` marks a genuine X win. The 49 zero tokens must match
the exact independently checked later-book keys. Every other missing entry
is rejected. The manifest records all file sizes and SHA-256 hashes. No
discovery library, SAT solver, support catalog, or stored matching is trusted.
