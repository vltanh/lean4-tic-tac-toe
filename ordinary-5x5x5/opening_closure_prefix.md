# A universal prefix after X1 = 1, O1 = 62

`opening_closure_prefix.py` checks a prefix that admits **all 123 second
X moves**. It replaces histories by exact families of occupied sets and a
small number of literal threats. Its main branch has one family of 273,819
five-X positions, with exactly 32 forced blocks and 64 positions that hit
all three remaining body diagonals.

This is an opening **reduction**, not a complete defense from this opening.
The enlarged handoff families below still need permanent defenses. In
particular, entering one of these families is not an invocation of the
existing fixed-57 certificate book.

Run from the repository root:

```sh
python ordinary-5x5x5/opening_closure_prefix.py
```

The checker uses the 109 geometric lines, binomial identities, 8 early
axial threats, 32 main-branch threats, two sets of 28 side-branch threats,
and 16 symbolic move patterns. It
does not enumerate the 273,819 five-X sets or their move orders.

## Conventions and the safety test

The cell index is `25*x + 5*y + z`, with coordinates from 0 to 4. A line
is *live* if it contains no O mark. A four means four X marks on a live
line, with its last cell empty. If every live line has at most three X
marks after O moves, the next X move cannot win.

Write `F(B,O,k)` for all sets `X = B union T`, where `T` is any k-element
subset of the cells outside B and O. Its size is
`choose(125 - |B| - |O|, k)`. For a fixed live line L, the exact maximum
over this family is

\[
 |L\cap B|+\min\bigl(k,|L\setminus(B\cup O)|\bigr).
\]

This single-line bound replaces enumeration whenever it is sufficient.
Distinct geometric lines meet in at most one cell; the checker verifies
this incidence property as well.

## 1. Normalize every second move

Let

\[
 M=\{4,33,62,91,120\},\qquad A=\{0,31,62,93,124\}.
\]

Let r swap 1 with 3 and fix 0, 2, and 4. The board permutation

\[
 f(x,y,z)=(r(x),r(y),4-r(z))
\]

is an involution preserving all winning lines. The common rank
permutation preserves a full diagonal because r commutes with reversal;
the last-coordinate reflection also preserves lines. The checker
independently verifies the images of all 109 lines.

The map f fixes X1 = 1 and O1 = 62 and exchanges M and A. If X2 is on
`M - {62}`, normalize the whole position with f. Otherwise use the
identity. In either case, normalized X2 is outside M, so **O2 = 33 is
legal** and its diagonal M is still unblocked. Transport subsequent
replies back through the same involution when necessary.

The 123 original choices map onto exactly 119 normalized choices. The
four points of `A - {62}` have two preimages; every other normalized
point has one. This includes the original interception X2 = 33: its
actual O2 is 93, and its normalized X2 is 93.

## 2. Route O3 and O4 without fixing a second X mark

After normalized O2 = 33:

* If X3 = 91, play O3 = 4 (the early branch).
* Otherwise play O3 = 91 (the regular branch).

There can be no X win yet. The following families are exact occupied-set
domains, even with the restriction that normalized X2 was outside M.
In the regular branch X4 has three variable marks, but only the two
cells 4 and 120 of M remain available. In the early branch it has two
variable marks, but only 120 of M remains available. Thus at least one
variable mark can always be scheduled as X2; order the other X marks
after it.

### Regular branch: O3 = {33,62,91}

There are `choose(121,3) = 287,980` X4 sets containing 1.

| Condition after X4 | O4 reply | Exact X4 count | Bound after O4 |
| --- | --- | ---: | ---: |
| 4 free, except the eight axial fours below | 4 | 280,832 | live X at most 3 |
| One of the eight axial fours | Its missing cell | 8 | live X at most 1 |
| 4 owned, 0 free | 0 | 7,021 | live X at most 3 |
| 0 and 4 owned, 3 free | 3 | 118 | live X at most 2 |
| X4 = {0,1,3,4} | 2 | 1 | live X at most 1 |

