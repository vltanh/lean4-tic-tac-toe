# The remaining third `{1,91,120}`

This is a finite source inventory assessment, with O2=`{33,62}`. It adds no
complete third, fifth, first-move, or whole-game claim. No source archive was
replayed and no native discovery was performed.

## Exact published entries

`assess.py` reconstructs the current 45,827 fixed-O3 fourths and the complete
early-third/second-source interfaces. The catalog contains 53,442 distinct
post-O4 occupied boards over 52,072 X4 sets. All 192 line-preserving motions
are checked. There is no exact post-O3 image of a complete third in this
catalog for the target.

The available post-O4 continuations are:

| Actual O3 | Covered X4 cells | Actual O4 |
|---:|---|---|
| 4 | 0, 37, 57 | 20 at 0; 31 at 37/57 |
| 31 | 37, 57 | 4 |
| 0 | 4 | 124 |
| 124 | 4 | 0 |
| 20 | 0 | 4 |
| 100 | 0 | 4 |

The broad-guard source supplies X4=0; the early91 source and its coordinate
swap supply 37/57; the endpoint-third bypass supplies X4=4. The separate
swapped-four source contributes no further image. A hypothetical completed
owned124 fifth family, combined with the published free124 family, adds no
post-O4 entry for this target. These misses are inventory limits, not losses
or impossibility results.

## Why O3=31 is the useful structural choice

O3=31 removes the only remaining live X-pair carrier,
`{1,31,61,91,121}`. Every unblocked line then contains at most one of the
three fixed X marks. Among legal O3 moves, only 31, 61 and 121 have this
property; 31 additionally makes two usable O-pair lines:
`{0,31,62,93,124}` and `{30,31,32,33,34}`.

One candidate reduction takes the completed O4=4 continuation when X4 is
37 or 57; uses O4=124 at X4=0; and uses O4=0 at the other 116 arrivals.
Those latter branches have 13,572 ordered X4/X5 histories. The initial
corner and all interception guards remain explicit obligations.

After O4=0, there are 6,786 fifth sets leaving124 free. O5=124 threatens93.
If93 was not already X-owned, every X6 decline permits an actual O6=93 win:
X6 cannot win first because the three fixed X marks were independent.
The forced or already-owned93 continuation has

```
X6 contains {1,91,93,120}
O5 = {0,31,33,62,124}.
```

Two completed source contracts apply exactly to 231 of those fifth sets:
the fixed4 `bypass93_source` and fixed121 `early91_121` envelopes. The finite
scan independently binds 229 of the 6,670 resulting H6 boards to these
sources (115 and114 respectively); 6,441 H6 boards remain outside the
listed source envelopes. These are exact precondition matches. A dedicated
actual adapter gate is still needed before declaring a new fifth family.

For the remaining normal body, O6 can take90 if free, otherwise94 if free,
otherwise the forced hole92. The complete geometric obligations are:

| Source before its O7 reply | Fixed X | Fixed O6 | Raw H7 states | Geometry |
|---|---|---|---:|---|
| Main | 1,91,93,120 | 0,31,33,62,90,124 | 246,905 | 246,849 quiet;56 single fours |
| Early90 | 1,90,91,93,120 | 0,31,33,62,94,124 | 6,441 | All quiet |
| Both90/94 | 1,90,91,93,94,120 | 0,31,33,62,92,124 | 113 | All quiet |

The existing bypass93 normal and early90 original allocations have exactly
the same O6 sets and can supply discovery hints. Their stated fixed4
source scope cannot be silently enlarged. Every new actual board still
requires fresh certificate acceptance and a complete independent gate.

The 117 fifths already owning124 suggest O5=32 and a30/34 counter; the
interception `{1,32,91,120,124}` remains separate. The early-X4=0 branch
also remains separate, including `{0,1,30,91,120}`. No broad search or
controller implementation has been started for these obligations.

## Files and boundaries

- `assessment.json` records every tested O3 reply, missing X4 cells, exact
  selected transport witnesses, and input hashes.
- `normal31_geometry.json` records the normal H6 memberships, all remaining
  H6 boards, and independently regenerated source classifications.
- The corresponding Python scripts regenerate those finite checks.

Existing completed source theorems are explicit premises throughout. The
separate owned124 whole-fifth gate remains the active task and this third
exception remains outside its scope.
