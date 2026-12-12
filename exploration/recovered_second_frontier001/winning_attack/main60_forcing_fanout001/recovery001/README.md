# Main60 forcing fanout recovery

This package authenticates the 24 bounded jobs from run `49033182951`, attempt 1, source head `65c3b3f51ff6d101e1ced6532d15b6993b129ddb`. It preserves each original log and compressed export before structural validation. It does not replay native searches or public certificate checks.

## Scope

The frozen 105 original pool has 3,121 remaining single-four parents. Literal subtraction of 31 legacy45 roots and 127 accepted pilot128 roots leaves exactly 2,963 parents. Batches 0–22 contain 128 sorted parents each; batch 23 contains 19. Every selected H8 child is quiet. Existing completed policies and the 3,962 remaining quiet H7 roots are outside this fanout's new claim.

`decode.js` validates numbered BEGIN/CHUNK/END framing, batch identity, all gzip/raw/member lengths and SHA256 values, exact file paths, and identical retries. A single BOM is stripped only immediately before an ISO timestamp; original log bytes and hashes are retained. A torn attempt followed by GitHub diagnostics may precede a complete identical retry. Malformed protocol and orphan chunks are rejected.

`check.js` derives 109 lines, all 5,223 fours/11 wins, the exact accepted zero/exclusion/batch domain, every actual H8 alias, and the 219/228/229/238 input closures. It rebuilds policies from the complete hash-chained journal, checks exact actual boards/replies and opaque finite shape, and compares every final policy and residual. It derives the separate 87-input cold closure and terminal transcript when a receipt exists. The global run can still be queued/running while the selected job is completed; all 24 exact job IDs and the selected terminal conclusion are checked against the observed API response.

A coherent export without a cold receipt returns `STRUCTURAL_ONLY_NO_COLD_RECEIPT`, with no cold-checked indices or counts. A cold receipt covers precisely its complete subset; incomplete parents remain UNKNOWN. Torn or inconsistent snapshots are retained as raw evidence and must not be promoted by this checker. The completed materializer may record one additional actual check before interruption at the protected journal boundary, only when `budget_stopped=true`; installed groups must still equal journal records exactly.

## Exact dependencies and invocation

Use bounded codec `e996249b002bd1116bff5f560f055f8a3605ae25`, parser helpers `6425844b500ebaeb9b15fc68fab5eba9f902ac3a`, and Git helper `db50f9737cdec1c8c6c9bc5acba9cddb031efd98`. Authenticate code text before evaluation.

```javascript
const codec = eval(codecText);
const helpers = eval(parserHelpersText);
const common = eval("(" + commonText + ")")(codec, helpers);
const bundle = eval("(" + decoderText + ")")(originalLog, common);
const result = eval("(" + checkerText + ")")(bundle, {
  batch,
  authority_text: fanoutAuthorityText,
  run_text: observedRunApiText,
  jobs_text: observedFull24JobApiText,
  pilot_receipt_text: acceptedPilotReceiptText,
  pilot_targets_text: acceptedPilotTargetsText,
  selection_plan_text: frozenSelectionPlanText,
  pool_remaining_text: accepted002RemainingText
}, common);
```

Reference texts are exact bytes: authority `00eedfeec08961b545c54ffab6c14a2214757969`; pilot receipt `c685f2f1fafabf25edaaeac7f3b3031dff512e73`; pilot targets `1164c17994d544faf3cc18343525bbcbebde7cee`; selection plan `a4c7d0b76ecc12b20ce3341a3c3b8f09dbc9e9dd`; accepted remaining `8370d0210d5e70a8c8bc7766dc07d3c19194715e`. The authority binds all four external reference hashes. Observed API text is evidence obtained separately from GitHub, never inferred from the export.

## Lossless storage

Use the exact producer output prefix:
`exploration/recovered_second_frontier001/winning_attack/main60_forcing_fanout001/runs/actions-49033182951-1/batch-NN`.

Store every exported member unchanged. For large journals, contiguous 1 MiB binary ranges plus a manifest preserve the complete original bytes. The manifest records offsets, individual Git/SHA/length identities, and the full original SHA/length/computed Git identity. A computed full-journal Git identity is explicitly distinct from confirmation that a single Git blob exists. Concatenation must revalidate every range and the whole original before creating `materialized/positive.jsonl`. The original gzip remains an independent lossless recovery source.

Save source API records, original log, gzip, exact member/range manifest, structural result, and code pins before releasing decoded buffers. Group deliveries contain immutable mappings only; root owns reference updates. Preserve partial policies and every journal record even when no cold gate completed. Cross-batch certificate reuse requires a separate fresh actual-board admission and cold gate.

## Validation evidence

The bounded parser regression contains 39 synthetic cases: 8 accepted framing/retry cases and 31 rejected protocol/strict-JSON mutations. Its synthetic gzip is generated locally in V8; it is not an actual game or source replay. Actual batch recovery results and peer reviews are separate records.
