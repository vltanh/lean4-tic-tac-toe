# Blind narrow90 H6 recovery

This receiver is frozen against launch delivery 04b23bc7a37dd30bbea29e2cef2c4f7ea3bf5154 before any original wrapper outputs are read. It authenticates the bounded producer export and its ordinary-wrapper receipts. It does not repeat Python, native matching, local mini-game search or child certificate verification.

## API

Evaluate codec.js and helpers.js, then create u by evaluating common.js as a function and passing those two objects. Evaluate recovery.js as a function and call it with u. The resulting object exposes:

- decodeNarrow90H6Log(log, refs, observed)
- checkNarrow90H6Recovery(transport, refs, observed)

refs has raw UTF-8 strings authority, launch, dependency, child_receipt and source_binding. reference_inputs.json gives the four fixed premise paths and exact pins.

The source binding must be frozen before original-output retrieval. Its exact fields are format="NARROW90-H6-SOURCE-BINDING-V1", source={run_id, job_id, head_sha, run_attempt, workflow_path}, output, authority={bytes, sha256}, launch={bytes, sha256}, and source_outputs_read=false. The workflow path is .github/workflows/narrow90_h6_adapter001.yml. output is the full repository path to runs/actions-ID-attempt within this package.

observed must independently identify that original run/job/head/attempt/workflow, with job_status="completed" and job_conclusion supplied from the original job metadata. Success is required for completed acceptance. A relay or recovery job cannot substitute for the original verifier job.

## Boundaries checked

The decoder permits one ordered envelope in an original log of at most 8 MiB. Gzip input is capped at 2 MiB and its trailer length is checked against the 6 MiB raw limit before allocation. Every member has canonical base64, exact length/SHA256 and a fixed allowed path. Individual files are capped at 1 MiB and the aggregate at 4 MiB. A complete export has exactly nine files; partial exports cannot contain the global completed receipt. No missing or orphan member is accepted.

The receipt consumer independently rederives all 114 starts, 12,882 interfaces and the double coverage of 6,441 H7 children. It checks the original selector/finite handoff digests, both 111-edge finite continuations, exact 34-input initial and 36-input completed closures, and the 37-input real no-argument default. It binds all 32 ordinary fixture plans, actual terminal timing, issued-state/payload guards, runtime restoration, the process limits and both real-SIGTERM preflight cases.

Completion is labeled ACCEPT_COMPLETE_PRODUCER_H6_CONTROLLER. Wrapper runtime validity comes from the fresh, exactly identified producer gate; byte/receipt recovery and the geometry derivation are independent. Child strategy validity is inherited from its exact accepted completed receipt. Local completion does not establish the full H6 router, opening or concrete Lean theorem.

## Reproducible synthetic cases

The frozen synthetic_fixture.js constructs invented metadata only, using the four exact reference inputs and the existing assessment001/derive.js geometry function. It uses fake run 1/job 2 solely inside tests. Run synthetic_tests.js with the recovery factory, u, that fixture and stored_gzip.js. The 38 cases cover complete and diagnostic states, exact byte checks, wrong source bindings, missing/extra files, receipt rehash attacks, geometry and finite counts, terminal timing, default/child closure, unreaped processes, resource caps, malformed envelopes, inflation bounds and CRC.

All 38 cases passed before original-output retrieval. Synthetic receipts are not source evidence. The helpers are frozen verbatim; u.rawMeta and u.sha take bytes, and u.same returns a Boolean that must be asserted.
