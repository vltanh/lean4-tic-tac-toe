# Five last4 literal sources

This package supplies exactly five named source entries. It does not establish
the whole last4 prefix or an earlier opening. Default `Family()` construction
requires a complete, byte-bound `verified.json` from this package's fresh gate.

The unified gate has passed: **341 terminal certificates**, **339 actual book
callbacks**, and **566 continuation calls** across ten full-board fixtures.
It completed in 31.22 seconds with 33,480 KiB peak RSS. The deterministic
receipt is `62bb5be27a511b2023a6c82df25edc3278be5a288bc5d56430ba9f25acb060a0`
and binds all 22 code/data inputs. The completed opening inventory remains
45,827 fourth positions and 408 third positions.

| Name | X at entry | O before reply | Reply | Continuation |
|---|---|---|---|---|
| both_primary_early93 | 0,1,4,41,83,93 | 3,20,33,62,104 | 91 | 113 flat H7 children |
| early104_both_secondary | 0,1,4,63,104,123 | 3,20,33,62,93 | 124 | 113 flat H7 children |
| early93_early100 | 0,1,4,93,100,104 | 3,20,24,33,62 | 91 | 113 flat H7 children |
| both_primary_both_secondary | 0,1,4,41,63,83,123 | 3,20,33,62,93,104 | 91 | Flat pure H7 certificate |
| early93_both_secondary | 0,1,4,43,81,93,104 | 3,20,24,33,62,100 | 91 | Flat pure H7 certificate |

## Interface

Import `last4_literals.source`. The module exposes `HERE`,
`completed_receipt()`, and repository-relative `proof_inputs()`.

`Family().start(name)` returns the actual initial reply and exact equal-turn
X/O sets in a pure source policy. The three H6 entries have
`mode="book", remaining=1` and standard `{x,o,book,unknown:[]}` nodes.
The two H7 entries have `mode="pure", remaining=0` and a flat certificate.

`Family().step(policy,xp)` returns `(reply,child)`. A book consumes one actual
X arrival and returns a pure certificate on the exact resulting sets.
Pure continuation uses the published literal local-game and crossing-matching
primitives. It deliberately ignores O winning lines in virtual source states.
Only a full board with 63 X and 62 O returns `None` with a DRAW policy.
An ordinary-game caller must classify an O win from its actual O set.

Each returned policy contains its literal name, actual X/O sets, and reply.
The runtime preserves supplied policies; callers may retain the source node.

## Fresh verification

From the repository root:

```sh
python3 -B ordinary-5x5x5/last4_literals/verify.py
```

The report target must be new. Without `--report`, the gate is read-only and
prints the deterministic receipt. Performance measurements are printed
separately and do not change its bytes.

The gate independently regenerates all 109 lines, strictly binds the five
entry domains, freshly replays all 341 flat terminal certificates, and checks
all 339 book-step callbacks. Ten ascending/descending pure playout fixtures
continue to full-board DRAW even if virtual O has already formed a line.
The source handoff is reached by O7; this is not a bound on continued play
or on an unproved earlier prefix.

All code/data and public primitive dependencies are hashed before and after
verification. The runtime uses the unchanged exact minimax recurrence with
bounded memo retention, a restored 512 MiB address-space limit, and a
240 MiB observed-RSS check between phases. Recursive, local, response,
and replay aliases and verifier counters are restored on exit.

## Original data

The three books and the two-certificate payload are copied byte-for-byte.
In particular, `data/book_C.json` is the native completed C source with SHA256
`466749bad826326abc95d90c18c281f29f236e343700d9ff1121bcd4e8a67619`.
The alternative JS C book is not used. Exact original Git blob locators are
recorded in `manifest.json`; the fresh package gate does not rely on an old
receipt as a substitute for checking these certificates.
