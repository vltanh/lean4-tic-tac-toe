# Early104 H6 composition

This package defines the exact finite LocalBook dispatcher for the original early104 frames. **The source is incomplete until both providers and this package's composition gate have complete matching receipts.** No third, second, or empty-board result is asserted here.

For ghost `g=63` or `123`, the fixed X subset is `{0,1,4,104,g}` and O6 is `{3,20,33,62,93,186-g}`. There are 114 equal-turn H6 roots and 6,441 H7 arrivals. The main and guard providers are separate premises:

- `last4_early104_main.source.Family(g)` supplies replies on the common-O7=100 H8 domain.
- `last4_early104_guards.source.GuardFamily(g)` supplies the 113 H7 roots owning 100 and the own100 H8 response interface.

Both constructors and their completed receipts must succeed before any source-dependent gate runs. Missing data, receipts or matching hashes are errors; no discovery coverage is accepted as proof.

## Actual response order

| H7 arrival | Actual O7 | Next-arrival policy |
|---|---:|---|
| No current four; 100 is free | 100 | Delegate the actual X8 to the main source. |
| Owns 100 | Guard reply 91, or 31 if 91 is also owned | Preserve the exact guard policy. |
| Current four with hole `h` | `h` | If the next X8 mark is not 100, the main source's forced reply is `h`; play actual O8=100 and retain its child. If the next mark is 100, the own100 H8 source's forced reply is `h`; play actual O8=91 and retain its child. |

The six forced holes are 26, 29, 52, 54, 78 and 79. The two exchanges reach the exact same final X/O sets as their provider responses. Every provider payload is preserved unchanged inside an origin-tagged wrapper. Future steps delegate to that same provider; finite children are never flattened into a pure certificate.

Virtual O wins do not terminate these pure sources. Only full-board exhaustion with 63 X marks and 62 O marks permits a `DRAW`/`None` result. An ordinary-game consumer is responsible for recognizing its own actual O wins.

## Depth and API

Let `m` be the main receipt's `max_reply_remaining`, `g` the guard receipt's `max_reply_remaining`, and `u` its `max_own100_h8_remaining`. The pending normal H7 policy has depth `m+1`; a forced H7 exchange has depth `max(m,u)+1`; the H6 policy has depth `max(m+1,g,max(m,u)+1)+1`, at most 8. Every finite source response strictly decreases the advertised depth.

The API is `Family(ghost).start(x6)`, `.reply(x7)` and `.step(policy,xp)`. Nodes have standard `mode`, `remaining`, `x`, `o`, plus `phase` and `provider`. Completed provider payloads are opaque. `completed_receipt(ghost,root)` and `proof_inputs(root)` match the opening controller's interface; the canonical root is `HERE/ghost{g}/complete`. `Family.proof_inputs()` also includes this package's completed receipt. `_SourceBoundFamily` exists only for the composition verifier and still requires both completed providers.

## Independent gate

```sh
python3 -B ordinary-5x5x5/last4_early104/verify.py --ghost 63 --geometry-only --report /tmp/early104_63_geometry.json
python3 -B ordinary-5x5x5/last4_early104/verify.py --ghost 123 --geometry-only --report /tmp/early104_123_geometry.json
```

Geometry-only mode supplies no executable source and cannot write `verified.json`. After the provider receipts exist, omit `--geometry-only` to run the actual gate at the canonical paths.

The full gate independently reconstructs 109 lines, 114 H6 roots, all 12,882 ordered H6/H7 bindings and 714,951 H7/H8 bindings per frame. Compact arrays check the main 234,136-entry domain: only X-win indices 55796/58307 are absent; 660 normal entries occur twice and 233,474 occur three times. The 660 main swaps fill the missing third occurrences. The 6,216 own100 entries occur twice, with six additional forced exchanges; the owned91 literal has 111 arrivals. Every forced swap preserves the exact provider child, including any finite book.

Completed provider proofs are explicit pinned premises; the composition gate does not repeat their future archives. Selected routes, including both forced-swap branches and retained finite children, continue through pure play to the full board. The published bounded literal runtime restores its aliases, counters and resource limits. All own code and transitive provider inputs are rechecked before a deterministic completed receipt can be written.
