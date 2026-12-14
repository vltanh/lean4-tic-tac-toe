# General swapped43 ghost83 source

This is a complete ordinary source for every seven-mark X position containing
`{0,1,43,83,91}` and disjoint from the six O marks
`{4,20,33,41,62,104}`. The two remaining X marks range over all pairs of the
114 other cells: exactly **6,441 positions**. All are nonwinning for X.

O reaches a pure Maker–Breaker certificate by **O8 at the latest**:

| Source branch | Positions | Certified continuation |
| --- | ---: | --- |
| Direct | 6,436 | A legal O7 reply and a flat pure certificate |
| Deferred | 5 | The forced O7 block, then all 111 legal X8 replies have flat O8 certificates |

There are no ordinary O-win shortcuts in these source leaves. The five raw
zero tokens occur exactly at colex indices `3648,4297,5372,5415,6022`; their
actual post-O7 books are stored in `late.json`. This source alone does not
claim a complete fifth-move or third-move controller.

## Interface

`general43_guard.h7_ghost83.source83.Family()` requires the completed, exact input-bound `verified.json`.
Its methods are:

- `find(x7)`: return `(reply7, flat_certificate_or_actual_post_O7_book)`.
- `start(x7)`: return a state with `kind`, `reply`, `x`, and `o`, plus either a
  certificate or the complete reserve continuation.
- `advance(state, xp)`: give the actual reply to the next legal X move. It
  supports the reserve reply and continued pure-certificate play, recognizing
  an actual O win or a full-board draw when reached.

The module also exports `start(x7, family)` and
`advance(state, xp, family)`. Inputs use the actual source coordinates.
`proof_inputs()` returns repository-relative paths with byte counts and
SHA-256 hashes. Relocating the source requires a fresh receipt for the new
paths; no absolute workspace path is embedded in the data or receipt.

## Verification

Run `python3 -B -u verify83.py` from this directory. The default verifier:

1. Regenerates the 109 lines, all 6,441 source positions, and the 12 unique
   current-four cases. There are no double fours or quiet triple forks.
2. Requires the raw-zero domain to equal the five complete actual books,
   checks every legal X8 child and every flat certificate, and exercises the
   actual reserve interface.
3. Replays the original local games for all 678 allocation rows. It then
   compiles the public bulk checker afresh, comparing Hall reduction and a
   new position matching for every direct entry. Deferred tokens are used
   only after their exact books have passed.
4. Checks eight continued direct handoffs, restores the proof primitives,
   caches, counters and address-space limit, and rechecks every input hash.

The completed default gate passed in **248.467 seconds**, with Python peak
RSS **92,404 KiB**. It checked **576 actual source calls**, including all 555
reserve replies and eight continued pure handoffs. Optimized Python mode is
rejected. `verified.json` is deterministic; timing and RSS are printed to
the log instead of changing its proof receipt.

Discovery scripts, coverage claims, native search results, and saved local
answers are not proof inputs. Both direct and deferred leaves are replayed
from their original certificate data. The deterministic `verified.json` receipt pins every
proof input used by the completed gate.
