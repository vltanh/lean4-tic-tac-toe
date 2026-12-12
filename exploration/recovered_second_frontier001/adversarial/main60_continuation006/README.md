# Main60 bounded continuation 006

This is a separate candidate search. It does not change the fixed 065 fork authority,
the completed ten-fork subset, the worker, or any source proof.

## Starting originals

The runner authenticates ten immutable journal pieces and preserves their first
occurrence order. It independently validates every original's exact frame and
colex witness, then rejects duplicates in the expected 31,921-row union.

The first 29,740 rows are the fixed 065 pool plus the 31 publicly rechecked
originals from the successful memory smoke. Their exact concatenation is
9,518,024 bytes / SHA256
d242ee28aebb6870e26270e01c3ce723e66c042642195b11e063d21738ab8d07.
The additional 2,181 axis1 retry005 originals are independently pinned. Their
journal includes two records after its last valid coverage snapshot. Consequently
the new union coverage is measured; 7,075,395 is a required lower bound, not an
asserted exact union count.

A fresh native reconstruction starts empty. At the 29,740-row boundary it must
reproduce exactly 7,062,450 covered states and 29,570 retained originals. It then
consumes the complete union and writes exact selectors, classifications, retained
rows, statistics and remaining counts. A fresh zero-query invocation of the
unchanged private worker must reproduce every selector byte, every classification
byte, and the retained row order before new native queries are permitted.

## Search and memory

The private worker is the exact operationally verified
worker_search_memory_v5.py. Its sole prior change releases the duplicate Python
classification cache after equality with the native flags has been checked.
Native code, actual certificate admission, nonce commit, journal persistence,
snapshot streaming, and the 240 MiB RSS limit are unchanged. The pinned successful
operational receipt is historical evidence for that byte-identical worker; no
historical runtime path, saved selector, import cursor or worker lease is reused.

Nine exact historical attempt pieces contain 29,051 scheduling occurrences.
The new seed retains each occurrence's frame, colex index, actual X set, reply
and POSITIVE/UNKNOWN result, while dropping bulky diagnostics. Occurrence counts
and their digest are recorded. These records affect search order only and are
not certificate premises. Both successful and unsuccessful historical rows are
preserved in the immutable source files.

There is one job with at most three 170-second rounds and 128 native queries per
round. The complementary axes order is 1,2,0, with new agenda seeds
780001/790001/800001, growth 0, options 256 and 300,000 local calls/nodes.
The frozen worker may raise growth after repeated target attempts as before.
Its quiet selector includes ordinary quiet roots and quiet forks. Historical
attempt counts prioritize less-tried targets; the frozen reply scheduler may
cycle, so this does not claim that every proposed reply has never been tried.
The new exact parameter profile differs from retry005's exhausted profiles.

Each worker has its unchanged 600-second original-reconstruction allowance.
Outer managed processes kill and reap the entire child process group, including
a group whose leader has exited, before stopped export. The overall run allowance
is 3,900 seconds, with no further round started unless its full bound and cleanup
reserve fit. A cap failure preserves partial work; it does not raise the cap or
turn UNKNOWN into a result.

## Recovery and proof boundary

The gzip/base64 log envelope contains all new positive and attempt suffix bytes,
including a partial final line if present, plus exact preparation/union/zero-query
reports, worker lease, latest snapshot metadata and bounded failure-log tails.
Full original journals, selectors, tables and runtime copies are also retained
in the unconditional Actions artifact. Each emitted member, raw bundle and gzip
is hashed; the completion marker is written only after the END envelope.

Every newly admitted allocation uses the frozen actual public check followed by
protected journal persistence and native commit. Reconstructed old allocations
remain candidate hints. No cold-source receipt or opening theorem is adopted or
produced. A separate full independent source gate is still mandatory even if
candidate coverage reaches all nonwinning roots.

Parent controls workflow launch and all Git refs.
