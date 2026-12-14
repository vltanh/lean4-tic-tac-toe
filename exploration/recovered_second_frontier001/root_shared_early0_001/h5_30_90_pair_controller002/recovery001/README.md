# Pair002 independent recovery receiver

This package prepares recovery for the local H5=30/90 pair controller. It is frozen before any Pair002 original output. It does not accept an ordinary source by itself. A fresh successful source run, an externally frozen numeric identity, and the full recovery pipeline remain required.

Pair001 remains failed with geometry diagnostics only. Its archived failure is `eb38ed134137f456486164be16e0445108e39202`. Pair002 preserves the Python equality check that caught that failure.

## Exact correction and unchanged scope

The earlier JavaScript serializer reordered numeric-string keys numerically; Python sorts those keys lexically. The strict recursive ASCII/integer encoder now reproduces both accepted whole supplier files and the narrow90 native entry 14: 6,534 bytes, SHA256 `23de743cd8b81715483a0cf35e1ee000dd241a07c5164c715de185ad226afad1`.

The geometry entry and fixture IDs 4, 5, 7 and 8 carry that corrected hash. Other geometry, boards, moves, ranks and fixture rosters are unchanged. Namespace and protocol labels identify Pair002. The durable envelope tag remains exactly `H5_30_90_PAIR_DURABLE`.

There are two literal H5 roots, X5=30 and X5=90, with actual O5 replies 90 and 30. Their 230 first callbacks comprise 114 o30, 114 narrow90, one exceptional3 and one exceptional4 provider handoff. The 228 ordinary handoffs expose actual O6=91 while adopting the exact provider child after its canonical reply. The two exceptional handoffs expose O6=20. The gate checks equal resulting board sets and keeps outer actual ranks 115→113 separate from provider stage ranks 2, 3 and 113.

The exact domain includes 25,990 next-board checks and 351 ordinary fixtures in 18 batches: all 230 first branches, ten finite prefixes across four route instances, and all 111 fourth-book counterchildren. The accepted fourth dependency is inherited through its archived 43-input completed closure.

| Closure | Count |
|---|---:|
| Inherited child union | 399 |
| Static inputs | 412 |
| Initial inputs | 413 |
| Receipt inputs | 434 |
| Explicit completed constructor | 435 |
| Completed default | 436 |

The source still requires 22 successful phases, 49 exact exports, all 24 completion flags, 60 state/descendant mutation rejections, six retiming negatives and a 245,760 KiB RSS cap. Actual terminal timing, X-before-O checks, strict public hooks, issuer/descendant identity, failed-constructor disposal and sequential family lifetime checks remain enforced.

## APIs

Production files each contain one function expression suitable for evaluation:

```js
decodeH53090Pair2Log(log, u, makeSHA)
checkH53090Pair2Manifest(decoded, u, refs, observed)
await streamH53090Pair2Files(decoded, plan, u, makeSHA, progress)
checkH53090Pair2Recovery(streamed, u, refs, observed)
```

Use those four stages in order. The stream stage authenticates decompressed bytes against the manifest; the final consumer checks receipts, completion, defaults, source status and the bound identity. Failed or incomplete producer output stays diagnostic-only and cannot supply a completed default.

`refs` is a map of raw UTF-8 strings, with exactly these 15 names:

```text
authority
exceptional3_default
exceptional3_dependency
exceptional3_receipt
exceptional4_default
exceptional4_dependency
exceptional4_receipt
expected_geometry
fixture_plan
narrow90_dependency
narrow90_receipt
o30_default
o30_dependency
o30_receipt
source_binding
```

The immutable raw-reference map supplies all template references. Its source binding is synthetic only. Root must replace that one raw reference with the exact pre-output actual binding; the other references remain fixed.

The binding format is `H5-30-90-PAIR2-SOURCE-BINDING-V1`, with exact keys `format,source,authority,output,source_outputs_read`. Its source has `run_id,job_id,head_sha,run_attempt,workflow_path`. Run, job and attempt are positive safe integer numbers. The workflow is `.github/workflows/h5_30_90_pair_controller002.yml`; output is the exact actions-run directory under this namespace. The authority pin is fixed by production. `source_outputs_read` must be false when that metadata is frozen.

The independently observed run, job, head, attempt, workflow and terminal status must match. The root one-shot reader owns the actual original read and journal. This package contains no actual run or job binding.

## Synthetic tests and replay evidence

Production was frozen at `bca0578cddc4b57f46e4295bf6093d58e256187f` before matched tests. All four production modules and all five helper modules retain their frozen bytes.

All 115 controls pass: 112 focused cases plus three numeric identity controls. The receiver author ran cases [0,72); the independent peer ran [72,112). The final summary checks a complete, unique ordinal sequence. Each shard was checkpointed before joining.

Two complete compressed controls pass through decode, manifest, stream and receipt validation:

| Control | Fixture results | X callbacks | O replies | Files | Gzip objects |
|---|---|---:|---:|---:|---:|
| OWIN | 351 OWIN | 1,792 | 1,792 | 49 | 49 |
| DRAW | 239 DRAW, 112 fixed OWIN | 14,198 | 13,959 | 49 | 27 |

The DRAW control covers X-only final callbacks and zero-byte phase logs. Both controls produce the exact 436-input completed default inside the synthetic fixture. These are receiver tests of fabricated metadata, not ordinary game execution or source evidence.

The producer input auditor reproduces its entire expected result byte-for-byte. The independent geometry reviewer reproduces the first and next interfaces and fixture plan. Exact port ledgers reconstruct all four production files through 14 literal substitution groups / 37 replacements, and all five helper files through nine groups / 19 replacements. The producer compatibility review and separate semantic peer review report no known blocker.

The helper file declares `makeH53090Pair2Fixture(refs,u,options)` and `packH53090Pair2Fixture(fixture,u,options)`. Focused tests use `testH53090Pair2Recovery(u,api,refs,options)`; numeric controls use `testH53090Pair2SyntheticIdentity(u,api,refs,options)`. Test options accept prebuilt fixture/packed/streamed values and a half-open start/end range.

## Limits

No Python or native source was executed here. No original endpoint was read, no workflow was launched, and no ref or PR was changed. The source still requires its own fresh gate. This package claims no whole H5 router, ordinary opening or concrete Lean instance completion.
