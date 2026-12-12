# Screened counter setup for the complete quiet main family

The geometric counter construction can be strengthened so that **both
virtual completions have neither a current X four nor a next-move
double-four attack**. This holds for every one of the **273,787** quiet
main X5 positions. The actual counter is still created by O7, with at
most one exterior forced block.

This repairs the explicit losing completion of the
[first selector](opening_transversal_forks.md). It supplies a necessary
tactical screen, not a permanent Maker–Breaker proof. Longer attacks
remain possible until complete source strategies are supplied.

## The endpoint test

Use the same initial fork selection: O5 takes a pivot whose seven-cell
support avoids X5 and its sole possible triple line. Each arm contains
two O marks and three remaining cells F.

For a prospective ghost endpoint u in an unobstructed arm, its virtual
completion is

```
XX = current actual X plus u
OO = current actual O plus (F minus u).
```

The other two cells of F are O-owned in this completion, regardless of
which was played first as the third O mark. Reject u if XX has a live
four, or if two live X triples meet at an empty cell. The latter is an
exact next-move double-four obstruction: X takes their intersection,
and the two distinct remaining holes cannot both be blocked.

Choose an unobstructed arm with at least two accepted endpoints. Put O
at its rejected endpoint if there is one; otherwise any of its three
free cells works. The remaining two endpoints form the counter pair.

## A general separated-star lemma

Let B={1,120}. The O4-live lines contain at most one B point, and all
B-stars are disjoint outside B. Additional O marks preserve these
properties. Consider any quiet six-X position containing B.

### At most two live X triples

If every triple is on a B-star, each requires two of the four extra X
marks in distinct star parts. Hence there are at most two triples.

If a nonstar triple R exists, the three X marks outside it are
`{1,120,t}`. Another triple cannot use two X points of R, since distinct
lines meet at most once. It must therefore use t and one B point, plus
one point of R. There is at most one live B-star through t. Thus in this
case as well there is at most one additional triple.

### At most one new fork carrier per triple

Fix a current triple R. To make a free-crossing pair of triples by adding
a ghost u, another carrier N must contain exactly two current X marks
outside R and meet R at an empty point.

If R is a B-star, the three outside X marks are `{other B,s,t}`. A
carrier using the other B point cannot meet R freely, by separated
B-stars. Therefore N must be the unique possible line through s and t.

If R is a nonstar, the outside marks are `{1,120,t}`. No line contains
both B points, and at most one live B-star through t exists. Again there
is at most one possible N.

### With two current triples, there is no additional fork carrier

Suppose a second current triple S exists. In the B-star case, the two
allowed outside marks s and t lie on S's carrier. If S is a B-star,
that carrier cannot meet R freely; if S is a nonstar, it already has
three X marks and meets R in an owned point. Thus it is not a new
two-X carrier. In the nonstar case, the unique B-star through t is S
itself, with the same conclusion.

Consequently, with two current triples, adding a ghost can introduce a
current four but cannot introduce a new free-crossing-triples attack
without also creating a current four.

## Why some arm always passes

No live line meets both free arms, and it meets either one at most once.
The separated-star lemma now gives a direct bound:

| Current triples | Possible carriers producing rejected endpoints |
|---:|---|
| 0 | None |
| 1 | Its own carrier and at most one new fork carrier |
| 2 | The two current triple carriers only |

There are therefore at most **two rejected endpoint cells** across the
two unobstructed arms. At least one arm has at most one rejected cell.

If X6 obstructed one arm, the other arm has no current-four endpoint
hazard. The old X5 triple avoided the whole fork, and any new triple
contains X6; a live line through the obstructed arm cannot meet the
other arm. At most one new fork carrier remains, so the unobstructed
arm again has at least two accepted endpoints.

This proves completeness of the stronger selection rule on the direct
X6 route. It does not rely on a search over the three arbitrary X5 marks.

## The delayed route needs no extra fork rejection

Suppose O6 blocked the exterior four-line L at h. If L is a B-star,
the fixed set

```
F = B union (L minus h)
```

has five marks and meets every surviving line at most once. The virtual
X8 state adds only three further marks to F. Each triple requires at
least two of those extras. Two triples meeting at an empty point cannot
share any X mark, so they would require four extras, which is impossible.

If L is a nonstar, F has six marks and the virtual X8 adds only two
extras. A surviving line contains at most one B point and one point
of L. Two triples meeting freely would each need a different extra,
plus one B point and one L point. Their carriers would then be B-stars,
which cannot meet freely. Thus every four-free delayed completion is
automatically free of a next-move double-four attack.

The original four-hazard selection theorem therefore remains sufficient
on the delayed route; the implemented screen also checks it directly.

## Regression and independent checks

On the first selector's counterexample

```
X5 = {1,35,60,90,120}, O5=41, X6=25,
```

the new selector chooses **O6=45**, leaving endpoints **29 and 37**.
Both virtual completions pass the exact screen. The original selector
and its losing ghost45 completion remain as a separate regression.

Run from the repository root:

```bash
python3 -B ordinary-5x5x5/strategy_extensions/opening_transversal_screened.py
```

The gate uses the checked board incidences and the argument above. It
also reconstructs two-triple six-X witnesses directly from pairs of
winning carriers: 2,466 under O4 and 2,412–2,466 under each pivot. Two
triples already require six X marks with B included, so these witnesses
need no enumeration of four arbitrary extra marks. Their total across
the six contexts is **14,688**. Every candidate new crossing carrier is
checked afresh.

All **382** symbolic delayed-block frames are checked: 32 star frames
and 350 nonstar frames. Turn-order fixtures exercise 79 initial roots,
552 direct counters, 948 delayed counters, and the repaired obstruction.
There is no SAT solver or saved search result in this gate.

The `start` and `advance` interfaces have the same scope as the first
geometric selector. They return actual O replies through the counter
setup, then stop at `counter_sources_pending`. The two returned virtual
states still require complete source defenses. The later
[ordinary-source lift](opening_transversal_ordinary.md) proves that complete
ordinary nonloss policies suffice; a permanent Maker–Breaker policy is
one sufficient choice. No empty-board outcome is claimed.
