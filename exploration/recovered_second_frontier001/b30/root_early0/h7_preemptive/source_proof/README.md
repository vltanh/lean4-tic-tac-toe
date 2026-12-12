# B30 early0 pure H7 source contracts

This package supplies thirteen separate reply-source contracts for the fixed H7 frames in `domains.py`. Every one of the 526,693 raw positions requires an actual defense: 526,587 quiet positions and 106 positions with a single forced reply. No X-winning position, fork, or current double four occurs in these frames. The separate `early91_union` ordinary adapter is not a frame in this package.

The proof code is ready; no complete-source receipt is implied by a candidate snapshot or the geometry preflight. A frame becomes available only after its own full gate writes `complete/FRAME/verified.json`. The package makes no earlier-opening, whole-third, or whole-second claim.

## Runtime

`Family(frame).reply(x7)` returns `(q7, policy)` at the exact before-O6 set. The result is a pure certificate policy or an exact finite book with its computed `remaining` depth. `Family(frame).step(policy, xp)` preserves exact actual occupied sets and strictly decreases every finite depth. Pure continuations remain pure even when the virtual O set contains a winning line. Only the full board produces `DRAW`.

`completed_receipt(frame)`, `proof_inputs(frame=None)`, `Family.receipt`, `Family.max_reply_remaining`, `Family.pin_check()` and `Family.proof_inputs()` expose the completed contract and exact pins. Calling a default `Family` without its current completed receipt fails closed. Consumers must retain opaque finite payloads; no fixed early handoff bound is asserted.

## Candidate handoff and cold replay

Supply an immutable `table.json` with the exact frame specification and original rows `[final_O7, axis, five_masks]`, plus one-based little-endian uint32 `table.coverage`. A zero must be covered by a finite registry entry; no state is excluded. Optional `late.json` has `entries[index] = {"reply": q7, "node": node}`. Each standard node is `{"x": [...], "o": [...], "book": {"xp": [q, certificate_or_node]}, "unknown": []}` and contains every exact legal next X move. All terminals are flat pure certificates.

From the repository root, with `PROOF` set to this directory:

```sh
python3 -B "$PROOF/preflight.py" --report "$PROOF/preflight001.json"
python3 -B "$PROOF/finalize.py" --frame FRAME --table TABLE --coverage COVERAGE
python3 -B -u "$PROOF/verify.py" --frame FRAME
```

Add `--late LATE` to normalization when finite entries are needed. An optional `--root DESTINATION` selects a new normalized data directory. `verify.py --report OUTPUT` writes an alternate deterministic receipt. The finalizer refuses an existing destination and records candidate-only provenance.

The full gate independently regenerates every actual board and flag, freshly checks the local games at one actual witness for every used original allocation, and runs fresh exact matching at every direct board. Hall summaries are checked only against these actual matchings. It then freshly replays every finite terminal and legal-child binding, exhausts the runtime reply domain and forced replies, continues sample certificates, and checks full-board DRAW fixtures. Input hashes, loaded repository modules and restored bounded-runtime state are checked before a completed receipt is installed. Discovery files and saved coverage are never theorem premises by themselves.

The proof logic is privately adapted from the completed `root_early124/source_proof` gate. The new domain constants, native classifications and labels are checked separately; no old source receipt is copied.
