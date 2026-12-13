# Blind recovery for the four-parent forced H7 source

This receiver is frozen before any source003 output is read. It recovers only the exact ordinary H7 domain {39460,122063,124058,169583}. A successful recovery is not a whole broad-H7, H6-router, opening, or concrete Lean result.

## Inputs and interface

Pass raw UTF8 strings in refs with exactly these keys:

- authority, candidates, retained, origins
- original39460, original122063, original124058, original169583
- pool012, pool016, source_binding

The input pins and repository paths are listed in references.json. The authority pin is fixed to 28,635 bytes and SHA256 24236c7db5dd17ac0cd509146ce0b364c4efda505004ff7dc2a19f4e2f57e990. The receiver independently reconstructs all 116 original/XY H8 rows and 32 cropped/repaired H9 continuations before checking completion.

The source binding has format FORCED-H7-FINITE-SOURCE-BINDING-V1. Its run_id, job_id and run_attempt must be positive integers; head_sha, exact workflow path, output path, authority pin and source_outputs_read:false must be frozen from original launch metadata before output access. The template is deliberately incomplete. synthetic_binding.json contains test-only identifiers and must not be used for real recovery.

Use the exact shared helper, codec and streaming SHA files in this packet. The four-stage API is:

```javascript
const decoded = decodeForcedH7FiniteLog(log, u, makeSHA);
const plan = checkForcedH7FiniteManifest(decoded, u, refs, observed);
const transport = await streamForcedH7FiniteFiles(decoded, plan, u, makeSHA);
const result = checkForcedH7FiniteRecovery(transport, u, refs, observed);
```

observed contains binding.source plus job_status and job_conclusion. Only an independently observed original job with completed/success status can produce acceptance.

## Exact acceptance boundary

A complete source must have all 24 original files, including eight phase logs and the global completion descriptor. Every 1 MiB raw gzip part, complete-file hash, manifest path, part union, emission count and original source identity is checked. Missing objects, an incomplete manifest, a failed job or unreferenced objects yield diagnostics rather than completion.

The complete receipt must match four roots, 36 finite nodes, 3,932 callbacks, 3,900 terminals, 444 pure leaves and 3,456 actual O wins. The receiver independently derives the exact finite geometry, all 444 crossing matchings, native/public-root digests, 148 distinct ordinary fixture bindings and the prepared data bytes.

The exact input boundaries are 37 static, 38 initial, 42 prepared, 48 receipt, 49 explicit default and 50 no-argument default. Every check receipt must use its current full input map. Actual ordinary terminal kinds and fixture steps come from the producer; DRAW requires full-board timing. The payload count is 597 plus all fixture O responses, including the fixed mutation/guard probes in the reviewed runtime gate.

Fresh native execution, public local-game checks, state-identity and mutation checks, ordinary runtime plays and default construction are attributed to the successful original producer. Independent recovery does not execute Python/C++, replay local minimax, or independently simulate those ordinary fullplays.

## Bounds and tests

The original UTF8 log is capped at 16 MiB. Export bounds remain exactly the producer's: 32 files, 2 MiB per file, 8 MiB total raw data, 32 gzip objects, 4 MiB compressed bytes and 6 MiB canonical framed stdout. Each raw part is capped at 1 MiB before inflation. All output files are strictly decoded UTF8.

All 60 generic synthetic cases passed. The positive full fixture contains the exact four books and current metadata shapes: 24 files and 283,644 raw bytes. Additional cases exercise all-DRAW fixture accounting, empty logs, partial recovery, rehashed malformed receipts, closure omissions, changed donor references, wrong historical X8 moves, invalid repair masks, oversized repairs, numeric binding types, process failures and allocation limits. These are synthetic protocol checks, not original source results.

from002_edits.json records 78 exact edits across the eight inherited receiver/test modules. replay_delta.js reproduced every resulting byte and confirmed that the data, obligation and provenance helper texts embedded in the receipt consumer are the separately pinned helpers. The shared codec and SHA helpers are unchanged. references.json and obligations.json provide the independent replay inputs and expected finite digests.
