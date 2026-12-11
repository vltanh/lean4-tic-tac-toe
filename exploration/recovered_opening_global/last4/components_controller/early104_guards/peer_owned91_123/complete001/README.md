# Owned91 ghost123 literal guard

This package is a pure finite response book for the single equal-turn position

- X7: `{0, 1, 4, 91, 100, 104, 123}`
- O7: `{3, 20, 31, 33, 62, 63, 93}`

The book has all 111 legal X8 entries. There are 106 direct flat H8
certificates and five complete one-response H9 books, each with 109 flat
terminal certificates. The maximum initial finite depth is two; the last
certificate is handed off by O9. The permanent pure policy continues after
that certificate, even if O already has a line in the virtual source board.

| X8 insertion | Actual O8 | Remaining finite responses |
| --- | --- | --- |
| 19 | 124 | 1 |
| 52 | 124 | 1 |
| 66 | 124 | 1 |
| 76 | 124 | 1 |
| 124 | 24 | 1 |
| All other legal insertions | As recorded in the book | 0 |

`owned91.json` uses the standard `{x, o, book, unknown: []}` schema. Every
nested entry preserves the exact actual X8 and O8 sets and contains all legal
X9 replies. Every terminal is a flat `[axis, five_masks]` certificate; there
are no OWIN shortcuts or further nested books.

## Independent verification

`../verify_nested.py` imports only the published exact proof primitives and
the bounded `last4_fibers.fiber_runtime`. It regenerates the 109 board lines,
the 111 initial children and all 545 nested children. It freshly checks all
651 actual terminal certificates, including the local games and the crossing
matching, checks actual forced replies, and restores inherited verifier
aliases, caches, counters and address-space limits. No discovery engine,
saved truth cache, native coverage bitmap or shadow-reuse premise is imported.

From the repository root, replay with:

```sh
python3 -B exploration/recovered_opening_global/last4/components_controller/early104_guards/peer_owned91_123/verify_nested.py --book exploration/recovered_opening_global/last4/components_controller/early104_guards/peer_owned91_123/complete001/owned91.json --report exploration/recovered_opening_global/last4/components_controller/early104_guards/peer_owned91_123/complete001/verified.json
```

The verifier writes a completed receipt only after every check succeeds. Its
receipt pins all input bytes and is deterministic; elapsed time is printed
separately. The parent guard package must run its own full source/interface
gate after adopting this book.

## Scope

This proves only the specified H7 literal source. It does not by itself
complete either early104 frame, the full last4 controller, a third move, or
an earlier opening position. The frozen discovery journals remain candidate
artifacts; the completed receipt rests on the independent terminal replay.
