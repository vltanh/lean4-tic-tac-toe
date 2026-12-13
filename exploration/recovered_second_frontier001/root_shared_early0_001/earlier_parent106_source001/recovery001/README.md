# Parent106 blind ordinary-controller recovery

Frozen before original output access. This accepts only the two-root ordinary controller for H6 indices158351 and131292, using the pinned102-row candidate input and fresh canonical/mirrored receipts. Whole H6, opening and concrete Lean LocalBook completion remain false.

## Inputs and pipeline

Load exact raw strings {authority,candidates,expected_data,source_binding}. The first three pins are in refs.json. Root supplies the separately frozen actual binding with numeric run_id/job_id/run_attempt, exact workflow/head, authority, output and source_outputs_read:false. The included synthetic binding is test data only.

```js
const decoded = decodeParent106Log(originalLog, u, makeSHA);
const plan = checkParent106Manifest(decoded, u, refs, observed);
const transport = await streamParent106Files(decoded, plan, u, makeSHA);
const receipt = checkParent106Recovery(transport, u, refs, observed);
```

Observed metadata contains binding.source plus job_status/job_conclusion. Completion requires original SUCCESS, all22 UTF8 members, bounded authenticated reconstruction, no missing/orphan objects, six successful phases, both actual constructors and exact32→33→37→41→42→43 closure. Failed/absent/incomplete output is diagnostic only.

Independent checks reconstruct terminal geometry and compare prepared data and initial canonical/mirrored transcript identities. They bind432 canonical and432 mirrored public checks,102 pure full-board fixtures,111 canonical plus111 exact XY ordinary fixtures,27 guards and11 mutation rejections. Native/public execution and internal full-play paths remain fresh producer claims; this receiver does not rerun them.

The general counter uses actual free-cell rank113 with repeated equal previews. Canonical cases are2 endpoint/69 equal/40 unequal; mirrored totals remain separate. Authentication is cached inside bounded phases, with no per-callback file-rehash claim. Generic Lean constant: FiveCube.CounterDefense.two_endpoint_nonloss_of_books, module FiveCube.CounterDefenseGeneral. Concrete LocalBooks are not generated here.

## Review and tests

The exact accepted-hard24 production port has54 groups/101 replacements, reproducible with replay_port.js. Fixture/test ports have separate ledgers. Main independently read all four production modules and replayed the port.

All94 helper cases passed: proof_inventory executed inherited0–79; forcing_recovery executed new mirror mutations80–93. synthetic_tests.json identifies every executor and exact unchanged production/fixture/helper.

After actual IDs are frozen, run testParent106ActualBinding(u,api,refs). It builds a synthetic22-file pipeline using those IDs and rejects changed observed job/head IDs; it never retrieves original output. All three already pass with the synthetic binding.

api={make,pack,decode,manifest,stream,check,makeSHA}. Fixture functions are makeParent106Fixture and packParent106Fixture. The94-case testParent106Recovery runner accepts bounded start/count and optional cached fixture/packed values. Suggested focused root cases:0,1,3,80–93, then the three-case actual-ID helper. The full inherited suite need not be repeated.
