# Adaptive H7 receiver: five literal roots

Status: ready for a fresh, numerically bound source gate. This package does not admit a source or claim a Lean theorem. Production was frozen before matched tests and remains unchanged.

## Scope and ordinary semantics

| H7 index | Forced O8 |
|---:|---:|
|123213|24|
|124583|104|
|124905|24|
|125507|104|
|219932|24|

Every root returns O7=32. All 111 legal X8 moves are checked: 110 deviations receive O8=34 and an actual O win; X8=34 receives the listed O8 and enters the adaptive node. All 109 legal X9 moves receive a selected O9 and the exact pure certificate.

The v92 root is **124905** and has only O8=24. No reflected branch is admitted for that root. Finite ranks are2→1→0, separately from physical free-cell counts111→109→107. Actual X wins are checked before each O response; actual terminal results stop the ordinary game. A pure child may be live while its finite source rank is0.

The exact scope has5 roots,10 finite nodes,555 first callbacks,1100 total callbacks,1095 leaves (550 actual O wins and545 pure handoffs),101 used support rows, and101 full ordinary fixtures. The54-row donor library is freshly searched in its frozen priority order; all9286 first-fit attempts and545 selected actual-board matchings are reproduced.

## Loading and APIs

All files are plain JavaScript without Node, native, filesystem or network dependencies. Evaluate codec.js, helpers.js and git.js directly. Evaluate common.js as a parenthesized function and call it with the codec/helper objects to obtain u. Evaluate sha256_stream.js as a parenthesized function to obtain makeSHA. The individual production modules each contain one function.

The raw reference object contains exactly six UTF8 strings: authority, candidates, origins, seed, library, source_binding. The inputs map in references.json supplies their exact pins. Replace the synthetic source_binding with the actual binding before any original output is requested.

```js
const decoded = decodeAdaptiveH7Log(log, u, makeSHA);
const plan = checkAdaptiveH7Manifest(decoded, u, refs, observed);
const transport = await streamAdaptiveH7Files(decoded, plan, u, makeSHA);
const recovery = checkAdaptiveH7Recovery(transport, u, refs, observed);
```

Success requires status ACCEPT_COMPLETE_PRODUCER_ADAPTIVE_H7_SOURCE and sourceCompletionAccepted === true. Diagnostic recovery has status RECOVERED_DIAGNOSTICS_ONLY and cannot admit completion. Exact envelope: ADAPTIVE_H7_FINITE_DURABLE.

Additional review APIs:

- deriveAdaptiveH7Data(candidateRaw, authorityRaw, u)
- deriveAdaptiveH7Obligations(candidateRaw, u)
- reconstructAdaptiveH7Candidates(u, refs)
- checkAdaptiveH7ExactPort(u, git, port, before, after, components)

The strict external binding format is ADAPTIVE-H7-FINITE-SOURCE-BINDING-V1. Its exact keys are format, source, authority, output and source_outputs_read. source_outputs_read is false at pre-output freeze. Source fields are positive safe integer run_id, job_id and run_attempt; exact40-hex head_sha; and workflow_path .github/workflows/adaptive_h7_source001.yml. Strings, booleans, zero attempts and unsafe integers are rejected. The output prefix is derived from the exact run and attempt. Observed metadata must match, with completed/success required for admission.

## Mandatory independent reference comparison

After a separate successful recovery, call:

```js
compareAdaptiveH7References(u, expectedRaw, runtimeRaw, publicRaw)
```

expectedRaw is expected_data.json; publicRaw maps the five exact H7 index strings to their raw public JSON reports. This compares both finite transcript hashes, all five public report hashes, the exact101 ordinary play array,3232 ordinary steps,101 actual OWIN outcomes, and3881 opaque payloads. It does not independently grant source admission.

Independent fixtures were executed with fresh literal planar solvers and a separate pure engine. Their order, min/max parity, actual X-before-O timing, terminal stops, final boards and address bindings were audited. Synthetic all-DRAW fixtures exercise protocol checks only; they do not replace the required actual101-play reference match.

Runtime opaque payloads equal649 + ordinary O responses, equivalently649 + total ordinary steps − DRAW fixture count. Both real default constructors probe all five roots through off-hole OWIN and forced34→adaptive X9→pure→one pure step. Each of the ten explicit/no-argument counters must equal5.

## Frozen controls and exact port

All92 controls passed:89 receipt/transport cases (4 accepts,5 diagnostics,80 required rejections), plus3 numeric identity controls. The complete compressed26-file independent101-play control passed. Each bounded chunk is preserved unchanged. All10 production/derivation/helper module bytes and six raw references matched their frozen identities afterward.

The production port replays45 literal groups/72 replacements; matched helpers replay46 groups/74 replacements. The producer's73-input audit and complete emitted-field compatibility check both reproduced their frozen results. The compatibility review covers8 receipt schemas and15 native fields.

Test APIs are makeAdaptiveH7Fixture(refs,u,options), packAdaptiveH7Fixture(fixture,u,options), testAdaptiveH7Recovery(api,refs,u,makeSHA,start,stop), and testAdaptiveH7ActualBinding(u,api,refs). fixture_tools.js contains multiple functions: evaluate it followed by ;({make:makeAdaptiveH7Fixture,pack:packAdaptiveH7Fixture}). Exact setup and every pin are in test_requirements.json.

## Completion and resource boundary

Closures are32 static /33 initial /37 prepared /44 receipt /45 explicit /46 default. All9 managed phases and26 success exports are required. Failed phases, failed source jobs, missing objects, unreferenced objects, stale completion descriptors, altered closures, missing lifetime flags and weakened constructor probes cannot grant admission.

RSS remains245760KiB; overall driver limit3600s with receiver3750s envelope. Transport bounds remain32 files/objects,2MiB per file,8MiB raw,4MiB gzip,6MiB framed stdout and16MiB original UTF8 log. No synthetic test establishes actual runtime or RSS fit.

No original producer endpoint was read for this package. No source Python/native program was executed here. Original access, actual binding, reference comparison and admission belong to the root intake. Broad H7 coverage, whole H6 routing, the ordinary opening and Lean completeness remain outside this local source claim.
