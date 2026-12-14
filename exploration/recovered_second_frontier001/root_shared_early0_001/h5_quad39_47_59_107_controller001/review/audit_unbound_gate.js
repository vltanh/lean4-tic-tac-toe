function auditH5QuadUnboundGate(u,git,refs){
"use strict";
const PINS={"contract":{"git_blob":"080a2fe2d1cf12f67f39f2b4992a713adbe424f2","bytes":4452,"sha256":"1a07e1b220bdfc6745ba5a188c97860fff9ba7e1c3067dafe147d61357ad705c"},"core___init__.py":{"git_blob":"6bef499482876dbd522510624351fcbf4ee0d517","bytes":43,"sha256":"13571f28a205b1fba29047d24a4226736a4fbf89fb72d428881270cdb1d389e0"},"core_common.py":{"git_blob":"050b7a6557a1c8f35f8588d24db5c60a009f8921","bytes":13626,"sha256":"29c4fcbbd4e02b9f49dd3f593735cb1abfe886dc05938ae68392d32b5a9bc4ff"},"core_domains.py":{"git_blob":"5f6d646fd1cadbe604254bd34973f149707af07f","bytes":5160,"sha256":"6fb601585fe62f472147a7857e4b92e08858cda655fa1e827786891c0ad8c5cd"},"core_source.py":{"git_blob":"eddf66cfae28802219ed49394a18e3c453df49e2","bytes":13473,"sha256":"7a585a653dc65f32008dc8d863cfc65677e7e691c55a172ab33dbc5c13728890"},"derive":{"git_blob":"7ba669384d22382abae0906e7432a86919e7defd","bytes":8727,"sha256":"b4eee7e83c190b100bc5eeaf9e78bbc42d8b1e667e28da35f8e1fa6d710e426c"},"expected_geometry":{"git_blob":"689ba63ad05f9d694ed97b0ca21cdbaea6d1807f","bytes":14959,"sha256":"70de070e73eaa73370e165822d9907c4d9d0cab1e666b30665deb6d6c7e586b4"},"fixture_plan":{"git_blob":"c858d28bf77a5c55cf629592a1a064c2edff6ee8","bytes":30218,"sha256":"1dcdfed974bac24d173f92926e03db3caa99fd874ec9c896d1a9d4c311856d5b"},"geometry_roots184":{"git_blob":"ec7499972746f5ccc69e6136c1a082ded9bc3938","bytes":3116,"sha256":"6636c31276db04a4a6d8e14018931ff524bc8233bef8ab06b0b5fc78a11408e5"},"geometry_roots2552":{"git_blob":"91ea18fb0eea9cabccc35d8a1221783b152e2966","bytes":38689,"sha256":"737f33b8ab2b90738623485a9f5505997281634187f4c169a726961c7fe4204a"},"geometry_roots3100":{"git_blob":"f8d2ac4a6e2a449ddc15763334c707de7732819a","bytes":91114,"sha256":"3008b460d3c6727128bcc4cbb71064fb5d5c24ddad861c4d4191663dd37cdd77"},"geometry_roots362":{"git_blob":"9771aeb37c7e5216fab1baea1002985483b7dcb8","bytes":5712,"sha256":"9bc83561616569a90b5fa5622db9dd883d6e612808ad51bbeba7f9592bc8b718"},"geometry_routing184":{"git_blob":"6bf798aae3941c4acee4e30c1a965646dd5af61a","bytes":329988,"sha256":"9dbb13138d6020073fca1e69be7b0bf28117fb51987a8ab3087344e4865229a7"},"geometry_routing2552":{"git_blob":"a77a6687a56ef1cfee86cb41bd0e3031b8a63074","bytes":330581,"sha256":"fc94f7437f156913c13854679ffc6d8f88bbed6c00c49bf19f75cdcc2b3280a8"},"geometry_routing3100":{"git_blob":"5157a5d76e8e63d6f10f7b6865daff88cdbb8393","bytes":330182,"sha256":"c46001634f77b9220fdb378da137a7099a73e0abae8c846d6560156206028845"},"geometry_routing362":{"git_blob":"487f0b25d25d5528a33d1dfb69829276899a0371","bytes":329929,"sha256":"45138547e488b3293d1122407613e5b2dd7d801db2c2d2e2773e4e0acab2633f"},"new_delivery.py":{"git_blob":"8f6770b4a9fea4603edd8864baf613e4bbda3639","bytes":18048,"sha256":"fa4e8b518745b9443beaa6729e1eaf27dbef2e33b617a436c45060e3ecfb29a4"},"new_driver.py":{"git_blob":"c39439477efd27755bedc13944a1ea14625b63aa","bytes":10003,"sha256":"98bead65ea3bc7443d8bf014b28a1f02d09a3b41893662856cba079f18b3ff67"},"new_verify.py":{"git_blob":"69d6469d4f1c86f538d9f78670964102278fd0ee","bytes":33195,"sha256":"1db9e97b7e13998e097584616c504297b362f93db690baf35432970a92f50bcc"},"new_workflow":{"git_blob":"bec9027c844f57bc246d6405232e9e8d74dfd61a","bytes":8233,"sha256":"a064e9b8cce950631ff0bf555625d9680a4aae3d5dadeb86648de0f67ee8a59a"},"old_delivery.py":{"git_blob":"97d8d41c1dfe60ab8965e907d370050e26c162b0","bytes":17626,"sha256":"8db9eeb252377f0e3d921359d1288dd5ca2695874c1474e12c988cb1a92d1a93"},"old_driver.py":{"git_blob":"0b82e6fa5a8ede1b2e51fdf60a2a25b3dc215954","bytes":9908,"sha256":"d718ced92425a7cddbe6e66c5910567de2d39ab8f3b74dfdff674fa3b9c1b7e8"},"old_verify.py":{"git_blob":"d7f6c1424f990fad4ddddb719a1320319f5901b3","bytes":31189,"sha256":"8850eb41d472aba5b7a06c5c3c6910e9fb57474b37d81b8227031dd07c9919da"},"old_workflow":{"git_blob":"bd45cb2b4e4384e43b4394128f646cccf84d8795","bytes":7932,"sha256":"49c357b17ff158c3baf68b95bd1ae505c80847db8bfdbb38cf95ce420c6e6507"},"port":{"git_blob":"0ad2714cc9650399f23e34422177e9a40a438a69","bytes":19201,"sha256":"59d2e724c3cd8e4ce9bbb622dc95ac85adaf90656c6e97a94e3930f1bbb799d6"}};
const ok=u.ok,pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
ok(u.same(Object.keys(refs).sort(),Object.keys(PINS).sort()),"Exact raw input roster");
for(const[k,p]of Object.entries(PINS))ok(u.same(pin(refs[k]),p),"Raw quad input "+k);
const ledger=u.parse(refs.port),contract=u.parse(refs.contract);let groups=0,replacements=0;
for(const[n,f]of Object.entries(ledger.files)){
 const before=n==="workflow.template.yml"?refs.old_workflow:refs["old_"+n],after=n==="workflow.template.yml"?refs.new_workflow:refs["new_"+n];
 ok(u.same(pin(before),f.baseline)&&u.same(pin(after),f.current),"Exact file port pins "+n);
 let value=before;
 for(const e of f.edits){const count=value.split(e.before).length-1;ok(count===e.count&&count>0,"Exact edit occurrence "+n);value=value.split(e.before).join(e.after);groups++;replacements+=count;}
 ok(value===after,"Complete port reproduces "+n);
}
ok(groups===86&&replacements===126&&ledger.groups===groups&&ledger.replacements===replacements,"Exact86/126 ledger");
const geoInputs=Object.fromEntries(Object.keys(PINS).filter(k=>k.startsWith("geometry_")).map(k=>[k.slice(9),refs[k]]));
const derived=eval("("+refs.derive+")")(u,geoInputs);
ok(u.encoded(derived.geometry)===refs.expected_geometry&&u.encoded(derived.fixtures)===refs.fixture_plan,"Full geometry and fixture bytes");
const g=derived.geometry,fp=derived.fixtures;
ok(g.X6_interfaces===460&&g.geometric_X7_interfaces===51980&&g.distinct_H6_children===454&&fp.rows.length===112,"Exact complete local scope");
ok(u.same(derived.added184_H6_indices,[26813,26827,27113,27137,27717,115091,131305,166033,166606,214939]),"Ten literal184 children");
ok(g.next_roles.primary005===undefined&&g.next_roles.primary006===12,"Quad reaches006 but never005");
const code=refs["new_verify.py"],driver=refs["new_driver.py"],delivery=refs["new_delivery.py"],common=refs["core_common.py"];
const phases=["geometry","runtime","fixtures39","fixtures47","fixtures59","fixtures107","guards","aggregate"];
const proof=["geometry.json","runtime.json","fixtures39.json","fixtures47.json","fixtures59.json","fixtures107.json","guards.json"];
const outputs=[...proof,...phases.map(v=>v+".log"),"verified.json","performance.json","default_contract.json","driver_report.json","termination_preflight.json","complete.json"];
ok(u.same(contract.phases,phases)&&u.same(contract.gate_outputs,proof)&&u.same(contract.complete_text_outputs,outputs),"Complete declared phase/output roster");
ok(new Set(outputs).size===21&&contract.complete_file_count===21,"Twenty-one outputs");
const literal=xs=>"("+xs.map(x=>JSON.stringify(x)).join(",")+")";
ok(common.includes("OUTPUTS="+literal(proof)),"Seven proof outputs");
ok(delivery.includes("PHASES="+literal(phases))&&delivery.includes("assert len(PHASES)==8"),"Eight exporter phases");
ok(code.includes('choices='+literal(phases)),"Eight verifier phases");
ok(driver.includes('len(observation["phases"])==len(delivery.PHASES)==8')&&delivery.includes('len(stopped["phases"])==len(PHASES)==8'),"Driver and stopped-output phase counts");
ok(delivery.includes('len(OUTPUTS-{"failure.txt"})+1==21'),"Export declared count");
ok(delivery.includes('len(paths)==len(OUTPUTS-{"failure.txt"})+1')&&delivery.includes('len(expected)==len(OUTPUTS-{"failure.txt"})+1'),"Complete export and restore use declared count");
for(const s of [code,driver,delivery])ok(!/\b(230|25990|520|524|525|526)\b|fixtures\.json|H5-PAIR9-29/.test(s),"No stale predecessor scope or closure");
const sizes={39:29,47:27,59:29,107:27},batch=[];
for(const v of [39,47,59,107]){
 const rows=fp.rows.filter(r=>r.H5_move===v);
 ok(rows.length===sizes[v]&&rows.every((r,j)=>r.id===rows[0].id+j),"Exact contiguous fixture batch");
 const b=contract.fixture_batches.find(x=>x.H5_move===v);
 ok(u.same(b.row_ids,rows.map(r=>r.id))&&b.fixtures===rows.length,"Frozen batch row IDs");
 batch.push({H5_move:v,count:rows.length,first_id:rows[0].id,last_id:rows[rows.length-1].id,OWIN:rows.filter(r=>r.counter_case==="OWIN").length,forced:rows.filter(r=>r.counter_case==="forced").length});
}
ok(fp.rows.filter(r=>r.counter_case==="OWIN").length===46&&fp.rows.filter(r=>r.counter_case==="forced").length===46,"Forty-six forced and immediate-win cases");
ok(code.includes('for row in rows:')&&code.includes('b.exact(out/("fixtures"+str(selected)+".json"),b.encoded(result))'),"Separate bounded fixture exports");
ok(code.includes('batches=[b.load(out/("fixtures"+str(v)+".json")) for v in d.SELECTED]')&&code.includes('assert len(plays)==112 and [p["id"] for p in plays]==list(range(112))'),"Aggregate requires all112 exact ordered rows");
const guard={o30:[3,5],o30_3100:[2,5],o30_362:[7,2],o30_184:[20,2],narrow90:[30,2]};
for(const[role,prefix]of Object.entries(guard)){
 const row=fp.rows.find(r=>r.H5_move===39&&r.role===role&&r.counter_case==="ordinary");
 ok(row&&u.same(row.prefix_X_moves,prefix)&&row.H7_role===(role==="narrow90"?"narrow90":"direct"),"Actual guard reaches a pure child "+role);
}
ok(code.includes('assert mutations==40')&&code.includes('"mutations_rejected_before_public_access":40')&&code.includes('"mutation_rejection_count":40'),"Forty pre-public mutation checks");
ok(contract.scope.outside_starts===113&&code.includes('assert outside==113'),"Exact rejected H5 complement");
const begin="def release_closed_family(family):",stop="\ndef aggregate(";
const slice=s=>s.slice(s.indexOf(begin),s.indexOf(stop,s.indexOf(begin)));
ok(slice(code)===slice(refs["old_verify.py"]),"Accepted sequential disposal helper unchanged");
ok((code.match(/release_closed_family\(/g)||[]).length===4,"Same three sequential disposals");
ok(code.indexOf("release_closed_family(family)")<code.indexOf("completed=source.Family(out)"),"Verifier disposed before explicit construction");
ok(code.includes('assert runtime.state()==saved')&&code.includes('len(completed.proof_inputs())==len(boundary)+1')&&code.includes('len(defaults)==len(boundary)+2'),"Runtime and explicit/default boundaries preserved");
ok(common.includes('"o30_184":None')&&common.includes("EXPECTED_STATIC_COUNT=None")&&common.includes("EXPECTED_INITIAL_COUNT=None"),"Three fail-closed binding slots remain empty");
ok(common.includes('"Unbound completed-child default"')&&common.includes('"Unbound parent input union"'),"Binding slots checked before source execution");
ok(contract.authority===null&&contract.pending_child184===true&&Object.values(contract.closure).every(v=>v===null),"No accepted184 authority synthesized");
ok(refs.new_workflow.includes("__QUAD_AUTHORITY_SHA256__")&&refs.new_workflow.includes("__QUAD_BASIS__"),"Workflow remains an unbound template");
ok((refs.new_workflow.match(/2>&1/g)||[]).length===2,"Both workflow application streams ordered");
ok(driver.includes("deadline=started+4500")&&driver.includes('630 if name=="runtime" or name.startswith("fixtures") else 330'),"Declared overall and per-process budgets");
ok(code.includes('limit=600 if args.phase=="runtime" or args.phase.startswith("fixtures") else 300'),"Declared internal budgets");
ok(refs.new_workflow.includes("4620s")&&refs.new_workflow.includes("timeout-minutes: 79")&&refs.new_workflow.includes("timeout-minutes: 100"),"Shell and job budgets contain phase plan");
const phaseParent=phases.reduce((s,p)=>s+contract.resources.parent_seconds[p],0);
ok(phaseParent===4140&&phaseParent<4500&&contract.resources.RSS_KiB===245760,"Finite budget sum and unchanged RSS cap");
ok(contract.prospective_maximum_fixture_X_callbacks===66*58+46*3&&contract.prospective_maximum_fixture_O_replies===66*57+46*3,"Actual-board fixture callback bound");
return {format:"H5-QUAD39-47-59-107-UNBOUND-GATE-AUDIT-V1",raw_inputs:Object.keys(PINS).length,all_raw_pins_exact:true,exact_port:{groups,replacements},geometry:pin(refs.expected_geometry),fixtures:pin(refs.fixture_plan),first_interfaces:460,next_interfaces:51980,distinct_H6_children:454,fixture_batches:batch,ordinary_fixtures:112,forced_cases:46,immediate_OWIN_cases:46,mutations:40,phases:8,exports:21,maximum_process_budget_sum:phaseParent,RSS_KiB:245760,accepted_sequential_disposal_unchanged:true,rank_before_first_child:4,actual184_acceptance_bound:false,three_binding_slots_unbound:true,Python_or_native_execution:false,source_completion_claimed:false,original_outputs_read:false};
}