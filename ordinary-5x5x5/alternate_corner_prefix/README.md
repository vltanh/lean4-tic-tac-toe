# Initially owned 124: fifth-move continuation

## Exact scope

Number `(x,y,z)` as `25*x + 5*y + z`. At O's fifth turn, consider

```
X5 contains {1,120,124}, with exactly five X marks,
O4 = {4,33,62,91},
cell 0 is free, and X5 has no current four.
```

There are **6,783** such roots. The controller answers every
later legal X move and reach an actual O win or a permanent defensive
certificate by **O10**.

The starting turn matters: O5 has not yet been played. Earlier branches where
O5=0 was already chosen require their own move-order argument. This package
does not claim those branches or an empty-board result. The proof uses Python
and C++20; it is not a Lean kernel theorem.

## Choose a free pair of outer cells

The setup uses these two body diagonals:

```
D2 = {24,43,62,81,100}
D3 = {20,41,62,83,104}.
```

| Initial class | Roots | Setup |
|---|---:|---|
| X avoids both 24 and 100 | 6,552 | Use D2; physical O5=24. |
| Otherwise X avoids both 20 and 104 | 227 | Use D3; physical O5=104. |
| Both outer pairs are intercepted | 4 | Use the explicit startup branches below. |

The coordinate maps are

```
G(x,y,z) = (x,4-z,4-y)
J(x,y,z) = (y,4-z,4-x).
```

They preserve all 109 lines and O4. Both send the fixed X marks to
`B={19,100,120}`, the original free cell 0 to 24, and the selected diagonal
to `{0,31,62,93,124}`. Replies use the actual inverse map. The 6,779 ordinary
setup roots reach exactly 6,552 canonical roots with 0, 24, and 124 free.

## Canonical replies through O7

Write `K={4,33,62,91}`, and play canonical O5=0. After X6:

| Condition | O6 | Continuation |
|---|---:|---|
| X has a current four with hole h | h | The forced-block routes below. |
| Otherwise X has taken 124 | 24 | The outer-interception source. |
| Otherwise | 124 | The complete normal core. |

The checker enumerates all **780,045** physical X5/X6 histories. For the
6,552 canonical roots, its smaller union census checks 260,008 distinct X6
sets and all 753,480 ordered histories. No X6 has won or has two finishing
holes. After each of the 372 distinct forced blocks, every surviving line
contains at most two X marks, so the next X7 is safe and quiet.

The normal branch adopts
[alternate_corner_normal](../alternate_corner_normal/README.md) at its exact
post-O6 board. That complete theorem covers all nonwinning X7 containing B
against `C=K+{0,124}` and supplies the O10 bound.

### Move-order exchanges after a forced block

If X7 still avoids 124, play O7=124. The occupied sets are exactly those
after the normal core's virtual forced O7=h; the controller adopts that
post-block state without replaying a move.

If X owns 124 but 24 is free, exchange the actual block with the outer
source's virtual O6=24. When h=24, use that source directly. Otherwise its
O7 response is necessarily h, and actual O7=24 reaches the same final sets.
This also preserves a complete later source when the response is deferred.

The remaining **nine** positions own both 24 and 124. They are exact
frontiers of the completed
[corner_prefix](../corner_prefix/README.md) early-124 controller. Its virtual
O6=31 and forced O7=h commute with actual O6=h and O7=31. The verifier binds
all nine occupied sets and exercises all **999** next X8 responses.

## The outer-interception source

The source domain is

```
X7 contains {19,100,120,124},
O6 = {0,4,24,33,62,91}.
```

It has 246,905 raw sets and exactly three genuine X-win exclusions, leaving
**246,902** ordinary positions. Its **246,880** direct entries carry O7
certificates. The other **22** entries are exact forced blocks covered by one of these
complete H8 reserves:

| Forced O7 | Fixed X marks after O7 | H8 positions |
|---:|---|---:|
| 110 | `{19,100,105,115,120,124}` plus one existing variable mark | 6,216 |
| 94 | `{19,44,69,100,119,120,124}` | 111 |
| 16 | `{15,17,18,19,100,120,124}` | 111 |

For every deferred parent, all 111 legal next X moves are bound to that
reserve's actual occupied sets and colex index. No reserve may defer again.
This checks **2,442** actual later responses using **6,438** reserve positions.
The three winning auxiliary sets are unreachable under the guarded setup.

## Four startup branches

Three intercepted-pair roots normalize to
`X5={19,100,120,124,b}`, where b is 20 or 104. Canonical O5=0 and O6=24
reach the outer source. If X6 takes 24 first, O6=31 instead reaches the
same corner-prefix early-124 family with the X24/X124 arrival order exchanged.

The final root is `X5={1,24,104,120,124}`. Play O5=0, then O6=100 unless
X6=100, when O6=20. Swapping x and y normalizes both paths to one source
with 6,441 H7 positions. Of these, 6,439 have direct certificates; the other
two forced blocks use complete 111-response H8 tables. The actual adapter
checks all 12,995 X6/X7 histories and all 444 later responses.

## Verification and interface

From the repository root:

```sh
python3 -B ordinary-5x5x5/alternate_corner_prefix/verify.py
```

The default gate fully replays both public dependencies, the original local
allocations of every new table, fresh Hall checks and crossing matchings for
every direct entry, and the complete ordinary prefix composition. Winning
and deferred tokens are regenerated or bound to checked complete reserves.
The archive has an exact member set and hashes; no discovery code, stored
matching, or unverified solver result is a proof input. Resource exhaustion
rejects the gate.

`--geometry-only` and `--composition-only` report partial checks and cannot
produce the complete-prefix result.

With `ordinary-5x5x5` on the Python import path:

```python
from alternate_corner_prefix.strategy import Family, start, advance

family = Family()
o5, node = start(x5, family)
reply, node = advance(node, next_x_move, family)
```

All replies and occupied cells are in the original coordinates. Continue
while the mode is `alternate_corner_prefix`. A `handoff` node carries the
actual permanent certificate; an `OWIN` node contains an actual winning O
line. The two coordinate inverses also transport every reserved support cell.
