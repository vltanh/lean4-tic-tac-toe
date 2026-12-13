function auditForcedH7FourInputs(u,git,refs){
"use strict";const{ok,same,parse,bytes,rawMeta}=u,eq=(a,b,m)=>ok(same(a,b),m);
const spec=parse(refs.authority),ledger=parse(refs.ledger),expected=parse(refs.expected_data);
const prefix="exploration/recovered_second_frontier001/root_shared_early0_001/forced_h7_finite_source003";
ok(spec.prefix===prefix&&spec.basis==="8fecebefa5ced54f622c5401d68302464b585197","Exact152 basis");
const own=["__init__.py","domains.py","common.py","policy.py","source.py","assemble.py","source_check.cpp","verify.py","driver.py","delivery.py"];
eq(Object.keys(spec.code).sort(),own.map(n=>prefix+"/"+n).sort(),"Ten executable inputs");
eq(spec.scope.literal_indices,[39460,122063,124058,169583],"Exact four roots");
eq(spec.statistics,{roots:4,root_child_bindings:444,finite_nodes:36,callbacks:3932,terminals:3900,pure_terminals:444,OWIN_terminals:3456,max_remaining:2},"Exact census");
eq(spec.expected,{static_inputs:37,initial_inputs:38,prepared_inputs:42,receipt_inputs:48,explicit_default_inputs:49,no_argument_default_inputs:50,successful_phases:8,successful_export_files:24,unique_flat_rows:148},"Exact closure");
ok(Object.keys(spec.files).length===37&&Object.keys(spec.existing_files).length===24&&Object.keys(spec.new_files).length===13,"Static disjoint counts");
for(const name of Object.keys(spec.files)){const p=spec.files[name],raw=refs.files[name];ok(typeof raw==="string","Raw input "+name);eq(rawMeta(bytes(raw)),{bytes:p.bytes,sha256:p.sha256},"Exact input "+name);ok(git.gitBlob(bytes(raw))===p.git_blob,"Git input "+name);
ok(Number(name in spec.existing_files)+Number(name in spec.new_files)===1,"One input category");eq((spec.existing_files[name]??spec.new_files[name]),p,"Exact category pin");}
function replay(raw,edits){for(const e of edits){if(e.pattern){const r=new RegExp(e.pattern,"g");ok((raw.match(r)||[]).length===e.count,"Regex edit count");raw=raw.replace(r,e.new);}else{ok(raw.split(e.old).length-1===e.count,"Literal edit count");raw=raw.split(e.old).join(e.new);}}return raw;}
let edits=0;for(const[name,item]of Object.entries(ledger.files)){const old=refs.baseline_files[name],p=item.baseline;eq(rawMeta(bytes(old)),{bytes:p.bytes,sha256:p.sha256},"Baseline "+name);ok(git.gitBlob(bytes(old))===p.git_blob,"BaselineGit");eq(replay(old,item.edits),refs.files[prefix+"/"+name],"Exact code edits "+name);edits+=item.edits.length;}
eq(replay(refs.baseline_workflow,ledger.workflow.edits),refs.workflow,"Exact workflow edits");
eq(rawMeta(bytes(refs.workflow)),{bytes:ledger.workflow.current.bytes,sha256:ledger.workflow.current.sha256},"Workflow pin");
eq(replay(refs.baseline_derive_data,ledger.derive_data.edits),refs.derive_data,"Exact data helper edits");
const now=n=>refs.files[prefix+"/"+n],old=n=>refs.baseline_files[n];
eq(now("policy.py"),old("policy.py"),"Finite policy walker unchanged");
eq(now("__init__.py"),old("__init__.py"),"Initializer unchanged");
eq(now("source.py").slice(now("source.py").indexOf("    def _public(self):")),old("source.py").slice(old("source.py").indexOf("    def _public(self):")),"Issued seal and ordinary runtime methods unchanged");
const section=(s,start,end)=>s.slice(s.indexOf(start),s.indexOf(end,s.indexOf(start)));
eq(section(now("verify.py"),"def public_root(","def native("),section(old("verify.py"),"def public_root(","def native("),"Public every-leaf check unchanged");
eq(now("driver.py").slice(0,now("driver.py").indexOf("def run(")),old("driver.py").slice(0,old("driver.py").indexOf("def run(")),"Managed-process/signal helpers unchanged");
eq(now("delivery.py").slice(now("delivery.py").indexOf("def raw_meta(")),old("delivery.py").slice(old("delivery.py").indexOf("def raw_meta(")),"Exporter functions unchanged");
eq(section(now("source_check.cpp"),"static void matching(","int main("),section(old("source_check.cpp"),"static void matching(","int main("),"Independent native matching/walker unchanged");
const data=eval("("+refs.derive_data+")")(refs.files[spec.candidate_input.path],refs.authority,u);
eq(data.pins,expected.pins,"Expected data pins");eq(data.statistics,spec.statistics,"Derived data statistics");
ok(refs.workflow.includes(rawMeta(bytes(refs.authority)).sha256),"Workflow authority binding");
const phases=["assemble","native",...spec.scope.literal_indices.map(i=>"public-"+i),"runtime","aggregate"];eq(data.phase_names,phases,"Exact eight phases");
return{format:"FORCED-H7-FOUR-INPUT-AUDIT-V1",basis:spec.basis,raw_inputs_checked:37,existing_raw_inputs:24,new_raw_inputs:13,code_edit_operations:edits,workflow_edit_operations:ledger.workflow.edits.length,all_literal_edits_reproduced:true,issued_state_and_ordinary_runtime_methods_unchanged:true,public_leaf_checker_unchanged:true,managed_process_helpers_unchanged:true,exporter_functions_unchanged:true,native_matching_and_walker_unchanged:true,expected_data_pins:data.pins,expected_closure:spec.expected,source_execution_claimed:false,complete_source:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}