With 4 free, a four surviving the proposed O4 = 4 must contain the
whole four-cell X set, including 1. The only live lines through 1 are

```
{1,6,11,16,21}       {1,26,51,76,101}.
```

Each gives four choices for its missing non-1 cell, hence exactly eight
exceptions. Blocking that cell leaves any other live line with at most
one X mark by linearity.

If 4 is owned, any four must lie on the common line of 1 and 4,
`{0,1,2,3,4}`. The last three table rows always put O on that line. Their
families are, respectively,

* `F({1,4}, {0,33,62,91}, 2)`,
* `F({0,1,4}, {3,33,62,91}, 1)`,
* the one stated four-X position with O at 2.

These are safe round-four handoffs; the checker does not claim that
their later defenses have been supplied.

### Early branch: O3 = {4,33,62}

Here X4 contains `{1,91}` and two arbitrary other cells: 7,140 sets.
If 31 is free, play O4 = 31. This gives exactly
`F({1,91}, {4,31,33,62}, 2)`, containing 7,021 positions. The only line
containing both fixed X cells has been blocked, so every live line has
at most three X marks.

It remains to route the 119 sets with 31 owned.

## 3. Resolve the early 31 interception exactly through O5

Put

\[
 C=\{1,31,91\},\qquad P=\{1,31,61,91,121\}.
\]

Write X4 as `C + {a}`. Use the following O4 reply:

| a | O4 |
| --- | --- |
| 61 | 121 |
| 121 | 61 |
| 83 | 20 |
| Any other legal a | 83 |

The first two replies block a four immediately. In the other cases P
still has only three X marks, while every other line meets C at most
once. Therefore X5 cannot win before O5.

Let b be the next X move. If O4 was 83 or 20, play the first free cell
in the priority list `(61,121)`. If O4 was 61 or 121, play O5 = 20 when
b = 83, and O5 = 83 otherwise. These replies are always free. They
produce exactly the following four domains:

| Fixed X base B | O after O5 | Extra X marks k | Positions | Maximum live X |
| --- | --- | ---: | ---: | ---: |
| {1,31,91} | {4,33,61,62,83} | 2 | 6,786 | 3 |
| {1,31,61,91} | {4,33,62,83,121} | 1 | 116 | 2 |
| {1,31,83,91} | {4,20,33,61,62} | 1 | 116 | 3 |
| {1,31,61,83,91} | {4,20,33,62,121} | 0 | 1 | 2 |

All four entries mean the full family `F(B,O,k)`, with no hidden move
order condition. In particular, the next X move cannot win.

To check exactness, distinguish only the four cells
`{20,61,83,121}`. The other 115 available cells are interchangeable for
this controller's legality and routing. Represent their first and
second occurrences by two formal distinct symbols. There are only
**16 legal symbolic (a,b) patterns**. The checker compares their output
signatures against the complete four family domains above. It also
counts their concrete multiplicities: exactly `119*117 = 13,923`
ordered continuations and 7,019 distinct output positions. Geometry is
checked separately by the live-line bound, rather than treating these
115 cells as geometrically interchangeable.

Equality of signatures proves equality of labelled domains here, not
just agreement of cardinalities. The controller tests only membership
in the four special cells and whether the two moves are distinct. Any
permutation of the 115 ordinary labels therefore transports a legal
route to a route with the same O replies. Its action is transitive on
the ordinary-cell subsets of each fixed size. A reachable symbolic
signature consequently reaches every labelled output of that
signature. The separate line-incidence proof ensures that no labelling
introduces an earlier X win.

### Two further side-branch guards at X5

The 0-free endpoint branch and the 31-free early branch each extend to
one exact five-X family:

| Fixed X base B | O after O4 | Extra X marks | X5 positions | Four roots |
| --- | --- | ---: | ---: | ---: |
| {1,4} | {0,33,62,91} | 3 | 273,819 | 28 |
| {1,91} | {4,31,33,62} | 3 | 273,819 | 28 |

