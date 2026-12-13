function replayHard24Lean002Port(u,refs){
"use strict";
const l=u.parse(refs.ledger);
function apply(raw,items){for(const e of items){const n=raw.split(e.before).length-1;u.ok(n===(e.count||1),"Exact hunk cardinality "+e.label);raw=raw.split(e.before).join(e.after);}return raw;}
u.ok(apply(refs.old_runner,l.runner)===refs.runner,"Exact13 runner edits");
u.ok(apply(refs.old_workflow,l.workflow)===refs.workflow,"Exact3 workflow edits");
u.ok(apply(refs.old_consumer,l.consumer)===refs.consumer,"Exact7 consumer hunks");
const a=u.parse(refs.authority),b=u.parse(refs.old_authority),old=b.prefix,P=a.prefix;
u.ok(P===old.replace(/lean001$/,"lean002"),"Additive namespace");
const expected=JSON.parse(JSON.stringify(b));
expected.prefix=P;expected.code=Object.fromEntries(Object.entries(expected.code).map(([k,v])=>[k.replace(old,P),v]));
expected.files=Object.fromEntries(Object.entries(expected.files).map(([k,v])=>[k.replace(old,P),v]));
expected.new_files=expected.new_files.map(k=>k.replace(old,P));expected.candidate.path=expected.candidate.path.replace(old,P);expected.bindings.path=expected.bindings.path.replace(old,P);
const raw=u.bytes(refs.runner),newPin=a.code[P+"/runner.py"];u.ok(u.same(u.rawMeta(raw),u.pin(newPin)),"New runner authority pin");
expected.code[P+"/runner.py"]=newPin;expected.files[P+"/runner.py"]=newPin;
expected.resource_plan.compiler_address_space_bytes_per_process=8589934592;
expected.resource_plan.toolchain_address_space_bytes_per_process=8589934592;
expected.resource_plan.thread_environment={LEAN_NUM_THREADS:"1",LEAN_STACK_SIZE_KB:"65536",LEAN_MAIN_USE_THREAD:"1"};
expected.resource_plan.version_probe_argv=["lean","-j1","-s65536","--version"];
expected.resource_plan.audit_argv=["lake","env","lean","-j1","-s65536","scripts/AuditHard131268Early24.lean"];
expected.resource_plan.peak_group_virtual_bytes_is_observed_not_limited=true;
expected.resource_plan.compiler_worker_default="Lake task manager requests one worker; compiler shell defaults may remain hardware concurrency. Per-process address space and group resident watchdogs remain explicit.";
expected.retry_provenance={previous_authority:{git_blob:"7e8f4ddb161ccd3afe91b6cbbde2f53f6270fabf",bytes:14741,sha256:"36a911bcc6c350564bbf7531afcd621f302cbc178a8968a5d9a09eb00af15d75"},failed_runs:[49133922685,49137519006],both_failed_before_generation:true,proof_generator_auditor_and_values_unchanged:true};
u.ok(u.same(a,expected),"Exact authority derivation");
u.ok(Object.keys(a.files).length===34&&a.existing_files.length===29&&a.new_files.length===5,"Exact34 input census");
return{format:"HARD24-LEAN002-PORT-REPLAY-V1",runner_hunks:13,workflow_hunks:3,consumer_hunks:7,
 proof_inputs:34,unchanged_existing:29,identical_copied_proof_and_data:4,only_changed_proof_input:"runner.py",
 generator_and_theorem_templates_unchanged:true,proof_scope_unchanged:true,Lean_executed:false};
}