# A sharp planar handicap theorem, proved by hand

**General theorem.** For every integer n >= 5, give Maker at most 2n-4
cells of an n by n square, with no completed row, column or full diagonal.
Give Breaker no cells and let Breaker move next. Breaker can prevent
Maker from ever winning and establish disjoint defensive pairs by its
third reply. The bound is sharp: 2n-3 nonwinning preclaims can already
force a Maker win.

We prove the exceptional five-square base case first, then the uniform
extension to all larger squares. This is an auxiliary planar result for
the five-cube project; the whole three-dimensional game remains unresolved.

## The five-square base case

**Theorem.** Give Maker any six distinct cells of a 5 by 5 square, with no
completed row, column, or diagonal. Give Breaker no cells and let Breaker
move next. Breaker can prevent Maker from ever completing a winning line.
Disjoint defensive pairs can be established by Breaker's third move.

The number six is sharp: seven nonwinning preclaims can already give two
four-cell threats with different missing cells. For example, with cell
numbering `5*row+column`, Maker's set

`{0,1,2,3,5,10,15}`

threatens both 4 and 20. Breaker cannot stop both.

This is a hand proof. Computer exploration suggested the strategy, but
no enumeration or certificate is used as a premise. The winning lines
are the five rows, five columns and two full diagonals. The proof applies
under Maker--Breaker rules and therefore also prevents an X win under
ordinary rules. No literature-novelty claim is made.

This is a permanent **two-dimensional slice** result. It adds no completed
opening to the five-cube inventory and does not resolve the empty-board
5 by 5 by 5 game.

## Pairing criterion and geometric bounds

A line is live if it contains no Breaker mark. A diagonal cell is a cell
on either of the two full diagonals. All prescribed moves are to free cells.

Every live line is assigned two distinct free cells, with all assigned
pairs disjoint. Breaker then responds to the first Maker move in a pair
by taking its mate. This permanently prevents completion of every live
line. Hall's theorem supplies such pairs exactly when every subfamily of
k live lines has at least 2k free cells in its union.

Formally, duplicate each line twice and match those copies to their free
cells. Every set of duplicate vertices has the same neighborhood as its
underlying lines and contains at most twice as many vertices, so the
stated condition is sufficient for Hall's theorem.

If Breaker owns a diagonal cell, the live family has at most four rows,
four columns, and one diagonal. For r rows, c columns, and d diagonals,
write m=r+c and k=m+d, where d is 0 or 1. The union U satisfies

\[
|U|\ge5m-rc+d\max(0,5-m). \tag{1}
\]

The row-column union has exactly `5m-rc` cells, and those rows and columns
cover at most m cells of the diagonal. In particular:

* For k>=3, `|U| >= 2k+6`.
* If r+c<=7, the stronger `|U| >= 2k+7` holds for k>=3, except possibly
  when the family is one row, one column, and one diagonal.
* For that exceptional three-line family, `|U|>=12`.

For completeness, subtracting 2k from (1) and using `rc<=floor(m*m/4)`
gives the following scalar lower bounds. For d=0 and m=3,...,8 they are
`7,8,9,9,9,8`. For d=1 and m=2,...,8 they are
`6,7,7,7,7,7,6`. At m=2, parallel rows or columns give the improved bound
7, leaving only the stated row-column-diagonal exception.

Call a pair of live lines an **open fork pair** if each contains exactly
three Maker marks and their intersection is a free cell. These are
precisely the pairs of current triples that could become two fours on
Maker's next move.

### Lemma A: six marks after a diagonal block

If Maker has at most six marks, Breaker owns a diagonal cell, no live
line contains four Maker marks, and there is no open fork pair, then
disjoint defensive pairs exist.

For k=1, at least two cells are free. For k=2, parallel lines have ten
cells in their union and therefore at least four free cells. Intersecting
lines have nine cells. Unless both are triples, their union contains at
most five Maker marks. If both are triples, their intersection is
Maker-owned, since it is neither free nor Breaker-owned; again their
union contains only five Maker marks. Thus at least four cells are free.
For k>=3, (1) gives `2k+6` cells; deleting at most six Maker marks proves
Hall's condition. Live lines contain no Breaker marks.

### Lemma B: seven marks after an off-diagonal and a diagonal block

Suppose Breaker owns an off-diagonal cell p and a diagonal cell q.
These two marks block at least three different rows and columns in
total, because distinct cells can share at most one row or column.
Thus the total number of live rows and columns is at most seven.

Suppose Maker has seven marks and either of the following descriptions:

