# Blind recovery of the 44-root retiming controller

This receiver is frozen before the parent job's original output is read. It recognizes only the final retiming44_adapter002 authority, the four exact accepted child boundaries, and an independently frozen original source binding. Its acceptance is limited to the 44 literal H6 starts and their 4,972 legal X7 interfaces.

## Original-source contract

Fill source_binding.template.json from observed Actions metadata before reading any job log. The source fields are numeric run_id, job_id and run_attempt, exact head_sha, and workflow_path .github/workflows/retiming44_adapter002.yml. The output must be exploration/recovered_second_frontier001/root_shared_early0_001/retiming44_adapter002/runs/actions-RUN-ATTEMPT. Preserve the original binding bytes and pin them in the caller's recovery record. The synthetic_source_binding.json uses invented IDs solely for the metadata tests and must never identify a real source.

The frozen authority is f548501e05c6ebb92eb088a6f8eb19ddd40a0f75, 271,013 bytes, SHA-256 6877c3e98c1f9d8925e5569ce033a2670a004ca6ac4132cf0ab5a11aa5ef5bc5. Its basis is checkpoint153, f3594e572b7ccfdfe65adb8be194de7bd203d401. The producer package is 12227324455fda797ef8815f08c9e1d3390be14d. No producer file changes are part of this receiver.

## APIs

Load codec.js and helper.js as their expression values. Evaluate common.js as a parenthesized function and invoke it with those two values to obtain u. Evaluate stream_sha256.js as a parenthesized function to obtain makeSHA. The four production modules are function declarations and must likewise be evaluated with parentheses.

The raw reference object has exactly authority, dependencies, expected_geometry, expected_handoffs, expected_fixture_plan, peer_geometry_report and source_binding. dependencies contains raw strings for main60, direct, finite26 and finite22. Every other value is also the original UTF8 JSON string. references.json gives all fixed pins; source_binding is the separate actual binding described above.

Run, in order:

1. decodeRetiming44Log(originalLog, u, makeSHA).
2. checkRetiming44Manifest(decoded, u, refs, observed).
3. await streamRetiming44Files(decoded, plan, u, makeSHA, optionalProgress).
4. checkRetiming44Recovery(streamed, u, refs, observed).

observed contains the same five source fields plus job_status and job_conclusion from independently read original metadata. A completed/successful job is necessary for acceptance. The decoder only authenticates framed original bytes; it does not accept a strategy. The manifest checker binds the exact source, restoration contract and file/object roster. The streamer hashes each whole original file while inflating at most one 1MiB part at a time. The final consumer checks the ten original reports and their exact dependency closure.

## Exact accepted boundary

The source uses main60 for 4,928 interfaces, the accepted direct source for two, finite26 for20 and finite22 for22. The four completed default boundaries contain843,45,65 and63 inputs; their union has963. The pre-restore authority has355 files. Runtime initial inputs are1,271; geometry and runtime reports make1,273 receipt inputs; the verified receipt makes1,274 explicit inputs; complete.json makes1,275 default inputs.

The consumer independently reconstructs endpoint line geometry, all4,972 actual/virtual post-O7 board equalities, the role transcript and the88 fixture starts from the pinned parent ledger. The accepted child indices bind the depth census and exact handoff digest. It checks all20 reported pre-public mutation rejections, nested2-to1-to0 probes, inherited policy methods, runtime restoration, all child modules, exact ordinary terminal timing and the real explicit and no-argument default checks. It preserves the actual observed DRAW/OWIN fixture counts. It does not replay Python strategies or child local certificates.

A completed export contains global complete.json plus geometry.json, runtime.json, verified.json, default_contract.json, performance.json, driver_report.json, child_restore.log, verify.log and termination_preflight.json under the exact original run. The child restore phase must use the accepted permanent main60 manifest and original durable.py authority. The verifier phase must run the exact parent authority and output path. Both managed phases must succeed and be reaped before export.

## Bounds and failure behavior

The decoder accepts at most16MiB of original log text and12MiB of framed application output. Manifests are at most2MiB. Each raw part is at most1MiB, each gzip part at most1MiB+4096 bytes, and gzip ISIZE is checked before inflation. The manifest allows16 files,64 unique objects,16MiB per raw file,32MiB aggregate raw and8MiB aggregate gzip. Complete acceptance requires exactly the ten known files, no missing objects and no unreferenced objects.

Incomplete or interrupted original exports remain diagnostics. Partial manifests cannot carry verified.json, default_contract.json or complete.json. Wrong identity, corrupted bytes, invalid part intervals, inconsistent closures, failed process claims or unsatisfied proof flags are rejected. The receiver never promotes incomplete data by repairing it.

## Reproduction and evidence

fixture_tools.js constructs metadata-only synthetic reports and gzip envelopes. tests.js exposes async testRetiming44Recovery(u, api, refs, options), with api fields make, pack, decode, manifest, stream, check and makeSHA. Use the synthetic binding for the generic tests. options.start/count select a bounded slice; optional fixture/packed reuse the fixed synthetic fixture. The recorded63 cases cover a complete transport, zero-byte logs, honest all-DRAW observations, partial/interrupted/missing data, source and authority changes, every closure boundary, mutation/terminal/default claims, process control and archive bounds. Two test-only expected error messages were corrected to the exact existing decoder messages; no production byte changed after the first passing pipeline.

transport_delta.json reconstructs the three transport ports exactly from the accepted finite22 receiver. check_receipts.js is a new composition consumer; it embeds the unchanged reviewed geometry derivation and uses the four accepted dependency maps. synthetic_results.json records all63 passing cases. These tests validate metadata acceptance and rejection only; they claim no Python/native execution or parent strategy completion.
