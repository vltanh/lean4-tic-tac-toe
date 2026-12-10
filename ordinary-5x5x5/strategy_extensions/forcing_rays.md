# Central-ray geometry and the limit of an uninterrupted star chase

The two-core decomposition gives useful structural restrictions, but a
central-ray chase with only immediate-threat interventions is insufficient.
There is a uniform ordinary X win by move 10 against every choice of chased
rays and cells. A successful chase must also spend replies on prospective
outside forks.

## A uniform description of all outside cycles

Put the center at the origin, so coordinates range from −2 through 2.
Let `u` and `v` be nonzero sign vectors with disjoint coordinate supports.
Every outside four-cycle has the form

`{±u ±2v}`.

Its two outer-core triples are

`{2εv + 2s*u : s∈{−1,0,1}}`, for `ε∈{−1,1}`,

and its two inner-core triples are

`{δu + t*v : t∈{−1,0,1}}`, for `δ∈{−1,1}`.

Consequently the twelve associated core cells lie on exactly four
central rays, with directions `u`, `v`, `u+v`, and `u−v`. Their
multiplicities are respectively two, two, four, and four.

An adjacent outer/inner pair uses six core cells. It uses one cell on
each of the first two rays and two on each of the last two. Thus its
activation requires at least two core moves beyond one X mark per ray.
Activating all four cycle edges would require X to own every noncentral
cell on both diagonal rays. Any O mark on either of those rays prevents
that full activation.

This is a geometric statement about the core marks required by the
targets. It does not assume that O can maintain those ray guards while
meeting every other obligation in the full game.

## Nine planes with shared core rays

The 18 outside cycles pair into nine central 25-cell planes: the three
central coordinate planes and six central diagonal planes. Each contains
17 core cells and eight outside cells, belonging to two cycles. The nine
eight-cell outside sets are disjoint and partition all 72 outside cells.

Core rays are shared by these planes. Outside cells have a unique plane
in this decomposition. The 24 winning lines entirely outside the cores
are axes crossing between these components. Therefore a defense of the
cycle-attached lines still needs a strategy for those cross-plane axes.

## A universal counterstrategy to pure central chasing

Consider the following policy class. O takes the center, then grows a
line through the center until it has four O marks. X must occupy its
last cell or permit O to win. O then starts another unblocked central
line. O may interrupt this chase to block an immediate X four, but does
not otherwise play outside the two-core union.

This policy loses by X's tenth move, irrespective of the order of its
rays and its choices of cells on those rays.

Use the two outside axes

`A={1,26,51,76,101}` and `B={1,6,11,16,21}`.

Their shared cell is 1. Every cell in either line lies outside the two
cores. X uses the following schedule:

| X turn | Move |
|---|---|
| 1–4 | 26,6,51,11 |
| 5 | Block O's first central four at its remaining cell |
| 6–7 | 76,16 |
| 8 | Block O's second central four at its remaining cell |
| 9 | 1 |
| 10 | Whichever of 21 and 101 O has not blocked |

After X's fourth move, O4 completes its first central four; X5's block
is the only required deviation from the outside construction. Similarly
O7 completes its second central four and X8 blocks it. These two forced
X marks lie in distinct central rays, hence in the core union.

There is no immediate X four before X9. Among the outside axes, A and B
have three X marks each after X7, and every other axis meets their six
marks in at most two cells. Every mixed winning line contains three
core cells and two outside cells; the chosen six outside marks meet
every mixed line in at most one cell. Together with the two forced
core caps, this gives at most three X marks per mixed line. All central
lines are already blocked by O's center. The optional immediate-threat
intervention therefore never activates.

O8 remains in the core union. X9=1 creates two fours, with distinct
missing cells 101 and 21. O cannot win on its next move: its two earlier
central lines are capped by X, any other central line has at most the
center and O8, and every noncentral line contains at most three core
cells. Thus O has at most three marks on every live line after O8.
O9 can block only one X winning hole, and X10 wins at the other.

The checker covers all `13×12×4×4=2,496` ordered choices of the two
central rays and their forced X cap cells. The argument itself needs
only the line-incidence bounds above, not a search through histories.

## What intervention is actually needed

The outside fork at 1 already exists after X7. O can block it directly
at O7, or finish its central four, force X8 to cap, and then block the
outside fork at O8. The second option shows how a central counterthreat
can buy one reply for an outside obligation.

Accordingly this counterstrategy does not defeat a chase that reacts
proactively to forks. It rules out deriving a full defense from the
number of forced core caps alone, or from a chase interrupted only by
immediate fours. Combining central counterthreats with a permanent
outside defense remains an additional problem.

## Reproduction

```sh
python3 -B ordinary-5x5x5/strategy_extensions/forcing_rays.py
```

The verifier independently checks the ray multiplicities, the nine-plane
partition, the 72 adjacent core-triple pairs, and every ordered pair of
ray caps in the counterstrategy. No strategy archive is required. The
empty-board game remains unresolved.
