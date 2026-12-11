# Last4 primary source gate — reconstruction draft

This package checks the two primary source families for the separate
X3={0,1,4} route. It does not claim either source complete, nor a completed
third position or empty-board strategy. Source data and completed receipts are
intentionally absent until their independent gates succeed.

For ghost g in {41,83}, the fixed X cells are {0,1,4,g}, and the six fixed O
cells are {3,20,33,62,104,124-g}. Three additional X cells range over the 115
remaining cells. The independent geometry has 246,905 positions: 246,849 quiet
positions and 56 positions with one current four. There are no X wins or
quiet forks in this specified family.

Every quiet position must select a checked flat O7 slice certificate. Every
current-four position must play its unique forced O7 block and supply an exact
111-entry flat H8 book. This format does not accept a virtual O win as an early
exit: the source remains a pure defense after handoff.

## Proof boundary

The candidate search programs, their coverage bitmaps, and their saved local
game answers are not imported by the proof gate. A coverage token only selects
a retained original certificate. The gate checks every original's local games
freshly through the unchanged public exact solver, and the C++ checker runs a
fresh augmenting-path matching for every actual quiet position. Its Hall
cross-check is diagnostic, never a substitute for fresh matching.

All 56 x 111 H8 leaves receive their own fresh public certificate checks.
The actual controller then executes all 740,715 ordered X6-to-X7 histories,
the 6,216 unique book callbacks, and sample pure continuations to a full board.
Each of 246,905 X7 sets must occur through exactly three predecessors.
Every finite callback is compared with the exact actual occupied sets and
certificate. Future pure play uses the pinned existing defensive-response
primitive. The sample plays are not an exhaustive claim about later histories.

The exact source files, implementation, shared primitives, matching header,
and package initializers are pinned. A public Family constructor requires a
complete, matching receipt. The verifier has a private unreceipted reader and
proves restoration of runtime aliases, counters, address-space limits, and a
nested exception path. Complete receipts contain no timing fields.

These are external Python/C++ certificate checks. They are not a concrete Lean
kernel proof of the new archives.

## Commands

Run the independent Python/C++ census before data is available:

~~~sh
python3 -B -u ordinary-5x5x5/last4_sources/verify.py --ghost 41 --geometry-only
python3 -B -u ordinary-5x5x5/last4_sources/verify.py --ghost 83 --geometry-only
~~~

After quiet discovery covers all 246,849 positions, normalize it with the
complete forced-book export:

~~~sh
python3 -B ordinary-5x5x5/last4_sources/finalize.py --ghost 41 --quiet PATH_TO_SNAPSHOT --books PATH_TO_FORCED_EXPORT
python3 -B -u ordinary-5x5x5/last4_sources/verify.py --ghost 41
~~~

Repeat with ghost 83. The finalizer refuses missing quiet positions, wrong
forced sets, incomplete books, changed snapshot hashes, and overwriting
different artifacts. It never writes a verified receipt.

## Source API

Family(ghost).start(x6) accepts exactly a six-X setup position in its frame
and returns a depth-two dispatch. Family.step(policy,xp) returns the legal
actual O reply and a depth-one book or permanent pure source. A pure source
continues until the full-board DRAW. Family.proof_inputs() includes its
completed receipt; module proof_inputs(ghost) lists the gate's direct inputs.

The current files reconstruct the inaccessible native draft. They do not
assert byte identity with that draft or inherit its unrecorded execution.
