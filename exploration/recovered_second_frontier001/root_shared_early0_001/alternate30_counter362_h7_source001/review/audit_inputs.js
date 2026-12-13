function auditCounter362Inputs(u,git,refs){
"use strict";const{ok,same,parse,encoded,bytes,rawMeta}=u,eq=(a,b,m)=>ok(same(a,b),m);
function exact(raw,p,label){eq(rawMeta(bytes(raw)),{bytes:p.bytes,sha256:p.sha256},label+" bytes");ok(git.gitBlob(bytes(raw))===p.git_blob,label+" Git");}
const authority=parse(refs.authority),prefix=authority.prefix;
ok(authority.format==="ALTERNATE30-COUNTER362-AUTHORITY-V1","Authority format");
ok(authority.basis==="85a53f0bb3f97197909ee12deae7305c50e7d26e"&&authority.basis_tree==="78ff874a770f9a1025a7593226248076542308f2","Immutable150 basis");
const own=["__init__.py","domains.py","common.py","policy.py","source.py","assemble.py","source_check.cpp","verify.py","driver.py","delivery.py"];
eq(Object.keys(authority.code).sort(),own.map(n=>prefix+"/"+n).sort(),"Ten executable files");
const existing=Object.keys(authority.existing_files),fresh=Object.keys(authority.new_files),all=Object.keys(authority.files);
ok(existing.length===20&&fresh.length===11&&all.length===31&&!existing.some(p=>fresh.includes(p)),"Exact partition");
eq([...existing,...fresh].sort(),all.sort(),"Input union");eq(Object.keys(refs.inputs).sort(),all.sort(),"Complete raw inputs");
for(const[path,pin]of Object.entries(authority.files))exact(refs.inputs[path],pin,path);
for(const [kind,count]of [["code",10],["runtime_inputs",18],["native_inputs",2]]){ok(Object.keys(authority[kind]).length===count,kind+" count");for(const[path,pin]of Object.entries(authority[kind]))eq(pin,authority.files[path],kind+" binding");}
const cp=authority.candidate_input;eq(authority.files[cp.path],{bytes:cp.bytes,sha256:cp.sha256,git_blob:cp.git_blob},"Candidate union");
ok(cp.path===prefix+"/seeds/candidates.json"&&cp.git_blob==="059365f55cdaa7e1a64b61400a3188b1c6e7d2ec","Candidate pin");
ok(authority.candidate_inputs_supply_no_validity===true,"No candidate validity");
for(const f of ["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(authority[f]===false,f);
eq(authority.expected_closures,{static:31,initial:32,prepared:36,receipt:39,default:41},"Closures");
ok(authority.complete_export_files===17,"Complete export count");
const source=refs.inputs[prefix+"/source.py"],common=refs.inputs[prefix+"/common.py"],domains=refs.inputs[prefix+"/domains.py"],native=refs.inputs[prefix+"/source_check.cpp"],gate=refs.inputs[prefix+"/verify.py"],driver=refs.inputs[prefix+"/driver.py"],delivery=refs.inputs[prefix+"/delivery.py"];
const oldCommon=refs.baselines.finite_common,oldSource=refs.baselines.finite_source,oldDriver=refs.baselines.cold_driver,oldDelivery=refs.baselines.cold_delivery;
function section(text,start,end){const a=text.indexOf(start),b=text.indexOf(end,a);ok(a>=0&&b>a,"Section markers");return text.slice(a,b);}
const publicNew=section(common,"def public(spec,pins):","def data_inputs(").replaceAll("_alternate30_counter362_pinned_pure_primitives_v1","_forced_h7_pinned_pure_primitives_v1");
const publicOld=section(oldCommon,"def public(spec,pins):","def data_inputs(");
eq(publicNew.trim(),publicOld.trim(),"Frozen public primitive hook");
for(const [start,end]of [["class Termination", "def phase("]])eq(section(driver,start,end).replaceAll("ALTERNATE30_COUNTER362","ALTERNATE30_DIRECT_H7"),section(oldDriver,start,end),"Managed process and signal helpers");
eq(section(source,"    @staticmethod\n    def _fingerprint","    def _check_state"),section(oldSource,"    @staticmethod\n    def _fingerprint","    def _check_state"),"Issued payload fingerprint and identity");
ok(source.includes('assert type(state.x) is frozenset and type(state.o) is frozenset')&&source.includes('assert type(state.remaining) is int and type(state.kind) is str'),"Strict issued state types");
ok(!section(source,"    def _open(","    def _public(").includes("self._public()"),"Deferred public construction");
const c=parse(refs.inputs[cp.path]),indices=c.targets.map(e=>e.H7_index),h8=c.targets.map(e=>e.H8_index);
function literal(name){const m=domains.match(new RegExp("^"+name+"=\\(([^)]*)\\)","m"));ok(m,"Literal "+name);return m[1].split(",").filter(Boolean).map(Number);}
eq(literal("INDICES"),indices,"Python H7 literal");eq(literal("H8_INDICES"),h8,"Python H8 literal");
const nm=native.match(/selected_indices=\{([^}]*)\}/);ok(nm,"Native literal");eq(nm[1].split(",").map(Number),indices,"Independent native domain literal");
ok(gate.includes('assert counts["counter_callbacks"]==40182 and counts["OWIN_deviations"]==39820')&&gate.includes('assert steps==55')&&gate.includes('assert len(plays)==70'),"Full semantic gate cardinalities");
ok(gate.includes('assert attempts==[]')&&gate.includes('"mutations_rejected_before_public_access":5'),"Pre-public mutation checks");
ok(driver.includes("deadline=started+2100")&&driver.includes("240,out,deadline,observation")&&driver.includes("1800,out,deadline,observation"),"Bounded two-process gate");
ok(delivery.includes('"max_files":20')&&delivery.includes('"max_file_bytes":2<<20')&&delivery.includes('"max_raw_bytes":8<<20')&&delivery.includes('"max_objects":32')&&delivery.includes('"max_gzip_bytes":4<<20')&&delivery.includes('"max_stdout_bytes":6<<20'),"Bounded export");
ok(delivery.includes("assert set(paths)==expected and len(paths)==17"),"Exact complete file set");
ok(refs.workflow.includes("AUTHORITY_SHA256: "+rawMeta(bytes(refs.authority)).sha256)&&refs.workflow.includes('assert spec["basis"]=="'+authority.basis+'"'),"Workflow authority and basis binding");
ok(!refs.workflow.includes("/ordinary.py")&&refs.workflow.includes("timeout-minutes: 50")&&refs.workflow.includes("2160s python3"),"Constrained workflow");
const data=["source.json","index.json","policies.jsonl","source.txt"],results=["native.json","certificates.json","runtime.json"],other=["verified.json","performance.json","default_contract.json","driver_report.json","termination_preflight.json","selection.json","assembly.json","assemble.log","verify.log"];
const outputFiles=[...data,...results,...other].sort();ok(outputFiles.length===16,"Sixteen run outputs plus global descriptor");
return{format:"ALTERNATE30-COUNTER362-INPUT-AUDIT-V1",pass:true,static_inputs:31,existing_at_basis:20,new_files:11,executables:10,
closures:authority.expected_closures,complete_export_files:17,output_files:outputFiles,global_descriptor:prefix+"/complete.json",
selected_H7:362,actual_X8_interfaces:40182,actual_OWIN_deviations:39820,pure_handoffs:362,selected_supports:70,
single_public_runtime_batch:true,managed_process_helpers_unchanged:true,public_primitive_hook_unchanged_except_alias:true,
issued_fingerprint_and_identity_unchanged:true,strict_state_types_added:true,constructor_public_loading_deferred:true,
limits:{assemble_seconds:240,verify_seconds:1800,overall_seconds:2100,workflow_gate_seconds:2160,max_files:20,max_raw_bytes:8<<20,max_stdout_bytes:6<<20},
python_or_native_execution:false,candidate_validity_adopted:false,complete_source:false};
}