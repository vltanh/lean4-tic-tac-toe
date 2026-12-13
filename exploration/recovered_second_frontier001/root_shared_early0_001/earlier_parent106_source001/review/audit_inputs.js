function auditParent106ColdInputs(u,git,g,normalize,bind,derive,refs){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=raw=>({git_blob:git.gitBlob(u.bytes(raw)),...u.rawMeta(u.bytes(raw))}),l=u.parse(refs.ledger),a=u.parse(refs.authority),P=a.prefix;
u.ok(l.format==="EARLIER-PARENT106-EXACT-PRODUCER-EDITS-V1","Ledger");
const replay=[];
for(const[name,p]of Object.entries(l.current)){
 eq(pin(refs.current[name]),p,"Current "+name);eq(pin(refs.baseline[name]),l.baseline[name],"Baseline "+name);
 let raw=refs.baseline[name];for(const h of l.edits[name]||[]){u.ok(raw.split(h.before).length===h.count+1,"Exact hunk "+name);raw=raw.split(h.before).join(h.after);}
 u.ok(raw===refs.current[name],"Full exact "+name);replay.push({name,groups:(l.edits[name]||[]).length,pin:p});
}
u.ok(refs.workflow===refs.current["workflow.template.yml"].replace("__AUTHORITY_SHA256__",l.workflow_binding.authority_sha256).replace("__BASIS_COMMIT__",l.workflow_binding.basis),"Two literal workflow bindings");
eq(pin(refs.workflow),l.workflow_binding.final,"Bound workflow");
for(const [old,next,changes,oldPin,newPin]of[[refs.old_binder,refs.binder,l.binder_edits,l.binder_baseline,l.binder_current],[refs.old_derive,refs.derive,l.data_deriver_edits,l.data_deriver_baseline,l.data_deriver_current]]){
 eq(pin(old),oldPin,"Auxiliary baseline");eq(pin(next),newPin,"Auxiliary current");let raw=old;
 for(const h of changes){u.ok(raw.split(h.before).length===h.count+1,"Auxiliary exact edit");raw=raw.split(h.before).join(h.after);}u.ok(raw===next,"Complete auxiliary replay");
}
u.ok(a.format==="EARLIER-PARENT106-EARLY104-AUTHORITY-V1"&&a.basis===l.workflow_binding.basis,"Authority identity");
u.ok(Object.keys(a.files).length===32&&Object.keys(a.code).length===10&&a.existing_files.length===21&&a.new_files.length===11,"Input closure");
eq(Object.keys(refs.existing).sort(),a.existing_files,"Exact existing roster");for(const[path,raw]of Object.entries(refs.existing))eq(pin(raw),a.files[path],"Existing "+path);
for(const[path,p]of Object.entries(a.code))eq(pin(refs.current[path.slice(P.length+1)]),p,"Own code "+path);
eq(pin(refs.candidates),{git_blob:a.candidate_input.git_blob,bytes:a.candidate_input.bytes,sha256:a.candidate_input.sha256},"Candidate input");
eq([...a.existing_files,...a.new_files].sort(),Object.keys(a.files).sort(),"Disjoint files");u.ok(new Set([...a.existing_files,...a.new_files]).size===32,"No duplicate input");
u.ok(normalize(u,git,refs.originals)===refs.candidates,"Exact102 original-row normalization");
const bindingRaw=bind(u,g,refs.candidates),r=u.parse(bindingRaw);u.ok(bindingRaw===refs.expected_bindings,"Fresh canonical/mirrored matching binding bytes");
const made=derive(u,g,bind,{authority:refs.authority,candidates:refs.candidates});u.ok(made.expected===refs.expected_data,"Exact pre-output data and transcript bytes");
const expected=u.parse(made.expected);eq(expected.scope,a.scope,"Scope");eq(expected.statistics,a.statistics,"Statistics");
u.ok(r.summary.row_board_pairs_examined===11223&&r.bindings.length===330&&r.rows.length===102&&r.mirrored.actual_matching_checks===432,"Fresh obligations");
const xy=p=>25*((p/5|0)%5)+5*(p/25|0)+p%5,sort=x=>x.slice().sort((a,b)=>a-b),vars=g.B.filter(p=>![0,1,120,4,31,33,62,91].includes(p));
const rank=x=>{const z=x.filter(p=>![0,1,120].includes(p)).map(p=>vars.indexOf(p)).sort((a,b)=>a-b);return z[0]+z[1]*(z[1]-1)/2+z[2]*(z[2]-1)*(z[2]-2)/6;};
eq(sort(a.scope.x6.map(xy)),a.scope.XY_companion.x6,"XY root");u.ok(rank(a.scope.x6)===158351&&rank(a.scope.XY_companion.x6)===131292,"Two exact H6 indices");
u.ok(expected.runtime.initial_counter_cases.equal===69&&expected.runtime.initial_counter_cases.unequal===40&&expected.runtime.initial_unequal_safeNext_checks===4400&&expected.runtime.pending_counter_callbacks===4360,"Ordinary initial counter census");
return{format:"EARLIER-PARENT106-INDEPENDENT-INPUT-AUDIT-V1",basis:a.basis,all_code_edits_replayed:true,replay,existing_inputs:21,new_inputs:11,static_inputs:32,normalized_original_rows:102,frame_rows:[35,31,36],canonical_bindings:330,mirrored_bindings:330,canonical_row_board_pairs:11223,mirrored_matching_checks:432,source_data:expected.data,source_scope:a.scope,canonical_initial_counter_cases:expected.runtime.initial_counter_cases,canonical_safeNext:4400,canonical_pending_callbacks:4360,mirrored_transcripts:{initial_H7:expected.runtime.mirrored.initial_H7_sha256,initial_counter:expected.runtime.mirrored.initial_counter_sha256,safeNext:expected.runtime.mirrored.safeNext_sha256,pending:expected.runtime.mirrored.pending_callbacks_sha256},expected_guards:27,expected_prepublic_mutations:11,closure:a.expected_closures,complete_exports:22,local_games_replayed_by_this_audit:false,candidate_validity_inherited:false,Python_or_native_executed:false,concrete_Lean_instance:false,source_outputs_read:false};
}