Every member is reachable: choose an extra outside M as normalized X2,
schedule 4 or 91 as X3, use a second extra as X4, and the third as X5.
There are always at least two extras outside M, since only 120 of M
is available in either variable universe. This follows the indicated
O4 branch without changing its controller.

In each family every live line meets B at most once and exactly seven
live lines meet B. Therefore a four uses one such line and all three
extra marks; choosing its missing non-B cell gives exactly `7*4 = 28`
roots. There cannot be two fours: both would contain all three extras,
whereas two lines intersect at most once.

O5 blocks that unique four when one exists. Afterwards every other
live line contains at most one B mark and one extra mark, hence at
most two X marks. In a position without a four, any legal O5 preserves
the bound of three. Thus both side families admit a safe fifth reply
and no X6 win; their permanent handoffs remain to be supplied. This
argument does not require their live B-stars to be disjoint outside B.

## 4. The main branch is one exact five-X family

Consider the safe regular branch with

\[
 O4=\{4,33,62,91\}.
\]

If 120 is free, O threatens to complete M there. X4 has no surviving
four, so X5 cannot win first; if 120 remains free after X5, O5 = 120
wins. If X already owned 120 before O4, M is blocked and no forcing
claim is needed. Combining the already-owned and newly-blocked cases,
every remaining continuation is exactly

\[
 X5=\{1,120\}\cup T,\qquad |T|=3,\qquad
 T\subseteq [125]\setminus(\{1,120\}\cup O4).
\]

There are `choose(119,3) = 273,819` such positions. Conversely, every
one is realizable: put 120 and two of its three T cells in X4, taking
one of those T cells as X2. No line contains both 1 and 120, so this X4
cannot be one of the eight axial exceptions. The remaining T cell is
X5. Every T cell is outside M, as required by the initial normalization.

### Exactly 32 forced blocks

Every O4-live line contains at most one point of B = `{1,120}`. The
eight live lines that meet B are:

```
{1,6,11,16,21}           {1,26,51,76,101}
{120,121,122,123,124}     {104,108,112,116,120}
{100,105,110,115,120}     {24,48,72,96,120}
{20,45,70,95,120}        {0,30,60,90,120}
```

Their portions outside B are pairwise disjoint. A four must use one
of these lines and all three T cells. Choose its missing non-B cell:
there are exactly `8*4 = 32` possibilities, with no duplicated roots
and no simultaneous fours. O5 takes that missing cell.

After the block, another live line through B contains none of the three
T marks: the live B-stars are disjoint outside B. A line avoiding B meets
the blocked line in at most one T mark. Thus every other live line has
at most **one** X mark. Neither X6 nor X7 can create a four, leaving both
O6 and O7 available for legal setup moves. The opponent may still intercept
a planned setup cell. [General reset proof](strategy_extensions/threat_closure_geometry.md)

Also, each of these T triples
hits at most one remaining body diagonal; X6 can hit at most one more.
Consequently O6 can safely start an unused remaining body diagonal.
All six corner-hole roots, with the forced block at
`{0,20,24,100,104,124}`, now have a
[complete shared continuation by O8](strategy_extensions/threat_closure_corners.md).
The two earlier standalone proofs at holes
[124](strategy_extensions/threat_closure_h124.md) and
[0](strategy_extensions/threat_closure_h0.md) are retained.
Together with the completed blocks at
[121](forced_fifth121/README.md),
[122 and 123](forced_fifth_neighbors/README.md),
[30, 60, 90](forced_fifth_face/README.md), and
[6 and 26](strategy_extensions/threat_closure_h6.md),
[11 and 51](strategy_extensions/threat_closure_h11.md),
[21 and 101](strategy_extensions/opening_reset_interceptions_h21.md),
[45 and 105](strategy_extensions/opening_reset_interceptions_h45.md),
[48 and 108](strategy_extensions/opening_reset_interceptions_h48.md),
[70 and 110](strategy_extensions/opening_reset_interceptions_h70.md),
[72 and 112](strategy_extensions/opening_reset_interceptions_h72.md),
[95 and 115](strategy_extensions/opening_reset_interceptions_h95.md),
[96 and 116](strategy_extensions/opening_reset_interceptions_h96.md), and
the [complete twenty-root interception book](forced_fifth_clean/README.md),
all 32 roots have complete ordinary continuations by O10. A
[forced-reply replay argument](strategy_extensions/threat_closure_replay.md)
also handles the regular counter route in 20 noncorner roots through O10,
without a new response table. Smaller two-corner controllers supply all
reserved-cell interceptions for eighteen of these roots. The complete
twenty-root book supplies them for all twenty, including 16 and 76.
The regular-route argument alone retains these interception premises.
The prefix reduction alone does not give permanent defenses for the other
output families.

