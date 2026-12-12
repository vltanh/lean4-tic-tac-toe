# Complete X31-owned seventh-move continuation

Using the complete `normal_companion` source theorem, this package gives
an ordinary nonloss strategy from every nonwinning position

```
X7 contains {1,31,120}
O6 = C = {0,4,33,62,91,124}
93 is free
```

All **6,913,330** such roots are covered. O reaches a permanent defensive
certificate by **O8**, including 18 roots that hand off immediately at O7.
Every later legal X choice is included. This is a certificate theorem,
not a Lean theorem or an empty-board result.

Cells use `25*x + 5*y + z`, with coordinates 0 through 4. There are
`C(115,4)=6,913,340` raw seven-X sets in this frame; exactly ten already
win for X and are excluded.

## Disjoint controller

| Actual X7 position | Roots | O's route |
|---|---:|---|
| One of 18 quiet fork guards |18 | Direct O7 certificate |
| Other quiet roots, or the unique four has hole 93 |6,908,602 | O7=93, then the transformed companion source |
| A unique four with a different hole h |4,710 | O7=h; all actual X8 replies are handled below |

There are 4,714 current-four roots in total, including the four with hole 93.
The fixed X base meets each C-live line in at most one point. Two
four-lines would require at least five additional X marks, so a seven-X
member cannot have two current four-lines.

After a forced O7=h with h≠93:

* If X8=93, use one of the 4,710 literal collision certificates.
* Otherwise, interpret the actual X8 against virtual O7=C+{93}. When
  that virtual position has a single four, its defensive O8 reply is
  forced to h. Actual O8=93 reaches the same final X and O sets.
* The 18 virtual double-four positions require an explicit exception.
  Their two actual O7 orientations are covered by 36 literal certificates.
  They occur in 72 of the 518,100 parent/reply bindings with X8≠93.

Thus all 518,100 continuations with X8≠93 split exactly into 518,028 valid
source retimings and 72 directly certified exceptional bindings.

## Exact source premise and exclusions

The common coordinate-rank permutation `(0,3,2,1,4)` preserves all 109
winning lines. It fixes C, swaps 31/93, and maps the source request to

```
canonical X8 contains {3,93,120}
canonical O7 = {0,4,31,33,62,91,124}
```

`normal_companion` proves this eight-X family after excluding exactly
1,164 genuine X wins and 18 double fours. Certificates and replies are
pulled back by the actual involution; every returned certificate is
checked again in the actual coordinates.

The exclusion guards are complete. Removing one of the five variable
marks from each excluded double-four position gives exactly 18 quiet
seven-X predecessors and 72 current-four predecessor bindings. The quiet
predecessors are precisely the direct O7 guards: nine forks at 6 and nine
at 26. No other quiet predecessor can reach an excluded double four after
O7=93. A quiet X7 also cannot win immediately at X8. The four hole 93
roots become quiet when O blocks 93, and none is an excluded predecessor.

For the current-four retiming, the actual O7 block already removes one
of the two virtual threats. O8 blocks the other, and the archived pure
defense is checked at those actual occupied sets. A virtual exclusion is
never treated as a successful source response.

## Proof data

`guards.json.gz` contains only actual-position certificates:

* 4,710 O8 collision leaves, consisting of 4,440 star-line lifts and 270
 nonstar leaves;
* 18 direct O7 quiet guards;
* 36 O8 double-four orientations.

The star collision certificates were obtained by deleting the one filler
mark, using a completed `both_inner` defense whose reply is forced to h,
then restoring that mark with the exact component response. The nonstar
leaves were also materialized. These construction sources are not needed
by the released checker: every final literal certificate is included and
replayed directly.

No saved local-game result, crossing matching, native search oracle, or
coverage checkpoint is trusted. Each certificate's planar games are
solved by exact Python minimax, and its transverse matching is rebuilt.

## Verify

From the repository root:

```bash
python3 -B ordinary-5x5x5/inner_seventh/verify.py
```

The default gate regenerates the exact root partition and all excluded
source predecessors, checks every literal certificate, checks all 518,100
retimings, and exercises the actual response interface. The complete
`normal_companion` theorem remains an explicit source dependency.

To replay that complete source from original masks as well:

```bash
python3 -B ordinary-5x5x5/inner_seventh/verify.py --full-source
```

The full-source option needs a C++20 compiler and checks all 153,474,966
nonwinning, non-double-four source positions. Resource limits and the
previous exact-game solver are restored after verification. Failure to
finish or any failed assertion rejects the check.

## Actual response interface

Add `ordinary-5x5x5` to Python's module path:

```python
from inner_seventh.strategy import Family, start, advance

family = Family()
o7, node = start(x7, family)
if node["mode"] not in ("handoff", "OWIN"):
    o8, node = advance(node, x8_cell, family)
```

The returned O move is legal in the actual position. A handoff includes
its permanent defensive certificate. An `OWIN` node contains an actual
O winning line. The controller has no unhandled branch within its stated
domain, subject to the complete source premise above.
