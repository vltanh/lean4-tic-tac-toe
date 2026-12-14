# Two-step CLEAN has a small exact oracle, but is not an invariant

A position is **two-step clean** when it is clean now and, after every
legal next X move, O can restore cleanliness. This strengthens the
[CLEAN condition](forcing_clean.md), but it still does not imply an
ordinary nonlosing continuation. An explicit nine-round position below
is two-step clean, yet X can force an ordinary win by move 13.

The exact reply oracle remains useful: it checks only requirements
containing at most seven legal O cells, and failure has a certificate
of at most eight such requirements. No full game tree is needed to
decide this particular invariant's preservation.

## Computing every anticipatory reply

Fix a nonterminal position immediately after an X move, with at least
one legal O reply and no completed X line. Let `E`
be its empty cells, and let the live lines be those avoiding O. Every
candidate O reply must meet all of the following requirements:

| Obstruction | Required O reply cells | Maximum number |
|---|---|---:|
| A current live four | Its missing cell | 1 |
| A current fork | Empty cells in its two supporting lines | 3 |
| A future threat-plus-fork | Empty cells in the three supporting lines | 5 |
| A future induced `2K2` | Empty cells in the four supporting lines | 7 |
| A future `C4` | Empty cells in the four supporting lines | 5 |

For the last three rows, consider every possible next X cell `p`.
Old triples are the current three-mark lines not containing `p`;
new triples would be current two-mark lines containing `p`.
Construct their free-intersection graph. A current triple through `p`
would also create a live four. Record every forbidden three- or
four-line witness from the exact CLEAN repair criterion.

A candidate O mark removes a witness if and only if it lies on at
least one of its supporting lines. If it occupies the proposed future
cell `p`, this is included automatically because the new lines contain
`p`. If it avoids all witness lines, those lines remain live, their
X counts and free intersections remain unchanged, and the obstruction
survives. O cannot create a new obstruction by deleting lines: the
allowed double-star graphs are preserved by vertex deletion.

Intersecting all displayed reply-cell sets therefore gives **exactly**
the replies leaving a two-step-clean position. Current four and fork
requirements first ensure cleanliness; the future requirements then
ensure repairability after every next X move.

The small size bounds count unoccupied cells. A triple has two empty
cells and a two-mark line has three. A future `2K2` uses two of each:
the nominal ten empty cells share the proposed future X cell and the
two fork intersections, leaving at most seven. A `C4` shares four
fork intersections instead, leaving at most five. A threat-plus-fork
uses two triples and a two-mark line; sharing the future X cell and
fork intersection leaves at most five. A current fork's two triples
share their free intersection, leaving at most three.

To certify that the intersection is empty, retain one requirement of
size at most seven and, for each remaining candidate in it, one further
requirement excluding that candidate. Thus at most eight local witnesses
suffice, irrespective of the number of previous moves.

## The oracle repairs the earlier ranked-rule trap

At X's tenth move in the [ranked-rule counterhistory](forcing_clean.md),
the exact anticipatory replies are

`{15,20,41,62,75,81,100}`.

The old ranked replies 26 and 78 are excluded. A single future `2K2`
requirement at X's possible next move 62 supplies this seven-cell set.
The independent checker directly verifies the quantifiers for every
legal O reply, confirming both inclusion and exclusion.

## A decisive counterexample to two-step induction

After nine rounds, take

`X9 = {31,37,43,62,81,104,116,120,124}`

and

`O9 = {29,52,56,69,70,84,96,101,107}`.

The position is two-step clean even if O's marks are omitted. No winning
line contains two of the displayed O marks. One legal move order is

`X: 62,120,124,31,104,116,81,43,37`

`O: 29,52,56,69,70,84,96,101,107`.

Every prefix after O's reply is two-step clean. No player has already
won. The checker verifies these claims directly from the game rules.

