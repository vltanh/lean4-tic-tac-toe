function replayHard24Lean003Repair(u,git,refs){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),rawPin=s=>({...u.rawMeta(u.bytes(s)),git_blob:git.gitBlob(u.bytes(s))});
const l=u.parse(refs.ledger),rows=[];
u.ok(l.format==="HARD24-LEAN003-EXACT-REPAIR-V1","Repair ledger format");
for(const key of ["generator","runner","lakefile","workflow","consumer","fixture","tests"]){
 const old=refs.baseline[key],next=refs.current[key];
 u.ok(typeof old==="string"&&typeof next==="string","Raw source "+key);
 u.ok(git.gitBlob(u.bytes(old))===l.baselines[key],"Baseline pin "+key);
 eq(rawPin(next),{bytes:l.current[key].bytes,sha256:l.current[key].sha256,git_blob:l.current[key].git_blob},"Current pin "+key);
 let replay=old,replacements=0;
 for(const e of l[key]){const count=e.count??1;u.ok(replay.split(e.before).length===count+1,"Exact hunk "+key+" "+e.label);replay=replay.split(e.before).join(e.after);replacements+=count;}
 u.ok(replay===next,"Complete exact replay "+key);rows.push({key,hunks:l[key].length,replacements,pin:rawPin(next)});
}
const old=u.parse(refs.authority_old),a=u.parse(refs.authority_new),P=old.prefix,Q=a.prefix;
u.ok(P.endsWith("lean002")&&Q===P.replace("lean002","lean003"),"Package identities");
u.ok(a.basis==="bd2fe038d17891b135dd192cb7c88dc3fbef8a45","Immutable162 basis");
for(const k of ["expected","module","required_theorems","formal_entry_theorem","proof_trust","foundation_import_graph","external_imports","limits","toolchain","pynauty_version","lean_action_commit"])eq(old[k],a[k],"Unchanged authority "+k);
u.ok(Object.keys(a.files).length===34&&a.existing_files.length===28&&a.new_files.length===5&&Object.keys(a.modified_files).length===1,"Premise counts");
const changed="ordinary-5x5x5/lakefile.toml";eq(a.modified_files,{[changed]:old.files[changed]},"Exact old modified-premise pin");
eq(a.existing_files,old.existing_files.filter(p=>p!==changed),"28 unchanged basis paths");
eq(a.new_files,old.new_files.map(p=>p.replace(P,Q)),"Five new package paths");
const seen=new Set([...a.existing_files,...a.new_files,...Object.keys(a.modified_files)]);
eq([...seen].sort(),Object.keys(a.files).sort(),"Disjoint complete premise partition");
u.ok(seen.size===34,"Premise disjointness");
for(const [p,v]of Object.entries(old.files)){
 const q=p.replace(P,Q);
 if(p===changed||p===P+"/generate.py"||p===P+"/runner.py")continue;
 eq(a.files[q],v,"Unchanged byte premise "+p);
}
for(const[key,path]of[["generator",Q+"/generate.py"],["runner",Q+"/runner.py"],["lakefile",changed]])eq(a.files[path],rawPin(refs.current[key]),"Current premise "+key);
for(const k of Object.keys(old.resource_plan))if(!["compiler_worker_default"].includes(k))eq(a.resource_plan[k],old.resource_plan[k],"Unchanged resource "+k);
eq(a.resource_plan.library_compiler_args,{TicTacToe:["-j1","-DElab.async=false"],FiveCube:["-j1","-DElab.async=false"]},"Traced compiler arguments");
u.ok(a.resource_plan.initial_free_cases_synth_instance_max_size===2048,"Scoped synthesis bound");
u.ok(refs.diagnostic_positions.split("theorem initial_free_cases").length===2,"Unique original case theorem");
u.ok(refs.expected_positions===refs.diagnostic_positions.replace("theorem initial_free_cases","set_option synthInstance.maxSize 2048 in\ntheorem initial_free_cases"),"Only scoped option in expected Positions");
return{format:"HARD24-LEAN003-EXACT-REPLAY-RESULT-V1",all_hunks_exact:true,rows,unchanged_basis_files:28,modified_basis_files:1,new_package_files:5,total_proof_inputs:34,all_proof_statements_and_axiom_audit_unchanged:true,Python_or_Lean_executed:false,concrete_Lean_instance:false};
}