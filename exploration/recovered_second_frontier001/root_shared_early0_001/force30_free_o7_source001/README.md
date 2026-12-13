# Free-O7 force30 H7 source and ordinary H6 controller

This package has two APIs with one completed receipt. The executable draft is unbound until an authority pins a complete candidate corpus. A discovery coverage number does not complete this source.

## Exact scope

The H7 API accepts every seven-mark X board containing `{0,1,60,90,120}`, disjoint from O6 `{4,30,31,33,62,91}`. Its two variable marks give 6,441 boards. Independent geometry checks all of them are nonwinning and have no current four or overlapping three-tail fork.

The ordinary H6 API accepts the 114 six-mark X boards containing the same five fixed marks, before O5 `{4,31,33,62,91}`. The only current winning hole is 30, so it plays O6=30. Its 12,882 legal X7 interfaces reach each H7 board exactly twice.

This is the force30 branch only. It does not establish the remaining H6 router, an opening strategy, or a concrete Lean instance.

## Fresh admission

`assemble.py` reads pinned candidate supports and optional finite books. It independently replays the local planar games and uses a fresh compiled matching search to select direct rows. Any uncovered root prevents source assembly. Input selectors and discovery validity flags are never adopted.

The selected direct table is indexed by a little-endian 32-bit colex selector. Finite roots use bounded, individually hashed JSONL records and an offset index. A book covers every legal next X move. Its leaves contain a flat certificate or the literal `"OWIN"`, which requires an actual winning O board. At most two finite nodes may occur along a branch.

`verify.py` recompiles the matching gate, checks every selected direct binding with the public checker, and checks every finite callback and leaf. It then replays every ordinary H6 start and X7 interface, every finite callback through the wrapper, and a full virtual pure play from each retained support and each finite root with a pure leaf.

The ordinary wrapper stops at an actual O win. Pure primitives can continue virtually after an O win to exercise their complete-board behavior. Receipts record the ordinary terminal kinds actually observed; they do not require an ordinary DRAW when a tested play already ended in OWIN.

## Completed APIs

After the joint gate completes:

```python
from exploration.recovered_second_frontier001.root_shared_early0_001.force30_free_o7_source001 import source, h6

book = source.Family()
q, state = book.reply(x7)
q, next_state = book.step(state, xp)
book.completed_receipt()
book.proof_inputs()
book.pin_check()
book.close()

controller = h6.Family()
q, wait = controller.start(x6)
q, state = controller.step(wait, xp)
controller.close()
```

Both constructors require the joint completed receipt. The no-argument constructors resolve a pinned descriptor to the original output directory. State ownership, issuance, legal moves, exact ordinary timing and closed-state rejection are enforced. Returned child objects and pure primitive payloads are preserved unchanged.

Only the pinned `pure_policy` and `pure_step` primitives are imported from the older B30 module. Its unrelated source families and completed receipts are not constructed or inherited. All loaded repository modules must belong to the exact current input closure.

## Execution and durable restoration

The workflow template contains literal placeholders for the authority SHA256 and basis commit. It must be bound after candidate inputs are complete and reviewed.

The driver authenticates inputs, runs a 900-second assembly phase and a 3,600-second joint verification phase within a 4,800-second overall budget, and reaps all managed process groups before exporting. A real-signal preflight checks interruption during child registration and waiting.

Permanent output uses independent, hashed 1 MiB raw parts compressed with gzip. The manifest binds the original run, attempt, head, authority, each complete raw file, and every compressed and uncompressed part. Caps are 24 files, 64 MiB per file, 128 MiB raw total, 192 objects, 32 MiB gzip total and 48 MiB application framing. Existing files must match exactly; restoration never overwrites different bytes.

A complete export requires both real no-argument defaults, the fresh joint receipt, exact proof-input closure and a successful stopped driver. Partial exports omit both the completed receipt and default descriptor. No expiring artifact is needed after the manifest and its objects are retained.

`delivery.py restore --authority-sha256 ... --manifest ... --manifest-sha256 ...` restores the original paths with bounded reads, exact offset and part-count checks, and a final completed-boundary check. The authority's static code and candidate inputs must already be present.

## Review status

The seven core files were independently reviewed in record `62f6b8e85c007af22eac342c8d4ad4704e8aea2b`. The joint gate, driver, transport and eventual data binding require their own reviews and an actual fresh execution. This draft makes no execution or completion claim.
