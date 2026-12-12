# The 270 occupied-endpoint interception boards

This exact source completes the 270 actual eight-X/seven-O boards in
`components/generic_prefix001/normal_guards270.json`. Each X set contains
{1,4,93,120}. The actual O set is {0,31,33,62,91,124} together with the already
played forced blocking cell h. O8 is chosen from the actual empty cells.

Each board is the union of the four fixed X cells and four cells of one of
54 remaining lines, with h blocking its fifth cell. The source checks all
270 pure certificates and all 540 ordered predecessor bindings. Its fresh
gate regenerates the complete geometric census and runs four pure defenses
to the full board, checking every continued certificate. All proof inputs
are hash-bound, and the bounded runtime is restored after normal execution
and nested exceptions. Candidate search and its selectors are not premises.

`Family()` requires the completed receipt and current input hashes.
`reply(x8, before_o7)` returns `(O8, policy)` for an exact listed pair of
boards. `step(policy, xp)`, `proof_inputs()`, `pin_check()` and `close()`
provide the continuation and contract. The module also exports
`completed_receipt()` and `proof_inputs()`.

The policy preserves no-X-win defense even if a virtual O line appears;
`DRAW` requires a completely occupied board. Ordinary outer controllers
must separately recognize an actual O win. This source does not establish
the complete normal family or an opening outcome. It is an external
Python certificate proof, not a new kernel-checked Lean instance.

Replay from the repository root:

```sh
python3 -B -u exploration/recovered_second_frontier001/root_generic_intercepts001/source_proof/verify.py --report /tmp/intercepts270-replay.json
```

The resulting receipt is deterministic and may be byte-compared with
`verified.json`.
