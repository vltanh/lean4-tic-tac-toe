function auditLeanTenPublicPromotion(u,git,r){
"use strict";const ok=u.ok,parse=u.parse,same=(a,b,m)=>ok(u.same(a,b),m),meta=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)});
const anchors={mapping:"075c95d5406e9d04d1742d74dd88432ce2a5d41e",accepted:"c3bd2c579c2af6d559779cb689b3aa041793c7a4",archive:"bc603178ab157d7a1702db3fa5ce33352d469be1",authority:"868ade9b79925580502e6fed77416892323262f2",run_receipt:"123c156c359d8888f20232fdaa1af2571b6922ab",source_mapping:"ec3de4e507968ff40e1dc53b79e7cf0833b6933f",original_census:"0116c612cd6efe2a891046e4fb9de03e5b47105b",peer_checker:"a94d36d3709cbca3be3fdeb1615d5e22bfc17c66",peer_result:"95827ea407aacb26ab1ec6c1175ff5051db436d1",prior_five_generation:"3ad3d02cf7acf169988a9a2b76a13ad9450d25a4",tree_checker:"383018bf3123ccb6226b2753d838c39a7a96e11c"};
for(const[k,sha]of Object.entries(anchors))ok(git.gitBlob(r[k])===sha,"immutable promotion input "+k);
const files=parse(r.mapping),accepted=parse(r.accepted),archive=parse(r.archive),authority=parse(r.authority),run=parse(r.run_receipt),sources=parse(r.source_mapping);
const parent="78e61077415feb6cdcbc80a04d3dcd526d3af6f6",parentTree="ec4cdb9ab3f96f9c21ab421500912e6be71511ec",module="ordinary-5x5x5/FiveCube/AdaptiveTenH7/",auditPath="ordinary-5x5x5/scripts/AuditAdaptiveTenH7.lean";
same(files.map(p=>p.path).sort(),Object.keys(r.public_after).sort(),"all58 proposed public raw files");
for(const p of files){same(meta(r.public_after[p.path]),{bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob},"exact proposed file "+p.path);}
ok(files.length===58&&new Set(files.map(p=>p.path)).size===58,"58 exact paths");
const tree=eval("("+r.tree_checker+")")(u,git,parentTree,r.raw_trees,files);
ok(tree.expected_root==="703401ea6b72d199ce63e1ff0b576652b3147cb9","independently derived proposed tree");
const oldPaths=[".github/workflows/lean_action_ci.yml","README.md","ordinary-5x5x5/FiveCube.lean","ordinary-5x5x5/README.md"].sort();
same(Object.keys(r.public_before).sort(),oldPaths,"four original public files");
for(const path of oldPaths){const old=tree.lookup(path),after=tree.lookup(path,true);ok(old?.mode==="100644"&&old.type==="blob"&&git.gitBlob(r.public_before[path])===old.sha,"old exact tree member "+path);ok(after?.mode==="100644"&&after.type==="blob"&&git.gitBlob(r.public_after[path])===after.sha,"new exact tree member "+path);}
const generation=parse(r.public_after[module+"generation.json"]),generated=files.filter(p=>p.path.endsWith(".lean")&&p.path!=="ordinary-5x5x5/FiveCube.lean");
same(generated.map(p=>p.path).sort(),Object.keys(generation.files).sort(),"exact51 generation files");
same(generated,sources.generated_sources,"exact already mapped51 source pins");
ok(generated.length===51&&generated.reduce((n,p)=>n+p.bytes,0)===3731469,"51 generated source bytes");
ok(generated.filter(p=>/\/Local\d+\.lean$/.test(p.path)).length===12&&generated.filter(p=>/\/Leaves\d+\.lean$/.test(p.path)).length===35,"12 local and35 leaf files");
ok(generated.some(p=>p.path===auditPath)&&!files.some(p=>p.path==="ordinary-5x5x5/FiveCube/OneEndpointDefense.lean"),"audit source present and unchanged foundation excluded");
const archivePrefix="exploration/recovered_second_frontier001/root_shared_early0_001/adaptive_ten_h7_lean001/recovery001/original_files/";
for(const p of [...generated,files.find(p=>p.path===module+"generation.json")]){
 const ap=archive.files.filter(a=>a.path===archivePrefix+p.path);ok(ap.length===1,"exact archived path "+p.path);same({bytes:ap[0].bytes,sha256:ap[0].sha256,git_blob:ap[0].git_blob},{bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob},"exact archived source "+p.path);
 if(p.path.endsWith(".lean"))same({bytes:p.bytes,sha256:p.sha256},generation.files[p.path],"exact generation source "+p.path);
 ok(tree.lookup(p.path)===null&&tree.lookup(p.path,true)?.sha===p.git_blob,"source added without replacing public file");
}
ok(accepted.status==="ACCEPTED_WITH_EXACT_ORIGINAL_ARCHIVE_READBACK"&&accepted.source_accepted===true&&accepted.concrete_Lean_instance===true,"accepted actual Lean gate");
same(accepted.source,archive.source,"accepted archive source identity");same(accepted.source,{head_sha:"f604a26a87c16a152aad9d24de93f8b14440c13a",job_id:151896369231,run_attempt:1,run_id:49357813076,workflow_path:".github/workflows/adaptive_ten_h7_lean001.yml"},"actual source identity");
ok(accepted.original_log_retrievals===1&&accepted.prior_public_head===parent&&accepted.generated_source_files===51&&accepted.local_proofs===1267,"accepted51 generation and1267 proofs");
ok(run.failed===false&&run.concrete_Lean_instance===true&&run.complete_exact_H7_domain_nonloss===true&&run.basis===parent&&run.isolated_public_workspace===true,"actual isolated public basis");
same(run.phases.map(p=>[p.name,p.returncode]),[["toolchain",0],["generate",0],["build",0],["axioms",0]],"all four actual phases");
same(run.allowed_axioms,["propext","Classical.choice","Quot.sound"],"allowed axioms");ok(run.audit_checked_declarations===13199&&run.audit_required_theorems===8&&run.native_decide_used===false,"actual audit census");
same(run.required_theorems,authority.required_theorems,"eight required theorem identities");
same(run.generation,u.rawMeta(u.bytes(r.public_after[module+"generation.json"])),"actual generation identity");
same(run.public_foundations,authority.foundation_files,"actual public premise identities");
const foundationRows=[];for(const[path,p]of Object.entries(authority.foundation_files)){const before=tree.lookup(path),after=tree.lookup(path,true);ok(before?.type==="blob"&&before.mode==="100644"&&before.sha===p.git_blob&&before.size===p.bytes,"public foundation before "+path);ok(after?.sha===before.sha&&after.mode===before.mode,"foundation unchanged "+path);foundationRows.push({path,...p});}ok(foundationRows.length===23,"all23 foundations preserved");
const oldGen=parse(r.prior_five_generation),oldGenPath="ordinary-5x5x5/FiveCube/AdaptiveFiveH7/generation.json";
ok(tree.lookup(oldGenPath)?.sha===git.gitBlob(r.prior_five_generation)&&tree.lookup(oldGenPath,true)?.sha===git.gitBlob(r.prior_five_generation),"old generation census preserved");
const priorRows=[];for(const[path,p]of Object.entries(oldGen.files)){const before=tree.lookup(path),after=tree.lookup(path,true);ok(before?.type==="blob"&&before.mode==="100644"&&before.size===p.bytes,"prior Lean5 exact tree member "+path);ok(after?.sha===before.sha&&after.mode===before.mode,"prior Lean5 unchanged "+path);priorRows.push({path,...p,git_blob:before.sha});}ok(priorRows.length===33,"all33 prior Lean files preserved");
const familyLean=generated.filter(p=>p.path.startsWith(module)),expectedOleans=familyLean.map(p=>p.path.replace("ordinary-5x5x5/","ordinary-5x5x5/.lake/build/lib/lean/").replace(/\.lean$/,".olean"));
const auxiliaryOlean="ordinary-5x5x5/.lake/build/lib/lean/FiveCube/OneEndpointDefense.olean";expectedOleans.push(auxiliaryOlean);
ok(familyLean.length===50&&Object.keys(run.compiled_oleans).length===51,"50 generated family compiled modules plus1 foundation");
same(Object.keys(run.compiled_oleans).sort(),expectedOleans.sort(),"exact actual compiled artifact set");
ok(Object.values(run.compiled_oleans).reduce((n,p)=>n+p.bytes,0)===128897000,"actual olean byte census");
const census=eval("("+r.peer_checker+")")(u,git,r.census_inputs);ok(u.encoded(census)===r.peer_result,"fresh exact independent175-board census");
for(const[k,path]of Object.entries({primary006:"ordinary-5x5x5/FiveCube/Primary006H7/Positions.lean",primary009010:"ordinary-5x5x5/FiveCube/Primary009010H7/Positions.lean",adaptiveFive:"ordinary-5x5x5/FiveCube/AdaptiveFiveH7/Positions.lean",adaptiveTen:module+"Positions.lean"})){ok(tree.lookup(path,true)?.sha===git.gitBlob(r.census_inputs[k]),"proposed public literal member "+k);if(k!=="adaptiveTen")ok(tree.lookup(path)?.sha===git.gitBlob(r.census_inputs[k]),"prior public literal member "+k);}
const previousCensus=parse(r.original_census);ok(previousCensus.total===175&&previousCensus.status==="PASS","prior independent literal census");
same(census.common_O6,[4,30,31,33,62,91],"commonO6");same(generation.indices,census.rows.adaptiveTen.map(x=>x.index),"exact generated literal H7 scope");
const oldSentence="Three disjoint [H7 families](ordinary-5x5x5/FiveCube/AdaptiveFiveH7/README.md) now also supply kernel-checked nonloss at 165 literal later positions, including five adaptive 109-reply books.";
const newSentence="Four disjoint [H7 families](ordinary-5x5x5/FiveCube/AdaptiveTenH7/README.md) now also supply kernel-checked nonloss at 175 literal later positions, including fifteen adaptive 109-reply books.";
ok(r.public_before["README.md"].split(oldSentence).length===2&&r.public_before["README.md"].replace(oldSentence,newSentence)===r.public_after["README.md"],"one main README sentence");
ok(r.public_before["ordinary-5x5x5/FiveCube.lean"]+"import FiveCube.AdaptiveTenH7.Strategy\n"===r.public_after["ordinary-5x5x5/FiveCube.lean"],"one aggregate import");
const oldStep="      - run: lake env lean -j1 -s65536 scripts/AuditAdaptiveFiveH7.lean\n        working-directory: ordinary-5x5x5\n",newStep="      - run: lake env lean -j1 -s65536 scripts/AuditAdaptiveTenH7.lean\n        working-directory: ordinary-5x5x5\n";
ok(r.public_before[".github/workflows/lean_action_ci.yml"].split(oldStep).length===2&&r.public_before[".github/workflows/lean_action_ci.yml"].replace(oldStep,oldStep+newStep)===r.public_after[".github/workflows/lean_action_ci.yml"],"one CI audit step and all other settings unchanged");
const cubeOld=r.public_before["ordinary-5x5x5/README.md"],cubeNew=r.public_after["ordinary-5x5x5/README.md"],marker="The [five-position adaptive H7 family]",oi=cubeOld.indexOf(marker),ni=cubeNew.indexOf(marker);
ok(oi>0&&ni>oi&&cubeOld.slice(0,oi)===cubeNew.slice(0,oi)&&cubeOld.slice(oi)===cubeNew.slice(ni),"one cube README paragraph insertion");const inserted=cubeNew.slice(oi,ni);
for(const text of["175 literal X7","all 51 generated\nLean files","13,199 declarations","eight required","outcome\nremains open"])ok(inserted.includes(text),"cube README exact scope "+text);
ok(!inserted.includes("compiled all 51"),"source and compiled census not conflated");
const provenance=parse(r.public_after[module+"provenance.json"]);same(provenance.source,accepted.source,"public provenance original source");same(provenance.source_files,generated,"public provenance exact51 source pins");same(provenance.compilation_census,{generated_Lean_files_checked:51,generated_family_olean_files:50,unchanged_auxiliary_olean_files:1,total_required_olean_files:51,audit_script:auditPath,audit_script_in_compiled_olean_census:false,auxiliary_olean:auxiliaryOlean,generated_source_set_and_compiled_olean_set_are_distinct:true},"explicit correct census distinction");
ok(provenance.public_parent===parent&&provenance.public_parent_tree===parentTree&&provenance.public_integration_CI_at_preparation==="not_run"&&provenance.full_game_complete===false&&provenance.ordinary_opening_complete===false,"honest public scope and CI boundary");
const readme=r.public_after[module+"README.md"];for(const row of previousCensus.ten_table)ok(readme.includes("| "+row.v+" | "+row.H7+" | "+row.O8+" | 109 |"),"exact literal README table");
ok(readme.includes("50 generated family")&&readme.includes("audit script has no")&&!readme.includes("compiled all 51"),"family README census corrected");
const serializedTree={...tree};delete serializedTree.lookup;
return{format:"ADAPTIVE-TEN-PUBLIC-PROMOTION-REVIEW-V1",status:"READY_FOR_ROOT_PUBLIC_PROMOTION",parent,parent_tree:parentTree,expected_tree:tree.expected_root,public_mapping:meta(r.mapping),accepted_record:meta(r.accepted),archive:meta(r.archive),actual_source:accepted.source,files:58,added:54,modified:4,deleted:0,generated_Lean_files:51,generated_Lean_bytes:3731469,generated_family_olean_files:50,unchanged_auxiliary_olean_files:1,total_actual_olean_files:51,audit_script_in_olean_census:false,actual_olean_bytes:128897000,local_proofs:1267,leaf_bindings:1090,actual_audited_declarations:13199,required_theorems:8,foundations_preserved:foundationRows,prior_Lean5_preserved:priorRows,prior_family_subtrees_unchanged:true,literal_families:{primary006:150,primary009010:10,adaptiveFive:5,adaptiveTen:10,total_disjoint:175},fresh_census:meta(u.encoded(census)),readme_insertion:inserted,tree_replay:serializedTree,source_archive_bytes_exact:true,original_gzip_readback_inherited_from_accepted_source:true,public_CI_not_run_here:true,Lean_or_native_execution_performed_here:false,original_endpoints_read:0,branch_or_PR_mutations:0,full_game_complete:false,ordinary_opening_complete:false};
}