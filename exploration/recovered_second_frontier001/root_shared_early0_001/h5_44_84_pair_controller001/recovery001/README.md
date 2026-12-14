# H5=44/84 independent recovery receiver

This package is ready for a fresh source gate. It authenticates the local H5=44/84 controller, its five accepted provider premises and its completed output closure. Synthetic recovery tests do not constitute source acceptance. Root owns the actual numeric binding, one-shot original read, archive and final admission.

## Exact local scope

Both roots retain actual O5=91. The gate covers all 230 legal first X6 callbacks and 25,990 next X7 interfaces, reaching 229 distinct H6 children. First handoffs are 80 o30, 144 o30_3100, two narrow90, two Shared9 and two Family44. The o30_362, 184, 52 and 34 providers are excluded.

The early handoffs have distinct provider and family identities:

| H5 | X6 | Provider | Canonical family | Projection | Actual O6 |
|---:|---:|---|---:|---|---:|
| 44 | 20 | Family44 | 44 | canonical | 104 |
| 44 | 100 | Shared9 | 84 | XY | 24 |
| 84 | 20 | Shared9 | 84 | canonical | 104 |
| 84 | 100 | Family44 | 44 | XY | 24 |

Fixed o30 providers reply O6=30; narrow90 replies O6=90. There is no retiming. Outer actual ranks are 115→113. The fixed providers retain finite stage ranks 3 or 2; the early providers retain actual rank 113. These meanings remain separate throughout the receiver.

The source runs 50 ordinary fixtures in four batches of 20/5/20/5. They include 24 early fixtures, six per projection: direct, each endpoint, equal preview, forced pending handoff and immediate pending OWIN. Fourteen fixtures have a fixed OWIN prefix; 36 remain eligible for a full-board DRAW. No finite22 or finite26 route is reachable.

## Premises, completion and resources

The accepted provider boundaries contain 337 o30, 391 o30_3100, 37 narrow90, 55 Shared9 and 43 Family44 inputs. Their overlapping union contains 506 exact files.

| Parent closure | Inputs |
|---|---:|
| Static | 520 |
| Initial | 521 |
| Receipt | 528 |
| Explicit completed constructor | 529 |
| Completed default | 530 |

All eight phases must succeed and export exactly 21 files. The gate retains all 22 completion flags, 107 pre-public state/descendant mutation rejections, four early projections, five premature-DRAW projections, actual X-before-O and terminal timing, strict public hooks, descendant identity, constructor disposal and sequential family lifetime checks.

The RSS cap remains 245,760 KiB. Transport retains one-MiB raw parts, 64-file/object ceilings, a 16-MiB raw ceiling, four-MiB gzip ceiling and eight-MiB application-output ceiling. Every accepted file is reconstructed and authenticated.

Failed or partial output cannot admit a completed source or default. Exported completion descriptors require the complete claim and all phase gates. The producer recovery contract excludes completion descriptors on failure; it does not promise physical rollback of temporary descriptors used to test constructors.

## Production APIs

Each production module contains one function expression:

```js
decodeH54484PairLog(log, u, makeSHA)
checkH54484PairManifest(decoded, u, refs, observed)
await streamH54484PairFiles(decoded, plan, u, makeSHA, progress)
checkH54484PairRecovery(streamed, u, refs, observed)
```

Call them in that order. The envelope tag is exactly `H5_44_84_PAIR_DURABLE`; protocol formats start with `H5-44-84-PAIR-`.

The raw-reference map contains 18 UTF-8 strings: authority, expected_geometry, fixture_plan, source_binding, one dependency and one receipt for each of the five providers, and a completed default for each provider except narrow90. Reference hashes and exact names are bound in `raw_references.json`.

The supplied source binding is synthetic. Root must replace that one raw reference with the exact pre-output actual binding. The remaining 17 references stay fixed.

Binding format: `H5-44-84-PAIR-SOURCE-BINDING-V1`. Its exact keys are `format,source,authority,output,source_outputs_read`; source keys are `run_id,job_id,head_sha,run_attempt,workflow_path`. Run, job and attempt must be positive safe integer numbers. The workflow is `.github/workflows/h5_44_84_pair_controller001.yml`. Output is the exact actions-run directory under this source namespace, and the authority pin is fixed in production. The metadata records `source_outputs_read:false` before the root reader opens original output.

Observed identity and job completion must match independently. The receiver never obtains original logs itself.

## Validation

The final suite passes 155/155 controls: 152 focused cases and three numeric identity controls. The receiver author ran [0,80); the independent peer ran [80,152). The final summary verifies complete, unique case ordinals and exact production/helper identities.

Both complete compressed controls pass decode, manifest, stream and receipt validation:

| Control | Results | X callbacks | O replies | Files | Gzip objects |
|---|---|---:|---:|---:|---:|
| OWIN | 50 OWIN | 310 | 310 | 21 | 21 |
| DRAW | 36 DRAW, 14 fixed OWIN | 2,134 | 2,098 | 21 | 13 |

The DRAW control includes zero-byte phase logs and an X-only final callback for every DRAW. Both synthetic controls produce the exact 530-input default inside their fixtures. Their fabricated paths are not original game execution.

All four production files were frozen before the first synthetic attempt and remained unchanged. Initial fixture construction exposed one inherited helper self-check that expected 45 files instead of 21. That assertion was corrected before any focused case completed. The failed setup is retained, and helper freeze V2 binds the corrected fixture. All 155 final controls use that helper; no production condition was weakened.

Exact port ledgers replay four production files through 84 groups / 162 replacements, and three inherited fixture/test/identity helpers through 46 groups / 67 replacements. The independent geometry reviewer is new code, separately frozen.

The producer input auditor reproduces the final frozen positive result byte-for-byte. A separate direction-generated geometry checker reproduces all first and next interfaces, all 50 fixture identities and 76 actual early-prefix callbacks. The semantic peer independently checks all 24 early prefixes, including endpoint, equal and pending behavior, and reports no blocker. The producer/consumer compatibility review matches authority, geometry, fixtures, ranks, closure, completion, lifetime and resource fields.

## Reproduction helpers and limits

`synthetic_fixture.js` declares `makeH54484PairFixture(refs,u,options)` and `packH54484PairFixture(fixture,u,options)`. Tests use `testH54484PairRecovery(u,api,refs,options)`, with half-open start/end bounds and checkpoint callbacks. Numeric controls use `testH54484PairSyntheticIdentity(u,api,refs,options)`. Exact ports use `replayH54484PairReceiverPort(u,git,ledgerText,baselines,current)`.

No Python or native source was executed here. No original endpoint was read, no workflow was launched and no ref or PR was changed. The package claims no whole H5 router, ordinary opening or concrete Lean instance completion.
