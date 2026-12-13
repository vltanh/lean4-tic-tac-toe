# Blind recovery of the complete 362-start ordinary H7 counter

This package is frozen before original source-output access. Its 49 synthetic tests pass. The synthetic binding with run 1/job 2 is test data and must never be used as an actual source observation.

## Required references

Load the exact raw authority, candidate and expected-data blobs named in `references.json`. Before retrieving any original job output, freeze a separate immutable source-binding JSON object with these exact fields:

- `format`: `ALTERNATE30-COUNTER362-SOURCE-BINDING-V1`.
- `source`: `run_id`, `job_id`, `head_sha`, `run_attempt`, `workflow_path`. The IDs and attempt are positive JSON integers. The workflow path is `.github/workflows/alternate30_counter362_h7_source001.yml`.
- `authority`: exactly `{bytes:28186,sha256:"8add12083f32db83706f36fb6186c53e0fc75d43c0b08217ea7aad3e06482446"}`.
- `output`: the exact prefix followed by `/runs/actions-RUN-ATTEMPT`.
- `source_outputs_read`: `false`.

Use raw references `{authority,candidates,expected_data,source_binding}`. The observation supplies the same source identity plus `job_status` and `job_conclusion`; acceptance requires completed/success.

## Invocation

The four immutable modules expose:

1. `decodeCounter362Log(log,u,makeSHA)`
2. `checkCounter362Manifest(decoded,u,refs,observed)`
3. `await streamCounter362Files(decoded,plan,u,makeSHA,progress)`
4. `checkCounter362Recovery(transport,u,refs,observed)`

Construct `u` using the pinned codec, helper and common modules. `makeSHA` is the pinned incremental SHA-256 constructor. JavaScript evaluation here loads only these exact helper texts; it does not load Python or invoke native/public game checks.

The decoder bounds the original UTF8 log at 32 MiB. It authenticates exact canonical envelopes before inflation. The manifest checker binds the original metadata, authority, scope, part union, paths, emission totals and restore recipe. The stream checks each gzip ISIZE before allocating at most 1 MiB, verifies gzip CRC/raw SHA and complete-file SHA, and captures all 17 text files. Bounds are 2 MiB/file, 8 MiB total, 32 objects, 4 MiB gzip and 6 MiB emitted application text.

## Completion boundary

Missing manifests, missing objects and partial exports remain diagnostic only. A completed source requires every one of the 17 original files, no orphan objects, both local completion flags, a successful exact original job, and the full receipt consumer.

The consumer checks the exact 31→32→36→39→41 input closures; native and public records for 362 current pure bindings; all 40,182 actual counter edges and their digest; 39,820 actual O wins; 362 forced pure handoffs; opaque issued-state and mutation guards; two clean bounded process phases; process logs; and the real no-argument default contract.

Seventy fixture records must distinguish ordinary stopping from their 55-step virtual continuation. Their actual continuation validity and transcript hash remain authenticated producer claims. Recovery independently checks bytes, geometry, scopes and receipt consistency. It does not rerun native matching, planar minimax or continuation fixtures.

A positive result is `ACCEPT_COMPLETE_PRODUCER_LITERAL_ORDINARY_H7_SOURCE`. It covers this literal 362-start domain only. It does not complete the broad H7 family, an H6 router, an opening strategy or a concrete Lean instance.

## Synthetic reproduction

Evaluate the pinned fixture, framing and test functions with the same frozen helpers. Supply the synthetic binding only for tests. The test call is:

`await testCounter362Recovery(u,makeSHA,{decode,manifest,stream,consumer,fixture,frame},refs,{start:0,end:49})`

Slices may be run sequentially to keep each V8 call bounded. The 49 cases include a full 17-file archive round trip, empty/partial/missing-object diagnostics, original identity failures, rehashed domain/certificate/runtime/default/process corruption, premature draw and ordinary-win misreporting, and malformed chunk/CRC/ISIZE inputs. The reference 17-file fixture contains 257,354 raw bytes. No actual source output was used to build it.
