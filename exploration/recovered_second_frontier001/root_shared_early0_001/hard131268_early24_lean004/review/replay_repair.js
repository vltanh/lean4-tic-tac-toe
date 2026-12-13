function replayHard24Lean004Repair(u,git,refs){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=s=>({...u.rawMeta(u.bytes(s)),git_blob:git.gitBlob(u.bytes(s))});
const l=u.parse(refs.ledger),rows=[];
u.ok(l.format==="HARD24-LEAN004-EXACT-REPAIR-V1","Repair ledger format");
const names=["generator","runner","lakefile","workflow","consumer","fixture","tests"];
eq(Object.keys(refs.baseline).sort(),names.slice().sort(),"Baseline roster");eq(Object.keys(refs.current).sort(),names.slice().sort(),"Current roster");
for(const key of names){
 const old=refs.baseline[key],next=refs.current[key];u.ok(typeof old==="string"&&typeof next==="string","Raw source "+key);
 u.ok(git.gitBlob(u.bytes(old))===l.baselines[key],"Baseline "+key);
 eq(pin(next),{bytes:l.current[key].bytes,sha256:l.current[key].sha256,git_blob:l.current[key].git_blob},"Current "+key);
 let replay=old,replacements=0;
 for(const e of l[key]){u.ok(replay.split(e.before).length===e.count+1,"Exact hunk "+key);replay=replay.split(e.before).join(e.after);replacements+=e.count;}
 u.ok(replay===next,"Complete exact replay "+key);rows.push({key,hunks:l[key].length,replacements,pin:pin(next)});
}
const old=u.parse(refs.authority_old),a=u.parse(refs.authority_new),P=old.prefix,Q=a.prefix;
u.ok(P.endsWith("lean003")&&Q===P.replace("lean003","lean004"),"New immutable package");
u.ok(a.basis==="c85d37e5e94a6b6005823b0c288bbe35dc129c26","Immutable163 basis");
for(const k of ["expected","module","required_theorems","formal_entry_theorem","proof_trust","foundation_import_graph","external_imports","limits","toolchain","pynauty_version","lean_action_commit","resource_plan"])eq(old[k],a[k],"Unchanged authority "+k);
u.ok(Object.keys(a.files).length===34&&a.existing_files.length===29&&a.new_files.length===5,"Premise counts");
eq(a.modified_files,{},"No existing file edit");
eq(a.existing_files,Object.keys(old.files).filter(p=>!p.startsWith(P+"/")).sort(),"29 unchanged basis paths");
eq(a.new_files,old.new_files.map(p=>p.replace(P,Q)).sort(),"Five new package paths");
eq([...a.existing_files,...a.new_files].sort(),Object.keys(a.files).sort(),"Complete disjoint premise partition");
for(const[p,v]of Object.entries(old.files)){const q=p.replace(P,Q);if(p===P+"/generate.py")continue;eq(a.files[q],v,"Unchanged proof premise "+p);}
eq(a.files[Q+"/generate.py"],pin(refs.current.generator),"Only changed proof generator");
for(const[k,path]of[["runner",Q+"/runner.py"],["lakefile","ordinary-5x5x5/lakefile.toml"]])eq(a.files[path],pin(refs.current[k]),"Unchanged source premise "+k);
u.ok(git.gitBlob(u.bytes(refs.diagnostic_strategy))==="a1b33f6d25b698e8397663ee94492b60577f5b41","Original003 Strategy");
u.ok(git.gitBlob(u.bytes(refs.board))==="b258b7e0455b2a403daad83cd1e2a17ff2d6d482","Exact FiveCube Board");
u.ok(refs.board.includes("| 0, _, x, _ => HasLine x"),"Definitional zero-fuel equation");
const e=l.generator[0];u.ok(l.generator.length===1&&refs.diagnostic_strategy.split(e.before).length===2,"One actual proof repair");
u.ok(refs.expected_strategy===refs.diagnostic_strategy.replace(e.before,e.after),"Expected Strategy differs only by proof repair");
u.ok(u.bytes(refs.expected_strategy).length-u.bytes(refs.diagnostic_strategy).length===7,"Exactly seven added proof bytes");
u.ok(git.gitBlob(u.bytes(refs.expected_strategy))==="990eff01e77ec4b12f8700c900c834fc15982216","Expected literal Strategy");
return{format:"HARD24-LEAN004-EXACT-REPLAY-RESULT-V1",all_hunks_exact:true,rows,unchanged_basis_files:29,modified_basis_files:0,new_package_files:5,total_proof_inputs:34,all_proof_statements_axiom_audit_and_other_proof_terms_unchanged:true,zero_fuel_unfolding_explicit:true,Python_or_Lean_executed:false,concrete_Lean_instance:false};
}