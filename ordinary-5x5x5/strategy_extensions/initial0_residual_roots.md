# Six additional complete initially-owned-0 fifth roots

With O4=`{4,33,62,91}`, the following six X5 positions now have complete
ordinary continuations through **O10**:

| Canonical source anchor | First root | Its x/y reflection |
|---|---|---|
| 2 | `{0,1,14,20,120}` | `{0,1,54,100,120}` |
| 52 | `{0,1,20,64,120}` | `{0,1,64,100,120}` |
| 102 | `{0,1,20,114,120}` | `{0,1,74,100,120}` |

The proof uses **35 shared literal slice allocations in 2,779 bytes**. They
close the only interception left by a two-corner setup. Every other branch
enters the previously complete
[fixed-X24 normal continuation](../initial0_normal/README.md).

These are complete fifth-position theorems, including all later opponent
moves. They do not supply the earlier opening and do not solve the game
from the empty board. The implementation and fresh checks are Python;
this is not a Lean formalization.

## 1. The two-corner setup

First consider an unreflected root. Play **O5=24**.

- If X6 is not 100, play **O6=100** and enter the complete normal family.
- If X6 is 100, play **O6=124** and enter the new direct O7 source.

For a reflected root, the corresponding moves are O5=104, the ordinary
O6=20, and the alternative O6=124 when X6=20.

Every O4-live carrier contains at most two marks of the starting X5 set.
Consequently X6 cannot win or create a four, so these O6 moves are legal
and do not ignore a forced block. After X6, every surviving carrier has
at most three X marks. The next X7 cannot already be a win. This
incidence argument supplies all next-move safety checks; it does not
require enumeration of ordered X6/X7 pairs.

## 2. Exact entry into the normal source

Use the board automorphism

\[
g(x,y,z)=(x,4-z,4-y).
\]

It preserves O4 and all 109 winning lines. It sends actual O5=24 and
ordinary O6=100 to canonical O marks 0 and 124, respectively. Thus the
canonical post-O6 set is exactly

```
O6 = {0,4,33,62,91,124}.
```

The canonical X set contains `{19,24,120}`. After every legal next X7 it
is a nonwinning seven-mark position in the complete `initial0_normal`
domain. Its public controller therefore gives an O win or permanent
defense by O10.

For reflected roots, first exchange x and y and then apply g. The adapter
transports actual replies, permanent targets, and every intermediate
normal-controller state back to the original board. The normal theorem
remains an explicit prior dependency; this small gate checks its pinned
manifest, source replay report, and file hashes without replaying its
13,351,949 source positions.

## 3. The intercepted corner produces a small source

If actual X6=100 and O6=124, the same automorphism gives

```
fixed X6 = {19,20,24,120,124} union {a},  a in {2,52,102}
O6       = {0,4,33,62,91,100}.
```

For each anchor a, all **113 legal next X7 choices** have a direct O7
reply establishing permanent defense. Every such X7 is nonwinning. A
certificate consists only of an O reply, one slicing axis, and five
25-bit local support masks.

The [literal input](initial0_residual_roots.json) stores a single pool of
35 allocations, shared by all three anchors. No source outcomes, position
coverage list, chosen matching, or cached game solution is stored. A
candidate allocation can be reused at any anchor and next X cell that
avoid its reply and reserved supports and leave a valid crossing-line
matching. In particular, its original discovery position is not a proof
hypothesis.

For each listed anchor, the reader discards allocations whose reply or
support collides with that anchor. It then solves the remaining local
games exactly and reconstructs a fresh matching for every one of the 113
next-X positions. An uncovered position is an error, and the source is
never exposed as complete unless all positions pass.

Cell 72 is included among the next-X choices. The source does not assume
that its frequently used O7 reply 72 remains free: anchors 2 and 52 have
separate checked allocations answering X7=72 with O7=46, and anchor 102
answers it with O7=98. The other allocations include replies 21 and 23
as needed.

The largest local support has thirteen cells. The disjoint-component
strategy protects every live full-board line indefinitely, so a direct
O7 certificate proves all later play rather than only a fixed horizon.

## 4. Actual strategy interface

With `ordinary-5x5x5/strategy_extensions` on the Python import path:

```python
from initial0_residual_roots import Family, start, advance

family = Family()  # Freshly checks all three complete 113-position sources.
reply, node = start({0,1,14,20,120}, family)
reply, node = advance(node, next_x_move, family)
```

Each call to `advance` consumes one legal actual X move and returns exactly
one legal actual O reply. Nodes keep actual occupied sets. A `permanent`
node continues with its checked component policies; an `OWIN` node has an
actual O line. Normal-family source archives are loaded lazily when their
actual policy lookup is needed.

The schema lists anchors, but does not trust them as complete: each listed
anchor's entire source is rebuilt. The implementation also checks the
starting-root incidence bound separately for every anchor, so adding a
new anchor requires both its source defense and the earlier setup guard.
No maximality or completeness claim is made about unlisted anchors.

## 5. Fresh verification

Run from the repository root:

```bash
python3 -B ordinary-5x5x5/strategy_extensions/initial0_residual_roots.py
```

The gate checks:

- All original local allocations and **339 anchor-bound source positions**,
  representing **336 distinct actual X7 sets**.
- All **690 actual X6 branches** of the six fifth roots.
- **684 normal entries**, with all 77,292 possible next X7 choices certified
  by the incidence bound and exact source-domain membership.
- All **678 actual O7 permanent handoffs**, including both board orientations.
- **1,356 later actual component-policy replies** as interface checks.
- Six actual calls through the public normal controller ending in real O8
  wins when X refuses the counter.

The permanent local-game proofs cover every future move; the later reply
fixtures check the implementation's bookkeeping. The normal-controller
fixtures require no invented policy callback: they use the public
controller and a counter-refusal route that does not need a source-table
lookup. The large normal source theorem is reported as a dependency,
not as freshly replayed coverage.