1. Four Maker marks lie on one of the axis lines blocked by p, and
   three lie outside that line; no remaining live line has four marks.
2. Six Maker marks consist of three on p's row and three on p's column,
   and the seventh mark is arbitrary.

Then disjoint defensive pairs exist.

For description 1, two live triples meeting at a free cell would have
disjoint Maker subsets. Each would need at least two of the three marks
outside the blocked axis, which is impossible. Thus there is no open
fork pair. For description 2, every live axis contains at most two Maker
marks, and only one diagonal is live; once again no open fork pair is
possible and no line has four marks. Consequently k=1 and k=2 satisfy
Hall by the reasoning of Lemma A. In particular, two parallel lines
contain at most six Maker marks between them and have ten cells in
their union; this uses the per-line bound, not the total of seven marks.

For k>=3, the stronger union bound `2k+7` handles every subfamily except
one row, one column, and one diagonal. In that exception, under
description 1 the union contains at most two of the four Maker marks on
the blocked axis, plus the three outside it. Under description 2 it
contains at most two of the old Maker marks on p's row, at most two on
p's column, and the seventh mark. Thus in either description the union
contains at most five Maker marks. Its at least twelve cells leave at
least seven free, more than the six required.

### Lemma C: the filled-cross continuation

Suppose one row and one column are completely occupied, their intersection
belongs to Maker, seven of their nine cells belong to Maker, and the
other two belong to Breaker. Assume both Breaker marks are off-diagonal.
Assume these are all the marks currently on the board. Also assume that
one Breaker mark lies on the row outside the column, and the other on
the column outside the row. Thus each filled axis is blocked and neither
is a completed Maker line.
After any next Maker move, Breaker can take any free diagonal cell and
establish disjoint defensive pairs.

The next Maker move is outside the filled cross. Each other winning line
previously contained at most two Maker marks, so this move cannot win
or even make a four. A diagonal cell is free: there are nine such cells,
at most eight Maker marks, and the two old Breaker marks are off-diagonal.

Remove the filled row and column, leaving a 4 by 4 array. Within this
array there is just one Maker mark from the new move. The two old Breaker
marks block an additional row and column respectively, so at most three
rows and three columns remain live. Breaker's new diagonal move leaves
at most one live diagonal.

For r live rows and c live columns in this 4 by 4 array, their union has
`4(r+c)-rc` cells. It contains no Breaker mark and at most the one new
Maker mark. For m=r+c>=2 and 0<=r,c<=3,

\[
4m-rc-1\ge2(m+1),
\]

because `2m-rc>=3`. Thus those rows and columns alone provide enough free
cells even if one live diagonal is added to the subfamily. For a single
axis, at least three cells are free. A surviving diagonal contains at
least three cells of the 4 by 4 array, hence at least two free cells.
One axis together with one diagonal has at least `4+3-1-1=5` free cells,
again enough. Hall proves the lemma.

## The strategy

### Case 1: there is no four-cell threat initially

If there is no open fork pair, take any free diagonal cell and apply
Lemma A. At least three diagonal cells are free.

Otherwise let R,S be an open fork pair, with free intersection v. Their
two disjoint triples use all six Maker marks. There is no third triple:
three selected marks on another carrier would include at least two from
R or S, contradicting the fact that distinct carriers meet at most once.
Breaker takes v, blocking both triples.

If v lies on a diagonal, Lemma A applies immediately. Otherwise R and S
are a row and a column. After Maker's next move, live axes contain at
most two Maker marks and diagonals at most three, so Maker cannot win.
Take any free diagonal cell and apply Lemma B, description 2.

### Case 2: there is a four-cell threat initially

There is exactly one such carrier L: two distinct four-subsets would
need at least seven Maker marks. Breaker takes its missing cell p.
Every other carrier now contains at most three Maker marks, and at most
one carrier can contain three: any such carrier must contain both Maker
marks outside L.

If p is diagonal, Lemma A applies. Otherwise L is an axis line.
After Maker's next move there are four Maker marks on L and three
outside it. Maker cannot have won on this move, and at most one live
carrier M can be a four: each such carrier would have to contain all
three off-L marks, so two are impossible.

If no four exists, take any free diagonal cell and apply Lemma B,
description 1. If a four M exists, take its missing cell q. If q is
diagonal, the same lemma applies to the remaining live lines.

It remains that p and q are both off-diagonal. Then L and M are axis
lines. They meet at a Maker cell, since M contains three off-L marks and
one mark on L. Thus they are a perpendicular row and column. Both lines
are now full: their union consists of the seven Maker marks and the two
Breaker marks. The marks p and q lie on different arms of this cross:
their intersection is Maker-owned. Lemma C handles the next Maker move
and supplies a permanent pairing on Breaker's third move.

