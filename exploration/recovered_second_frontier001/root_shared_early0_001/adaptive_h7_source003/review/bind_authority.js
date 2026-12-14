function bindAdaptiveH7Source003Authority(u,git,pyEncode,refs){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),parse=u.parse,P="exploration/recovered_second_frontier001/root_shared_early0_001/adaptive_h7_source003";
const BASIS="775646bdd7e2f4684775b44975f4ea6f7c3f5e50",TREE="84027cd23ae872e0c1c1f5f9b2920bd89da70c83";
function pin(path,raw){return{path,...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)};}
const part=p=>({bytes:p.bytes,sha256:p.sha256});
u.ok(git.gitBlob(refs.baseline_authority)==="4483f8d90a3ec6fbfa8ad9df3834b7fbabafa5f3","Accepted adaptive002 authority");
u.ok(git.gitBlob(refs.baseline_receipt)==="e5bd0bfefb4be909dca25a70ac9165836036ff3e","Accepted adaptive002 receipt");
u.ok(git.gitBlob(refs.accepted_previous)==="42a4cd1e7b2fba7753326bfc3fad243eec6c0be3","Accepted preceding regular002 exclusion record");
const accepted=parse(refs.accepted_previous);u.ok(accepted.source_accepted===true&&accepted.original_files===24&&Array.isArray(accepted.phases)&&accepted.phases.length===8&&accepted.phases.every(p=>p.returncode===0)&&accepted.primary_H7_accepted_after===60258,"Accepted preceding regular002 metadata");
const old=parse(refs.baseline_authority),receipt=parse(refs.baseline_receipt),descriptor=parse(refs.baseline_descriptor),basis=parse(refs.basis),model=parse(refs.model);
u.ok(receipt.complete_source===true&&receipt.complete_declared_domain===true&&receipt.scope.positions===10&&receipt.runtime_finite_callbacks===2200,"Accepted literal finite baseline");
eq(descriptor.authority,part(pin("",refs.baseline_authority)),"Accepted baseline authority descriptor");
eq(descriptor.verified,part(pin("",refs.baseline_receipt)),"Accepted baseline receipt descriptor");
eq(receipt.scope,old.scope,"Accepted baseline scope");eq(receipt.statistics,old.statistics,"Accepted baseline statistics");
eq(model.literal_indices,[121673,122097,122933,124130,133878],"Exact frozen new scope");
u.ok(model.unique_flat_rows===126&&model.statistics.callbacks===1100&&model.statistics.pure_terminals===545&&model.statistics.OWIN_terminals===550,"Exact fresh model");
eq(basis.basis,BASIS,"Basis");eq(basis.basis_tree,TREE,"Basis tree");eq(basis.new_namespace,P,"New namespace");
u.ok(basis.new_namespace_absent===true&&basis.all_tree_objects_recomputed===true,"Namespace proof");
eq(basis.absent_initializers,old.absent_initializers,"No package-boundary changes");
function treeHash(t){const out=[];for(const e of [...t.tree].sort((a,b)=>{const x=a.path+(a.type==="tree"?"/":""),y=b.path+(b.type==="tree"?"/":"");return x<y?-1:x>y?1:0;})){
 u.ok(e.path&&!e.path.includes("/")&&!e.path.includes("\0")&&/^[0-9a-f]{40}$/.test(e.sha),"Tree entry");
 out.push(...u.bytes(e.mode.replace(/^0+/,"")+" "+e.path+"\0"),...e.sha.match(/../g).map(x=>parseInt(x,16)));
}const head=u.bytes("tree "+out.length+"\0"),raw=new Uint8Array(head.length+out.length);raw.set(head);raw.set(out,head.length);return git.sha1Bytes(raw);}
for(const[path,t]of Object.entries(basis.trees)){
 u.ok(t.truncated===false&&treeHash(t)===t.sha,"Exact Git tree");
 if(!path)eq(t.sha,TREE,"Root tree");else{const i=path.lastIndexOf("/"),parent=basis.trees[i<0?"":path.slice(0,i)],leaf=i<0?path:path.slice(i+1);u.ok(parent.tree.some(e=>e.path===leaf&&e.type==="tree"&&e.sha===t.sha),"Tree linkage");}
}
function entry(path){const i=path.lastIndexOf("/");return basis.trees[path.slice(0,i)].tree.find(e=>e.path===path.slice(i+1));}
for(const path of [...old.absent_initializers,P])u.ok(!entry(path),"Absent initializer or namespace");
const existing={};
eq(Object.keys(refs.runtime).sort(),Object.keys(old.runtime_inputs).sort(),"All inherited runtime bytes");
for(const[path,raw]of Object.entries(refs.runtime)){
 const got=pin(path,raw),prior=old.runtime_inputs[path],e=entry(path);eq(part(got),part(prior),"Accepted runtime byte identity");
 eq(got.git_blob,prior.git_blob,"Runtime Git identity");u.ok(e.mode==="100644"&&e.type==="blob"&&e.sha===got.git_blob&&e.size===got.bytes,"Current runtime path");
 eq(receipt.proof_inputs[path],part(got),"Runtime input in accepted receipt");existing[path]=Object.fromEntries(Object.entries(got).filter(([k])=>k!=="path"));
}
u.ok(Object.keys(existing).length===18,"18 inherited runtime inputs");
const ownNames=["__init__.py","domains.py","common.py","policy.py","source.py","assemble.py","source_check.cpp","verify.py","driver.py","delivery.py"];
eq(Object.keys(refs.code).sort(),ownNames.slice().sort(),"Ten source code files");
const code={},newFiles={};
for(const name of ownNames){const p=pin(P+"/"+name,refs.code[name]);code[p.path]={bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob};newFiles[p.path]=code[p.path];}
const inputPaths={candidate_input:"candidates/finite_candidates.json",origins_input:"candidates/origins.json",seed:"candidates/adaptive_seed.json",library:"candidates/ordered_library.json",residual:"residual137.json"},inputs={};
for(const[k,path]of Object.entries(inputPaths)){const p=pin(P+"/"+path,refs.inputs[k]);inputs[k]=p;newFiles[p.path]={bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob};}
eq(inputs.seed.git_blob,"93db75430e419d3a695ada1a95159e8c0a97c534","Exact frozen shared seed");
eq(inputs.library.git_blob,"9742f8b2ecd00cbcf463a0da7f5355c051ab5220","Exact86 donor library");
eq(inputs.residual.git_blob,"1ade2ad81b6865bb99e905f557c346d0a2d09607","Exact137 residual");
const seed=parse(refs.inputs.seed),candidate=parse(refs.inputs.candidate_input),origins=parse(refs.inputs.origins_input);
eq(seed.accepted_previous_exclusion,{accepted_source_git_blob:git.gitBlob(refs.accepted_previous),H7:accepted.H7,H8:accepted.H8,source_validity_inherited:false},"Exact accepted_previous exclusion");
eq(candidate.disjoint_from_accepted_previous,seed.accepted_previous_exclusion,"Candidate exclusion");
eq(candidate.current_residual_input,{...part(inputs.residual),git_blob:inputs.residual.git_blob},"Candidate residual pin");
eq(model.first_fit_audit.first_fit_checks,15178,"Fresh86 priority count");
eq(candidate.entries,model.entries,"Exact reconstructed finite candidates");eq(candidate.literal_indices,model.literal_indices,"Candidate literal scope");eq(origins.root_routes,model.root_routes,"Exact root provenance");
const prepared=parse(refs.prepared_index),scope=prepared.scope;
eq(scope.literal_indices,model.literal_indices,"Prepared exact scope");eq(prepared.statistics,model.statistics,"Prepared statistics");
const expected={static_inputs:33,initial_inputs:34,prepared_inputs:38,receipt_inputs:45,explicit_default_inputs:46,no_argument_default_inputs:47,successful_export_files:26,successful_phases:9,unique_flat_rows:126,fresh_donor_priority_match_attempts:15178,constructor_probes_per_kind_per_constructor:5};
const authority={format:"ADAPTIVE-H7-FINITE-AUTHORITY-V1",prefix:P,basis:BASIS,scope,statistics:model.statistics,code,files:{...existing,...newFiles},runtime_inputs:existing,native_inputs:{},existing_files:existing,new_files:newFiles,absent_initializers:old.absent_initializers,candidate_input:inputs.candidate_input,origins_input:inputs.origins_input,book_inputs:{seed:inputs.seed,library:inputs.library},residual_input:inputs.residual,accepted_previous_exclusion:seed.accepted_previous_exclusion,candidate_inputs_supply_no_validity:true,candidate_origins:{shared_seed:inputs.seed.git_blob,ordered86_library:inputs.library.git_blob,selection_policy:"Fresh donor first-fit; exact actual support remapping; no inherited candidate validity."},execution_status_at_binding:"PREPARED_BEFORE_FRESH_SOURCE_GATE",complete_broad_H7_source:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,expected};
u.ok(Object.keys(authority.files).length===33&&Object.keys(newFiles).length===15,"Exact initial closure");
const authorityRaw=pyEncode(authority),authorityPin=pin(P+"/authority.json",authorityRaw);
u.ok(refs.workflow_template.split("__ADAPTIVE_AUTHORITY_SHA256__").length===2,"One workflow authority placeholder");
const workflowRaw=refs.workflow_template.replace("__ADAPTIVE_AUTHORITY_SHA256__",authorityPin.sha256);
const initial=Object.fromEntries(Object.entries(authority.files).map(([n,p])=>[n,part(p)]));initial[P+"/authority.json"]=part(authorityPin);
const description={format:"ADAPTIVE-H7-FINITE-DATA-V1",candidate_only:true,complete_source:false,scope,proof_inputs:initial,statistics:model.statistics,origins_input:part(inputs.origins_input),book_inputs:{seed:part(inputs.seed),library:part(inputs.library)}};
return{format:"ADAPTIVE-HARD-FIVE-H7-AUTHORITY-BINDING-V1",authority_raw:authorityRaw,workflow_raw:workflowRaw,source_data_raw:pyEncode(description),audit:{status:"PASS_EXACT_FROZEN_BINDING",basis:BASIS,runtime_inputs:18,recomputed_trees:Object.keys(basis.trees).length,absent_initializers:13,new_source_inputs:15,static_inputs:33,initial_inputs:34,prepared_inputs:38,receipt_inputs:45,explicit_inputs:46,default_inputs:47,source_execution_claimed:false,source_admission:false}};
}