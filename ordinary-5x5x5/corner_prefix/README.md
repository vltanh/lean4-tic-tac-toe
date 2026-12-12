# Both-corner fifth-move continuation

## Exact statement

Cell `(x,y,z)` has number `25*x + 5*y + z`. At O's fifth turn, let

```
X5 = {0,1,120,124,t}
O4 = {4,33,62,91},
```

where `t` is any of the **117** remaining cells. The ordinary strategy
answers every later legal X move and reaches either an O win or a permanent
defensive certificate by **O10**. The earlier opening that reaches these
positions is outside this package's scope.

The certificate method and the normal continuation are dependencies of this
package; see [corner_normal](../corner_normal/README.md). This is an executable
finite proof using Python and C++20, not a Lean kernel theorem or an empty-board
solution.

## Controller

The two possible coordinate maps are

```
G(x,y,z)   = (x,4-z,4-y)
XYH(x,y,z) = (y,4-z,4-x).
```

Use `G` if X has no cell of `{24,43,81,100}`; otherwise use `XYH`. Since the four
fixed X marks meet neither this diagonal nor `{20,41,83,104}`, one fifth X mark
cannot intercept both. O5 is respectively 24 or 104. The checker regenerates all
109 lines and verifies both maps and their actual inverses.

The resulting canonical position has

```
H  = {19,24,100,120} ⊂ X5
O5 = {0,4,33,62,91}.
```

There are 113 distinct canonical roots; four have two physical preimages.
Canonical replies use this order:

| Position | Reply and continuation |
|---|---|
| X6 has a current four | O6 blocks its unique hole `h`. |
| Otherwise X6 takes 124 | O6 takes 31 and enters the interception controller below. |
| Otherwise | O6 takes 124; the next X7 enters the complete `corner_normal` family. |

There are six distinct early X6 fours. If the next X7 avoids 124, O7 takes 124:
this reaches exactly the position obtained by virtual O6=124 followed by the
normal controller's forced O7=`h`. All **672** such responses are checked. If
X7 takes 124, O7 instead takes 31; the virtual interception controller's forced
O7=`h` gives the same final O set. The checker binds all **six** double retimings.

### The early-124 interception

Here `B={19,24,100,120,124}` is X-owned and
`O6={0,4,31,33,62,91}`. All **12,769** ordered X6/X7 histories are covered,
giving 6,441 distinct X7 sets. O7 first blocks a current four. Otherwise it
takes 93 when free; if X already owns 93, it takes 112, or 118 when X also
owns 112.

The two interception tables cover 6,216 and 111 positions and finish at O8.
Fifteen literal leaves cover the case where O7 had to block a four and X8
takes 93. For every other X8 after such a block, actual O8=93 has exactly the
same occupied sets as virtual O7=93 followed by the forced block at O8. This
adopts the entire source continuation, including its later tables or a
tenth-round book where needed; it does not add a move.

## Source domains

The canonical main source has X8 containing `B` and
`O7={0,4,31,33,62,91,93}`. Its 234,136 raw positions split exactly into:

| Class | Positions | Bound |
|---|---:|---|
| Quiet, nonwinning X8 | 232,441 | Direct O8 certificate |
| X8 has a unique current four | 1,690 | Block at O8; finish by O10 |
| X has already won | 5 | Excluded auxiliary source positions |

The five winning auxiliary positions cannot occur under the guarded prefix;
the controller excludes no legal X reply in its stated domain.

The 1,690 forced parents are classified from the regenerated geometry. Fifteen
line/hole frames cover 1,650 parents using complete two-variable H9 tables of
5,995 positions each. Forty exact-parent tables cover the remaining parents
with all 109 next X moves each. These **94,285** source positions bind all
**184,210** actual ninth-move transitions from the 1,690 parents.

Of the 94,285 ninth-round positions, **94,251** have direct O9 certificates.
The remaining **34** positions each require a unique block at O9. They reach
**17** distinct equal-turn boards, each supplied with all **107** legal X10
responses and a direct O10 certificate. The archive stores these **1,819**
responses once, with exact bindings for both earlier block orders. No further
deferral is allowed.

## Verification

From the repository root:

```sh
python3 ordinary-5x5x5/corner_prefix/verify.py
```

The default gate first replays the complete `corner_normal` dependency,
including its three original source tables. It then checks this package's
original local masks, freshly solves the local games, and runs a newly compiled
C++20 checker. Every direct entry is checked by both the Hall reduction and a
fresh crossing-line matching. The only deferred main tokens must equal the
independently regenerated 1,690 current-four positions, and all their later
source domains are fully replayed. Each of the 34 deferred ninth-round tokens
must match an actual forced block and one of the 17 complete books. The Python
checker replays every tenth-round response and the actual reply interface,
including inverse coordinate transport. All 15 literal leaves and the
ordinary retiming interfaces are checked separately.

The archive is data only. Its exact member set, sizes, table domains, colex
indices, winning sentinels and deferred tokens are validated. No discovery
library, saved matching, SAT result or cached truth value is accepted as proof.
The checker bounds its address space and fails closed on resource exhaustion.

`--composition-only` checks routing against the declared sources without
replaying their complete coverage. `--geometry-only` checks geometry alone.
Both explicitly report a **partial** check and cannot produce the complete
prefix result.

## Actual reply interface

With `ordinary-5x5x5` on the Python import path:

```python
from corner_prefix.strategy import Family, start, advance

family = Family()
o5, node = start({0, 1, 120, 124, t}, family)
reply, node = advance(node, next_x_move, family)
```

Replies and node cells are always in the original board coordinates. Continue
while `node['mode'] == 'corner_prefix'`. A `handoff` node contains its actual
permanent certificate; `OWIN` is an actual completed O line. The inverse
coordinate map also transports every reserved support cell in a certificate.
