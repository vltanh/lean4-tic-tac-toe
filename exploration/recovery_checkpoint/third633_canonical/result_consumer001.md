# Canonical third633 recovery consumer

This read-only V8 module authenticates the exact final text envelope from canonical run 48997856085, attempt 1, job 150707254847, at research commit 16b5c9a82541c7310fcc44d7f90e6461433bb8dc.

It neither executes a source proof nor writes files or Git refs. A completed GitHub run and job must be independently observed before its publication check can pass.

## Inputs

Evaluate result_consumer001.js to obtain recover, decodeLog, decodePacked and verifyRecovered. The module includes the previously authenticated bounded gzip/SHA256 implementation and its own SHA1, canonical base64, strict UTF8 and duplicate-key-rejecting JSON reader.

Fetch these four exact UTF8 reference blobs:

| Key | Git blob |
|---|---|
| early120 | cf4377412c512601529b4dd93ca7c8830d93d80c |
| fourth124 | 1734c99a36edaf3eee45d8412976a905492fcd2d |
| third633 | d2e3483a4e685fed39d504d6d6034de20535dedc |
| public_midpoint | 2bde4490d6b02c04d05b35ca3dac6f7cb55eeab4 |

Each reference is checked against its fixed byte count, SHA256 and Git blob. The first three are the completed research receipts at checkpoint078; the fourth is the unchanged public185 midpoint receipt.

Use the decoded job log and independently observed GitHub metadata:

~~~javascript
const reader = eval(consumerText);
const result = reader.recover(jobLog, {
  references: {early120, fourth124, third633, public_midpoint},
  observed: {
    run_id: 48997856085,
    head_sha: "16b5c9a82541c7310fcc44d7f90e6461433bb8dc",
    attempt: 1,
    job_id: 150707254847,
    conclusion: "success",
    job_conclusion: "success"
  }
});
~~~

Do not supply success until both conclusions have actually been observed. decodeLog can preserve an incomplete candidate envelope for diagnostics; recover and verifyRecovered reject any incomplete canonical result. Torn earlier envelopes are reported separately, and an accepted envelope requires its exact END and subsequent EXPORTED marker.

## Independent comparison

Every gzip/raw/member SHA256 and member Git blob is rechecked. The consumer authenticates the frozen authority, relocation plan and protected 1,978 map, reconstructs the source/fourth/third input closures (23/936/988), and checks the fresh defaults (24/937/989).

It compares every nonpath research receipt field exactly, including numeric counts, runtime bindings and every fullplay trace. Only the ten enumerated research-to-public prefixes may move; loaded-module names are transported injectively and then sorted. The producer's comparison reports are accepted only when they equal this independently reconstructed result.

The complete publication map must contain exactly 26 paths: 19 selected inputs, 3 fresh receipts, the package README, CI wrapper, public workflow and release. All 22 new proof files are disjoint from the prior 1,978 protected paths. The parent's separate CURRENT_FRONTIER/overview edits are outside this map.

The consumer matches old pins against the authenticated immutable public185 map. It explicitly does not claim to rehash all old file bytes locally; those rehashes are bound to the successful reviewed runner, and the proposed new-file overlay touches none of those old paths.

## Recovery output

result.verification is the compact independent report. result.bundle retains all exact member envelopes, result.gzip_base64 preserves the unchanged compressed export, and result.selected_files is the exact 26-path byte/SHA256 map. Do not print the entire returned object into chat.

The structural regression has 32 passing positive/negative cases, including multiple chunks, torn/repeated envelopes, post-END requirements, strict JSON/UTF8, hash corruption, and rejection of partial status. That regression uses only a synthetic partial diagnostic bundle and makes no canonical-completion claim. The real result still needs recovery and this independent check.
