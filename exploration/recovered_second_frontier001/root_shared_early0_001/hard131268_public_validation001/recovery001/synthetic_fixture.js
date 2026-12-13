function makeHard24PublicValidationFixture(u,refs){
"use strict";
const a=u.parse(refs.authority),b=u.parse(refs.source_binding),OUT=b.output,pin=raw=>u.rawMeta(u.bytes(raw)),files={};
files[OUT+"/toolchain.log"]="Lean (version 4.36.0, synthetic validation fixture)\n";
files[OUT+"/build.log"]="synthetic full public FiveCube build metadata\n";
files[OUT+"/axioms.log"]="HARD24_AXIOM_AUDIT_OK declarations=777 required=5\n";
const input={candidate:a.candidate,public_base:a.public_base,changed_files:a.source_files.length+5,public_files:a.source_files.length+32,preserved_foundations:22,accepted_Lean_sources:a.source_files.length,tracked_tree_clean:true,compiled_objects_tracked:false,fresh_root_and_FiveCube_build_directories_absent:true};
files[OUT+"/input_audit.json"]=u.encoded(input);
const names=["toolchain","build","axioms"],argv=[["lean","-j1","-s65536","--version"],["lake","build","FiveCube"],["lake","env","lean","-j1","-s65536","scripts/AuditHard131268Early24.lean"]],caps=[120,5400,900],M=1048576;
const phases=names.map((name,i)=>({name,argv:argv[i],limit_seconds:caps[i],address_space_limit_bytes:8192*M,group_rss_watchdog_bytes:4096*M,log_limit_bytes:2*M,captured_log_complete:true,thread_environment:a.resource_plan.thread_environment,returncode:0,seconds:1,peak_group_rss_bytes:1024*M,peak_group_virtual_bytes:3*1024*M,log:pin(files[OUT+"/"+name+".log"])}));
const oleans={};
for(const n of [...a.source_files.map(p=>p.path).filter(n=>n!=="ordinary-5x5x5/scripts/AuditHard131268Early24.lean"),...Object.keys(a.public_foundations),"ordinary-5x5x5/FiveCube.lean"]){
 const path=n.startsWith("ordinary-5x5x5/")?"ordinary-5x5x5/.lake/build/lib/lean/"+n.slice("ordinary-5x5x5/".length).replace(/\.lean$/,".olean"):".lake/build/lib/lean/"+n.replace(/\.lean$/,".olean");
 oleans[path]=pin("synthetic public olean: "+n);
}
const receipt={format:"HARD24-PUBLIC-VALIDATION-RUN-V1",scope:a.scope,authority:pin(refs.authority),candidate:a.candidate,public_base:a.public_base,module:a.module,theorem:a.theorem,
concrete_public_Lean_instance:true,complete_singleton_H6_nonloss:true,ordinary_opening_complete:false,phases,failed:false,required_theorems:a.required_theorems,allowed_axioms:a.allowed_axioms,resource_plan:a.resource_plan,
native_decide_used:false,public_files:a.public_files,validation_code:a.code,research_source:a.accepted_research_source,candidate_source_manifest:a.certificate_manifest,
public_ref_changed_by_validator:false,compiled_olean_bytes_reproducible_not_exported:true,toolchain_version:files[OUT+"/toolchain.log"].trim(),compiled_oleans:oleans,
audit_checked_declarations:777,audit_required_theorems:5,whole_public_FiveCube_library_built:true,all22_public_foundations_preserved:true,fresh_root_and_FiveCube_builds:true,accepted_sources_unchanged:true,input_audit:pin(files[OUT+"/input_audit.json"]),
seconds:4,all_managed_children_stopped_before_export:true,unreaped_children:[]};
files[OUT+"/run_receipt.json"]=u.encoded(receipt);
return{format:"HARD24-PUBLIC-VALIDATION-SYNTHETIC-FIXTURE-V1",synthetic_only:true,Lean_executed:false,files,observed:{...b.source,job_status:"completed",job_conclusion:"success"}};
}