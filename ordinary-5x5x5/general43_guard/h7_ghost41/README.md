# Generalized swapped43: ghost41 source

This source covers every one of the 6,441 positions
`X7 = {0,1,41,43,91} ∪ {a,b}` against
`O6 = {4,20,33,62,83,104}`, with two distinct legal variable cells.
It is a source for a later composed strategy; it does not by itself prove a fifth,
fourth, third, or empty-board result.

The original table contains 6,432 direct O7 replies. Its remaining nine positions
have an actual O7 reply followed by a complete 111-response O8 book, for 999 pure
terminal leaves. The direct table contains 550 original local allocations.
No virtual O-winning terminal or excluded X-winning position is used.

`general43_guard.h7_ghost41.source41.Family().start(x7)` applies the actual O7 move. `advance(node,xp)`
answers the next legal X move. A `handoff` carries a permanent local-game and
transversal-pairing defense and remains playable; a `reserve` has a complete
one-response continuation. Actual O wins after a continued handoff are labeled
`OWIN`.

Run `python3 -B verify41.py` from this directory (or use its full path) for the
complete fresh check. It regenerates the 109 lines and the exact domain, verifies
all nine literal books, replays every original local game, rebuilds every direct
matching, compares the independent Hall test, and checks actual transitions and
continued handoffs. The native verifier permits deferred tokens only for the
exact nine positions independently covered by the completed books.

`Family()` requires a complete `verified.json` tied to the exact bytes of all
proof inputs. Discovery programs, saved solver answers, and previous coverage
claims are not proof premises. Elapsed time and memory are printed separately,
so the proof receipt is deterministic.
