function runAdditional341RecoveryTests(create,u,fixture,gzip,range){
"use strict";
range=range||[0,Infinity];
const api=create(u),f=fixture,results=[],clone=x=>JSON.parse(JSON.stringify(x)),edit=(m,n,fn)=>{const v=u.parse(m[n]);fn(v);m[n]=u.encoded(v);};
let ordinal=0;const selected=()=>{const i=ordinal++;return i>=range[0]&&i<range[1];};
const accept=(name,fn,predicate)=>{if(!selected())return;let result;try{result=fn();u.ok(predicate(result),"Wrong accepted state");results.push({name,result:"PASS"});}catch(e){throw Error(name+": "+e.message);}};
const reject=(name,fn)=>{if(!selected())return;let stopped=false;try{fn();}catch(_){stopped=true;}u.ok(stopped,"Malformed value accepted: "+name);results.push({name,result:"PASS"});};
const check=(t,refs=f.refs,observed=f.observed)=>api.checkAdditional341H6Recovery(t,refs,observed);
const completed=r=>r.status==="ACCEPT_COMPLETE_PRODUCER_H6_CONTROLLER"&&r.default_inputs===55&&r.starts===341&&r.interfaces===38533;
const diagnostic=r=>r.status==="DIAGNOSTIC_ONLY"&&r.sourceCompletionAccepted===false;
function changed(name,mutate){reject(name,()=>{const m={...f.rawFiles};mutate(m);return check(f.pack(f.rebind(m)));});}
accept("complete synthetic receipt",()=>check(f.transport),completed);
reject("changed authority bytes",()=>check(f.transport,{...f.refs,authority:f.refs.authority+"\n"}));
reject("wrong original job",()=>check(f.transport,f.refs,{...f.observed,job_id:3}));
reject("post-output binding",()=>{const b=u.parse(f.refs.source_binding);b.source_outputs_read=true;return check(f.transport,{...f.refs,source_binding:u.encoded(b)});});
reject("captured byte mismatch",()=>{const t=clone(f.transport);t.captured[f.O+"/runtime.json"]+=" ";return check(t);});
reject("missing complete member",()=>{const m={...f.rawFiles};delete m[f.O+"/verify.log"];return check(f.pack(m));});
reject("orphan member",()=>check(f.pack({...f.rawFiles,[f.O+"/extra.json"]:"{}\n"})));
reject("unrecovered object",()=>{const t=clone(f.transport);t.unreferencedObjects=["orphan"];return check(t);});
changed("rehash wrong handoff digest",m=>{for(const n of [f.O+"/runtime.json",f.P+"/verified.json"])edit(m,n,v=>v.handoff_sha256="0".repeat(64));});
changed("rehash wrong interface count",m=>{for(const n of [f.O+"/runtime.json",f.P+"/verified.json"])edit(m,n,v=>v.runtime_X7_interfaces=38532);});
changed("rehash incorrect geometry",m=>edit(m,f.O+"/geometry.json",v=>v.admitted_indices[0]++));
changed("unbound loaded repository module",m=>edit(m,f.O+"/runtime.json",v=>v.loaded_repository_python.push("unbound.py")));
changed("false mutation guard",m=>{for(const n of [f.O+"/runtime.json",f.P+"/verified.json"])edit(m,n,v=>v.mutated_payload_rejected=false);});
changed("premature ordinary DRAW",m=>{for(const n of [f.O+"/runtime.json",f.P+"/verified.json"])edit(m,n,v=>{v.ordinary_fixtures[0].result="DRAW";v.ordinary_fixtures[0].calls=56;});});
changed("first-interface OWIN contradiction",m=>{for(const n of [f.O+"/runtime.json",f.P+"/verified.json"])edit(m,n,v=>v.ordinary_fixtures[1].calls=1);});
changed("fixture public payload count",m=>edit(m,f.O+"/runtime.json",v=>v.fixture_opaque_public_payloads++));
changed("wrong fixture root",m=>{for(const n of [f.O+"/runtime.json",f.P+"/verified.json"])edit(m,n,v=>v.ordinary_fixtures[0].H6_index++);});
reject("missing default premise",()=>{const m={...f.rawFiles};edit(m,f.O+"/default_contract.json",v=>delete v.proof_inputs[f.P+"/source.py"]);return check(f.pack(m));});
changed("wrong child proof boundary",m=>edit(m,f.P+"/verified.json",v=>delete v.completed_child_inputs[Object.keys(v.completed_child_inputs)[0]]));
changed("failed gate returncode",m=>edit(m,f.O+"/driver_report.json",v=>v.phases[0].returncode=1));
changed("unreaped child",m=>edit(m,f.O+"/driver_report.json",v=>v.unreaped_children.push(123)));
changed("RSS excess",m=>edit(m,f.O+"/driver_report.json",v=>v.phases[0].peak_process_group_rss_kib=245761));
changed("missing signal regression",m=>edit(m,f.O+"/termination_preflight.json",v=>v.registration=false));
changed("unexpected source reply field",m=>edit(m,f.P+"/verified.json",v=>v.extra=true));
changed("wrong verifier success log",m=>m[f.O+"/verify.log"]="{}\n");
accept("failed original job diagnostic",()=>{const t=clone(f.transport);t.sourceJobSuccess=false;return check(t,f.refs,{...f.observed,job_conclusion:"failure"});},diagnostic);
accept("partial receipt diagnostic",()=>{const m={...f.rawFiles};delete m[f.P+"/verified.json"];return check(f.pack(m,false,{type:"AssertionError",message:"synthetic partial"}));},diagnostic);
function encode(t,options={}){
 const members=Object.fromEntries(Object.entries(t.captured).map(([n,r])=>[n,{...u.rawMeta(u.bytes(r)),base64:u.b64encode(u.bytes(r))}]));
 const bundle={format:"ALTERNATE30-DIRECT341-H6-EXPORT-BUNDLE-V1",manifest:t.manifest.value,members},raw=u.bytes(u.encoded(bundle));
 const packed=gzip(raw),header={format:"ALTERNATE30-DIRECT341-H6-EXPORT-LOG-V1",gzip:u.rawMeta(packed),raw:u.rawMeta(raw),members:Object.keys(members).length,member_bytes:Object.values(members).reduce((n,p)=>n+p.bytes,0),chunk_characters:8192,complete_local_H6_controller:t.manifest.value.complete_local_H6_controller};
 if(options.mutateHeader)options.mutateHeader(header,packed);
 const b64=u.b64encode(packed),lines=["DIRECT341_H6_BEGIN "+u.encoded(header).trimEnd()];
 for(let i=0;i<b64.length;i+=8192)lines.push("DIRECT341_H6_CHUNK "+(i/8192)+" "+b64.slice(i,i+8192));
 lines.push("DIRECT341_H6_END "+header.gzip.sha256);return lines.join("\n")+"\n";
}
const log=encode(f.transport);
accept("stored-gzip byte decoder and receipt",()=>check(api.decodeAdditional341H6Log(log,f.refs,f.observed)),completed);
accept("no envelope diagnostic",()=>check(api.decodeAdditional341H6Log("source failed before export\n",f.refs,f.observed)),diagnostic);
reject("duplicated envelope",()=>api.decodeAdditional341H6Log(log+log,f.refs,f.observed));
reject("wrong chunk ordinal",()=>api.decodeAdditional341H6Log(log.replace("DIRECT341_H6_CHUNK 0 ","DIRECT341_H6_CHUNK 1 "),f.refs,f.observed));
reject("missing envelope end",()=>api.decodeAdditional341H6Log(log.slice(0,log.lastIndexOf("DIRECT341_H6_END")),f.refs,f.observed));
reject("raw inflation bound",()=>api.decodeAdditional341H6Log(encode(f.transport,{mutateHeader:h=>h.raw.bytes=6*1024*1024+1}),f.refs,f.observed));
reject("ISIZE mismatch before inflate",()=>api.decodeAdditional341H6Log(encode(f.transport,{mutateHeader:(h,p)=>{p[p.length-1]=127;h.gzip=u.rawMeta(p);}}),f.refs,f.observed));
reject("gzip CRC mismatch",()=>api.decodeAdditional341H6Log(encode(f.transport,{mutateHeader:(h,p)=>{p[p.length-8]^=1;h.gzip=u.rawMeta(p);}}),f.refs,f.observed));
reject("partial global default leak",()=>api.decodeAdditional341H6Log(encode(f.pack(f.rawFiles,false,{type:"Error",message:"partial"})),f.refs,f.observed));
reject("manifest/member union mismatch",()=>{const t=clone(f.transport);delete t.manifest.value.files[f.O+"/runtime.json"];return api.decodeAdditional341H6Log(encode(t),f.refs,f.observed);});
reject("duplicate source binding key",()=>{const raw=f.refs.source_binding.replace('{"authority":','{"source_outputs_read":false,"authority":');return api.decodeAdditional341H6Log(log,{...f.refs,source_binding:raw},f.observed);});

reject("string source run ID",()=>{const b=u.parse(f.refs.source_binding);b.source.run_id=String(b.source.run_id);return check(f.transport,{...f.refs,source_binding:u.encoded(b)});});
reject("changed accepted child reference",()=>check(f.transport,{...f.refs,child_accepted:f.refs.child_accepted+" "}));
reject("changed literal mask document",()=>check(f.transport,{...f.refs,mask_document:f.refs.mask_document+" "}));
changed("rehash wrong child multiplicity",m=>edit(m,f.O+"/geometry.json",v=>v.child_multiplicity["1"]++));
changed("rehash fabricated forced interface",m=>edit(m,f.O+"/runtime.json",v=>v.forced_interfaces.push([154,2,1,20])));
changed("false authenticated parent bridge",m=>{for(const n of [f.O+"/runtime.json",f.P+"/verified.json"])edit(m,n,v=>v.authenticated_parent_bridge_checked=false);});
changed("false actual X win guard",m=>{for(const n of [f.O+"/runtime.json",f.P+"/verified.json"])edit(m,n,v=>v.actual_X_win_rejected_before_child_reply=false);});
changed("wrong inherited child replay claim",m=>edit(m,f.P+"/verified.json",v=>v.child_certificates_replayed=true));
changed("mismatched fixture digest",m=>edit(m,f.P+"/verified.json",v=>v.fixture_step_sha256="b".repeat(64)));
changed("wrong outside-domain rejection count",m=>{for(const n of [f.O+"/runtime.json",f.P+"/verified.json"])edit(m,n,v=>v.runtime_outside_domain_rejections=6213);});
changed("too many opaque source payloads",m=>edit(m,f.O+"/runtime.json",v=>v.source_opaque_public_payloads++));
changed("missing default handoff test",m=>edit(m,f.O+"/default_contract.json",v=>v.handoffs_checked=0));
changed("process wall-time excess",m=>edit(m,f.O+"/driver_report.json",v=>v.phases[0].seconds=1891));
accept("empty original log diagnostic",()=>check(api.decodeAdditional341H6Log("",f.refs,f.observed)),diagnostic);
accept("incomplete file authentication diagnostic",()=>{const t=clone(f.transport);t.allFilesHashChecked=false;return check(t);},diagnostic);

return {format:"ALTERNATE30-DIRECT341-H6-BLIND-RECOVERY-SYNTHETIC-TESTS-V1",synthetic_only:true,source_outputs_read:false,native_or_Python_replayed:false,passed:results.length,failed:0,total_defined:ordinal,range:[range[0],Number.isFinite(range[1])?range[1]:null],cases:results};
}
