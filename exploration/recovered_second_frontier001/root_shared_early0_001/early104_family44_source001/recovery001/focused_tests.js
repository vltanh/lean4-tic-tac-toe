async function testFamily44Recovery(u,api,refs,options){
"use strict";options=options||{};
const tests=[],add=(name,run)=>tests.push({name,run}),copy=v=>u.parse(u.encoded(v));
let context=options.context||null;
function ctx(){if(!context){const fixture=api.makeFixture(refs,u,{}),p=api.packFixture(fixture,u,{});context={fixture,transport:p.transport};}return context;}
const binding=u.parse(refs.source_binding),OUT=binding.output;
const expectation=u.parse(refs.expected_data),VALUES=[44];
function get(name){return u.parse(ctx().transport.captured[OUT+"/"+name]);}
function check(t,rr,observed){return api.receipts(t,u,rr||refs,observed||ctx().fixture.observed);}
function rejected(fn,needle){let message=null;try{fn();}catch(e){message=String(e&&e.message||e);}u.ok(message!==null,"Expected rejection");u.ok(message.includes(needle),"Expected rejection "+needle+"; got "+message);return{rejected:true,needle};}
function edited(name,change){
 const base=ctx().transport,t={...base,filePins:{...base.filePins},captured:{...base.captured}},path=OUT+"/"+name,v=u.parse(t.captured[path]),before=u.encoded(v);
 change(v);const raw=u.encoded(v);u.ok(raw!==before,"Mutation must change bytes");
 t.captured[path]=raw;t.filePins[path]=u.rawMeta(u.bytes(raw));return t;
}
function badFile(name,file,change,needle){add(name,()=>rejected(()=>check(edited(file,change)),needle));}
function badRuntime(name,change,needle,batch=0){badFile(name,"runtime"+String(batch).padStart(3,"0")+".json",change,needle);}
function firstCase(kind){const i=expectation.runtime_batches[0].ordinary_fixture_starts.findIndex(v=>v.counter_case===kind);u.ok(i>=0,"Required fixture kind "+kind);return i;}
const lines=[];for(const dx of [-1,0,1])for(const dy of [-1,0,1])for(const dz of [-1,0,1]){const d=[dx,dy,dz];if(d.find(x=>x!==0)!==1)continue;for(let p=0;p<125;p++){const c=[Math.floor(p/25),Math.floor(p/5)%5,p%5];if(c.some((v,j)=>v+4*d[j]<0||v+4*d[j]>4))continue;lines.push(Array.from({length:5},(_,i)=>(c[0]+i*dx)*25+(c[1]+i*dy)*5+c[2]+i*dz));}}
const won=c=>lines.some(l=>l.every(x=>c.includes(x)));
add("complete_metadata_2_roots_119_rows_22_files",()=>{const r=check(ctx().transport);u.ok(r.sourceCompletionAccepted&&r.H6_roots===2&&r.support_rows===119&&r.pure_bindings===330&&r.original_files===22&&r.default_input_count===43,"Complete fixed Family44 scope");u.ok(r.fixed_O6_30_family_expansion===false&&r.root_reply_policy==="canonical104_XY24","Typed alternate reply policy");return{accepted:true,roots:2,files:22,defaults:43};});
add("empty_log_is_diagnostic",async()=>{const obs={...binding.source,job_status:"completed",job_conclusion:"failure"},d=api.decoder("",u,api.makeSHA),p=api.manifest(d,u,refs,obs),t=await api.stream(d,p,u,api.makeSHA),r=check(t,refs,obs);u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted&&r.verified_files===0,"Empty diagnostic only");return{diagnostic:true,files:0};});
add("failed_job_with_complete_metadata_is_diagnostic",()=>{const r=check({...ctx().transport,sourceJobSuccess:false},refs,{...binding.source,job_status:"completed",job_conclusion:"failure"});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&r.diagnostics.includes("original_job_not_success"),"Failed source diagnostic");return{diagnostic:true};});
add("missing_manifest_is_diagnostic",()=>{const r=check({...ctx().transport,hasManifest:false});u.ok(!r.sourceCompletionAccepted&&r.diagnostics.includes("no_manifest"),"Missing manifest diagnostic");return{diagnostic:true};});
add("missing_original_object_is_diagnostic",()=>{const r=check({...ctx().transport,allFilesHashChecked:false,missingFiles:[OUT+"/runtime000.json"]});u.ok(!r.sourceCompletionAccepted&&r.diagnostics.includes("missing_original_files"),"Missing original diagnostic");return{diagnostic:true};});
add("unreferenced_original_object_is_diagnostic",()=>{const r=check({...ctx().transport,unreferencedObjects:["unreferenced.gz"]});u.ok(!r.sourceCompletionAccepted&&r.diagnostics.includes("unreferenced_original_objects"),"Unreferenced diagnostic");return{diagnostic:true};});
for(const name of ["runtime000.json","certificates000.json"])add("complete_roster_requires_"+name,()=>{const t={...ctx().transport,filePins:{...ctx().transport.filePins},captured:{...ctx().transport.captured}};delete t.filePins[OUT+"/"+name];delete t.captured[OUT+"/"+name];return rejected(()=>check(t),"All22 exact original files");});
badFile("native_actual_geometry_cannot_be_skipped","native.json",v=>v.native.initial_and_pending_actual_geometry_checked=false,"Exact fresh native and Python geometry receipt");
badFile("last_public_batch_identity","certificates000.json",v=>v.batch_id=3,"Exact fresh public batch 0");
badFile("public_witness_tokens_exactly_once","certificates000.json",v=>v.tokens[0]=v.tokens[1],"Exact fresh public batch 0");
badFile("mirrored_public_checks_required","certificates000.json",v=>v.mirrored_certificates_fresh=false,"Exact fresh public batch 0");
for(let j=0;j<1;j++)badRuntime("family_identity_"+VALUES[j],v=>v.family.family_value=45,"Exact runtime family fields and initial transcripts "+VALUES[j],j);
badRuntime("last_runtime_batch_identity",v=>v.batch_id=7,"Exact runtime family fields and initial transcripts 44",0);
badRuntime("pending_actual_OWIN_count",v=>v.pending_actual_OWIN++,"Exact runtime family fields and initial transcripts 44");
badRuntime("mirrored_pending_callback_count",v=>v.mirrored.pending_callbacks++,"Exact mirrored family fields and initial transcripts");
badRuntime("last_family_pure_token",v=>v.pure_full_board_fixtures[0].token--,"Exact row fixture domain token",0);
badRuntime("virtual_OWIN_cannot_replace_full_board_sentinel",v=>v.pure_full_board_fixtures[0].virtual_result="OWIN","Pure family identity and full-board sentinel");
badRuntime("pure_fixture_family_identity",v=>v.pure_full_board_fixtures[0].family_value=61,"Exact row fixture domain family_value");
badRuntime("pure_virtual_book_continues_after_actual_terminal",v=>{const r=v.pure_full_board_fixtures.find(x=>x.ordinary_result==="OWIN");u.ok(!!r,"OWIN pure fixture");r.virtual_steps_after_actual_terminal=0;},"Pure virtual fullplay accounting");
badRuntime("actual_first_O_reply_must_be_in_terminal_board",v=>{const i=firstCase("equal"),q=expectation.runtime_batches[0].ordinary_fixture_starts[i].first_reply,r=v.ordinary_counter_fixtures[i];u.ok(r.final_o.includes(q),"Initial reply present");r.final_o=r.final_o.filter(x=>x!==q);},"Actual final board extends this family's first history");
badRuntime("X_line_cannot_be_hidden_by_O_terminal",v=>{const r=v.ordinary_counter_fixtures[0];r.final_x=[...new Set([...r.final_x,...lines[0]])].sort((a,b)=>a-b);u.ok(won(r.final_x),"Actual X line created");},"Actual final board extends this family's first history");
badRuntime("ordinary_OWIN_requires_actual_O_line",v=>{const i=firstCase("equal"),q=expectation.runtime_batches[0].ordinary_fixture_starts[i].first_reply,r=v.ordinary_counter_fixtures[i];r.final_o=[...new Set([4,30,31,33,62,91,104,q])].sort((a,b)=>a-b);u.ok(!won(r.final_o),"No final O line in mutation");},"Actual ordinary OWIN geometry");
badRuntime("partial_OWIN_board_cannot_be_called_DRAW",v=>{const r=v.ordinary_counter_fixtures[0];u.ok(r.result==="OWIN","Positive is OWIN");r.result="DRAW";},"Full ordinary DRAW geometry");
badRuntime("endpoint_must_adopt_book",v=>v.ordinary_counter_fixtures[firstCase("endpoint")].finite_book_adoptions=0,"Endpoint actually adopts a finite book");
badRuntime("equal_reply_preview_must_be_exercised",v=>v.ordinary_counter_fixtures[firstCase("equal")].max_consecutive_equal_previews=0,"Common reply actually exercised");
badRuntime("unequal_branch_cannot_claim_repeated_preview",v=>v.ordinary_counter_fixtures[firstCase("unequal")].max_consecutive_equal_previews=1,"Endpoint/unequal branch leaves repeated counter");
badRuntime("mirrored_terminal_is_exact_XY_projection",v=>v.mirrored.ordinary_counter_fixtures[0].initial_X8=(v.mirrored.ordinary_counter_fixtures[0].initial_X8+1)%125,"Every family mirrored ordinary fixture is the exact canonical projection");
badRuntime("loaded_repository_modules_must_be_pinned",v=>v.loaded_repository_python.push("unbound/runtime.py"),"All loaded repository modules pinned");
badFile("family_identity_guard_required","guards.json",v=>v.family_identity_checked=false,"Exact33 family/terminal/cache guards");
badFile("all_fifteen_prepublic_mutations_required","guards.json",v=>v.mutations_rejected_before_public_access=14,"Exact33 family/terminal/cache guards");
badFile("all_six_phases_must_succeed","driver_report.json",v=>v.phases[5].returncode=1,"Original phase succeeded");
badFile("children_must_be_reaped","driver_report.json",v=>v.unreaped_children=[1234],"All managed children reaped");
badFile("single_runtime_batch_required","driver_report.json",v=>v.runtime_batches=2,"Driver batch and phase counts");
badFile("aggregate_family_identity_is_bound","verified.json",v=>v.family_runtime_summaries[0].family_value=45,"Exact single-family ordinary general-counter completion receipt");
badFile("aggregate_cannot_claim_whole_opening","verified.json",v=>v.ordinary_opening_complete=true,"Exact single-family ordinary general-counter completion receipt");
badFile("sequential_disposal_required","default_contract.json",v=>v.sequential_closed_family_disposal_checked=false,"Actual explicit/default family/rank/disposal contract");
badFile("real_explicit_constructor_required","default_contract.json",v=>v.real_explicit_constructor_passed=false,"Actual explicit/default family/rank/disposal contract");
badFile("resident_memory_cap_is_unchanged","performance.json",v=>v.rss_kib=245761,"Resident-memory cap");
badFile("default_closure_requires_last_runtime_receipt","default_contract.json",v=>{u.ok(Object.hasOwn(v.proof_inputs,OUT+"/runtime000.json"),"Last runtime premise exists");delete v.proof_inputs[OUT+"/runtime000.json"];},"Actual explicit/default family/rank/disposal contract");
add("original_file_hash_is_rechecked",()=>{const t={...ctx().transport,captured:{...ctx().transport.captured}};t.captured[OUT+"/runtime000.json"]+=" ";return rejected(()=>check(t),"Every complete original file hash");});
badFile("native_first_matching_witness_order_required","native.json",v=>v.native.row_witnesses[4].index++,"Exact fresh native and Python geometry receipt");
badFile("prepared_index_exact_native_witness_bytes","index.json",v=>v.row_witnesses[4].index++,"Independent prepared data index.json");
badFile("one_family_issued_payload_guard_required","guards.json",v=>{const i=v.checks.indexOf("same_family_issued_same_board_payload_rejected");u.ok(i>=0,"One-family guard exists");v.checks[i]="cross_family_same_board_payload_rejected";},"Exact33 family/terminal/cache guards");
badFile("opaque_adoption_total_exactly37","verified.json",v=>v.initial_opaque_adoptions=441,"Exact single-family ordinary general-counter completion receipt");
badRuntime("cached_runtime_claim_must_be_honest",v=>v.strict_rehash_at_every_runtime_callback=true,"Exact runtime family fields and initial transcripts 44");
badRuntime("mirrored_first_reply_transcript_is_bound",v=>v.mirrored.initial_H7_records[0][1]++,"Exact mirrored family fields and initial transcripts");
const roster=tests.map((t,index)=>({index,name:t.name}));
if(options.listOnly)return{format:"EARLY104-FAMILY44-FOCUSED-TEST-ROSTER-V1",tests:roster};
const selected=options.indices||tests.map((_,i)=>i),records=[];
u.ok(Array.isArray(selected)&&new Set(selected).size===selected.length&&selected.every(i=>Number.isInteger(i)&&i>=0&&i<tests.length),"Exact selected test indices");
for(const index of selected){const t=tests[index];try{records.push({index,name:t.name,pass:true,...await t.run()});}catch(e){records.push({index,name:t.name,pass:false,error:String(e&&e.stack||e)});if(options.stopOnFailure!==false)break;}}
return{format:"EARLY104-FAMILY44-FOCUSED-TEST-RESULT-V1",fixture_is_synthetic:true,source_or_native_execution:false,original_outputs_read:false,total_defined:tests.length,selected,executed:records.length,passed:records.filter(r=>r.pass).length,all_passed:records.length===selected.length&&records.every(r=>r.pass),tests:records,coverage:"One-family identity and batch semantics, actual terminal geometry, complete/diagnostic boundaries, constructor cleanup and default closure; inherited full suites not repeated."};
}
