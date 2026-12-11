# Twelve forced H8 roots: complete pure H9 books

The three files in `complete001/` contain all twelve required post-forced-O8 books. Each has exactly 109 legal X9 replies, each answered by one legal O9 move and a flat pure Maker–Breaker certificate. All 1,308 actual terminal certificates passed the independent public checker. The maximum source handoff round is O9.

| Fiber | H8 indices | Books | H9 leaves |
| --- | --- | ---: | ---: |
| `both_primary_63` | 648, 4222 | 2 | 218 |
| `early93_43` | 966, 2366, 2390, 2438, 2461, 5519 | 6 | 654 |
| `early93_81` | 966, 2366, 2438, 2461 | 4 | 436 |

The interface is `LAST4-FIBER-H9-LATE-CANDIDATES-V1`, with `late[H8_index] = {reply, node}`. Here `reply` is the unique forced O8 hole, and `node` has the exact X8/O8 occupied sets, a complete 109-entry `book`, and an empty `unknown` list. Every book entry is `[O9, [axis, five_masks]]`. The historical candidate label distinguishes data from its separate complete proof receipt.

## Fresh acceptance

Run from the repository root:

```sh
python exploration/recovered_opening_global/last4/fiber_h9_reserves/verify.py \
  --root exploration/recovered_opening_global/last4/fiber_h9_reserves/complete001
```

The verifier regenerates all 109 board lines and every required parent/child set. It checks each unique forced O8 reply, all 109 legal X9 arrivals per book, every legal O9 response, and every flat certificate on the actual X9/O9 board. No virtual O win terminates a pure source. It imports no discovery engine, old H8 source table, coverage kernel, or saved matching.

The completed gate checked 1,308 flat leaves in 11.572 seconds, with peak RSS 74,052 KiB. It preserved the 512 MiB address-space bound, checked the 240 MiB RSS ceiling, restored runtime aliases and resource limits, and rechecked all code/data pins. Performance is separate from the deterministic proof receipt.

## Discovery and scope

All books were found through freshly checked H8 shadow responses, with zero native search queries. For an actual X9 board, the discovery driver deletes one nonfixed X mark, checks the selected H8 certificate on that full shadow board, and consumes its pure response to the deleted mark. It accepts the lifted result only when the resulting O set equals the actual post-O8 set plus one legal O9 move, followed by a fresh actual certificate check. Candidate coverage propagation uses staged matching and a checked first witness; the final verifier checks every selected leaf independently.

`fill.py`, `common.py`, `marking.py`, `coverage.cpp`, and `export.py` are optional discovery/recovery tools. Only `domains.py`, `verify.py`, the three complete registries, and their pinned public primitives are needed for the fresh proof. The task fixture and its original fiber-domain file are explicit hash-bound external geometry inputs.

This release proves these twelve pure reserve books. It does not by itself prove the complete four-fiber source, its ordinary counter composition, an earlier opening, or a universal O10 bound. Those require the separate mixed-source and actual-controller gates.
