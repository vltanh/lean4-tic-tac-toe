# A guard requiring only three fixed X marks

Fix

    O7 = {0,4,31,33,62,91,124},  B = {1,93,120}.

Let X8 be any eight-cell set containing B, disjoint from O7, with no
completed X line. **O can prevent an X win through X's tenth move.**
The other five X marks are arbitrary; in particular, 57 need not belong
to X. This is a finite-horizon guard, not a permanent defense or a solution
of the empty-board game.

## The separated-star lemma

Consider any linear five-uniform target hypergraph: two distinct targets
intersect in at most one cell. Let B be a fixed set with these properties:

1. Every live target meets B in at most one cell.
2. Distinct live targets meeting B have no intersection outside B.

Write X=B union T, with |T|<=5 and T disjoint from B. A four is a live
target with four X marks. A fork site is an empty cell shared by two live
targets with three X marks each.

**Lemma.** X has at most one four. It has at most one fork site. A four
and a fork site cannot coexist.

**Proof.** A four on a target meeting B uses at least three T marks. If
two such targets are distinct, their T portions are disjoint by property
2, so two fours require at least six T marks. A target avoiding B uses
four T marks; paired with a target meeting B it requires at least 4+3-1=6,
and paired with another target avoiding B it requires at least seven.

For a fork site, its two targets cannot both meet B: property 2 makes
their shared cell B-owned, whereas a fork site is empty. They cannot both
avoid B, since their marked triples are disjoint and would require six T
marks. Thus exactly one target A meets B and uses two T marks, while the
other target C avoids B and uses three T marks. These five marks exhaust T.

A second fork whose B-target is A has the same three remaining T marks,
so its other target must again be C, and its site is unchanged. If its
B-target A' differs from A, its two T marks are disjoint from A's T marks
by property 2. They therefore both lie on C. Linearity forces A'=C,
contradicting that A' meets B while C does not. The fork site is unique.

Finally suppose a four D coexists with the fork A,C. If D meets B and
differs from A, its three T marks avoid A's T portion, and therefore all
lie on C. This again contradicts linearity. D cannot be A, which has only
three X marks. If D avoids B, it differs from C, which also has only three
X marks. It then meets each of A,C in at most one cell, and cannot contain
four marks from their partition of T. This proves the lemma.

## Applying it to the five-cube

The live lines through B are exactly the following ten. Their cells
outside B are pairwise disjoint, which verifies both hypotheses directly.

| Fixed X mark | Live lines through it |
|---:|---|
|1|{1,6,11,16,21}; {1,26,51,76,101}|
|93|{78,83,88,93,98}; {75,81,87,93,99}; {18,43,68,93,118}; {15,41,67,93,119}|
|120|{104,108,112,116,120}; {100,105,110,115,120}; {24,48,72,96,120}; {20,45,70,95,120}|

At O8, block the unique four if present; otherwise occupy the unique fork
site if present; otherwise choose any legal cell. The lemma makes these
instructions compatible. O8 leaves no four and no fork site. X9 therefore
cannot complete a line or create two fours: two newly created fours would
have arisen at a previously unblocked fork site. O9 blocks its at most one
four, preventing an X win on move ten. Any earlier O win only helps O.

The argument uses only ten explicit lines and a general intersection lemma,
not an enumeration of the possible five additional X marks.