### The unused-diagonal partition and its 64 exceptions

The noncentral cells of the remaining body diagonals are

```
D1 = {0,31,93,124}
D2 = {24,43,81,100}
D3 = {20,41,83,104}.
```

They are disjoint. Prioritize D1, then D2, then D3. Inclusion-exclusion
gives the exact partition below; the second column includes the 32
four roots, while the third removes them.

| Class of T | All positions | Quiet positions |
| --- | ---: | ---: |
| D1 unused | 246,905 | 246,879 |
| D1 hit, D2 unused | 25,090 | 25,084 |
| D1 and D2 hit, D3 unused | 1,760 | 1,760 |
| All three hit | 64 | 64 |

For example, the first two raw counts are `choose(115,3)` and
`choose(115,3)-choose(111,3)`. The third is
`choose(115,3)-2*choose(111,3)+choose(107,3)`. In the last class, T
contains exactly one point from each D, giving `4^3 = 64`.

In a quiet position with an unused diagonal, O5 may take the endpoint
0, 24, or 104 of the first unused D. This is legal, and there was no X
four before it, so X6 cannot win before the next response.

The 64 transversals have a stronger guard: **every live line contains
at most two X marks**. The checker proves all 64 simultaneously by
checking, for each live L,

\[
 |L\cap B|+\#\{i:L\cap D_i\ne\varnothing\}\le 2.
\]

Thus an arbitrary legal O5 leaves X6 unable to make a four. These 64
roots require a different attack or defense because every body diagonal
is already blocked by X; safe tempo is not itself a permanent defense.

### A uniform counter setup for every quiet root

The [screened fork theorem](strategy_extensions/opening_transversal_screened.md)
now supplies one geometric setup for all `273,819−32 = 273,787` quiet
positions, including the 64 transversals. O chooses two X-free lines
through a mixed inner-cube point and the old O marks 33 and 91. Their
support can also avoid X's only possible triple line. If necessary, O
blocks that line once; the next setup move then creates a counter pair.

A separated-star argument bounds the dangerous endpoint choices by two.
O can therefore choose the counter so both virtual endpoint assignments
have no current X four and no next-move double-four. The actual counter
is established by O7. No enumeration of the arbitrary three-mark set T
is used in the argument. The [ordinary-source lift](strategy_extensions/opening_transversal_ordinary.md)
now proves that complete ordinary nonloss policies suffice for the returned
virtual states: at most two exterior forced blocks occur, and every ghost
mark becomes real before a virtual winning reply could be needed. Those
source obligations remain explicit; the checker makes no empty-board claim.

## 5. Transporting a different unused diagonal

The existing coordinate permutations

\[
 g(x,y,z)=(x,4-z,4-y),\qquad
 h(x,y,z)=(4-z,y,4-x)
\]

preserve O4 and send D2 and D3, respectively, to D1. They send B to
`{19,120}` and `{79,120}`. The current prefix safety bounds transport
with the entire position.

Do not drop those bounds and substitute an unrestricted late family
merely because its fixed base has the right size. After an additional
forced X mark at 93, the live stars of 19 and 93, or of 79 and 93, can
intersect outside the fixed base. The separated-star argument for
`{1,93,120}` then does not apply to every arbitrary five-mark extension.
An eventual handoff must retain its ordinary-game guards or establish
a stronger permanent defense.

