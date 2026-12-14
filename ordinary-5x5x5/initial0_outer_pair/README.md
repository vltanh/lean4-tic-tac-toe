# An outer-pair source and 228 ordinary fifth roots

This package proves an ordinary nonloss continuation for **228 exact
fifth-move positions**, with a permanent defense or an actual O win by **O10**.
It also proves a new 6,441-position source through O8. The completed
`normal_six` theorem is an explicit dependency of the earlier controller.

Cells use the index `25*x + 5*y + z`, with each coordinate from 0 through 4.
Write

\[
K=\{4,33,62,91\},\qquad A=\{1,120\}.
\]

## Exact fifth-move scope

The canonical roots are

\[
X_5=\{1,20,104,120,t\},\qquad O_4=K,
\]

where the five X cells are distinct, disjoint from K, and avoid
`0`, `24`, and `124`. There are **114** such roots. Their images under
`XY(x,y,z)=(y,x,z)` are another **114 distinct roots**. The theorem includes
every subsequent legal X move in each root.

`domains.canonical_fifth(points)` is the exact canonical predicate.
`domains.roots()` returns all 228 physical roots. The manifest states the
same domain using `x_count`, `canonical_initial_base`, `o4`, and
`excluded_fifth_cells`; its exclusion list is in canonical coordinates.

The canonical controller plays O5=0. If X6 creates a four, O6 blocks its
unique hole. Otherwise it plays O6=24 when X6=124, and O6=124 in every other
case. In the mirrored early-124 branch, the physical reply is **O6=104**,
because XY sends 24 to 104.

The ordinary `normal_six` continuation applies after the usual O6=124.
The new source below applies after O6=24. The forced-block exchanges use
the same occupied sets and add no move.

## Complete new source

The source is every position satisfying

\[
\{1,20,104,120,124\}\subseteq X_7,\quad |X_7|=7,\qquad
O_6=\{0,4,24,33,62,91\}.
\]

There are **6,441** legal two-variable positions. None is already won by X;
15 have a unique current-four hole, and none has a quiet fork. The proof
contains:

- **6,425 direct H7 defenses**, using 571 original planar-support allocations;
- **16 complete H8 books**, containing all **1,776** later replies;
- **zero winning exclusions** and no unbound table entries.

Fourteen books are forced-block cases and two are quiet cases. The other
current-four position has a direct H7 certificate. Every book ends in a
pure Maker–Breaker certificate; there is no further deferred stage.

The archive retains the original masks and the little-endian colex table.
Its zero tokens are exactly the 16 named book roots. The verifier regenerates
each root and checks every legal child before permitting a temporary
deferred marker in the independent C++ table checker.

## Why the earlier exchange is valid

There are exactly 12 ordered canonical sixth-move histories in which X
creates a four. After O6 blocks its hole `h`, every live line has at most two
X marks, so every legal X7 is nonwinning.

If X7 is not 124, the virtual `normal_six` position has the unique compulsory
reply `h`. Actual O7=124 produces precisely the virtual post-O7 occupied sets.
If X7=124, the new source instead has the unique compulsory reply `h`;
actual O7=24 produces its exact post-O7 sets. Its permanent defense or complete
H8 book can therefore be adopted directly. These assertions are checked for
every forced exchange, including both physical orientations.

The finite geometry binds **2,962,860 ordered sixth/seventh histories**. The
actual adapter gate checks 26,220 sixth-move calls, 12,882 distinct physical
source lookups, 3,552 later source replies, and 1,356 distinct forced exchanges.
It also exercises 36 actual `normal_six` starts and their next replies across
every forced-hole and endpoint class. The existing `normal_six` theorem
supplies its complete later continuation through O10.

## Independent verification

From the repository root, run:

```sh
python3 ordinary-5x5x5/initial0_outer_pair/verify.py
```

The default gate:

- validates the exact package, archive-member and public-source hashes;
- independently regenerates all 109 lines and both finite domains;
- solves every new local game;
- reconstructs a fresh matching at each of the 6,425 direct positions;
- replays every one of the 1,776 H8 replies;
- checks the actual ordinary controller and both XY orientations.

No discovery code, compiled search library, cached minimax answer, saved
matching, or private file is imported. Only the exact, fully replayed late
roots receive temporary deferred markers. Resource exhaustion or any failed
check rejects the proof. The in-process verifier preserves and restores its
resource limit and shared verifier state.

The large completed `normal_six` source theorem is a pinned premise of the
default gate. To rerun its full source dependencies as well, use:

```sh
python3 ordinary-5x5x5/initial0_outer_pair/verify.py --full-sources
```

An optional `--report PATH` writes the result outside the immutable proof
inputs. Runtime timings and generated reports are not pinned dependencies.

## Actual-response interface

With `ordinary-5x5x5` on Python's import path:

```python
from initial0_outer_pair import strategy

family = strategy.Family()
o5, node = strategy.start(x5)
o_reply, node = strategy.advance(node, actual_x_move, family)
```

`start` and `fifth` are equivalent initial entry points. `advance` always
takes and returns physical cell numbers. Nodes retain canonical occupied
sets and an explicit orientation; `strategy.actual_state(node)` returns
their physical occupied sets. A terminal handoff includes the physical
certificate as `actual_certificate`.

The canonical source is also available through
`strategy.source_start(x7, family)` and, for a selected H8 book,
`strategy.source_advance(node, x8, family)`.

This is a checked finite ordinary-game strategy with explicit published
dependencies. It does not assert an empty-board solution or a Lean proof of
the certificate policies.
