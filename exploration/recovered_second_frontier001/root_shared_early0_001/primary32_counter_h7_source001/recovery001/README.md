# Frozen primary32 original-run recovery

This package was frozen before reading any original output from the primary32 source. It accepts only the externally bound successful run and the complete 132-file export for the literal 53,262-start ordinary H7 domain. It does not claim the whole H7 family, H6 router, opening, or a concrete Lean instance.

The consumer checks all 61 managed phases, 30 public batches, 27 runtime batches, exact data and witness transcripts, 97 receipt inputs, and 99 no-argument default inputs. The public/runtime phases explicitly use verifier-only authenticated caching; strict original hooks are checked at their boundaries and exercised by the guards and defaults. Native/local-game/runtime validity comes from the fresh authenticated producer execution. Recovery does not execute those certificates again.

## Frozen checks

All 20 bounded transport regressions and all 38 synthetic semantic cases passed. A separate full decode, manifest, stream, and receipt pipeline passed with 132 files, 142 gzip objects, 16,578,285 raw bytes and 4,891,608 framed bytes. The packet and plays are synthetic; they are not original source evidence.

The original full pipeline used synthetic_packet.js. The remaining semantic batches used synthetic_packet_memo.js, which memoizes only complete unchanged file strings. Changed text is rehashed and repacked. Its full baseline log is byte-identical to the original packet. receipt_test_results.json records which helper served each batch. All four production modules remained unchanged.

## Invocation

Load the exact helper and raw-reference pins in references.json. Construct u from the frozen common, codec and gzip helper. Evaluate sha as a function expression to obtain makeSHA. Receipt refs are raw UTF8 strings with exactly authority, candidates, domain, expected_data and source_binding. The external numeric source binding is supplied by the root before original output retrieval; synthetic_source_binding.json is only for tests.

For fixture materialization, auditRefs adds candidate_bindings to those refs. Call materializePrimary32FixtureData(auditRefs,u), then makePrimary32Fixture(refs,u,data,options). The frozen receipt suite takes batches of at most five indices; state.cache may retain compressed parts and in-process exact-text memo records. The actual-ID harness builds one complete synthetic packet, checks it once, then reuses it for the two identity-only rejections.

Partial or interrupted transports remain diagnostic, including empty original logs, absent manifests, missing objects and unsuccessful source status. No completion is adopted from those paths.
