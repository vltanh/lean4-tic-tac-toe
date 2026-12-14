# Blind recovery for the additional 184 H6 controller

This frozen receiver binds producer 68dbaa652acdfe06c1100c56a675a0dfa75778f4 and authority f70195cddd3c2387f314423f71a24492701074c6. It accepts only the complete original 17-file receipt for the 184 specified starts and 20,792 first interfaces. The 11 accepted child maps merge to 420 inputs; the parent boundaries are 443 static, 444 initial, 449 receipt, 450 explicit and 451 default. Cached runtime checks are labeled separately from strict phase-boundary and constructor checks.

The original parent run is still pending. Synthetic fixtures establish recovery behavior, not controller execution, native validity, a complete H6 router or a Lean instance.

## Exact changes and tests

The six-file port from accepted additional362 has 83 groups / 133 replacements; the four production modules account for 65 / 102. The separate fixture port has 18 / 33. The inherited 84-case suite is preserved by reference. This package reran 22 of those cases plus all eight added cases, for 30 focused passes, and separately passed the three identity-helper cases. It does not claim a fresh 92-case run.

New cases 84–91 cover both added dependencies, loaded primary005 code, exact primary006 routing and mutation labels, a coherent collapse of the reachable finite4 depth-two paths, omission of a new default input, and a stale third runtime export. Case 89 changes every fixture for finite4 index 39460 and its summary together, so rejection cannot rely only on an inconsistent summary.

Main's exact fixture and scoped binding/consumer peer are included. The full compressed 17-file pipeline passes, including 451 defaults. Empty phase logs produce 11 objects; all-DRAW and mixed OWIN/DRAW fixtures retain honest terminal labels. These fixtures are synthetic.

## Reproduction

Load the raw refs named in refs.json: authority, the eleven dependency texts, expected_geometry, expected_interfaces, expected_fixture_plan, and an external source_binding. For synthetic checks use synthetic_source_binding.json. Actual source run_id, job_id and run_attempt must be numbers. The binding format is O30-H6-184-SOURCE-BINDING-V1; transport formats use O30-H6184.

Construct u with common.js(codec, helper), where codec.js and helper.js evaluate to their helper objects. The four production files each evaluate to their named function. fixture_tools.js contains two function declarations; evaluate it in a wrapper returning makeH6184Fixture and packH6184Fixture. Build api with make, pack, decode, manifest, stream, check and makeSHA.

Create fixture = api.make(refs,u) and packed = api.pack(fixture,u) once. For an index i call testH6184Recovery(u,api,refs,{start:i,count:1,fixture,packed}). The exact 30 executed indices and individual results are in test_evidence.json. The compact root selection is listed in refs.json. testH6184ActualBinding(u,api,refs) runs the complete synthetic pipeline and rejects wrong observed job/head values; rerun it with the future frozen numeric binding before original access.

The recovery pipeline is decodeH6184Log(log,u,makeSHA), checkH6184Manifest(decoded,u,refs,observed), await streamH6184Files(decoded,plan,u,makeSHA), and checkH6184Recovery(transport,u,refs,observed). observed is binding.source plus job_status and job_conclusion. Missing, partial or failed outputs remain diagnostic; complete/default files are prohibited in partial exports.

No original endpoint was accessed, and no refs or workflows were changed by this receiver work.
