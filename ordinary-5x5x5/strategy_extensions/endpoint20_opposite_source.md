# The opposite counter source at endpoint20

`endpoint20_opposite_source.py` proves a permanent second-player defense from
every position

\[
\{1,4,20,31,120\}\subseteq X_7,
\qquad O_6=\{0,33,62,91,93,124\}.
\]

There are exactly \(\binom{114}{2}=6,441\) positions. The input contains 247
slice-support allocations, occupying 13,155 bytes, and one separate collision
allocation. Its largest local support has 14 cells. There are no excluded
source positions, delayed source replies, or trusted coverage entries.

This is a source theorem. The earlier ordinary-game prefix is supplied by a
separate controller; this module does not claim an empty-board solution.

## Why this is a small source

Write a cell as \(25x+5y+z\), and let \(P\) be the plane \(x=y\).
The five O cells

\[
D=\{0,33,62,91,124\}
\]

block every winning carrier contained in \(P\). Consequently, every
O-unblocked carrier meets \(P\) at most once. Four of the five fixed X cells
are in \(P\); the only exterior fixed cell is 20.

Exactly two live carriers contain two fixed X marks:

\[
L_1=\{4,8,12,16,20\},\qquad
L_2=\{20,45,70,95,120\}.
\]

All other live carriers contain at most one fixed mark. Two additional X
marks therefore cannot make a completed line. They make a current four in
exactly six positions:

| The two variable X cells | Forced O7 reply |
|---|---:|
|8,12|16|
|8,16|12|
|12,16|8|
|45,70|95|
|45,95|70|
|70,95|45|

After the forced block, every surviving carrier contains at most two X
marks. Indeed, the four marks on the blocked carrier meet any other carrier
at most once, and all remaining X marks lie in \(P\), which a live carrier
also meets at most once.

There are no quiet forks. A live triple on either rich carrier uses at least
one variable mark; a triple on any other carrier uses both variable marks.
Two rich triples can intersect only at the already owned cell 20. A rich and
an ordinary triple share an already owned variable mark. Two ordinary
triples would share both variable marks and hence cannot be distinct lines.
Thus two live triples cannot have a common empty continuation. The geometry
gate independently checks these claims over the exact 6,441-position domain.

## Reusing the local defenses

The existing `global_quiet_double_complete` source provided the discovery
pool. Whole-board symmetries already transfer many of its allocations.
One additional local transformation is useful: apply the common coordinate
rank permutation

\[
r=(0,3,2,1,4)
\]

outside the slice \(x=0\), leaving that slice fixed. The analogous
construction uses \(y=0\). These transformations preserve each slice's
planar winning-line game and the required O frame. They are **not** assumed
to preserve three-dimensional crossing carriers.

The first pass reused allocations for 6,286 positions. For the remaining
155, discovery recombined existing planar supports after planar symmetries
and deletion of newly O-blocked targets. No new local-game catalog was
needed. A small allocation search chose disjoint supports and crossing
pairs; its outcomes and pairs are absent from the published input.

The final theorem does not depend on that discovery procedure, the old
source's coverage file, or its completeness theorem. Every published local
game is solved afresh, and every actual-position crossing matching is
reconstructed independently.

## Certificate and composition proof

Each input row is `[reply, axis, five_masks]`. Its reply is a legal O7 cell.
The masks reserve one support in each of the five parallel slices.

For every O-unblocked carrier lying within a slice, its intersection with
the reserved support is a local target. The exact local solver checks every
possible X move and a legal O response. It rejects an empty or singleton
target, and handles immediate one-move threats before considering other
replies. Recursive memoization is cleared between distinct completed local
games.

Each remaining carrier crosses the slices. A fresh bipartite matching
assigns two distinct available cells to every such carrier. Those cells
avoid X, O, and all reserved slice supports. No two crossing pairs share a
cell.

O responds within the unique component touched by the latest X move. On a
crossing pair, O takes its mate; within a slice, O follows the checked local
game. If X touches no component, any free O move is harmless. Every live
winning carrier contains one defended component target, so X can never own
a complete carrier. Extra O marks only delete targets and make the defense
easier.

`Family()` derives all 6,441 occupied sets directly and reconstructs a
matching for each one. An uncovered set raises `UncoveredSource`; a
partially covered input never produces a complete family object. The
reader accepts no recorded winners, coverage map, saved matching, or
completion flag.

## Both-endpoints collision

The earlier counter setup can also reach

\[
X_6=\{1,4,20,31,93,120\},\qquad O_5=D.
\]

Both counter endpoints are then X-owned. The separate literal allocation
plays O6=100 and uses axis 0 with masks

```text
[23943104,19127325,27886379,22034237,473540]
```

It receives the same fresh local-game and crossing-matching checks. The
controller gate replays all 113 legal next X moves and their actual O7
responses. The collision is not treated as a virtual counter handoff.

## API and replay

```python
from endpoint20_opposite_source import Family, advance

source = Family()                 # Complete fresh finite gate.
state = source.respond(x7)        # Actual O7 and permanent components.
state = source.collision()        # Actual O6 for the one collision.
child = advance(state, xp)        # Actual next O move, O win, or full draw.
```

Returned states have `kind`, `reply`, `x`, `o`, and `components` fields.
Returned component lists are independent copies. A permanent component
defense is suitable for the earlier controller's virtual simulations, but
an ordinary O win may be accepted only on the actual occupied board.
`advance` checks that actual condition before returning `OWIN`.

Run the complete independent replay from the repository root:

```sh
python ordinary-5x5x5/strategy_extensions/endpoint20_opposite_source.py
```

The gate checks 497 distinct local games, all 6,441 actual source responses,
all six forced replies, 24 later source responses, all 113 collision
continuations, and isolation of returned policies. It also rederives the
109 winning carriers and the six-position tactical classification. All
247 input allocations are used. Removing every allocation with reply 45
is rejected; in particular, the forced root with variable cells 70,95
remains uncovered.
