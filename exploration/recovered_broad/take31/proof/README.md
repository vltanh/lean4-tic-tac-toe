# Take31: complete-source gate and actual setup adapter

This directory contains proof code. It does not contain a completed source or a
verified receipt until the full default gate succeeds. Candidate discovery
bitmaps are selectors to be checked, never proof premises.

## Exact source contract

Before O7, X has seven marks containing
\(\{0,1,91,104\}\), and O has exactly
\(\{4,20,31,33,43,62\}\). There are 115 free variable cells and
\(\binom{115}{3}=246,905\) colex entries, indexed by
\(i+\binom j2+\binom k3\).

The independently regenerated partition is 246,510 quiet positions, 388
single-four positions, six quiet forks, and one already-winning X position.
The latter, index 55,752 with
\(X=\{0,1,26,52,78,91,104\}\), is excluded. All other **246,904** positions
must have an actual legal O7 reply followed by one of:

- a flat pure Maker–Breaker certificate on the exact resulting board; or
- a complete book for all 111 legal X8 moves, each with an actual legal O8
  and a flat pure certificate on the exact resulting board.

The O7 reply is fixed at its parent X7, before X8 is known. Books cannot defer
again and cannot contain an OWIN placeholder. A pure certificate may remain
valid on a virtual board where O already has a line; source continuation does
not use that virtual line as a substitute for defense.

The source guarantee is a permanent pure defense by O8. This is a handoff
bound, not a claim that the ordinary game ends at O8.

## Actual O6 setup

Before O6, O has \(\{4,20,33,43,62\}\). The adapter accepts each quiet X6
containing \(\{0,1,91,104\}\) with 31 free, and plays **O6=31**.
There are exactly 6,551 such X6 boards. Four other two-variable boards already
have a current X four and lie outside this setup contract:

| Extra X cells | Required current block |
| --- | --- |
| 26, 52 | 78 |
| 26, 78 | 52 |
| 52, 78 | 26 |
| 61, 121 | 31 |

The actual gate executes all 6,551 × 113 = **740,263** X6/X7 histories.
Their distinct X7 boards are precisely the 246,904 nonwinning source entries:
246,455 have three accepted predecessors and 449 have two. The excluded
winning X7 has none. Every late book is also exercised through its real
controller for all 111 X8 arrivals.

This is a source and setup theorem. It does not itself complete an earlier
opening or establish the broader counter controller's hypotheses.

## Runtime API

When imported as a package, use the source module's Family() and
controller.Family(). Both default constructors reject a missing, incomplete,
or stale verified.json.

The source exposes BASE, BEFORE, proof_inputs(), completed_receipt(), and:

    family = source.Family()
    q7, policy = family.reply(x7)
    q8, pure = family.step(policy, x8)

Policies have exact sorted x/o sets. A pure policy has
mode="pure", remaining=0, and certificate=[axis, masks].
A book policy has mode="book", remaining=1, and a standard
node={x,o,book,unknown:[]}. The step method turns a book into a pure policy
after one actual insertion. Pure continuation also supports the final
full-board draw.

The ordinary adapter is:

    family = controller.Family()
    state = family.start(x6)       # actual reply is 31
    state = family.advance(state, xp)

Each returned state includes actual reply, x, o, and kind.
Kinds are seventh, book, handoff, OWIN, and DRAW.
Only the ordinary adapter recognizes a win on its actual O set.
A handoff remains executable through subsequent legal moves.

## Candidate normalization

Run from the repository root, after the candidate snapshot has no unbound
nonwinning zero:

    python3 -B exploration/recovered_broad/take31/proof/finalize.py \
      --candidate exploration/recovered_broad/take31/propagation/snapshots/passNNN \
      --late exploration/recovered_broad/take31/complete_late.json

Omit --late only when every required entry is directly covered. The optional
late file is a map from decimal colex index to:

    {"reply": q7,
     "node": {"x": [...seven cells...],
              "o": [...BEFORE plus q7...],
              "book": {"xp": [q8, [axis, [m0,m1,m2,m3,m4]]], "...": "..."},
              "unknown": []}}

Each book must have exactly the 111 legal keys, with flat certificates.
The exporter verifies immutable candidate-file hashes, retains original
certificate values, removes unused rows, remaps positive token IDs, and
requires exact zero/book equality. It writes source.json, source.coverage,
source_late.json, and a candidate-only provenance report.
It neither certifies a game nor writes verified.json.

## Fresh verification

    python3 -B -u exploration/recovered_broad/take31/proof/verify.py

Requirements are Python 3.10 or newer, a C++20 g++, and the pinned public
standard-library proof primitives already in the repository. The verifier
does not import a discovery engine, candidate loader, saved matching, or
saved minimax answers.

The gate freshly solves the local games for every retained original at an
actual witness. These games depend only on O and the support masks; every
other assigned X board is separately checked for occupancy and receives a
fresh transversal matching. A freshly compiled independent C++ checker
enumerates every colex position, checks those matchings, and cross-checks
supported degree-three Hall tests. Its full classification byte array must
equal the independent Python reconstruction.

Every book's complete actual child domain and every flat terminal certificate
receive fresh checks. The gate then executes the actual setup/controller
census and every unique late-book callback. Complete sample plays additionally
exercise the permanent-response interface; all future histories are justified
by the pure-defense theorem, not by those samples.

The proof process uses a restorable 512 MiB address-space limit, bounded exact
memo retention, and a 240 MiB peak-RSS gate. All original solver aliases,
counter values, and address-space limits are restored. Operational timing/RSS
are printed separately from the deterministic receipt. An outer job timeout
should still bound the whole process.

The default gate installs verified.json only after success. --report PATH
instead writes a fresh deterministic receipt at another path. An existing
receipt is accepted only if its bytes are identical. Proof inputs are pinned
before and after replay; the receipt binds executable proof code, certificate
files, and the transitive public primitive inputs. README and discovery files
are not logical premises.

This is an independent Python/C++ certificate replay. It makes no claim that
these source certificates have been checked by Lean.
