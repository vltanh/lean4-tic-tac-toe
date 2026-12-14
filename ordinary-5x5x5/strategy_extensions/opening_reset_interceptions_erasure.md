# Erase the virtual X93 claim

This extension uses the same **ten original support rows and 625-byte data
file** as [the fixed-prefix interception proof](opening_reset_interceptions.md).
It adds no response table. Fresh local-game and matching checks produce
**388 permanent seven-X prefixes**. A counting argument and one virtual
move then cover **39,004 X8 positions**, or **41,380** when combined with
the existing marker transport. The larger total includes the 6,600 positions
of the earlier package.

The scope remains the 20 compatible early-reset roots and interceptions of
31 by X8. It does not close every X31 position, the X9=31 branch after a
second block, or the empty-board game.

The broader [clean post-block theorem](../clean_forced_companions/README.md)
now supplies those later defenses with its larger source package. This note
records a smaller proof for the stated subset; its exclusions are not
unresolved positions in that complete later theorem.

## Replacing the source's fixed X mark

For an early reset with old X set X5 and forced hole h, write

\[
 F_h=X_5\cup\{31\},\qquad O_7=C\cup\{h\},\qquad
 C=\{0,4,33,62,91,124\}.
\]

The previous package gives a permanent defense for
\(F_h\cup\{93\},O_7\). Its original certificate consists of an axis and
five masks of reserved empty cells. Each mask supports an independently
defensible local game. The transverse carriers receive fresh disjoint
pairs outside those local supports.

Remove the virtual X claim at 93 and consider a different actual seventh
X mark q. The actual source position is now

\[
 F_h\cup\{q\},\qquad O_7=C\cup\{h\}.
\]

The verifier tries two small edits of the original five masks:

1. Remove q from its reserved mask, if it was reserved.
2. Optionally reserve the newly free cell 93 in its plane as well.

The second edit is unavailable when q=93. For each candidate, the verifier
rechecks every actual local game and constructs a fresh double matching
for all transverse lines. It also verifies that every reserved cell is
actually free. A failed local game or failed matching rejects the candidate.
The argument does not assume that exchanging two X marks preserves a
strategy.

Removing the virtual mark can help in either part of the construction.
Cell 93 may become an additional local response, or remain available to the
crossing matching. Rebuilding that matching permits its assignments to move
along alternating paths; the original reserved pairs need not remain fixed.

This yields 194 accepted q values across the ten coordinate representatives.
Exchanging the first two coordinates produces the other 194. The transformed
mask supports and matchings are checked at their actual positions too.
Of the **388** resulting prefixes, **52** use the edit that reserves 93 in a
local plane. The original q=93 prefixes remain included.

## From one variable to two variables

Let S_h be the set of accepted seventh marks for root h. The actual X8
position has the form

\[
 X_8=F_h\cup\{a,b\},\qquad O_7=C\cup\{h\}.
\]

If either a or b belongs to S_h, choose it as q in the verified virtual
prefix. Feed the other point to that prefix's permanent policy and play
its returned response as actual O8. The occupied sets then agree exactly,
and the permanent defense continues.

This choice is made after observing the actual X8 position. It therefore
works whether X took 31 at X6, X7 or X8; no assumption about the order of
the two other X marks is needed.

There are 112 eligible extra cells for each h. The number of unordered
two-cell sets meeting S_h is

\[
 \binom{112}{2}-\binom{112-|S_h|}{2}.
\]

Summing this expression over the 20 roots gives **39,004** positions. The
code computes the sets from the original masks; it does not read saved
membership results or enumerate all X8 move histories.

The previous marker argument additionally handles a pair containing 3 or
94 when 93 is free. Because 93 already belongs to every S_h, the combined
domain is exactly the pairs meeting \(S_h\cup\{3,94\}\). The same counting
formula gives **41,380** positions out of the stated 124,320-position X31
family. The remaining positions stay explicit obligations.

## Replay and interface

Run from the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/opening_reset_interceptions_erasure.py
```

The gate reads the existing 625-byte collision certificate, checks 2,072
candidate local edits, independently checks all 388 accepted seven-X
prefixes, and verifies the cardinality calculation. It also executes an
actual handoff from each accepted prefix and nine timing cases covering a
plain deletion, a local reservation of 93, and its coordinate image.

`safe_cells(h)` returns the freshly derived S_h. `prefix_policy(h,q)` returns
its permanent policy. `handoff(h,x8)` uses an accepted prefix when possible
and otherwise tries the frozen marker transport. `advance(state,xp)` extends
the same controller interface as the earlier package. Uncovered branches
retain `SetupInterception`.

The 39,004-position result uses only the independently replayed local
certificates. The additional marker positions retain the existing
normal-universal theorem as their source dependency. No new Lean
formalization is claimed.
