function prepareHard24PublicValidation(u,git,refs){
"use strict";
const P="exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_public_validation001",BASE="e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b",ZERO="0".repeat(40);
const CORE={"validate.py":{"git_blob":"967c9f7cadb570e10505d00c302642e4a87326bf","bytes":25185,"sha256":"d9915ca86fc7ae1d8b7f9a9f84501d1ef9a9aba24e9e08d7511f41945f87f0d9"},"workflow.template.yml":{"git_blob":"34111446606ec5a032120471b18b062b76f373f9","bytes":5936,"sha256":"cc9afb11e2778b789d604450b4950899be1d8b3413488e131c68070d550d8046"}},CONFIGS=[{"path":"lake-manifest.json","ref":"e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b","bytes":141,"git_blob":"1d922601b6ce2061660c2ea9e5433e6cfb5d552a","sha256":"1968b34bcdd3a96ea48be17f730aeebc27647a74b3269e10c83e9e9b5c95f514"},{"path":"lakefile.toml","ref":"e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b","bytes":247,"git_blob":"c6aa32f35d73689e6b10f96c684e2f3d877e70cf","sha256":"bc65fe0e15cb8de835d2ca0a49b3e2094c45cef447d5b68d2185d7da3d99bc5b"},{"path":"lean-toolchain","ref":"e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b","bytes":25,"git_blob":"00f848359b1cdaf7c12cd6b7acc5b4364752e154","sha256":"582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a"},{"path":"ordinary-5x5x5/lake-manifest.json","ref":"e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b","bytes":329,"git_blob":"3964f1c3841bc434dcf778e5b0039993628c9412","sha256":"00a82f12a1c515b1521b0a62ffb731a47766c16fa16896329309a73c3fefc16a"},{"path":"ordinary-5x5x5/lean-toolchain","ref":"e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b","bytes":25,"git_blob":"00f848359b1cdaf7c12cd6b7acc5b4364752e154","sha256":"582a63f8f9c5128067b688778c1051cf1464c3ca9d57b9325025c051c29b774a"}],RESOURCES={"overall_seconds":7200,"phase_seconds":{"toolchain":120,"build":5400,"axioms":900},"address_space_bytes_per_process":8589934592,"group_rss_watchdog_bytes":4294967296,"group_rss_poll_seconds":0.1,"log_bytes_per_phase":2097152,"thread_environment":{"LEAN_NUM_THREADS":"1","LEAN_STACK_SIZE_KB":"65536","LEAN_MAIN_USE_THREAD":"1"},"compiled_olean_total_bytes":536870912,"outer_timeout_seconds":7260,"workflow_gate_step_minutes":123,"workflow_job_minutes":150,"compiler_arguments":["-j1","-DElab.async=false"],"fresh_public_project_objects_required":true};
const packetHelperPin={git_blob:"351921fc83c8e7fc7a0dda5259c89cbc55ef7e6e",bytes:7459,sha256:"59ed75b36432fef363765288ec453cf7e694392dcee2e7940b6bfb4b7dfa22c4"};
const eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(u.bytes(raw))});
eq(pin(refs.packet_helper),packetHelperPin,"Frozen accepted-source packet helper");
eq(pin(refs.validator),CORE["validate.py"],"Frozen integrated validator");
eq(pin(refs.workflow_template),CORE["workflow.template.yml"],"Frozen workflow template");
const packet=eval("("+refs.packet_helper+")")(u,git,refs.consumer,refs.research_transport,refs.research_refs,refs.observed);
u.ok(packet.research_acceptance==="ACCEPT_COMPILED_HARD24_LEAN_INSTANCE"&&packet.public_base===BASE&&packet.ordinary_opening_complete===false,"Accepted local research theorem required");
const candidate=refs.candidate;
eq(Object.keys(candidate).sort(),["head_sha","parent_sha","tree_sha"],"Exact detached candidate metadata");
for(const k of ["head_sha","parent_sha","tree_sha"])u.ok(typeof candidate[k]==="string"&&/^[0-9a-f]{40}$/.test(candidate[k]),"Candidate Git identity");
u.ok(candidate.parent_sha===BASE&&candidate.head_sha!==BASE,"One public candidate commit directly on the preserved public base");
const requiredUnchanged=[...Object.keys(packet.public_foundations_to_preserve),...CONFIGS.map(x=>x.path)].sort();
eq(Object.keys(refs.public_unchanged).sort(),requiredUnchanged,"All22 public foundations and5 stable configs");
eq(Object.keys(refs.public_replacements).sort(),packet.replacements.map(x=>x.path).sort(),"Exactly3 reviewed public replacements");
const publicFiles={},changes={},sourceFiles=packet.sources.map(x=>({...x}));let changed=0;
function add(path,value){if(publicFiles[path])eq(publicFiles[path],value,"Duplicate same public input");else publicFiles[path]=value;}
for(const path of Object.keys(packet.public_foundations_to_preserve)){
 const p=pin(refs.public_unchanged[path]);u.ok(p.git_blob===packet.public_foundations_to_preserve[path],"Preserve actual public foundation "+path);add(path,p);
}
for(const c of CONFIGS){const {path,ref,...wanted}=c;u.ok(ref===BASE,"Public configuration basis");eq(pin(refs.public_unchanged[path]),wanted,"Preserve public config "+path);add(path,wanted);}
for(const item of packet.sources){
 const {path,...p}=item;u.ok(!changes[path],"Unique added source");add(path,p);changes[path]={status:"A",old_git_blob:ZERO,new_git_blob:p.git_blob};changed++;
}
for(const item of packet.supplemental){
 const {path,text,...p}=item;eq(pin(text),p,"Supplemental source manifest/readme");u.ok(!changes[path],"Unique supplemental path");add(path,p);changes[path]={status:"A",old_git_blob:ZERO,new_git_blob:p.git_blob};changed++;
}
for(const item of packet.replacements){
 eq(pin(refs.public_replacements[item.path]),item.replacement,"Reviewed public replacement "+item.path);u.ok(!changes[item.path],"Unique replacement");
 add(item.path,item.replacement);changes[item.path]={status:"M",old_git_blob:item.old.git_blob,new_git_blob:item.replacement.git_blob};changed++;
}
u.ok(changed===packet.sources.length+5&&Object.keys(changes).length===changed,"Every accepted source plus2 supplements and3 changes");
const manifestEntry=packet.supplemental.find(x=>x.path.endsWith("/certificate_manifest.json"));u.ok(manifestEntry,"Certificate manifest");
const manifest=u.parse(manifestEntry.text),researchAuthority=u.parse(refs.research_refs.authority);
eq(manifest.sources,sourceFiles,"Original source list");eq(manifest.scope,packet.scope,"Local theorem scope");
const spec={format:"HARD24-PUBLIC-VALIDATION-AUTHORITY-V1",prefix:P,public_base:BASE,
 candidate:{head_sha:candidate.head_sha,tree_sha:candidate.tree_sha},candidate_parent_must_equal_public_base:true,
 module:"FiveCube.Hard131268Early24",theorem:"FiveCube.Hard131268Early24.nonloss_before_O6",
 scope:packet.scope,required_theorems:researchAuthority.required_theorems,allowed_axioms:["propext","Classical.choice","Quot.sound"],
 code:{[P+"/validate.py"]:CORE["validate.py"]},public_files:publicFiles,public_foundations:packet.public_foundations_to_preserve,
 expected_git_diff:changes,source_files:sourceFiles,certificate_manifest:{path:manifestEntry.path,...pin(manifestEntry.text)},
 accepted_research_source:manifest.research_source,research_authority:pin(refs.research_refs.authority),
 research_binding:pin(refs.research_refs.source_binding),accepted_original_run_receipt:manifest.original_run_receipt,
 preparation_helpers:{source_packet:packetHelperPin,integrated_validator:CORE["validate.py"]},
 expected_phases:["toolchain","build","axioms"],resource_plan:RESOURCES,
 limits:{max_files:8,max_file_bytes:4<<20,max_raw_bytes:8<<20,max_envelope_bytes:20<<20,max_gzip_bytes:8<<20,max_stdout_bytes:12<<20},
 complete_output_names:["axioms.log","build.log","input_audit.json","run_receipt.json","toolchain.log"],
 fresh_public_build_required:true,research_build_does_not_replace_public_validation:true,
 concrete_public_Lean_instance:false,ordinary_opening_complete:false,public_ref_changed:false};
const authority=u.encoded(spec),authorityPin=pin(authority);
u.ok(refs.workflow_template.split("__AUTHORITY_SHA256__").length===2&&refs.workflow_template.split("__PUBLIC_CANDIDATE_SHA__").length===2,"Two unique workflow bindings");
const workflow=refs.workflow_template.replace("__AUTHORITY_SHA256__",authorityPin.sha256).replace("__PUBLIC_CANDIDATE_SHA__",candidate.head_sha);
u.ok(!workflow.includes("__AUTHORITY_SHA256__")&&!workflow.includes("__PUBLIC_CANDIDATE_SHA__"),"All workflow placeholders bound");
return{format:"HARD24-PUBLIC-VALIDATION-PREPARATION-V1",authority,authority_pin:authorityPin,workflow,workflow_pin:pin(workflow),
 public_base:BASE,candidate:spec.candidate,required_public_changes:changed,public_input_files:Object.keys(publicFiles).length,
 accepted_source_files:sourceFiles.length,public_foundations_preserved:22,actual_compilation_executed:false,public_ref_changed:false,
 source_outputs_read_by_helper:"Only supplied immutable accepted research transport; no endpoint access"};
}