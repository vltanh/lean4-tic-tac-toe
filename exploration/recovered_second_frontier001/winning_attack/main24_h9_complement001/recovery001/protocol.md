# H9 output recovery

This is a read-only structural consumer for the bounded 33-parent main24 H9 complement. It does not execute Python, Finder, the allocation checker, or the pure response strategy. It checks observed run identity, exact archived bytes, policy retention, finite geometry, journals and receipt digests. A valid cold receipt describes only its listed completed subset.

## Frozen inputs and target run

- Authority: `14fba2a8cd241757d33dca0db2bd6ce8dc01714f`.
- Composite seed: `5206a6d84b2c9a9d2dae55b845abe72137dd762f`.
- Corrected workflow: `d85db628c07a9e4c5420f2e95534ada55849b720`.
- Recovery target: run `49021184847`, attempt `1`, job `150782939337`, head `1efed80f2164d11688b293434592886471c6ca34`.
- Mathematical basis remains checkpoint096 `37f5201f66404bd2b53d49f5c6fd50a45bec10e1`.
- The failed authentication-only run `49020563304` is separate evidence. It produced no source or search result.

Fetch the completed run and job records independently from GitHub. Compare the exact workflow path, push event, research branch, job name, run, attempt and head with the target above. Fetch the workflow at that commit and authenticate its bytes against the frozen pin. Pass those observed records and the target binding to the checker; do not infer successful completion from a log line alone.

## Lossless order of operations

1. Save the original decoded job log and the exact run/job API records before interpreting any result.
2. Call `main24RecoveryCommon(codec, helpers)`, then `decodeMain24H9Log(log, common)`. The decoder verifies numbered chunks, base64, gzip CRC/size, gzip/raw hashes, every member hash and bounded flat member names. An interrupted envelope followed by diagnostics and an identical full retry is accepted. Conflicting retries and malformed protocol are rejected.
3. Preserve the authenticated gzip unchanged. Save every original exported member at its exact output prefix, including all three journals, finite subtrees, partial books, logs, pending files and torn-journal backups. Use binary Git blobs whenever UTF-8 cannot round-trip exactly. Preserve raw bytes before deciding whether the snapshot is coherent.
4. Call `checkMain24H9Recovery(bundle, options, codec, helpers, common)`. Options contain the exact authority, seed and workflow texts, target `launch`, observed `run` and `job`, and explicit `requireCold` / `allowIncoherentPartial` flags.
5. Save the consumer result separately from the original files. Record each Git blob identity, byte length, SHA256, and whether storage was checked by exact readback or by authenticated source bytes plus a matching locally computed Git SHA/create response.
6. Deliver an exact file whitelist to root. Only root changes refs or launches further work.

The original output prefix is `exploration/recovered_second_frontier001/winning_attack/main24_h9_complement001/runs/actions-49021184847-1`. Recovery records and original-log/API copies belong under its `exports/` directory; the original exported filenames stay unchanged.

## Claims kept separate

- A torn-only log is recoverable evidence, with no authenticated bundle until an artifact or complete retry is obtained.
- An authenticated early failure or incoherent interrupted snapshot remains raw evidence. `allowIncoherentPartial` permits preservation; it never accepts a cold claim.
- A coherent candidate without `verified.json` is still candidate data. Even candidate completeness is not a proof.
- A receipt is accepted only when the exact 119-input closure, completed and UNKNOWN partitions, all-known and completed-subset recursive digests, finite depths and fixture metadata agree. A malformed present receipt is rejected even in partial-preservation mode.
- Job success and receipt validity are distinct. A failed job may have written a valid cold receipt before a later export problem; a successful job must contain the mandatory driver and cold evidence.
- The checker does not replay local allocation games or continued pure responses. Those remain the work of the pinned independent Python gate. Fixture checks here cover selectors, finite prefixes, counts and actual-terminal metadata.

The exact scope is 33 parents, 3,612 preserved H8 payloads and 51 missing aliases, grouped into 27 pre-O8 and 15 post-O8 boards. Three posts receive exact flat grafts; twelve require all 109 H9 children. Complete closure has 8,847 terminal occurrences and 8,895 callbacks, with no H10 expansion. No whole-main24 or opening result follows.

## Regression evidence

The synthetic fixture deliberately uses unchecked zero masks for new leaves. It tests transport and structural consistency only and is never exported as a mathematical certificate. The structural suite passes its full 33-parent shape, 31 negative mutations and three no-receipt/interruption cases. The decoder suite passes five retry scenarios, a torn-only case, 16 protocol mutations and eight strict-JSON mutations.

Dependencies remain the reviewed gzip/SHA codec `02932c28d79adc3a9518f059b03ab49b71aba8bc`, base64/log helpers `6425844b500ebaeb9b15fc68fab5eba9f902ac3a`, Git SHA helper `484509f2cbd3bb13605dc0fec5b9e7fbb9852d54`, and unchanged `common.js` `7df5e7cdc984a7576d6bff545f7f09fc6f3391a7`.