Every branch reaches the pairing defense in at most three local Breaker
moves. This completes the proof.

## Extension to every n >= 6

Assume n >= 6 throughout this section.


After Breaker claims a diagonal cell, at most n−1 rows, n−1 columns
and one diagonal remain live. For r rows, c columns and d diagonals,
where d∈{0,1}, write m=r+c and k=m+d. Their union U satisfies

\[
|U|\ge nm-rc+d\max(0,n-m).
\]

For every k≥3 this implies

\[
|U|\ge2k+3n-9\ge2k+(2n-3).                 \tag{*}
\]

Here is the scalar verification. Replace rc by m²/4. For d=0, the
resulting excess over 2k is `(n−2)m−m²/4`, concave on
`3≤m≤2n−2`. Its endpoint values are `3n−33/4` and
`(n−1)(n−3)`, both at least `3n−9` for n≥5.
For d=1, the excess is
`(n−2)m−m²/4−2+max(0,n−m)`, concave separately on
`[2,n]` and `[n,2n−2]`. At 2, n and 2n−2 its values are
`3n−9`, `3n²/4−2n−2` and `(n−1)(n−3)−2`.
Subtracting `3n−9` from the latter two gives
`(3n−14)(n−2)/4` and `(n−5)(n−2)`, respectively.
The final inequality in (*) uses n≥6.

Call a line with n−1 Maker marks a **threat**, and one with n−2
Maker marks a **near-threat**. Call two near-threats meeting at a
free cell an **open pair**.

If Breaker owns a diagonal cell, Maker has at most 2n−3 marks, every
live line contains at most n−2 Maker marks, and there is no open pair,
Hall gives defensive pairs.
A singleton line has at least two free cells. Two parallel lines have
at least four, since each contains at most n−2 Maker marks. Two
intersecting lines contain at most 2n−5 Maker marks: either one is
not a near-threat, or both are and their intersection must be
Maker-owned. Their union therefore also has at least four free cells.
For k≥3, (*) absorbs all Maker marks. Matching two copies of each
live line to free cells supplies the pairs.

### Strategy for the larger square

**No initial threat.** If no open pair exists, take any free diagonal
cell and apply the criterion. At least three diagonal cells are free.
Otherwise the two near-threats of an open pair use all 2n−4 Maker
marks, split into disjoint sets. Take their free intersection v.
Every other line contains at most two old Maker marks. If v is
diagonal, apply the criterion immediately. Otherwise the blocked
lines are a row and a column. After Maker's next move, other axes
contain at most two Maker marks and diagonals at most three. Since
n≥6, neither a threat nor an open pair exists. Take a free diagonal
cell and apply the criterion on Breaker's second reply.

**An initial threat L.** It is unique: two threats would need at least
2n−3 Maker marks. Block its missing cell p. There are at most n−3
Maker marks outside L. Every other live line contains at most n−2
Maker marks, and at most one is a near-threat: it would have to
contain all n−3 outside marks. If p is diagonal, apply the criterion.

Otherwise L is an axis. After the next Maker move there are at most
n−2 marks outside L, and Maker cannot yet have won. Any new threat
must contain all those n−2 outside marks, so at most one exists.
Also two near-threats cannot meet freely: their disjoint Maker subsets
would require at least `2(n−3)>n−2` marks outside L.

If no threat exists, take a free diagonal cell and apply the criterion.
If a threat M exists, block its missing cell q. A diagonal q again
permits the criterion. If both p and q are off-diagonal, L and M are
perpendicular axes meeting at a Maker cell. Their filled cross consists
of 2n−3 Maker marks and the two Breaker marks, one on each arm.

After Maker's next move, take a free diagonal cell. This move is safe:
every other line had at most two Maker marks and now has at most three.
A diagonal cell remains free because Maker has only 2n−2 marks and
the old Breaker marks are off both diagonals.

Remove the filled cross. The remaining `(n−1)×(n−1)` array contains
only the one new Maker mark. At most n−2 rows, n−2 columns and one
diagonal remain live. For r rows and c columns, m=r+c≥2,

\[
(n-1)m-rc-1\ge2(m+1),
\]

