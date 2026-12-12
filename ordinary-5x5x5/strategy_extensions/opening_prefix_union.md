# Complete opening union: initial0 and endpoint continuations

The combined source selector covers **41,821 main fifth-move roots**,
**45,126 fourth-move roots**, and **eighteen third-move roots**, through O10.
It preserves the complete [initially-owned-zero prefix](initial0_prefix_reuse.md)
and both independently completed [endpoint roots](endpoint20_prefix.md).
The empty-board result and complete first-move classes remain open.

Use cell index `25*x+5*y+z`. The fifth frame has fixed X marks `{1,120}`
and O4=`{4,33,62,91}`. The fourth frame has fixed X mark 1 and
O3=`{33,62,91}`. A round bound means an actual O win or a permanent defense
has been reached; ordinary play may continue after the defensive certificate.

## Exact union

| Completed layer | Initial0 composition | Additional endpoint roots | Combined |
|---|---:|---:|---:|
| Main fifth roots | 41,821 | 0 | **41,821** |
| Fourth roots | 45,124 | 2 | **45,126** |
| Third roots | 16 | 2 | **18** |

Against the latest published endpoint baseline of 35,083 fifth roots,
38,943 fourth roots and six third roots, the additions are **6,738 fifth
roots, 6,183 fourth roots, and twelve third roots**. The initial0 census
independently retains all prior residual and square-source claims.

The 42,525 regular fourth roots play O4=4. Another 2,599 use a transported
O4=120 policy. The two endpoint roots `{1,4,20,120}` and `{1,4,100,120}`
play O4=0, with the stronger bound O9. They are disjoint from the initial0
fourth family. These earlier O4=0 continuations do not add positions to the
standard O4 fifth frame.

All **5,279,742** legal fifth histories of the 45,126 fourth roots are checked:

| Actual fifth continuation | Histories |
|---|---:|
| Immediate O5 win | 5,147,152 |
| Exact completed-source entry | 132,590 |
| **Total** | **5,279,742** |

The endpoint part contributes exactly 234 entries: 232 use O5=124;
the two X5=124 exceptions use O5=24 or its coordinate-swapped reply 104.
The selector regenerates the 109 lines, checks the endpoint coordinate
map, and binds both occupied sets and the actual ordinary turn. There is
no ignored X5 win and no extra virtual move.

## Eighteen complete third roots

Against O2=`{33,62}`, each root below plays O3=91. Every one of its 119
legal X4 children enters the complete fourth selector, for **2,142 checked
bindings**.

| Fixed X marks | Possible third X cell |
|---|---|
| `{0,1}` | 45, 95, 105, 115, 121, 123 |
| `{1,20}` | 45, 95, 120 |
| `{1,37}` | 115, 121 |
| `{1,57}` | 95, 121 |
| `{1,100}` | 105, 115, 120 |
| `{1,124}` | 121, 123 |

All prior six completed thirds remain included. The last two endpoint
children were exactly the missing X4=4 moves for `{1,20,120}` and
`{1,100,120}`.

This is the exact domain of this selector, rather than an exhaustive union
of every separately published source family in the repository. The
remaining main fifth complement has 231,998 roots. The selected third
frontier contains 724 roots with exactly one missing fourth child: 700
lack X4=4 and 24 lack X4=120. A missing selector entry is an unfinished
proof obligation, not evidence of a forced X win.

## Source prerequisites and replay

The initial0 package separately replays every new source allocation,
matching and later book, followed by all 780,045 setup histories and the
actual prefix controller. Its previously completed normal, corner and
small-source policies remain explicit hash-bound premises.

The endpoint package separately replays both restricted 6,441-position
counter sources and its 338-position interception source, then checks the
one-block reset and every actual ordinary continuation. Its geometric
reset has a generic Lean lemma; the concrete source policies and this
finite union are external proofs, not Lean game-outcome theorems.

The union checks exact bytes of both cumulative source inputs and every
endpoint premise before and after its census. It regenerates the full
initial0 census once, then independently binds the two endpoint policies;
it does not retain duplicate copies of the large predecessor selectors.
The separate endpoint census remains reproducible and is retained in the
repository verification script.

From the repository root:

```sh
python3 -B ordinary-5x5x5/initial0_prefix/verify.py
python3 -B ordinary-5x5x5/strategy_extensions/endpoint20_prefix.py
node --max-old-space-size=256 ordinary-5x5x5/strategy_extensions/opening_prefix_union.cjs
```

The complete source gates and the census run separately. The census does
not use a discovery solver or reinterpret completion flags as certificates.
An independent Python set union agrees on all fourth roots, eighteen third
roots and the exact remaining one-child frontier. The canonical sorted-key
SHA256 values are:

```text
fifth:  fdb64936f6b39fbdda4df16cffc217cbed4555d1d0017e6a19b1f28a619a45bf
fourth: 83887390bba1b203db82d49f6974e592cf9a7aa3e04ee7252fbe32fa6a6e9170
```

## Selector API

```js
const {buildOpeningPrefixUnion} = require("./opening_prefix_union.cjs");
const family = buildOpeningPrefixUnion();
family.fifthSource([0,1,2,3,120]);
family.fourthSource([1,4,20,120]);
family.fifthContinuation([1,4,20,120],124);
family.thirdSource([1,20,120]);
```

These functions return proof-source entries with forward and inverse cell
maps. The named Python controllers implement the actual subsequent game
policies. An entry outside the completed domain reports `unresolved`;
source selection is not an empty-board playing strategy.
