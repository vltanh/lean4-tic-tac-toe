# Literal4 propagation recovery

This package recovers the successful run 49042136468 / job 150850823983 at 621380271e4b2177dceab1d61e220ba083f1cfb1. It accepts a candidate coverage measurement, not a complete main60 source or opening.

The native producer reconstructed 45,689 prior originals, freshly checked four literal allocations and every positive native first witness, fsynced each new original before commit, then repeated the reconstruction in a fresh process with exact full-array equality. It measured 7 additional matched roots: coverage 7,153,175, 45,498 retained rows and 7,059 remaining required roots (3,934 quiet, 3,121 single-four, four forks). The new ordered pool has 45,693 originals.

## Reproduction

Read reference_inputs001.json. Fetch each code/reference blob by its immutable identity and verify bytes/SHA256/Git identity before use. Preserve the original log bytes, including the initial BOM. In a V8 environment:

```javascript
const codec = eval(code.codec);
const helpers = eval(code.helpers);
const u = eval("(" + code.common + ")")(codec, helpers);
const bundle = eval("(" + code.decode + ")")(originalLog, u);
const refs = { ...referenceTexts, expected_source: manifest.expected_source };
const result = eval("(" + code.check + ")")(bundle, refs, u);
```

Compare result semantically with the pinned expected_result. Run semantic_regression001.js with the same check function, bundle, refs and u to reproduce one positive and 35 nonaccepting semantic cases. Parser tests are separate. No Python/native/local-game verifier runs in this recovery.

## Boundaries

All 21 exported files are preserved at their original run-relative paths, together with the full original log and gzip. The new four-record journal is only 4,035 bytes and is preserved whole. The old cross-only seed remains exactly 45,689 rows / 18,245,859 bytes / SHA256 1c37b299336e95ebe9857ee1e176559d1114cfb0f018131d65d5cf2341730561. Its original-only restoration chain is pinned by the producer; the four new records are a separate suffix.

The consumer derives the 197/173/175/224/256/258 input closures, checks all 25 literal-source pins, reproduces the four-root terminal digest and journal/native-witness bindings, and independently classifies every remaining colex board using 109 lines. It requires the two producer reports, completed receipt, full binary manifest hashes, mandatory successful job phases and exact remaining-file equality.

The large selector/classification/retained files remain in the source artifact. Recovery does not claim to have rehashed their raw bytes or replayed certificates; their equality is enforced by the authenticated fresh producer. Partial/failed runs remain nonaccepting. Failed116 output is preserved separately and supplies no accepted gain. Root acceptance and semantic peer review are additive records.
