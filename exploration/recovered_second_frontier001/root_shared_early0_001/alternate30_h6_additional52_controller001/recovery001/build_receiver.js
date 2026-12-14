function buildH652Recovery(u,git,baseline,data){
"use strict";
const files={},ledger={format:"O30-H652-EXACT-RECOVERY-PORT-V1",baseline:"552944285e3f43aae4bc1c0336dcc99efeb6b185",files:{}};
const pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
const Aold='{"bytes":219248,"sha256":"68b63cb5e295f2577239a405434db8e7f0e78ee61d0d19080b4f49f79e6054db"}',Anew=JSON.stringify(u.rawMeta(u.bytes(data.authority)));
const refOld='{"expected_geometry":{"bytes":2784,"sha256":"192cf0388a2b50f268fcde26da519147fe0e3e7607c68480f82b66e97f18e926"},"expected_interfaces":{"bytes":8128,"sha256":"e7c196138d5a39607b663c12ce3ea9e417c1575a8b88d2ada4ec943393e2ed4c"},"expected_fixture_plan":{"bytes":10447,"sha256":"0b5e676640b592efd040b396090976c54fdb0aab1db149ccc1bd4bd1959eb5db"}}';
const refNew=JSON.stringify(Object.fromEntries(["expected_geometry","expected_interfaces","expected_fixture_plan"].map(k=>[k,u.rawMeta(u.bytes(data[k]))])));
const oldRoles='["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004","primary005","primary006"]',
newRoles='["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004","primary005","primary006","primary007"]';
const oldRC='{direct:12378,primary:6725,alternate:58,finite26:8,finite22:6,finite4:2,narrow:0,primary002:1193,primary004:174,primary005:50,primary006:198}',
newRC='{direct:3276,primary:2006,alternate:16,finite26:4,finite22:0,finite4:2,narrow:0,primary002:460,primary004:48,primary005:0,primary006:6,primary007:58}';
const editsCommon=[
["H6184","H652"],["h6184","h652"],["H6-184","H6-52"],["additional184","additional52"]
];
for(const name of ["decode_log.js","check_manifest.js","stream_files.js","check_receipts.js","fixture_tools.js","actual_binding_tests.js"]){
let s=baseline[name];u.ok(typeof s==="string","Baseline "+name);const entries=[];
function edit(from,to,optional=false){const count=s.split(from).length-1;if(optional&&!count)return;u.ok(count>0,"Missing edit "+name+" "+from);s=s.split(from).join(to);entries.push({from,to,count});}
for(const[from,to]of editsCommon)edit(from,to,true);
edit(Aold,Anew,true);
edit('06e6697e6983b882b9b4d0309efbdb5a06979e0b',data.basis,true);
if(name==="check_manifest.js")edit('length:2','length:1');
if(["check_receipts.js","fixture_tools.js"].includes(name)){
edit(oldRoles,newRoles);edit(oldRC,newRC);
edit('primary005:44,primary006:44}','primary005:44,primary006:44,primary007:44}',true);
edit('primary005:30,primary006:150}','primary005:30,primary006:150,primary007:36}');
edit('length:2','length:1');edit('for(let i=0;i<2;i++)','for(let i=0;i<1;i++)');
edit('[[10767,7307,6],[1611,1099,2]]','[[3276,2598,2]]');
edit('6371','6503');
edit('runtime_H6_starts:184','runtime_H6_starts:52');
edit('runtime_X7_interfaces:20792','runtime_X7_interfaces:5876');
edit('runtime_batches:2','runtime_batches:1');
edit('forced_counter_handoffs:8398','forced_counter_handoffs:2594');
edit('actual_counter_OWIN_samples:8398','actual_counter_OWIN_samples:2594');
edit('reachable_finite_entries:12','reachable_finite_entries:6');
edit('ordinary_fixture_count:44','ordinary_fixture_count:30');
edit('mutation_rejection_count:50','mutation_rejection_count:45');
edit('initial_handoffs_checked:44','initial_handoffs_checked:30');
}
if(name==="check_receipts.js"){
edit(refOld,refNew);
edit('Completed eleven-child authority','Completed twelve-child authority');
edit('Eleven exact raw dependency records','Twelve exact raw dependency records');
edit('Eleven authority providers','Twelve authority providers');
edit('selected_H6_roots:184','selected_H6_roots:52');
edit('Exact184 frame','Exact52 frame');
edit('expected.runtime_H6_starts===184','expected.runtime_H6_starts===52');
edit('expected.runtime_X7_interfaces===20792','expected.runtime_X7_interfaces===5876');
edit('{"0":12378,"1":8406,"2":8}','{"0":3276,"1":2598,"2":2}');
edit('expected.runtime_batches.length===2&&expected.reachable_finite_entries.length===12&&plan.length===44','expected.runtime_batches.length===1&&expected.reachable_finite_entries.length===6&&plan.length===30');
edit('Object.keys(childUnion).length===420','Object.keys(childUnion).length===444');
edit('Object.keys(statics).length===443','Object.keys(statics).length===468');
edit('Object.keys(initial).length===444','Object.keys(initial).length===469');
edit('expectedNames.length===17','expectedNames.length===15');
edit('All17','All15');
edit('All6 isolated','All5 isolated');
edit('a0c1af6cecad6fd8ed6b203dd66ef97ab5618e55','76da632dc6a4771819418242e26bcba9a0d862d5');
edit('2f3551cf626c0ad4504df6df3fde5ca56af06261560ff52b6e974cb17a27024a',u.sha(u.bytes(u.encoded([[3276,2598,2]]))));
edit('plays.ordinary_fixture_count===44','plays.ordinary_fixture_count===30');
edit('All12 exact reachable','All6 exact reachable');
edit('fixtures.length===44','fixtures.length===30');edit('All44 ordinary','All30 ordinary');
edit('{"finite22":[42546,106877,108032,181797,203431,203833],"finite4":[39460,169583]}','{"finite4":[122063,124058]}');
edit('guard.mutation_rejection_count===50','guard.mutation_rejection_count===45');
edit('roles.filter(r=>r!=="narrow"),"All ten actually reached guard roles"','roles.filter(r=>roleCounts[r]>0),"All nine actually reached guard roles"');
edit('All50 pre-public','All45 pre-public');
edit('Object.keys(receiptInputs).length===449','Object.keys(receiptInputs).length===473');
edit('Exact449 receipt','Exact473 receipt');
edit('Object.keys(explicit).length===450','Object.keys(explicit).length===474');
edit('Exact450 explicit','Exact474 explicit');
edit('Object.keys(defaults).length===451','Object.keys(defaults).length===475');
edit('Exact451 default','Exact475 default');
edit('[444,449,450,451]','[469,473,474,475]');
edit('roots:184,interfaces:20792','roots:52,interfaces:5876');
edit('finite_nodes:54,finite_callbacks:5910,finite_terminals:5868,finite_pure_terminals:1332,finite_OWIN_terminals:4536','finite_nodes:14,finite_callbacks:1538,finite_terminals:1530,finite_pure_terminals:666,finite_OWIN_terminals:864');
edit('child_union_count:420,static_input_count:443,initial_input_count:444,receipt_input_count:449,explicit_input_count:450,default_input_count:451','child_union_count:444,static_input_count:468,initial_input_count:469,receipt_input_count:473,explicit_input_count:474,default_input_count:475');
edit('original_files:17','original_files:15');edit('phase_receipts:6','phase_receipts:5');
}
if(name==="fixture_tools.js"){
edit('initial_proof_inputs:444,receipt_proof_inputs:449,explicit_proof_inputs:450,default_proof_inputs:451','initial_proof_inputs:469,receipt_proof_inputs:473,explicit_proof_inputs:474,default_proof_inputs:475');
}
if(name==="actual_binding_tests.js"){
edit('r.roots===184&&r.interfaces===20792&&r.default_input_count===451&&r.original_files===17','r.roots===52&&r.interfaces===5876&&r.default_input_count===475&&r.original_files===15');
}
files[name]=s;ledger.files[name]={baseline:pin(baseline[name]),current:pin(s),edits:entries,groups:entries.length,replacements:entries.reduce((n,e)=>n+e.count,0)};
}
ledger.groups=Object.values(ledger.files).reduce((n,f)=>n+f.groups,0);ledger.replacements=Object.values(ledger.files).reduce((n,f)=>n+f.replacements,0);
return{files,ledger};}