# Lean local-defense interface for ordinary five-cube play

`LocalDefense.lean` connects the repository's generic, Lean-proved local books
to `FiveCube.XWins`, the ordinary-game predicate already used by this project.
It imports the shared `TicTacToe.Common.GuardEmbedding` framework through a
local Lake dependency on the enclosing repository. Both projects use Lean
4.36.0.

## Statements

`survives_nonloss` proves that a defense for `rounds` attacker/reply pairs
excludes an ordinary X win for any `fuel ≤ 2 * rounds` remaining individual
moves. The proof checks X's line immediately after each X move. If the local
framework has no reply because the board is full, the ordinary O-turn premise
requiring a free cell is impossible.

`book_nonloss` applies that result at every horizon:

```lean
theorem book_nonloss (fuel : Nat) (x o : Marks)
    (book : SixCube.LocalBook HasLine x o) :
    ¬XWins fuel true x o
```

`reply_nonloss` moves one actual legal O reply backward:

```lean
theorem reply_nonloss (fuel : Nat) (x o : Marks) (q : Cell)
    (legal : Free x o q)
    (book : SixCube.LocalBook HasLine x (put o q)) :
    ¬XWins fuel false x o
```

The shared framework permits a local component to pass, but its global
`Book.play` theorem supplies a legal O move whenever any cell remains. Thus
these implications respect mandatory ordinary replies, including the
full-board boundary.

## What remains explicit

The hypothesis is an actual **Lean proof** of a local book for `HasLine` on
the five-cube cells. The module does not read certificate archives, accept
Python replay reports, assert a position solved from a checksum, or convert
an external source policy into a Lean theorem. Concrete support allocations,
local books, geometry transports, and ordinary opening adapters still need
their own Lean proofs before this interface can close an earlier position.

An ordinary O-win leaf is handled by the ordinary-game rules; it is not
silently treated as a permanent Maker–Breaker local book. The existing
`PrefixCounter.lean` supplies the separate ordinary counterthreat reduction.

## Verification

Run `lake build FiveCube` from `ordinary-5x5x5`. The complete pinned build
passed all 61 jobs after adding the shared-framework dependency. The three
new theorem bodies use no `sorry`, new axioms, or native proof oracle.