because `(n−3)m−rc≥3` for `r,c≤n−2`, n≥5. If r or c is zero,
this is immediate. Otherwise the minimum of this bilinear expression
on `1≤r,c≤n−2` is at a corner, where it is at least
`min(2n−7,(n−2)(n−4))≥3`. Thus the axes alone
supply enough free cells even when a diagonal is included. A singleton
axis has at least n−2 free cells; a diagonal trace at least n−3.
One axis plus a diagonal has at least `2n−5` free cells. Hall supplies
the permanent pairs on Breaker's third reply.

### Sharpness of the general bound

Preclaim `(0,j)` for `0≤j≤n−2` and `(i,0)` for `1≤i≤n−2`.
These 2n−3 marks complete no line but threaten both `(0,n−1)` and
`(n−1,0)`. One reply cannot block both.

The theorem assumes a nonterminal position. It does not permit blindly
skipping 2n−5 replies during ordinary play: Maker might complete a line
before the intended handoff. Nor does a planar pairing by itself protect
transverse lines in a cube.


## Smaller initial sets and existing Breaker marks

The n >= 6 proof already permits smaller initial sets. For n=5, the
same conclusion follows directly without hypothetical added marks.

With at most five marks and no four, there is no open fork pair, which
would require six distinct Maker marks. A diagonal reply and Lemma A
give a pairing. If there is a four, block its gap. A diagonal gap again
gives a pairing. After an off-diagonal gap, the next Maker move leaves
at most six marks and at most one triple: every triple must contain both
off-carrier marks when there are two. Take a free diagonal cell and use
Lemma A. With fewer off-carrier marks the same bounds only improve.

Existing Breaker marks also help. Simulate the proved strategy with any
extra Breaker marks initially omitted. Record each prescribed reply,
play it if free, and otherwise spend the real move anywhere legal.
Every recorded Breaker mark is real and every real Maker move remains
legal in the record. After the pairs are established, an already
Breaker-owned mate means its pair is already protected. Moves outside
the pairs may be answered anywhere, and an exhausted board needs no
further response.

## Exactly which local replies may be delayed

Starting with an empty 5 by 5 slice, Breaker may spend its first three local
responses elsewhere. It may also delay the fourth and fifth local
responses whenever the corresponding local position contains no live
four. At each of those stages, absence of a live four prevents Maker
from completing a line on the very next local move. If a live four
appears, block its hole at once and start the proved local continuation.
If six local Maker marks are reached without an earlier intervention,
the main theorem supplies the continuation from there.

The unconditional reserve is therefore **three** responses. Up to five
may be delayed under the stated no-live-four condition. This does not
authorize five arbitrary skipped replies: five collinear Maker moves
would end the game before the six-mark theorem could be invoked.
Once the local policy starts, its subsequent required replies must be
respected. Delayed responses become available only when Maker actually
visits that slice; they cannot be spent in advance.

## Why the cube still needs a global invariant

Local waiting time does not itself defend lines crossing slices. Use
cube coordinates in {0,1,2,3,4} and slice by z. Let X have

\[
(0,0,1),(1,0,1),(0,0,2),(2,0,2),(0,0,3),(3,0,3).
\]

There are only two X marks in each of three slices. Taking (0,0,0)
next creates simultaneous fours on

\[
\{(0,0,t):0\le t\le4\},\qquad
\{(t,0,t):0\le t\le4\}.
\]

Their distinct winning holes are (0,0,4) and (4,0,4). A single ordinary
O move cannot block both. A fully legal example, with no immediate
O win, has the preceding six O marks

\[
\{(2,2,2),(0,1,0),(0,1,2),(0,1,4),(1,1,0),(1,1,4)\}.
\]

They lie on neither threatened carrier and contain no four on a line.
Five lie in y=1 with at most three on any planar winning line; the sixth
is outside that plane, so a nonplanar line has at most two O marks.
Neither final mark set has a completed line, so all its prefixes are
legal. Nevertheless, the seventh X move creates an ordinary forced win.

This example refutes an arbitrary, uncoordinated use of the local waiting
time. O could prevent it by acting earlier at the fork. A complete cube
proof must ensure that required local replies never conflict with
necessary transverse replies. It must also justify any shared use of
cells: the square theorem uses its remaining free cells, so it cannot
simply be combined with crossing pairs occupying some of those cells.
Neither global compatibility property has been established here.

## Proof boundary

Small computations suggested diagonal replies and the Hall bounds. The
proof above replaces them with the uniform inequality (1), the sparse
carrier descriptions in Lemma B, and the filled-cross argument. It imports
no experimental outcome, saved pairing, minimax result or existing large
source theorem. Independent mathematical reviews checked the argument,
including the two-arm condition in Lemma C. This note has not been
formalized or compiled in Lean.
