function bindRegularH7Source002Authority(u,git,pyEncode,refs){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),parse=u.parse,P="exploration/recovered_second_frontier001/root_shared_early0_001/regular_h7_source002";
const BASIS="3781fcdd53eb8654cbde47d6ff0d6b63fa22600d",TREE="cec7fc9fa0651e943ae672f4f35662e0672b8206";
function pin(path,raw){return{path,...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)};}
const part=p=>({bytes:p.bytes,sha256:p.sha256});
u.ok(git.gitBlob(refs.baseline_authority)==="30a02414a52759452245e5e677fe90d68ada7f62","Accepted regular001 authority");
u.ok(git.gitBlob(refs.baseline_receipt)==="62336ca9162ddafa0ddb7e5c551af1b8e0c2bc89","Accepted regular001 receipt");
u.ok(git.gitBlob(refs.accepted001)==="8f1920c73b25facc3cc9ba31631e4808069a5f81","Accepted001 exclusion record");
const accepted=parse(refs.accepted001),accepted2=parse(refs.accepted002),accepted3=parse(refs.accepted_regular001);
u.ok(git.gitBlob(refs.accepted_regular001)==="207774e67401cb2236bafe62881b9fb57cc9b794"&&accepted3.status==="ACCEPTED_WITH_EXACT_ORIGINAL_ARCHIVE_READBACK"&&accepted3.source_accepted===true&&accepted3.all_resource_caps_unchanged===true,"Accepted regular001 external premise");
eq(accepted3.H7,[2251,142514],"Accepted regular001 H7");eq(accepted3.H8,[2251,133686],"Accepted regular001 H8");
u.ok(git.gitBlob(refs.pair_first)==="1e16195e999217ccf3b02d258e197e908e31146d"&&git.gitBlob(refs.pair_second)==="5305d33b933eca8830eda903c2ec0af61ad03cf7","Frozen independent pair summaries");
const first=parse(refs.pair_first),second=parse(refs.pair_second);
eq(first.literal_H7,[240757,244563],"First independently verified pair");eq(second.roots.map(r=>r.H7),[52621,142524],"Second independently verified pair");
u.ok(first.status==="PASS_COMPLETE_CANDIDATE_ONLY"&&first.fresh_literal_games===450&&first.counts.selected_rows===90&&first.source_admission===false,"First pair independent replay");
u.ok(second.status==="PASS_BOTH_109_REPLY_PURE_MODELS"&&second.fresh_verification.literal_slice_instances===490&&second.counts.selected_rows===98&&second.source_admission===false,"Second pair independent replay");
u.ok(git.gitBlob(refs.accepted002)==="f0036d222462a575467b2fbc37b5a2c6ccdcf13b","Accepted002 exclusion record");
u.ok(accepted2.status==="ACCEPTED_ACTUAL_SOURCE_AND_EXACT_ARCHIVE"&&accepted2.original_exports===36&&accepted2.completed_phases===14,"Accepted002 metadata");
const old=parse(refs.baseline_authority),receipt=parse(refs.baseline_receipt),descriptor=parse(refs.baseline_descriptor),basis=parse(refs.basis),model=parse(refs.model);
u.ok(receipt.complete_source===true&&receipt.complete_declared_domain===true&&receipt.scope.positions===2&&receipt.runtime_finite_callbacks===440,"Accepted literal finite baseline");
eq(descriptor.authority,part(pin("",refs.baseline_authority)),"Accepted baseline authority descriptor");
eq(descriptor.verified,part(pin("",refs.baseline_receipt)),"Accepted baseline receipt descriptor");
eq(receipt.scope,old.scope,"Accepted baseline scope");eq(receipt.statistics,old.statistics,"Accepted baseline statistics");
eq(model.literal_indices,[52621,142524,240757,244563],"Exact frozen new scope");
u.ok(model.unique_flat_rows===178&&model.statistics.callbacks===880&&model.statistics.pure_terminals===436&&model.statistics.OWIN_terminals===440,"Exact fresh model");
eq(basis.basis,BASIS,"Basis");eq(basis.basis_tree,TREE,"Basis tree");eq(basis.new_namespace,P,"New namespace");
u.ok(basis.new_namespace_absent===true&&basis.all_tree_objects_recomputed===true,"Namespace proof");
eq(basis.absent_initializers,old.absent_initializers,"No package-boundary changes");
eq(pin("",refs.basis_api).git_blob,basis.basis_api.git_blob,"Exact saved basis API raw");
eq(part(pin("",refs.basis_api)),part(basis.basis_api),"Basis API raw identity");
const bc=parse(refs.basis_api);eq(bc.sha,BASIS,"Immutable basis commit");eq(bc.tree.sha,TREE,"Basis commit tree");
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
const inputPaths={candidate_input:"candidates/finite_candidates.json",origins_input:"candidates/origins.json",seed:"candidates/regular_seed.json",library:"candidates/discovery_library.json",residual:"residual141.json"},inputs={};
for(const[k,path]of Object.entries(inputPaths)){const p=pin(P+"/"+path,refs.inputs[k]);inputs[k]=p;newFiles[p.path]={bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob};}
eq(inputs.seed.git_blob,"f658d976fb8b16ca63b4d950aa660477200e994a","Exact frozen regular seed");
eq(inputs.library.git_blob,"df6b500a9820dd6d14523df6575e684335c13395","Exact89 discovery library");
eq(inputs.residual.git_blob,"534cb5c84491fab91f176bb1ab8e18446362d28c","Exact141 residual");
const seed=parse(refs.inputs.seed),candidate=parse(refs.inputs.candidate_input),origins=parse(refs.inputs.origins_input);
eq(seed.accepted001_exclusion,{accepted_source_git_blob:git.gitBlob(refs.accepted001),H7:accepted.H7,H8:accepted.H8,source_validity_inherited:false},"Exact accepted001 exclusion");
eq(candidate.disjoint_from_accepted001,seed.accepted001_exclusion,"Candidate001 exclusion");
eq(seed.accepted002_exclusion,{accepted_source_git_blob:git.gitBlob(refs.accepted002),H7:accepted2.H7,H8:accepted2.H8,source_validity_inherited:false},"Exact accepted002 exclusion");
eq(candidate.disjoint_from_accepted002,seed.accepted002_exclusion,"Candidate002 exclusion");
eq(seed.accepted_regular001_exclusion,{accepted_source_git_blob:git.gitBlob(refs.accepted_regular001),H7:accepted3.H7,H8:accepted3.H8,source_validity_inherited:false},"Exact accepted regular001 exclusion");
eq(candidate.disjoint_from_accepted_regular001,seed.accepted_regular001_exclusion,"Candidate regular001 exclusion");
eq(candidate.current_residual_input,{...part(inputs.residual),git_blob:inputs.residual.git_blob},"Candidate residual pin");
eq(model.first_fit_audit.first_fit_checks,14112,"Fresh89 priority count");
eq(candidate.entries,model.entries,"Exact reconstructed finite candidates");eq(candidate.literal_indices,model.literal_indices,"Candidate literal scope");eq(origins.root_routes,model.root_routes,"Exact root provenance");
const prepared=parse(refs.prepared_index),scope=prepared.scope;
eq(scope.literal_indices,model.literal_indices,"Prepared exact scope");eq(prepared.statistics,model.statistics,"Prepared statistics");
const expected={static_inputs:33,initial_inputs:34,prepared_inputs:38,receipt_inputs:44,explicit_default_inputs:45,no_argument_default_inputs:46,successful_export_files:24,successful_phases:8,unique_flat_rows:178,fresh_donor_priority_match_attempts:14112,constructor_probes_per_kind_per_constructor:4};
const authority={format:"REGULAR-H7-FINITE-AUTHORITY-V1",prefix:P,basis:BASIS,scope,statistics:model.statistics,code,files:{...existing,...newFiles},runtime_inputs:existing,native_inputs:{},existing_files:existing,new_files:newFiles,absent_initializers:old.absent_initializers,candidate_input:inputs.candidate_input,origins_input:inputs.origins_input,book_inputs:{seed:inputs.seed,library:inputs.library},residual_input:inputs.residual,accepted001_exclusion:seed.accepted001_exclusion,accepted002_exclusion:seed.accepted002_exclusion,accepted_regular001_exclusion:seed.accepted_regular001_exclusion,candidate_inputs_supply_no_validity:true,candidate_origins:{shared_seed:inputs.seed.git_blob,discovery89_library:inputs.library.git_blob,selection_policy:"Fresh first-fit in89-row discovery order; exact actual support remapping; no inherited candidate validity."},execution_status_at_binding:"PREPARED_BEFORE_FRESH_SOURCE_GATE",complete_broad_H7_source:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,expected};
u.ok(Object.keys(authority.files).length===33&&Object.keys(newFiles).length===15,"Exact initial closure");
const authorityRaw=pyEncode(authority),authorityPin=pin(P+"/authority.json",authorityRaw);
u.ok(refs.workflow_template.split("__REGULAR002_AUTHORITY_SHA256__").length===2,"One workflow authority placeholder");
const workflowRaw=refs.workflow_template.replace("__REGULAR002_AUTHORITY_SHA256__",authorityPin.sha256);
const initial=Object.fromEntries(Object.entries(authority.files).map(([n,p])=>[n,part(p)]));initial[P+"/authority.json"]=part(authorityPin);
const description={format:"REGULAR-H7-FINITE-DATA-V1",candidate_only:true,complete_source:false,scope,proof_inputs:initial,statistics:model.statistics,origins_input:part(inputs.origins_input),book_inputs:{seed:part(inputs.seed),library:part(inputs.library)}};
return{format:"REGULAR-H7-SOURCE002-AUTHORITY-BINDING-V1",authority_raw:authorityRaw,workflow_raw:workflowRaw,source_data_raw:pyEncode(description),audit:{status:"PASS_EXACT_FROZEN_BINDING",basis:BASIS,runtime_inputs:18,recomputed_trees:Object.keys(basis.trees).length,absent_initializers:13,new_source_inputs:15,static_inputs:33,initial_inputs:34,prepared_inputs:38,receipt_inputs:44,explicit_inputs:45,default_inputs:46,source_execution_claimed:false,source_admission:false}};
}