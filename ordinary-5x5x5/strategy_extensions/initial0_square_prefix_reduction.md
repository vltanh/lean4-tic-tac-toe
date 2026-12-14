# A 228-root prefix needs only the square source

**This module is a conditional reduction. Its separate
[complete square-source reader](initial0_square_source.md) now supplies
the 6,441-position premise and proves the 228 physical fifth roots.**
The standalone reduction gate below deliberately retains its explicit
source callback and makes no independent source-completion claim.

The larger [initial-zero reduction](initial0_prefix_reduction.md) needs a
246,902-position outer source. For the more restricted prefix below, it
suffices to complete the two-variable square source already targeted by the
[compact residual allocations](initial0_residual_roots.md). Every forced
exchange remains inside that smaller source; none of the nine collisions
of the broader reduction can occur.

## Exact domains and missing premise

Number cells as `25*x+5*y+z`, and write

```
K = {4,33,62,91}
P = {19,20,24,120}
S = {19,20,24,120,124}.
```

The canonical fifth roots are

```
X5 = P union {a},  O4 = K,
a outside P union K union {0,100,124}.
```

There are **114** such roots, all quiet. The missing premise is a complete
ordinary nonloss policy for every position

```
S is contained in X7,  |X7| = 7,
O6 = K union {0,100}.
```

There are `choose(114,2) = 6,441` source positions. Each live carrier meets
S in at most two cells, so none of these seven-X positions is already won
by X. The premise must cover every later legal opponent move and reach an
actual O win or a permanent defense by O10. A source through O8 would also
suffice. The separate complete reader includes the forced cases,
quiet-fork cases, and every other member of this obligation.

The only other policy premise is the completed
[`initial0_normal`](../initial0_normal/README.md) theorem, with fixed X
marks `{19,24,120}` and O6=`K union {0,124}`. No corner collision or startup
source is required by this specialization.

## The three-carrier argument

Play canonical O5=0. Among its live carriers, exactly three meet P twice:

| Carrier | Fixed P marks | Possible forced holes at X6 |
|---|---|---|
| `{20,21,22,23,24}` | 20,24 | 21,22,23 |
| `{20,45,70,95,120}` | 20,120 | 45,70,95 |
| `{24,48,72,96,120}` | 24,120 | 48,72,96 |

Every other live carrier meets P at most once. At X6 there are only two
marks outside P. A four therefore needs one of the three displayed
carriers and both of those additional marks. The three sets of variable
carrier cells are disjoint, so two fours are impossible.

This gives exactly **nine distinct X6 fours**, each reached from two legal
fifth roots, hence **18 ordered canonical sixth-move histories**. None of
these X6 positions owns 100 or 124, and none of its forced holes is 100 or
124.

After blocking the unique hole h, every surviving carrier contains at
most two X marks. To see this, the four occupies one displayed carrier;
only two fixed P marks lie outside it. Those two outside marks share no
O5-live carrier. Another carrier meets the old four at most once and can
contain at most one outside mark, giving the bound two. Thus every next
X7 is nonwinning and quiet in the actual post-block position.

For a quiet X6, every live carrier has at most three X marks, so the next
X7 is again nonwinning. These incidence bounds handle all later X7
choices without an ordered X6/X7 census.

## Controller and exact exchanges

After O5=0, use this sixth reply:

| X6 condition | O6 | Continuation |
|---|---:|---|
| A current four with hole h | h | One of the exchanges below |
| No four, and X6 took 124 | 100 | The missing square source |
| Otherwise | 124 | The complete normal source |

The 13,110 canonical X6 histories divide into 12,978 normal entries,
114 early-124 entries, and 18 forced blocks. In the early-124 branch,
100 is free because both cells were free at X5. The post-O6 board has
exactly the square source's O set and already contains S in X.

After a forced O6=h, there are only two next-turn cases:

**X7 does not take 124.** Play actual O7=124. The virtual normal position
has the same X7 set and O6=`K union {0,124}`. Its forced O7=h produces
exactly the actual occupied sets:

```
actual:  O6=h,   O7=124
virtual: O6=124, O7=h.
```

The adapter uses the published `initial0_normal.blocked_start` entry to
adopt that post-block continuation without adding a move.

**X7 takes 124.** The old X6 did not own 100, so 100 remains free. Play
actual O7=100. The virtual square-source position contains all of S and
has its original unique four with hole h:

```
actual:  O6=h,   O7=100
virtual: O6=100, O7=h.
```

The square source's ordinary response must be h: its O6 board has no
immediate winning reply, and any other move leaves an immediate X win.
Its permanent certificate or later ordinary continuation can therefore
be adopted at the identical actual position. The argument requires only
an ordinary source policy. A virtual O win is never accepted as an actual
terminal result.

The broader reduction's collision branch requires X to own both 100 and
124 after the forced block. Here every possible forced X6 owns neither;
one next X move cannot take both. Consequently **all nine generic
collisions are absent**.

The source domain is also exact: for any two distinct allowed source
variables a,b, start with X5=`P union {a}`, let X6 take 124, and let X7
take b. This reaches `S union {a,b}`. Thus the smaller source contains
precisely the full two-variable family required by the early branch.

## Physical roots and the remaining frontier

Use

```
G(x,y,z) = (x,4-z,4-y)
J(x,y,z) = (y,4-z,4-x).
```

Both preserve K and all winning lines. Their inverse images give these
two disjoint physical families:

| Physical X5 base | Additional excluded cells | Actual O5 |
|---|---|---:|
| `{0,1,20,120}` | 24,100,124 | 24 |
| `{0,1,100,120}` | 20,104,124 | 104 |

In each row add one distinct cell outside the base, K, and the displayed
exclusions. There are 114 roots per row, **228 physical roots** in total.
The second row is the x/y reflection of the first.

Against the previously published selector, with **34,873 fifth roots and
38,515 fourth roots**, all **210 remaining single-child fourth gaps**
have their missing X5 child in this domain. Every missing move is X5=0.
The complete square-source reader now supplies that premise. The
[updated census](initial0_square_reuse.md) closes **all 210 of those gaps**
and reconstructs the full resulting union. Other fourth-position gaps and
earlier opening obligations remain; this is not an empty-board solution.

The optional frontier check reads the published census as an explicit
premise and checks every missing child's inclusion. It records the report
hash and does not pretend to reprove that prior census.

## Executable conditional interface and check

With `strategy_extensions` on the Python import path:

```python
from initial0_square_prefix_reduction import Family, start, advance

family = Family(square=complete_square_policy)  # Still a missing premise.
reply, state = start({0,1,14,20,120})
reply, state = advance(state, next_actual_x_move, family)
```

The source callback uses the ordinary `mode/x/o` interface documented in
the larger reduction. Each response is checked for legal actual cells and
exact occupied-set equality; a handoff needs a valid permanent certificate.
Without a source callback, the adapter raises `MissingSquareSource` at the
first square-source entry. Its excluded collision branch fails explicitly.

Run the geometry and adapter check from the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/initial0_square_prefix_reduction.py
```

To include the current frontier comparison:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/initial0_square_prefix_reduction.py \
  --frontier-report ordinary-5x5x5/strategy_extensions/initial0_residual_reuse.json
```

The gate checks the three carrier incidences, all nine forced states, the
114 canonical/228 physical root domains, both coordinate maps, and 112
move-order/transport fixtures. Those fixtures deliberately use unproved
callbacks; they return no certificate and establish no defensive outcome.
The report says `square_policy_supplied: false` and
`complete_fifth_roots_claimed: 0`. The missing source and the large normal
source are not replayed. This conditional proof is not a Lean formalization.
