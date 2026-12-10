# Two fifth roots with both counter endpoints occupied

This package proves an ordinary nonlosing continuation for either exact
fifth root

```
X5 = {1,41,83,120,124}  or  {1,43,81,120,124}
O4 = {0,33,62,91}.
```

Every play reaches a permanent Maker–Breaker defense by **O7**. The second
root is the checked x/y reflection of the first. This theorem concerns
these two fifth-move positions; it does not assert a complete opening or
the full family of fifth positions containing {1,120,124}.

## Actual move policy

At the first root, play O5=20. If X6 is not 104, play O6=104. Every X7 then
uses the complete 6,441-position source with fixed X marks
`{1,41,83,120,124}` and O6=`{0,20,33,62,91,104}`.

If X6 is 104, play O6=4 instead. The literal collision book covers all 113
legal X7 responses at X6=`{1,41,83,104,120,124}` and
O6=`{0,4,20,33,62,91}`. Every entry is a direct O7 certificate.

For the reflected root, the first reply is 100, the normal next reply is 24,
and interception of 24 receives O6=4. The checked reflection pulls both
replies and certificates back to the actual occupied board.

The fixed X5 marks have at most two marks on each O5-live carrier. Thus no
X6 can create a four, and no actual X7 can win before the source reply.
The collision's six fixed X marks also have live incidence at most two.
The normal source includes its three current-four positions and blocks
their unique holes.

## Constructive interface

`strategy.Family()` validates the manifest, completed receipt and exact
source hashes. `family.start(x5)` returns the actual O5 reply and state.
`family.advance(state,xp)` returns the next actual reply and continuation.
States contain `kind`, `reply`, `x`, and `o`; a handoff also contains its
flat permanent certificate. Subsequent handoff responses use the published
pure defensive-response primitive, including actual O wins and full-board
draws.

`strategy.proof_inputs()` returns the exact package and public-primitive
bindings. It does not construct a policy from incomplete candidate data.

## Default full gate

Run this package's `verify.py` with Python assertions enabled. It freshly
solves every original local game, freshly compiles the public checker, and
compares exact Hall conditions with independent fresh matchings at all
6,441 normal-source positions. It replays all 113 collision leaves, all 230
actual sixth replies, and all 25,990 actual X6/X7 histories across the two
orientations. It additionally checks one post-handoff response for each
sixth history and all 375 support-cell reflection basis cases.

Only original source masks and complete literal books are proof inputs.
No discovery program, candidate bitmap semantics, saved local-game answer,
or earlier source-coverage receipt is trusted by the gate. Runtime aliases,
caches and address-space limits are restored, and every input hash is
rechecked at the end.

The generated `verified.json` is deterministic at a fixed repository
location: all input paths are repository-relative, and timing and memory
values are printed separately. Use
`--report /path/to/run-report.json` to save those measurements. Repeated
default runs therefore preserve the authoritative receipt's hash, including
after cloning the repository at a different absolute path. When moving the
package to a different location within the repository, run the full gate
once to bind its new repository-relative paths.

The manifest pins this package's source files and the existing public
verifier, Hall and permanent-response primitives. It has no dependency on
private exploration modules or the unfinished larger owned124 sources.