The checker ends at these explicit prefix domains. It does not read
the normal-family support tables or make a claim about their coverage;
new permanent families can be composed with this reduction separately.

### Complete both-corner fifth-move branch

The [both-corner controller](corner_prefix/README.md) now supplies complete
ordinary continuations for every root

```
X5 = {0,1,120,124,t},   O4 = {4,33,62,91},
```

where t ranges over all 117 remaining cells. A free alternate body diagonal
always exists. The checked coordinate normalization, every setup
interception, and both possible forced-block orders lead to an actual O win
or permanent defense by O10. Its complete source replay includes the
normal-corner theorem and the additional early-interception and later-block
families; no source obligation remains within these 117 roots.

This closes the quiet main subfamily in which X already owns both 0 and124.
The other quiet subfamilies and earlier output families retain their stated
obligations. The broader [normal-corner continuation](alternate_corner_normal/README.md)
also supplies a complete late theorem with fixed X marks {19,100,120};
its initially-owned-124 routing is completed below.

### Complete initially-owned-124 fifth-move branch

The [initially-owned-124 controller](alternate_corner_prefix/README.md)
supplies every quiet physical fifth-move position

```
{1,120,124} ⊆ X5,   |X5| = 5,
O4 = {4,33,62,91},   cell 0 is free.
```

All 6,783 roots are defended through O10. O5 has not yet been played.
The controller chooses physical O5=24 when that outer pair is free,
or O5=104 for the second free pair; four intercepted-pair roots use
explicit startup branches. The coordinate inverses transport the actual
replies and every certificate support cell.

Its full gate checks all 780,045 X5/X6 histories, the complete normal and
both-corner dependencies, and 259,979 new actual source entries. All
24 deferred source parents have complete H8 books. The three genuinely
winning auxiliary sets are unreachable from the actual setup. No
opponent reply in this fifth-move domain remains unresolved.

Positions where physical O5=0 was already played are a different starting
domain. The [explicit outer/startup source reuse](strategy_extensions/opening_outer_reuse.md)
now closes 13,094 quiet early X6=124 roots in that domain and 22 additional
delayed X7=124 roots, all by O8. Its 1,479,622 next-X bindings use the actual
post-O6 occupied sets; delayed entries commute the actual forced block with
the selected source corner and preserve the exact post-O7 board. Twelve
literal guards handle the crossed-pair collisions. The complete prefix
source replay is an explicit, hash-bound premise.

The existing O5=0 Python adapter retains 246,643 quiet early and 740 delayed
interceptions. The [complete predecessor census](strategy_extensions/quiet_fifth_predecessors.md)
proves that it already closes 13,461 whole quiet fifth roots.

The [extended exact source composition](strategy_extensions/main_prefix_seven.md)
now certifies 34,649 main fifth-move roots through O10. Taking every legal
X5 extension closes 373 X4 roots containing `{1,120}`. For another 34,641
X4 roots containing 1 with 120 free, every X5 other than 120 loses immediately
to O5=120; the forced X5=120 enters the certified fifth family. After
explicitly excluding eight live-four predecessors, these give **35,014
complete fourth-move roots** with O3=`{33,62,91}` and O4=4. The seven new
fifth roots use complete row/outer books and published normal sources.

The [combined opening selector](strategy_extensions/opening_prefix_union.md)
now includes the complete [initially-owned-0 prefix](initial0_prefix/README.md)
and every earlier source. Its 41,821 fifth roots give 42,525 regular O4=4
predecessors. The 2,599 additional O4=120 transports and two completed
O4=0 endpoint sources give 45,126 fourth roots and 5,279,742 checked
physical fifth histories. All 2,142 children
of eighteen complete third roots are covered through O10. Every main
fifth root containing an additional cell in `{0,20,37,57,100,124}` is complete;
the remaining main fifth complement is 231,998 quiet roots. Earlier endpoint
and early-91 side branches still prevent closure of a whole opening class.

A separate first-diagonal source adoption closes 32 delayed states through
O9; its logical residual is708. The old Python adapter remains unchanged.
The empty-board outcome and other earlier branches remain open.
