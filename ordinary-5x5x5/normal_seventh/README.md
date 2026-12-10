# Complete seventh-move continuation with X at 93

This package gives an ordinary nonlosing continuation from **6,913,330
positions after X's seventh move**. In every stated position O can establish
a permanent full-board defense by **O8**, against every subsequent legal X
move. The game itself need not end at round eight.

The starting occupied sets are

```
X7 = {1,93,120} ∪ T, |T|=4
O6 = {0,4,33,62,91,124},
```

where T consists of any four distinct unoccupied cells other than 31, and X
has not already won. Thus 31 is empty at the starting turn. The full variable
domain has `C(115,4)=6,913,340` sets, of which exactly ten are genuine X wins.
No later X interception of 31 is excluded.

Cells have index `25*x + 5*y + z` for coordinates from 0 through 4. All 109
ordinary five-cell straight lines are winning lines; the game stops at an
actual win. The theorem is conditional on reaching the stated occupied sets.
It does not supply an earlier opening controller or settle the empty-board
outcome. The independent Python verification is not yet formalized in Lean.

## Explicit dependency and replay

The proof uses the complete [universal normal H8 family](../normal_universal/README.md):
with

```
B = {1,93,120}
Q = {0,4,31,33,62,91,124},
```

every nonwinning X8 containing B and avoiding Q has a defensive O8 reply.
That source theorem covers 153,474,984 positions, excluding exactly 1,164
already-winning X sets. Its handoffs prevent all future X wins as a
Maker–Breaker defense; a virtual O win is not used to justify a reply.

From the repository root, run this package's complete composition/data gate:

```sh
python3 ordinary-5x5x5/normal_seventh/verify.py
```

This regenerates the exact root partition, independently checks every
collision certificate, checks all 518,100 forced-reply exchanges, and exercises
the actual response interface. It treats `normal_universal` as an explicit
proved dependency. The output records that the source was not rerun.

To freshly replay that dependency in the same command as well:

```sh
python3 ordinary-5x5x5/normal_seventh/verify.py --full-source
```

The default gate needs Python's standard library and the public source proof
files. `--full-source` additionally requires a C++20 compiler; `--compiler`
selects it. `--report PATH` saves the freshly checked counts. Both modes
require assertions and are capped at 512 MiB.

## Seventh reply

Let C be the displayed O6 set. A **four** is a live line with four X marks
and one empty cell. Every C-live line contains at most one point of B, so
each four uses at least three of the four variable X marks. Two distinct
fours would need at least five variable marks, because distinct geometric
lines meet at most once. Therefore the starting X7 has at most one four.

| X7 condition | Positions | O7 |
|---|---:|---|
| No four |6,908,616|31|
| The sole four's hole is 31 |4|31|
| An outside four has hole h≠31 |4,710|h|
| **Total** |**6,913,330**| |

All three replies leave no live X four. Hence no legal X8 move can win
before O's next response.

### The default O7=31 branch

O's seven marks are now exactly Q. X already owns B. Every legal X8 is
therefore a nonwinning member of the complete source family, which supplies
the actual defensive O8 reply. This covers all 6,908,620 parents in the first
two rows, including all later legal X moves.

### The forced outside block

Suppose O7=h was forced by the four. If X8 does not take 31, consult the source
family at the **same X8 set** with virtual O7=Q. The old four is still live
with free hole h, so a Maker–Breaker defensive reply must be h. Actual O8=31
reaches exactly the same final O set:

```
(C ∪ {h}) ∪ {31} = Q ∪ {h}.
```

The source certificate applies unchanged. The virtual X8 position is
nonwinning: the only X7 four was the one blocked at h, and h was unavailable
to X in the actual move. The source family's winning exclusions are thus
unreachable in this use. The checker binds all 4,710×110=518,100 such replies
to their exact actual and virtual occupied sets.

The one remaining choice is actual X8=31. The compact archive
[collisions.json.gz](collisions.json.gz) contains a directly checked O8 reply
for **every one of these 4,710 actual positions**. No missing collision is
replaced by a sampling argument or an extra turn.

## Independent certificate boundary

The archive contains only actual X/O sets, a legal O reply, and five planar
support masks with a slicing axis. It contains no trusted matching, solver
output, saved coverage graph, or discovery-library dependency. The verifier
regenerates its complete 4,710-root domain and rejects omitted, duplicated,
extra or malformed records.

For every leaf, Python solves each finite planar support game by exact
minimax and reconstructs a fresh two-cell transversal matching for every
remaining crossing line. These components supply a permanent defense
against all later X play. Memoization stores only completed exact answers;
bounded cache eviction changes recomputation, not acceptance.

The archive is 63,739 bytes. Its SHA-256 is
`175a797fbc032eadee5e5aa956ba278e37d7cdbd3ba8e32aaafbadf1e7733eb4`.

## Constructive interface

[strategy.py](strategy.py) provides `start(x7)`, which returns the actual O7
reply and a continuation node. Call
`advance(node, xp, normal_family, collision_family)` for the next legal X
move, using `normal_universal.strategy.NormalFamily` and this package's
`CollisionFamily`. It returns the actual O8 reply and a permanent defensive
certificate, independently checked at the actual final position.

The exact partition represents 767,379,630 possible X8 responses across the
stated starting roots. The quiet-parent quantifier follows from the source
theorem and the no-four guard; the forced parents additionally receive a
literal complete retiming check and all 4,710 collision certificates.
