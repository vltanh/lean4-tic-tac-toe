# Blind additional341 ordinary H6 recovery

This receiver was written and tested before any output of the original parent run was read. The source binding fixes run 49095089967, job 151020148058, attempt 1, head d0f1d6fb8fd3b50112855754e3d721d4ec95f119. It consumes the already accepted literal direct H7 child. The parent run's success status alone does not establish acceptance.

## API

Evaluate codec.js and helpers.js, then call the evaluated common.js factory with those two objects to obtain u. Evaluate recovery.js and call createAdditional341H6Recovery(u).

The returned API has decodeAdditional341H6Log(log, refs, observed) and checkAdditional341H6Recovery(transport, refs, observed). refs contains the eight raw UTF-8 strings listed in references.json: authority, launch, dependency, child_receipt, child_descriptor, child_accepted, mask_document, and source_binding. Each fixed input is checked against its exact byte count and SHA256. The external source binding is frozen separately before output access. observed contains the exact numeric run_id, job_id, run_attempt, head_sha, workflow_path and the actual job_status/job_conclusion.

Pass the original unmodified UTF-8 log to the decoder, then pass its returned transport to the checker. Preserve the raw original log independently. Do not present a synthetic test's observation or transport as an actual run.

## Acceptance boundary

The decoder authenticates one bounded gzip/base64 envelope. It checks compressed bytes before inflation, verifies the declared ISIZE, authenticates each member, requires the exact manifest/member union, and preserves all nine original UTF-8 files. Limits are 8 MiB for the original log, 2 MiB compressed, 6 MiB bundle, 4 MiB member bytes, and 1 MiB per file. Missing envelopes, incomplete authentication and partial or unsuccessful production remain diagnostic-only; malformed complete data rejects.

Completion requires the exact successful original source, complete export with no validation error, nine members with no missing or orphan object, complete geometry/runtime/default/process receipts, and exact 52 initial, 54 receipt and 55 default input closures. The child closure is the exact 45-input accepted ordinary H7 source. The receiver independently reconstructs all 341 admitted H6 starts and 38,533 legal X7 interfaces from the pinned 186,095-bit child domain; the forced-interface list is empty. It matches the prior independent actual-source handoff SHA256 b909303ee9b17434cc37a4e6db3d0664f0fb3ee2f9ea1cc04914e0830ed0cb88.

All 32 ordinary fixture plans, legal terminal lengths, opaque payload census, shared producer trace digest, bridge/mutation/early-X-win guards, real no-argument default checks, bounded verifier exit, and signal preflight are checked. Fixture state transitions and native/Python/public validity are fresh producer execution, not replayed by this recovery. The digest equality authenticates the producer trace without treating it as an independent replay.

An accepted result means this local 341-root ordinary H6 controller is complete. It does not establish the whole H6 router, the opening or a concrete Lean instance.

## Synthetic regression tests

Evaluate geometry.js, synthetic_fixture.js, synthetic_tests.js and stored_gzip.js. Construct the fixture with additional341SyntheticFixture(u, refs, additional341Geometry). Every parent output in that fixture is fabricated; the accepted child references and pre-output source metadata are real immutable premises. Tests include a complete stored-gzip decode-to-receipt path, rehashed malformed semantic receipts, corrupted compression/envelopes, wrong premises/source bindings, terminal timing, closure omissions, process failures, and diagnostic-only partial/empty outputs.

Run runAdditional341RecoveryTests(createAdditional341H6Recovery, u, fixture, storedGzip, [start,end]) in bounded batches [0,8], [8,16], [16,24], [24,32], [32,40], [40,48], [48,53]. Omitting the range runs all cases. The recorded evidence has 53 of 53 cases passing. These tests assert receiver behavior, not a completed parent source.
