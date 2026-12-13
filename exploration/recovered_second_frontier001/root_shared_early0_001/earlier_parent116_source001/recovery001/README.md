# Parent116 blind ordinary-controller recovery

This receiver is frozen before original output access. It accepts only the ordinary controller for H6 indices 211436 and 133737, using the pinned 102-row candidate input and fresh canonical/mirrored producer receipts. The wider H6 family, opening and concrete Lean LocalBook claims remain false.

## Exact references and pipeline

Pass raw UTF8 strings {authority,candidates,expected_data,source_binding}. The first three exact pins and repository paths are in refs.json. The expected-data path is review/expected_data.json. Root supplies the separately frozen actual binding with numeric run_id/job_id/run_attempt, exact workflow/head, authority, output and source_outputs_read:false. The included synthetic binding is test data only.

```js
const decoded = decodeParent116Log(originalLog, u, makeSHA);
const plan = checkParent116Manifest(decoded, u, refs, observed);
const transport = await streamParent116Files(decoded, plan, u, makeSHA);
const receipt = checkParent116Recovery(transport, u, refs, observed);
```

Observed metadata is binding.source plus job_status/job_conclusion. Completion requires original SUCCESS, all 22 exact UTF8 members, authenticated bounded reconstruction, no missing/orphan objects, six successful managed phases, both actual constructors and exact 32→33→37→41→42→43 input closure. Failed, absent or incomplete output remains diagnostic only.

The receiver independently reconstructs ordinary terminal geometry and checks exact prepared data and initial canonical/mirrored transcript identities. It binds 432 canonical and 432 mirrored public checks, 102 pure full-board fixtures, 111 ordinary fixtures in each orientation, 27 guards and 11 pre-public mutation rejections. Native/public execution and complete internal play paths remain fresh producer claims; the receiver does not rerun them. Every mirrored final board must be the exact XY projection of its canonical fixture.

The ordinary controller uses actual free-cell rank 113 with repeated equal previews. Canonical initial cases are 2 endpoint, 65 equal and 44 unequal, with 4,840 safeNext checks and 4,796 pending callbacks including 4,752 actual O wins. The pure fixture total is 5,572 steps. Authentication is cached only within the producer's bounded phases, with no per-callback file-rehash claim.

## Review and tests

The exact accepted Parent106 production port has 30 groups and 73 replacements, reproduced by replay_port.js. Synthetic helpers have a separate 21-group/51-replacement ledger and independent replay. Forcing's scoped producer peer is included.

All 94 recovery helper cases passed against these unchanged production modules. They include complete and DRAW pipelines, diagnostic interruptions, transport bounds, source identity, child/default closure, actual terminal geometry, cache labels and mirrored-data mutations. Forcing also passed the three synthetic binding-helper checks. The full suite performs no source, native or public-primitive execution.

After freezing actual IDs, run testParent116ActualBinding(u,api,refs). It constructs a synthetic 22-file pipeline under those IDs, rejects changed observed job/head IDs, and never retrieves original output. api has make, pack, decode, manifest, stream, check and makeSHA. Fixture APIs are makeParent116Fixture and packParent116Fixture. The test runner testParent116Recovery(u,api,refs,{start,count}) supports bounded slices. A focused root review can use cases 0,1,3,80–93 plus the three-case actual-ID helper; the full suite has already completed.
