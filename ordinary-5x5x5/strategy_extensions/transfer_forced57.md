# A new forced-response family obtained by local certificate transfer

Use cell numbering `25*x + 5*y + z`, with coordinates in `{0,1,2,3,4}`.
Set

\[
F=\{1,7,32,82,93,107,120\},\qquad
O_7=\{0,4,31,33,62,91,124\}.
\]

**Verified family.** For every

\[
v\in \{0,\ldots,124\}\setminus(F\cup O_7\cup\{57\}),
\]

O has a nonlosing strategy from the position `X=F∪{v}, O=O7`, with O to
move. There are 110 such choices. O first plays 57, then uses one of 20
retained local-slice and transverse-pair certificates.

The same reply also gives a verified defense from the isolated position

\[
X=\{1,32,55,56,58,59,93,120\},\qquad O=O_7.
\]

This is a new late-position family. It does not show that O can force these
positions from the empty board or from an unverified opening.

## Why the first reply is uniform

Every position in the 110-choice family has X at 7, 32, 82, and 107. These
are four cells of the line

\[
\{7,32,57,82,107\}.
\]

Thus O can block their immediate threat at 57. The isolated position has
the analogous threat on `{55,56,57,58,59}`. Neither family has an already
completed X line.

## Why twenty matchings suffice for all 110 choices

Fix a candidate support after O plays 57. The five local games depend only
on the eight O marks and the five support masks. They can be verified once.
They remain valid for any variable X cell outside those supports.

For the transverse lines, first remove only the seven fixed X cells, O's
eight cells, and the local supports. One double matching assigns two
distinct free cells to each transverse line. By the alternating-path lemma
in `matching_reduction/README.md`, reverse reachability from its unmatched
cells identifies **exactly** which one-cell deletions leave a double
matching possible.

Consequently each retained support certifies an entire set of choices of
`v` using one matching. The union of the twenty safe-deletion sets contains
all 110 legal choices. This proves the whole parameterized family without
checking 110 separate game trees or 110 separate matchings.

The local supports and transverse pairs are disjoint. On a move into a
local support, O follows that local game's defense. On a move into a
reserved pair, O claims its mate. Any X winning line would complete either
a locally defended target or a transverse pair, which these responses
prevent. Moves outside the allocated resources can be answered by a free
move; preemptively claiming O cells cannot hurt a defensive strategy.

## What changed in the transferred certificates

The original normal handoff uses fixed X cell 57. The new family instead
uses X32 and O57. Its verification reuses many existing local supports,
but is not a relabeling of the whole residual game:

- Some supports remain valid after moving the final O reply to 57.
- Others replace the affected slice with an eleven-cell local defense.
- The last gaps are repaired by replacing one local support cell with two
  others in the same slice; the other four local games stay intact.

For example, a repair for `v=13` removes local cell 13 and adds 14 and 15.
Its safe-deletion set simultaneously covers
`{13,23,38,43,63,68,74,98,99,118,123}`. A different repair removes 68 and
adds 66 and 73, covering eleven choices at once.

All retained supports are reverified independently. Their origin in the
old table is provenance only, not an assumption in the final checker.

## Reproduction

From `ordinary-5x5x5`:

```sh
python strategy_extensions/transfer_forced57_complete.py
```

This reads only the compact `transfer_forced57_complete.json`, checks its
local games, computes twenty safe-deletion frontiers, and checks the
isolated handoff. The observed run took less than one second and reported:

```text
VERIFIED 110 one-variable positions with 20 matchings, plus one isolated handoff
```

The complete JSON includes every support mask needed to replay the proof.
The discovery scripts and the original multimillion-entry coverage table
are not required by this checker.
