function auditParent94ColdInputs(u,git,g,normalize,bind,derive,refs){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=raw=>({git_blob:git.gitBlob(u.bytes(raw)),...u.rawMeta(u.bytes(raw))});
const l=u.parse(refs.ledger),h=u.parse(refs.auxiliary_ledger),a=u.parse(refs.authority),P=a.prefix;
u.ok(l.format==="EARLIER-PARENT94-PRODUCTION-PORT-V1"&&l.groups===88&&l.replacements===118,"Production ledger");
eq(Object.keys(refs.current).sort(),Object.keys(l.current).sort(),"Exact current modules");eq(Object.keys(refs.baseline).sort(),Object.keys(l.baseline).sort(),"Exact baseline modules");
const replay=[];let groups=0,replacements=0;
for(const name of Object.keys(l.current).sort()){
 eq(pin(refs.current[name]),l.current[name],"Current "+name);eq(pin(refs.baseline[name]),l.baseline[name],"Baseline "+name);
 let raw=refs.baseline[name];const edits=l.edits.filter(e=>e.file===name);
 for(const e of edits){u.ok(typeof e.from==="string"&&e.from.length>0&&Number.isSafeInteger(e.count)&&e.count>0,"Edit shape");u.ok(raw.split(e.from).length===e.count+1,"Exact edit "+name);raw=raw.split(e.from).join(e.to);groups++;replacements+=e.count;}
 u.ok(raw===refs.current[name],"Complete code replay "+name);replay.push({name,groups:edits.length,pin:l.current[name]});
}
u.ok(groups===88&&replacements===118&&l.edits.length===groups,"Full code edit census");
u.ok(h.format==="EARLIER-PARENT94-HELPER-PORT-V1"&&h.groups===31&&h.replacements===54,"Auxiliary ledger");
eq(Object.keys(refs.auxiliary).sort(),Object.keys(h.current).sort(),"Exact helper roster");eq(Object.keys(refs.old_auxiliary).sort(),Object.keys(h.baseline).sort(),"Exact helper baseline roster");
let hg=0,hr=0;for(const name of Object.keys(h.current).sort()){
 eq(pin(refs.auxiliary[name]),h.current[name],"Current helper "+name);eq(pin(refs.old_auxiliary[name]),h.baseline[name],"Baseline helper "+name);let raw=refs.old_auxiliary[name];
 for(const e of h.edits[name]){u.ok(raw.split(e.from).length===e.count+1,"Exact helper edit "+name);raw=raw.split(e.from).join(e.to);hg++;hr+=e.count;}u.ok(raw===refs.auxiliary[name],"Complete helper replay "+name);
}u.ok(hg===31&&hr===54,"Full helper edit census");
u.ok(normalize.toString()===refs.auxiliary.normalizer.trim()&&bind.toString()===refs.auxiliary.binder.trim()&&derive.toString()===refs.auxiliary.derive.trim(),"Executed helper identity");
u.ok(h.workflow_binding.authority_sha256===pin(refs.authority).sha256&&h.workflow_binding.basis===a.basis,"Exact workflow inputs");
u.ok(refs.workflow===refs.auxiliary.workflow_template.replace("__AUTHORITY_SHA256__",h.workflow_binding.authority_sha256).replace("__BASIS_COMMIT__",h.workflow_binding.basis),"Two literal workflow bindings");eq(pin(refs.workflow),h.workflow_binding.final,"Bound workflow");
const workflowScope=refs.workflow.match(/assert spec\["scope"\]\["H6_index"\]==(\d+) and spec\["scope"\]\["XY_companion"\]\["H6_index"\]==(\d+)/);
u.ok(workflowScope!==null&&Number(workflowScope[1])===a.scope.H6_index&&Number(workflowScope[2])===a.scope.XY_companion.H6_index,"Workflow exact authority H6 indices");
const workflowRows=refs.workflow.match(/spec\["expected_candidate_rows"\]==(\d+)/);
u.ok(workflowRows!==null&&Number(workflowRows[1])===a.expected_candidate_rows&&a.expected_candidate_rows===111,"Workflow exact authority candidate rows");
function tuple(name){const pattern=new RegExp("^"+name+"=(?:frozenset\\()?\\(([^)]*)\\)","m"),m=refs.current["domains.py"].match(pattern);u.ok(m!==null,"Literal domains tuple "+name);return m[1].split(",").filter(Boolean).map(Number);}
eq(tuple("X6"),a.scope.x6,"Runtime canonical X6 matches authority");eq(tuple("XY_X6"),a.scope.XY_companion.x6,"Runtime mirror X6 matches authority");eq(tuple("ROW_COUNTS"),a.statistics.frame_rows,"Runtime row counts match authority");
u.ok(refs.current["domains.py"].includes("\nSUPPORTS=111\n")&&refs.current["source_check.cpp"].includes("constexpr int supports=111,bindings_total=330;"),"Runtime and native row-count constants");


u.ok(a.format==="EARLIER-PARENT94-EARLY104-AUTHORITY-V1"&&a.basis==="3f494cf43d537b4936b33868d2b672115a3592f9","Authority identity");
u.ok(Object.keys(a.files).length===32&&Object.keys(a.code).length===10&&a.existing_files.length===21&&a.new_files.length===11,"Static closure");
eq(Object.keys(refs.existing).sort(),a.existing_files,"Exact inherited roster");for(const path of a.existing_files)eq(pin(refs.existing[path]),a.files[path],"Inherited input "+path);
for(const [path,p]of Object.entries(a.code))eq(pin(refs.current[path.slice(P.length+1)]),p,"Own code "+path);
eq(pin(refs.candidates),{git_blob:a.candidate_input.git_blob,bytes:a.candidate_input.bytes,sha256:a.candidate_input.sha256},"Candidate pin");
eq([...a.existing_files,...a.new_files].sort(),Object.keys(a.files).sort(),"Exact static union");u.ok(new Set([...a.existing_files,...a.new_files]).size===32,"No duplicated static input");
u.ok(normalize(u,git,refs.originals)===refs.candidates,"Exact six-original normalization");
const bindingRaw=bind(u,g,refs.candidates),r=u.parse(bindingRaw);u.ok(bindingRaw===refs.expected_bindings,"Fresh canonical and mirrored binding bytes");
const made=derive(u,g,bind,{authority:refs.authority,candidates:refs.candidates});u.ok(made.expected===refs.expected_data,"Exact four data and transcript derivation");const e=u.parse(made.expected);
eq(e.scope,a.scope,"Scope");eq(e.statistics,a.statistics,"Statistics");eq(a.expected_closures,{static:32,initial:33,prepared:37,receipt:41,explicit:42,default:43},"Default closure");
u.ok(r.summary.row_board_pairs_examined===12210&&r.bindings.length===330&&r.rows.length===111&&r.mirrored.actual_matching_checks===441,"Fresh matching census");
eq(a.statistics.frame_rows,[37,38,36],"Frame rows");
const xy=p=>25*((p/5|0)%5)+5*(p/25|0)+p%5,sort=x=>x.slice().sort((a,b)=>a-b),variables=g.B.filter(p=>![0,1,120,4,31,33,62,91].includes(p));
const rank=x=>{const z=x.filter(p=>![0,1,120].includes(p)).map(p=>variables.indexOf(p)).sort((a,b)=>a-b);return z[0]+z[1]*(z[1]-1)/2+z[2]*(z[2]-1)*(z[2]-2)/6;};
eq(a.scope.x6,[0,1,20,60,94,120],"Canonical X6");eq(sort(a.scope.x6.map(xy)),a.scope.XY_companion.x6,"XY X6");u.ok(rank(a.scope.x6)===107497&&rank(a.scope.XY_companion.x6)===133562,"Two exact H6 indices");
u.ok(a.scope.reply_O6===104&&a.scope.XY_companion.reply_O6===24,"Actual O6 replies");
eq(e.runtime.initial_counter_cases,{endpoint:2,equal:61,unequal:48,full_pass:0},"Initial counter partition");
u.ok(e.runtime.initial_unequal_safeNext_checks===5280&&e.runtime.pending_counter_callbacks===5232&&e.runtime.pending_actual_OWIN===5184&&e.runtime.pending_pure_handoffs===48&&e.runtime.initial_opaque_adoptions===50,"Actual counter callbacks");
return{format:"EARLIER-PARENT94-INDEPENDENT-INPUT-AUDIT-V1",basis:a.basis,production_groups:groups,production_replacements:replacements,helper_groups:hg,helper_replacements:hr,workflow_H6_indices:[Number(workflowScope[1]),Number(workflowScope[2])],workflow_candidate_rows:Number(workflowRows[1]),all_code_edits_replayed:true,replay,existing_inputs:21,new_inputs:11,static_inputs:32,normalized_original_rows:111,frame_rows:[37,38,36],canonical_bindings:330,mirrored_bindings:330,canonical_row_board_pairs:12210,mirrored_matching_checks:441,source_data:e.data,source_scope:a.scope,canonical_initial_counter_cases:e.runtime.initial_counter_cases,canonical_safeNext:5280,canonical_pending_callbacks:5232,canonical_pending_OWIN:5184,mirrored_transcripts:{initial_H7:e.runtime.mirrored.initial_H7_sha256,initial_counter:e.runtime.mirrored.initial_counter_sha256,safeNext:e.runtime.mirrored.safeNext_sha256,pending:e.runtime.mirrored.pending_callbacks_sha256},expected_guards:27,expected_prepublic_mutations:11,closure:a.expected_closures,complete_exports:22,local_games_replayed_by_this_audit:false,candidate_validity_inherited:false,Python_or_native_executed:false,concrete_Lean_instance:false,source_outputs_read:false};
}
