# Blind recovery for the additional 3,100 H6 controller

Freeze the actual numeric source binding before reading any current source output. The binding format is `O30-H6-3100-SOURCE-BINDING-V1`: exact `source` run/job/head/attempt/workflow, final `authority` byte/SHA pin, exact `output` directory and `source_outputs_read:false`. Pass observed metadata as `binding.source` plus `job_status` and `job_conclusion`.

Load raw inputs identified by refs.json: authority, the eight dependency documents, expected_geometry, expected_interfaces, expected_fixture_plan and source_binding. Use the unchanged codec/helper/common/SHA modules. The four-stage API is:

1. `decodeH63100Log(log,u,makeSHA)`
2. `checkH63100Manifest(decoded,u,refs,observed)`
3. `await streamH63100Files(decoded,plan,u,makeSHA)`
4. `checkH63100Recovery(transport,u,refs,observed)`

Completion requires all 53 original UTF8 files, every referenced object exactly accounted for, a successful original job, 24 successful managed phases, all 20 exact runtime batches, 34 finite entries, 82 ordinary fixtures, 35 mutation probes and the exact 365→366→389→390→391 closure. Diagnostic and partial output cannot establish source completion.

The role-specific depth table was independently derived from all 350,300 interfaces, including repeated finite children. Its global counts are 248,981 at depth0, 101,300 at depth1 and19 at depth2. Nested fixture obligations include finite26, finite22 and finite4. Counter callback digests are explicitly labeled producer checked and linked across receipts; the independent receiver does not replay child certificates or Python/native execution.

All 80 focused synthetic cases passed against the final frozen modules. They include a complete 53-file pipeline, all-DRAW reporting, zero-byte process logs, malformed identities/closures/batches/terminal records, strict/cache guards, partial archives, bounded inflation and the new provider/depth cases. The separate three-case source-binding helper also passed with a synthetic binding. Actual launch IDs remain external.

For a focused root replay, build `api={make,pack,decode,manifest,stream,check,makeSHA}`. Extract make/pack from fixture_tools.js. Call `testH63100Recovery(u,api,refs,{start,count})`; cases0,3,24,30,38,40,42,47,50,62,64,73–79 cover the main new and inherited boundaries. To check newly frozen actual IDs, call `testH63100ActualBinding(u,api,refs)` with only refs.source_binding replaced by that exact raw metadata.

The module port is exact from the accepted 2,552 receiver, with the accepted Parent106 identity helper as the small separate baseline: 99 groups/157 replacements across 12 files; production modules alone use59 groups/95 replacements. No original current-source output was read while preparing or testing this receiver.
