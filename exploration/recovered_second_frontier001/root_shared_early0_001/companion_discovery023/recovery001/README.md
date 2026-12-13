# Discovery023 blind candidate recovery

This receiver is frozen before any original Discovery023 output is read. The external source binding must pin numeric run, job and attempt IDs, the exact head and workflow, the 9,259-byte input roster, and the run output path before retrieval. The saved binding is synthetic test data only.

The domain contains all 390 remaining targets: 290 regular query targets and 100 held-out hard targets. Coverage starts empty. The receiver checks 696 untrusted Finder hints, a scheduling-only history of 1,849 attempts, the current 1,024-record journal cap, and the 2,052-row candidate bound. The separate 59,975 accepted positions and 30 unaccepted candidate positions are neither imported nor revalidated here.

The exact endpoint retry lease alternates [20,100] and [100,20], with growth 8 and at most 290 committed retries per pass. The reported retry count must be an integer no larger than the committed current query count or 290. The receiver does not infer that all planned retries ran. Interrupted admission may commit one positive before the attempt record; the inherited budget-stop allowance is retained. Ordinary hard targets may be covered incidentally by regular admissions; their unknown count is derived from the actual bitset.

Both production modules retain the original source-identity, bounded decoding, process-stop, exact output roster, journal byte and partial-result checks. Query journals are preserved and hashed, not semantically replayed. Even a complete candidate pool makes no native, public, ordinary-controller or Lean claim.

The exact seven-file port from final022 has 73 replacement groups and 111 replacements. All 98 synthetic cases passed, including a complete stored-gzip decode-to-consumer case, followed by three synthetic numeric-binding tests. Sixteen added cases cover endpoint retry bounds, stale inputs, and interruption without a completion claim. A test-only CRC substitution found by the pipeline was corrected to the byte-identical baseline framing algorithm; production modules were unchanged. The correction record and final exact replay are included.

Use the APIs and raw-reference pins in references.json. After the actual binding is frozen, run the three-case binding helper with its exact raw-byte pin before reading the original output. No source output has been accessed for this package.
