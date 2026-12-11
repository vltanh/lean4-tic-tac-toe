# Mixed last4 fiber sources

This directory proves three finite pure Maker–Breaker source families. It does
not prove the last4 opening. The fourth frame, both_primary_123, remains outside
this release until its own complete source replay succeeds.

| Frame | H8 states | Flat H8 entries | Complete H9 books | Flat H9 leaves |
|---|---:|---:|---:|---:|
| both_primary_63 | 6,216 | 6,214 | 2 | 218 |
| early93_43 | 6,216 | 6,210 | 6 | 654 |
| early93_81 | 6,216 | 6,212 | 4 | 436 |

Each frame has 112 equal-turn H7 parents and exactly 12,432 ordered H7–H8
bindings. Every zero H8 selector is bound to its unique forced O8 and an exact
109-child pure H9 book. The independent gate freshly checks every direct H8
certificate, every H9 terminal, all ordered source calls, and three full-board
pure continuations per frame. The candidate selector arrays supply no matching
or local-game truth.

## Runtime interface

Import fiber_source and construct Family(frame, root=None). Default roots are
extensions/FRAME/complete. Construction fails without an exact complete receipt.

- start(x7) returns an equal-turn pure LocalBook at the frame's fixed O7.
  Unaffected parents retain book/remaining1. Parents incident to a late H8
  selector use dispatch/remaining2.
- step(policy, xp) returns (actual_reply, child). A dispatch can return a pure
  child or an exact book/remaining1 after forced O8; its next response is pure.
- reply(x8) returns the same exact O8 response and policy directly.
- completed_receipt(frame, root) and proof_inputs(frame, root) expose the pinned
  completed contract. Family.proof_inputs() also includes its receipt.

Pure play continues past virtual O winning lines. None is returned only at the
full-board DRAW boundary. An ordinary caller checks a real O win on its actual
board. The source handoff bound is O9 for these three mixed frames. No O9 or O10
bound for a larger ordinary counter controller follows automatically.

## Reproduction

Candidate assembly requires one immutable H8 snapshot and the exact H9 registry:

    python3 -B fiber_finalize.py --frame FRAME --snapshot SNAPSHOT --late REGISTRY --output OUTPUT

The full proof/interface gate is:

    python3 -B -u fiber_verify.py --frame FRAME --root OUTPUT

The gate writes a deterministic verified.json. Timings, RSS and garbage
collection diagnostics stay in stdout. It retains the literal public minimax
recurrence with bounded caches, restores all aliases/counters/address limits,
and uses fresh actual matching for every accepted terminal.

The frozen release includes only code, normalized source data, and completed
receipts. It does not require discovery engines, mask catalogs, saved matchings,
candidate journals, or the earlier separate H9 receipt as proof premises.

