# Main60 whole-source recovery protocol

This recovery package is fixed to run 49058286663, job 150903582601, attempt 1, at commit `226c73e4ff015e01a40e841285d467b1bc7f72e8`, using `.github/workflows/main60_whole_source001.yml`. Authority and premises are immutable references listed in the package manifest. GitHub run/job observations must be fetched independently and agree with this identity.

## Separate evidence layers

`decode.js` scans the original job log, streams its UTF-8 SHA-256, and authenticates complete `MAIN60_WHOLE_DURABLE` envelopes. It checks numbered chunks, canonical base64, exact compressed bytes and hashes, content-addressed object names, and the bounded gzip ISIZE before any inflation. Interrupted attempts remain explicit diagnostics. Repeated complete objects or manifests must be identical.

`check_manifest.js` binds the manifest to the exact run, authority, premises, output namespace and restoration module. It checks every file path and size, exact one-MiB partition offsets, repeated object identities, distinct-object counts, raw totals, compressed totals and the producer's exact stdout framing account. Each of the 63 original bootstrap files must match its frozen byte pin when present. A global `complete.json` descriptor is permitted only in a manifest that claims completion and includes all 63 bootstrap originals.

`stream_files.js` inflates and checks one raw part at a time. It verifies gzip CRC, raw part SHA-256, and the SHA-256 of each complete file in original byte order. It does not assemble the roughly 120 MiB bootstrap set in memory. Only the small output metadata files are retained as UTF-8 text for receipt checking. Available standalone objects remain recoverable when an interrupted log supplies no complete manifest or omits another object.

`receipt_consumer.js` checks the exact current input closures, domain, source index and transcript counters, all phase receipts, aggregate receipt, driver report and the default descriptor/contract. The input counts are 743 static, 806 prepared, 811 per phase/data closure and 841 aggregate. Complete output comprises 167 files, including all 63 bootstrap originals, all 30 phase receipts and performance records, and the 33 phase logs.

Full acceptance additionally requires a completed successful source job, a complete manifest with no validation error, every declared file hash checked, no missing bootstrap inputs or gzip objects, and no unreferenced objects. A no-manifest, missing-object or partial manifest result remains diagnostic and cannot establish a completed source.

The independent recovery verifies byte integrity, metadata and current input relationships. Native matching, local-game validity, actual finite-terminal validity and runtime behavior come from the fresh executions of the pinned producer. Recovery does not execute Python, native search or the public certificate checker, and it does not adopt historical journal validity.

## Bounds

The source protocol permits at most 512 files, 512 distinct gzip objects, 256 MiB of raw file bytes, 48 MiB of distinct compressed bytes, and 72 MiB of application envelope stdout. Each original file is at most 64 MiB; each raw part is at most one MiB and its gzip is at most one MiB plus 4096 bytes. The manifest is at most two MiB.

The recovery log cap is 96 MiB, allowing runner timestamps, diagnostics and identical retries. At most 4096 envelope attempts are tracked. Declared distinct raw parts are capped at 256 MiB even when no manifest is available. Captured metadata is capped at 16 MiB per file and 48 MiB total. The reused streaming SHA-256 helper has a 128 MiB limit per digest; each file and the original log are independently within that limit.

The frozen gzip codec allocates its output from ISIZE and rejects excess output. Recovery first requires ISIZE to equal the declared positive raw part size at most one MiB, so each part's allocation is bounded before inflation. Complete-file hashing retains only the current part and, for selected metadata, its bounded capture buffer.

## Invocation

Evaluate the unchanged codec and helper sources, then instantiate the frozen common module with them. Evaluate the streaming SHA-256 factory and the four recovery modules. Supply raw authority/premises texts as `refs`, plus independently observed source metadata.

```javascript
const decoded = decode(originalLog, u, makeSHA);
const plan = checkManifest(decoded, u, refs, observed);
const transport = await streamFiles(decoded, plan, u, makeSHA, progress);
const result = checkReceipts(transport, u, refs, observed);
```

The metadata observer contains `run_id`, `job_id`, `head_sha`, `run_attempt`, `workflow_path`, `job_status` and `job_conclusion`. The first five must match the frozen source. Preserve complete results in durable files; do not print large compressed payloads or the entire captured metadata map.

## Permanent restoration

Persist every exact gzip object under the original run's `exports/durable/objects` directory, alongside the original manifest bytes as `exports/durable/manifest.json`. Preserve the original log or an exact ordered range representation, its complete SHA-256, independent API observations, frozen recovery modules and actual consumer result.

The producer's pinned `durable.py restore` reads those objects and reconstructs every original path without an Actions artifact. It checks each compressed/raw part and complete file and refuses conflicting existing files. Thus the original 63 bootstrap inputs and assembled source bytes remain available after the initial Actions artifacts expire.

A complete source claim is limited to the fixed main60 H7 frame. It supplies no caller entry condition, earlier controller, first-move result, empty-board theorem or concrete Lean instance.

## Regression scope

The transport regression has 40 synthetic cases covering complete-file hashing, duplicate-object reuse, the one-MiB boundary, timestamped and interrupted framing, malformed or conflicting envelopes, source/reference drift, path and size guards, missing bootstrap/default descriptor rules, gzip CRC and the independent preinflation guard. These cases establish transport behavior only. The separate receipt regression uses synthetic metadata; neither regression establishes actual game validity or an actual successful source run.
