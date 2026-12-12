# Exact 72-board H7 guard source

This source supplies a pure defensive reply for each of the 72 actual seven-X,
six-O boards enumerated by `components/generic_prefix001/guards.py`. Every board
contains X={1,93}; the actual O set is {0,31,33,62,91,124}. There are 54 forced
single-four replies and 18 quiet-fork replies. All replies immediately enter a
checked slice/matching certificate.

The cold gate regenerates the exact geometric domain, freshly checks all 72
actual-board certificates with the public verifier, checks the exported reply
interface on every root, and runs four complete pure-defense continuations.
It checks input hashes before and after execution and restores the bounded
runtime after both normal execution and nested exceptions. Discovery code,
candidate selectors and prior search receipts are not proof inputs.

`Family()` requires the completed receipt and matching current input hashes.
`reply(x7)` returns `(O7, policy)` for an exact listed root; `step(policy, xp)`
returns the next reply and policy. `proof_inputs()`, `pin_check()` and `close()`
provide the source contract. An unlisted board is rejected.

These are pure no-X-win continuations. A virtual O line does not end the pure
policy; its `DRAW` terminal requires all 125 cells to be occupied. An ordinary
outer controller must separately recognize an actual O win. The source alone
does not establish a complete normal family, second opening, first-move class
or empty-board outcome. It is an external Python certificate proof, not a new
kernel-checked Lean instance.

Replay from the repository root:

```sh
python3 -B -u exploration/recovered_second_frontier001/root_global_guards001/source_proof/verify.py --report /tmp/guard72-replay.json
```

The replay receipt is deterministic and can be byte-compared with `verified.json`.
