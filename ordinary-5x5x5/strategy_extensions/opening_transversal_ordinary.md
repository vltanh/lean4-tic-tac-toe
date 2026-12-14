# Ordinary sources suffice for the main clean-fork reduction

The screened clean-fork setup can use **complete ordinary nonloss policies**
for its two virtual endpoint completions. A permanent Maker–Breaker policy
is sufficient but is no longer necessary. This file proves a conditional
composition theorem; it supplies no new source policies and does not claim
that the opening or the empty-board game is solved.

The fixed marks are

\[
B=\{1,120\},\qquad O_4=\{4,33,62,91\},
\]

with cell index `25*x+5*y+z`. The setup is
`opening_transversal_screened.py`: from every quiet main fifth-X position
it creates a three-O counter by O6, or by O7 after one exterior forced block.
Its two free endpoints are denoted \(u,v\).

## Three historical fours need ten X marks

Suppose three distinct O4-live carriers each contain four X marks. Any two
full carriers meet in at most one cell. Their three four-subsets therefore
have union of size at least nine. Equality requires all three pairwise
intersections to be distinct X cells. Thus the carriers form a coplanar
triangle.

If the whole X set has at most nine marks and contains B, equality is
necessary and both B points lie in that plane. Its normal can be chosen
as the cross product of two winning-line directions. Each normal coordinate
has magnitude at most two. Since the coordinate difference from 1 to 120 is
\((4,4,-1)\), the normal satisfies

\[
4(n_x+n_y)-n_z=0.
\]

Consequently \(n_z=0\) and \(n_x=-n_y\), so the plane is \(x=y\).
Only two O4-live full carriers remain in this plane:
`{0,30,60,90,120}` and `{120,121,122,123,124}`. They cannot form a triangle.
This contradiction proves the claim.

The argument applies to **historical** fours. A line that O blocked retains
its four X marks, and it still avoids the original O4. A new threat cannot
reuse a previously blocked carrier. Thus a counter created at O6 can face
at most two successive exterior forced blocks: a third at X9 would give
three four-rich carriers with only nine X marks. If setup already blocked
one exterior four before creating its counter at O7, at most one additional
block is possible before X9. In both cases X9 must be quiet.

## A virtual O win cannot occur too early

Let \(M=O_4\cup\{120\}\) be the old full diagonal and let L be the counter
carrier. In a direct virtual completion at O7, all O marks lie on M and L,
with four marks on each. Both carriers are X-blocked: M by 120 and L by its
virtual X endpoint. Every other carrier meets each of M and L at most once,
so every O-live carrier has at most two O marks. Virtual O8 and O9 cannot
win. The first possible virtual O win is O10.

In the delayed setup, a virtual O8 position has one further O mark—the
earlier exterior block. Every O-live carrier then has at most three O
marks. Its first possible O win is again O10.

## Make the counter real before using a winning reply

Keep both virtual assignments:

\[
(X+u,O+v),\qquad(X+v,O+u).
\]

If real X takes an endpoint, take the other endpoint and immediately adopt
the matching ordinary source. The source board is now exactly real.

If an exterior X move creates a four, both complete source policies must
block the same finishing cell. They have no immediate O win at these turns.
Play that block on the real board and advance both sources. There can be
at most two such blocks in total, including an initial setup block.

On the next quiet exterior X move, compute one virtual source's reply but
hold it back. Play the real fourth O mark on the counter instead. X must
take the remaining endpoint: ignoring it gives O an immediate real win,
and the preceding quiet position prevents an immediate X win. After the
forced endpoint move, all the virtual marks are real. Now play the saved
source reply, even if it wins. This handoff occurs by O10.

## Interface and checking

`materialize(counter, source_start)` accepts a screened counter node and a
callback supplying the two complete ordinary source policies at their exact
`x` and `o` sets. `advance(state, xp, source_step)` implements subsequent
real moves. The callback protocol exposes exact occupied sets and returns
one legal O reply and the resulting policy. The implementation checks those
sets and all real move-order transitions.

The geometric gate checks the 78 pairs of winning-line directions and the
two surviving carriers in the forced plane; it does not enumerate nine-X
sets. Finite fixtures exercise both setup timings, two historical blocks,
all remaining next-X cells, endpoint acceptance, and ignored-counter wins.
A separate finite prefix makes a saved virtual O10 win real before using it.
Their toy callbacks test only this bookkeeping and are explicitly not
source defenses.

Run from this directory:

```bash
python3 -B opening_transversal_ordinary.py
```
