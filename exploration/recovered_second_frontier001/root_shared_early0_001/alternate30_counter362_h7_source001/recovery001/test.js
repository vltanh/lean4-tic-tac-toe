async function testCounter362Recovery(u,makeSHA,m,refs,options){
"use strict";options=options||{};
const copy=x=>u.parse(u.encoded(x)),binding=u.parse(refs.source_binding),P=binding.output.split("/runs/")[0],OUT=binding.output;
const observed={...binding.source,job_status:"completed",job_conclusion:"success"};
const fixture=m.fixture(u,refs),framed=m.frame(u,fixture),base=framed.transport,tests=[];
const add=(name,kind,fn)=>tests.push({name,kind,fn});
function accept(t=base,r=refs,o=observed){const v=m.consumer(t,u,r,o);u.ok(v.status==="ACCEPT_COMPLETE_PRODUCER_LITERAL_ORDINARY_H7_SOURCE"&&v.sourceCompletionAccepted===true,"Complete fixture acceptance");return v;}
function diagnostic(t,r=refs,o=observed){const v=m.consumer(t,u,r,o);u.ok(v.status==="DIAGNOSTIC_ONLY"&&v.sourceCompletionAccepted===false,"Diagnostic-only result");}
async function roundtrip(log){const d=m.decode(log,u,makeSHA),p=m.manifest(d,u,refs,observed);return m.stream(d,p,u,makeSHA);}
function edited(name,change){const f=m.fixture(u,refs,(n,value)=>{if(n===name)change(value);return value;});return m.frame(u,f).transport;}
function editedRaw(name,change){const f=m.fixture(u,refs,(n,value)=>n===name?change(value):value);return m.frame(u,f).transport;}
add("complete17-file round trip","accept",async()=>{const t=await roundtrip(framed.log);const v=accept(t);u.ok(Object.keys(v.accepted_default_proof_inputs).length===41,"Full default closure");});
add("empty log diagnostic","diagnostic",async()=>diagnostic(await roundtrip("")));
add("object-only log diagnostic","diagnostic",async()=>diagnostic(await roundtrip(framed.objectLog)));
add("complete header without objects","diagnostic",async()=>diagnostic(await roundtrip(framed.manifestLog)));
add("partial export without complete documents","diagnostic",async()=>{const f=m.frame(u,fixture,{complete:false,omit:[OUT+"/verified.json",OUT+"/default_contract.json",P+"/complete.json"]});diagnostic(await roundtrip(f.log));});
add("missing one gzip object","diagnostic",async()=>{const d=m.decode(framed.log,u,makeSHA);delete d.objects[Object.keys(d.objects)[0]];const p=m.manifest(d,u,refs,observed);diagnostic(await m.stream(d,p,u,makeSHA));});
add("wrong observed job","reject",()=>accept(base,refs,{...observed,job_id:observed.job_id+1}));
add("string binding IDs","reject",()=>{const r={...refs},b=copy(binding);b.source.run_id=String(b.source.run_id);r.source_binding=u.encoded(b);accept(base,r);});
add("post-output binding forbidden","reject",()=>{const r={...refs},b=copy(binding);b.source_outputs_read=true;r.source_binding=u.encoded(b);accept(base,r);});
add("failed original job cannot complete","reject",()=>{const t=copy(base);t.sourceJobSuccess=false;accept(t,refs,{...observed,job_conclusion:"failure"});});

add("changed authority bytes","reject",()=>accept(base,{...refs,authority:refs.authority+" "}));
add("changed candidate bytes","reject",()=>accept(base,{...refs,candidates:refs.candidates+" "}));
add("changed expected-data bytes","reject",()=>accept(base,{...refs,expected_data:refs.expected_data+" "}));
add("orphan object on complete transport","reject",()=>{const t=copy(base);t.unreferencedObjects=["objects/"+("0".repeat(64))+".gz"];accept(t);});
add("captured bytes hash mismatch","reject",()=>{const t=copy(base);t.captured[OUT+"/runtime.json"]+=" ";accept(t);});
add("wrong raw part pin closure","reject",()=>{const t=copy(base);delete t.objectSummary.raw_part_pins[Object.keys(t.objectSummary.raw_part_pins)[0]];accept(t);});
add("fabricated binary capture","reject",()=>{const t=copy(base);t.binaryBase64[OUT+"/source.txt"]="AA==";accept(t);});
add("rehash changed literal H7 binding","reject",()=>accept(edited("index.json",v=>v.bindings[0].index++)));
add("rehash changed H8 mapping","reject",()=>accept(edited("index.json",v=>v.bindings[0].H8_index++)));
add("rehash changed policy stream","reject",()=>accept(editedRaw("policies.jsonl",v=>v.replace("20","21"))));
add("rehash changed normalized native input","reject",()=>accept(editedRaw("source.txt",v=>v+"0\n")));
add("rehash source initial closure missing premise","reject",()=>accept(edited("source.json",v=>delete v.proof_inputs[Object.keys(v.proof_inputs)[0]])));
add("rehash native missed matching","reject",()=>accept(edited("native.json",v=>v.native.fresh_actual_matchings=361)));
add("rehash native false earlier-win claim","reject",()=>accept(edited("native.json",v=>v.native.all_actual_X8_nonwinning=false)));
add("rehash native OWIN count","reject",()=>accept(edited("native.json",v=>v.native.actual_OWIN_deviations=39819)));
add("rehash public certificate shortfall","reject",()=>accept(edited("certificates.json",v=>v.pure_actual_checks=361)));
add("rehash candidate validity inherited","reject",()=>accept(edited("certificates.json",v=>v.candidate_validity_inherited=true)));
add("rehash runtime missing callback","reject",()=>accept(edited("runtime.json",v=>v.counter_callbacks=40181)));
add("rehash runtime callback digest","reject",()=>accept(edited("runtime.json",v=>v.callback_sha256="0".repeat(64))));
add("rehash opaque payload count","reject",()=>accept(edited("runtime.json",v=>v.opaque_public_payloads=361)));

add("rehash mutation guard omitted","reject",()=>accept(edited("runtime.json",v=>v.issued_state_mutations_rejected=false)));
add("rehash parent authentication hook omitted","reject",()=>accept(edited("runtime.json",v=>v.authenticated_parent_hook_checked=false)));
add("rehash unbound loaded module","reject",()=>accept(edited("runtime.json",v=>v.loaded_repository_python.push("unbound.py"))));
add("rehash premature ordinary draw fixture","reject",()=>accept(edited("runtime.json",v=>{v.virtual_full_board_plays[0].ordinary_pure_steps=54;v.virtual_full_board_plays[0].virtual_steps_after_ordinary_terminal=1;})));
add("rehash OWIN fixture claimed full55 ordinary steps","reject",()=>accept(edited("runtime.json",v=>{v.virtual_full_board_plays[1].ordinary_pure_steps=55;v.virtual_full_board_plays[1].virtual_steps_after_ordinary_terminal=0;})));
add("rehash wrong fixture source","reject",()=>accept(edited("runtime.json",v=>v.virtual_full_board_plays[0].source_index++)));
add("rehash proof closure shortfall","reject",()=>accept(edited("verified.json",v=>delete v.proof_inputs[Object.keys(v.proof_inputs)[0]])));
add("rehash broad completion overclaim","reject",()=>accept(edited("verified.json",v=>v.whole_H7_frame_complete=true)));
add("rehash default verified pin","reject",()=>accept(edited("complete.json",v=>v.verified.sha256="0".repeat(64))));
add("rehash default closure missing input","reject",()=>accept(edited("default_contract.json",v=>delete v.proof_inputs[Object.keys(v.proof_inputs)[0]])));
add("rehash actual default constructor omitted","reject",()=>accept(edited("default_contract.json",v=>v.real_no_argument_constructor_passed=false)));
add("rehash excess verification time","reject",()=>accept(edited("performance.json",v=>v.seconds=1801)));
add("rehash un-reaped child","reject",()=>accept(edited("driver_report.json",v=>v.unreaped_children=[123])));
add("rehash wrong process command","reject",()=>accept(edited("driver_report.json",v=>v.phases[1].argv[5]="0".repeat(64))));
add("rehash failed verification process","reject",()=>accept(edited("driver_report.json",v=>v.phases[1].returncode=1)));
add("rehash truncated verification marker","reject",()=>accept(editedRaw("verify.log",v=>v.slice(0,-2))));
add("transport bad chunk sequence","reject",()=>m.decode(framed.log.replace("_CHUNK 0 ","_CHUNK 1 "),u,makeSHA));
add("transport wrong gzip CRC","reject",async()=>{const d=m.decode(framed.log,u,makeSHA),p=m.manifest(d,u,refs,observed),key=Object.keys(d.objects)[0],o=d.objects[key],packed=u.b64decode(o.compressedBase64);packed[packed.length-8]^=1;o.compressedBase64=u.b64encode(packed);o.gzip=u.rawMeta(packed);await m.stream(d,p,u,makeSHA);});
add("transport oversized part rejected before inflate","reject",async()=>{const d=m.decode(framed.log,u,makeSHA),p=m.manifest(d,u,refs,observed),key=Object.keys(d.objects)[0],o=d.objects[key];o.raw.bytes=1048577;await m.stream(d,p,u,makeSHA);});
const start=options.start||0,end=options.end===undefined?tests.length:Math.min(options.end,tests.length),results=[];
u.ok(Number.isInteger(start)&&start>=0&&start<=end,"Test slice");
for(let i=start;i<end;i++){
 const test=tests[i];let rejected=false,message=null;
 try{await test.fn();}catch(error){rejected=true;message=String(error.message||error);}
 const pass=test.kind==="reject"?rejected:!rejected;
 results.push({index:i,name:test.name,expected:test.kind,pass,error:message});
 if(options.progress)await options.progress(results[results.length-1]);
}
return{format:"ALTERNATE30-COUNTER362-SYNTHETIC-RECOVERY-TESTS-V1",total_cases:tests.length,range:[start,end],passed:results.filter(v=>v.pass).length,failed:results.filter(v=>!v.pass).length,results,
fixture:{files:17,raw_bytes:framed.manifest.total_raw_bytes,log:u.rawMeta(u.bytes(framed.log)),default_inputs:41,actual_X8_interfaces:40182},
synthetic_only:true,actual_source_outputs_read:false,Python_or_native_execution:false};
}
