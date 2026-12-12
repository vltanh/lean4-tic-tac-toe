# Bounded main60 snapshot regression

This is an isolated candidate-memory regression. It does not complete a source
or opening and does not restart any discovery campaign.

## Diagnosed failure

Both continuation004 jobs passed the unchanged 15,137-original baseline and
the fresh 27,639-original union. The union reconstructed 7,039,343 candidates,
retaining 27,469 originals. Both first worker passes then failed the existing
240 MiB RSS assertion inside snapshot(), after copying the full selector.

| Profile | First failing RSS (KiB) | Final retry RSS (KiB) |
| --- | ---: | ---: |
| axis0 | 251,620 | 279,592 |
| axis1 | 250,836 | no second failure in its log |

A selector has 7,160,245 four-byte entries, or 28,640,980 bytes. The axis0
retry increased RSS by 27,972 KiB while the failed snapshot frame retained its
array. The subsequent little_endian(values).tobytes() also required a full
additional byte allocation. Neither failure was a certificate or union error.
The exact recovered worker logs are blobs
c8158bb0d835bafa45b1136c75e39b7c9a1526d2 and
bf70dc3b7bd4c1341e747d05abcc084e7e0c18b3.

The 645 new originals and 843 attempts were separately recovered and preserved
in checkpoint058. This diagnostic deliberately keeps the earlier 27,639-row
union unchanged; it does not silently add those recovered suffixes or claim
their combined coverage.

## Private operational delta

The old worker_v3.py, marking_v2.py, coverage.cpp, engine, runtime and completed
source packages stay unchanged. The new worker_snapshot_v4.py differs from the
frozen worker only by:

- importing and pinning snapshot_stream001.py;
- tracking committed candidate gains inside the existing protected commit;
- writing the snapshot selector in bounded chunks before publishing its table,
  report, manifest and latest pointer.

The serializer reads the existing in-process native get() API. It does not use
IPC, modify native coverage, or accept a certificate. At most 16,384 uint32
tokens (64 KiB) are buffered. Every token keeps its range and excluded-flag
check, the byte count is exactly four times the domain size, and the total
must equal the initial native count plus gains returned by unchanged commits.
The exclusion set is {1} for this main60 worker. The generic helper can also
check {1,4}, which a future main24 caller must supply explicitly.

The stream checks the unchanged 240 MiB cap with its chunk live at the first
chunk, each 1,048,576-token boundary, and the final chunk. The old report-time
RSS check remains. No full allocation is moved past a check to hide a peak.
A failure leaves an incomplete snapshot directory and cannot advance latest.

Each new certificate still receives the same actual public checks before the
same fsynced journal and native nonce commit. Restart still reconstructs only
original rows. Saved selectors remain candidate outputs.

## Required regression

The Actions job runs the frozen continuation004 prepare, baseline, seed and
union modes unchanged. The private verifier then:

1. Rechecks all current authority and input pins.
2. Freshly reconstructs exactly 27,639 original rows and requires 27,469 retained
   rows, 7,039,343 candidates, and the exact unchanged classification/gap counts.
3. Obtains the reference bytes and count using the frozen Coverage.copy().
4. Streams the same state, checks every byte against the reference, compares
   counts and gaps, and verifies that native statistics did not change.
5. Requires the complete scalar stream scan to finish within 60 seconds.
6. Enforces the existing RSS cap while reference/chunk buffers are live and
   checks runtime/input restoration.
7. Exercises malformed token, excluded flag, incorrect count, changing source
   and propagated RSS-failure cases with synthetic small inputs.

After that report passes, a separate fresh process seeds only the authenticated
original and attempt journals and runs worker_snapshot_v4.py with zero finder
queries. Its new input lease must pin both private files; every completed
snapshot file, report and lease is rehashed before the smoke report is written.

The new verifier is invoked from the repository root:

    python3 -B -u exploration/recovered_second_frontier001/root_shared_early0_001/main60/snapshot_stream_preflight001/verify.py --report exploration/recovered_second_frontier001/root_shared_early0_001/main60/snapshot_stream_preflight001/verified.json

The workflow contains the unchanged prerequisite commands and the exact
zero-query invocation. It uses one 60-minute job; individual phases remain
bounded and the compact export has its own three-minute limit.

## Recovery and scope

Compact final diagnostics use MAIN60_SNAPSHOT_DIAGNOSTICS, indexed
MAIN60_SNAPSHOT_CHUNK lines and MAIN60_SNAPSHOT_END. They include gzip/raw
hashes and report presence flags. Raw logs, reference/streamed bytes, private
snapshot outputs and available prerequisite reports are always uploaded as
the main60-snapshot-regression artifact. Failure diagnostics remain explicitly
incomplete and candidate-only.

Quiet33 main has the same concrete snapshot allocation pattern. Its prior
round6 measured 240,612 KiB at 21,991 retained originals, only 5,148 KiB below
the cap. Main24's authenticated preparer also preserves that snapshot pattern,
although its last completed jobs did not fail. This package does not alter
either family: their own private worker derivations, exact exclusion sets,
authorities and regression receipts remain separate prerequisites.

No native code or Python candidate/proof code was executed during preparation
or static review. All tests described above must pass in the fresh Actions job
before this fix is used by any continued discovery launcher.