There is also a short direct proof of the two-step-clean premise. With O's
marks omitted, the X set has exactly four triples and six doubles. Among
the doubles, only `{12,37,62,87,112}` meets an old triple at a free cell;
that intersection is 112 on `{104,108,112,116,120}`. The triples have no
free mutual intersection. Thus only the following ten next X moves
require a reply:

| Next X move | Cleaning O reply |
|---|---|
| 0 | 93 |
| 12 or 87 | 112 |
| 24 | 100 |
| 25 | 49 |
| 49 | 25 |
| 93 | 0 |
| 100 | 24 |
| 108 | 112 |
| 112 | 108 |

The eight single entries create a live four and require its missing cell.
The two remaining moves create the sole fork at 112. Every other move
leaves the position clean. Adding O marks can only remove relevant lines,
so the same premise holds with the displayed O set. The checker verifies
the four-triple/six-double incidence census and these ten responses.

Now X10=99. The resulting position is still clean. However, its two
following future obstructions have disjoint repair sets.

### Future X11=24

The following three lines form a threat-plus-fork witness:

| Line | Current X marks after X10 | After X11=24 |
|---|---|---|
| `{24,43,62,81,100}` | `{43,62,81}` | Four, missing 100 |
| `{24,49,74,99,124}` | `{99,124}` | Triple |
| `{25,31,37,43,49}` | `{31,37,43}` | Triple |

The two triples meet at free cell 49. O10 can prevent this witness
exactly by choosing a cell in

`S1 = {24,25,49,74,100}`.

### Future X11=87

These four lines form an induced `2K2` witness:

| Role | Line | Current X marks after X10 |
|---|---|---|
| Old triple | `{0,31,62,93,124}` | `{31,62,124}` |
| Old triple | `{104,108,112,116,120}` | `{104,116,120}` |
| New triple through 87 | `{12,37,62,87,112}` | `{37,62}` |
| New triple through 87 | `{75,81,87,93,99}` | `{81,99}` |

After X plays 87, the free fork sites are 93 and 112. One remaining cross
intersection is 62, already owned by X; the other pair of lines does
not intersect. O10 can prevent this witness exactly by choosing a cell
in

`S2 = {0,12,75,87,93,108,112}`.

Since `S1` and `S2` are disjoint, **no O10 reply preserves two-step
cleanliness**. This is a two-witness certificate of failure, much
smaller than the universal eight-witness bound.

## The same example is an ordinary forced win

The initial O set has at most one mark on any winning line. Consequently
O has at most two after O10 and at most three after O11. This excludes
the ordinary counterthreats that could otherwise rescue an unclean
position.

If O10 lies outside `S1`, X11=24 creates the threat at 100 and the fork
at 49. O11 must take 100, since O cannot win first. X12=49 creates two
winning holes, 25 and 74. O12 cannot complete a line from at most three
existing marks and can block only one hole, so X13 wins. Any O11 move
other than 100 permits the earlier X12=100 win.

If O10 lies in `S1`, it lies outside `S2`. X11=87 therefore creates
both forks at 93 and 112. Every O11 reply leaves at least one fork,
and O cannot create its own four from at most two existing marks on
a line. X12 takes the surviving fork, making two winning holes.
Again O12 cannot win first or block both, and X13 wins.

The checker covers all 106 O10 choices. There are 101 choices in the
first case and five in the second. It checks 10,403 immediate X12-win
routes and 621 later fork routes, covering all 11,024 ordered O10/O11
histories.

This does not give X a forcing strategy from the empty board. It proves
that even two-step cleanliness, maintained along an entire legal
prefix, is insufficient for an unrestricted defensive induction.

## Reproduction

```sh
python3 -B ordinary-5x5x5/strategy_extensions/forcing_anticipation.py
```

The oracle and the independent literal-quantifier audit use only the
standard library and directly generated winning lines. The small
position is recorded in [forcing_two_clean_small.json](forcing_two_clean_small.json).
No search engine or large certificate archive is needed to verify it.
