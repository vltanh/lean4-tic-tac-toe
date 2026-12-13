function testHard24PublicValidationReceiver(u,git,makeSHA,decode,check,makeFixture,makePacket,gzip,refs){
"use strict";
const tests=[],clone=x=>JSON.parse(JSON.stringify(x)),base=makeFixture(u,refs),B=u.parse(refs.source_binding),OUT=B.output;
const record=(name,fn,expected="reject")=>{let value,error;try{value=fn();}catch(e){error=String(e.message||e);}
 const passed=expected==="reject"?!!error:!error&&value.status===expected;
 tests.push({name,passed,expected,...(error?{error}:{})});u.ok(passed,"Public validation receiver test "+name+" "+(error||value?.status||""));return value;};
const run=(f=base,r=refs,observed=f.observed)=>check(decode(makePacket(f,u,r,gzip).log,u,makeSHA),u,git,r,observed);
const change=(name,fn)=>{const f=clone(base),p=OUT+"/"+name,v=u.parse(f.files[p]);fn(v,f);f.files[p]=u.encoded(v);return f;};
const receipt=fn=>change("run_receipt.json",fn);
const alteredRefs=fn=>{const r=clone(refs),a=u.parse(r.authority);fn(a);r.authority=u.encoded(a);const b=u.parse(r.source_binding);b.authority=u.rawMeta(u.bytes(r.authority));r.source_binding=u.encoded(b);return r;};
const positive=record("full five-file compressed original pipeline",()=>run(),"ACCEPT_COMPILED_PUBLIC_HARD24_LEAN_INSTANCE");
record("aggregate VMS may exceed per-process address-space limit",()=>run(receipt(r=>{r.phases[1].peak_group_virtual_bytes=24*1024*1048576;})),"ACCEPT_COMPILED_PUBLIC_HARD24_LEAN_INSTANCE");
record("failed observed job remains diagnostic",()=>run(base,refs,{...base.observed,job_conclusion:"failure"}),"RECOVERED_PUBLIC_LEAN_DIAGNOSTICS_ONLY");
record("failed original validation remains diagnostic",()=>{const f=receipt(r=>{r.failed=true;r.concrete_public_Lean_instance=false;r.complete_singleton_H6_nonloss=false;r.phases=r.phases.slice(0,1);});f.files[OUT+"/failure.txt"]="synthetic bounded build failure\n";return run(f);},"RECOVERED_PUBLIC_LEAN_DIAGNOSTICS_ONLY");
for(const key of ["run_id","job_id","head_sha","workflow_path"])record("wrong original "+key+" rejects",()=>run(base,refs,{...base.observed,[key]:typeof base.observed[key]==="number"?base.observed[key]+1:base.observed[key]+"x"}));
record("wrong externally bound public candidate rejects",()=>{const r=clone(refs),b=u.parse(r.source_binding);b.candidate.head_sha="9".repeat(40);r.source_binding=u.encoded(b);return run(base,r);});
record("source binding must precede output read",()=>{const r=clone(refs),b=u.parse(r.source_binding);b.source_outputs_read=true;r.source_binding=u.encoded(b);return run(base,r);});
record("validator byte pin is fixed",()=>{const r=alteredRefs(a=>{a.code[a.prefix+"/validate.py"].sha256="0".repeat(64);});return run(makeFixture(u,r),r);});
record("public Misere cannot be replaced by another foundation",()=>{const r=alteredRefs(a=>{a.public_files["TicTacToe/Common/Misere.lean"].git_blob="0".repeat(40);});return run(makeFixture(u,r),r);});
record("public Pairing foundation roster cannot shrink",()=>{const r=alteredRefs(a=>{delete a.public_foundations["TicTacToe/Common/Pairing.lean"];});return run(makeFixture(u,r),r);});
record("public source diff cannot contain an unrelated change",()=>{const r=alteredRefs(a=>{a.expected_git_diff["unrelated.txt"]={status:"A",old_git_blob:"0".repeat(40),new_git_blob:"1".repeat(40)};});return run(makeFixture(u,r),r);});
record("public library import replacement cannot change",()=>{const r=alteredRefs(a=>{a.public_files["ordinary-5x5x5/FiveCube.lean"].sha256="0".repeat(64);});return run(makeFixture(u,r),r);});
record("broader axiom whitelist rejects",()=>run(receipt(r=>{r.allowed_axioms.push("sorryAx");})));
record("entry theorem cannot change",()=>run(receipt(r=>{r.theorem+="Other";})));
record("opening completion cannot be claimed",()=>run(receipt(r=>{r.ordinary_opening_complete=true;})));
record("validator cannot claim it moved a public ref",()=>run(receipt(r=>{r.public_ref_changed_by_validator=true;})));
record("native decision shortcut claim rejects",()=>run(receipt(r=>{r.native_decide_used=true;})));
record("whole public FiveCube build is mandatory",()=>run(receipt(r=>{r.phases[1].argv=["lake","build","FiveCube.Hard131268Early24.Strategy"];})));
record("thread-constrained version probe is mandatory",()=>run(receipt(r=>{r.phases[0].argv=["lean","--version"];})));
record("all three phases are mandatory",()=>run(receipt(r=>{r.phases.pop();})));
record("failed build phase cannot complete",()=>run(receipt(r=>{r.phases[1].returncode=1;})));
record("truncated log cannot complete",()=>run(receipt(r=>{r.phases[1].captured_log_complete=false;})));
record("resident watchdog cannot be exceeded",()=>run(receipt(r=>{r.phases[1].peak_group_rss_bytes=4*1024*1048576+1;})));
record("observed aggregate VMS cannot contradict RSS",()=>run(receipt(r=>{r.phases[1].peak_group_virtual_bytes=0;})));
record("unreaped child prevents completion",()=>run(receipt(r=>{r.unreaped_children=[123];r.all_managed_children_stopped_before_export=false;})));
record("fresh public build flag required",()=>run(receipt(r=>{r.fresh_root_and_FiveCube_builds=false;})));
record("fresh input audit is independently required",()=>{const f=change("input_audit.json",v=>{v.fresh_root_and_FiveCube_build_directories_absent=false;});const r=u.parse(f.files[OUT+"/run_receipt.json"]);r.input_audit=u.rawMeta(u.bytes(f.files[OUT+"/input_audit.json"]));f.files[OUT+"/run_receipt.json"]=u.encoded(r);return run(f);});
record("all public foundation oleans are required",()=>run(receipt(r=>{delete r.compiled_oleans[".lake/build/lib/lean/TicTacToe/Common/Misere.olean"];})));
record("integrated public root olean is required",()=>run(receipt(r=>{delete r.compiled_oleans["ordinary-5x5x5/.lake/build/lib/lean/FiveCube.olean"];})));
record("unexpected compiled object rejects",()=>run(receipt(r=>{r.compiled_oleans["other.olean"]={bytes:1,sha256:"0".repeat(64)};})));
record("five theorem audit is required",()=>run(receipt(r=>{r.audit_required_theorems=4;})));
function auditLog(text){const f=clone(base);f.files[OUT+"/axioms.log"]=text;const r=u.parse(f.files[OUT+"/run_receipt.json"]);r.phases[2].log=u.rawMeta(u.bytes(text));f.files[OUT+"/run_receipt.json"]=u.encoded(r);return f;}
record("missing actual audit marker rejects",()=>run(auditLog("synthetic compiler succeeded without audit\n")));
record("duplicate actual audit marker rejects",()=>run(auditLog(base.files[OUT+"/axioms.log"].repeat(2))));
record("source premise map cannot shrink",()=>run(receipt(r=>{delete r.public_files["TicTacToe/Common/Misere.lean"];})));
record("missing complete evidence file rejects",()=>{const f=clone(base);delete f.files[OUT+"/input_audit.json"];return run(f);});
record("unexpected complete failure text rejects",()=>{const f=clone(base);f.files[OUT+"/failure.txt"]="unexpected\n";return run(f);});
record("unexpected output path rejects",()=>{const f=clone(base);f.files[OUT+"/extra.txt"]="unexpected\n";return run(f);});
const packet=makePacket(base,u,refs,gzip),lines=packet.log.trimEnd().split("\n"),TAG="HARD24_PUBLIC_LEAN_EVIDENCE";
const fromLog=log=>check(decode(log,u,makeSHA),u,git,refs,base.observed);
record("missing envelope remains diagnostic",()=>fromLog("synthetic runner stopped before export\n"),"NO_COMPLETE_PUBLIC_LEAN_EVIDENCE");
record("missing END remains diagnostic",()=>fromLog(lines.slice(0,-1).join("\n")+"\n"),"NO_COMPLETE_PUBLIC_LEAN_EVIDENCE");
record("interleaved stderr is not silently discarded",()=>fromLog([lines[0],"Traceback synthetic interleaving",...lines.slice(1)].join("\n")+"\n"),"NO_COMPLETE_PUBLIC_LEAN_EVIDENCE");
record("reordered chunks reject",()=>{const x=lines.slice();u.ok(x.length>4,"Multiple chunks");[x[1],x[2]]=[x[2],x[1]];return fromLog(x.join("\n")+"\n");});
record("duplicate envelope rejects",()=>fromLog(packet.log+packet.log));
function headerChange(fn){const x=lines.slice(),header=u.parse(x[0].slice((TAG+"_BEGIN ").length));fn(header);x[0]=TAG+"_BEGIN "+u.encoded(header).slice(0,-1);return x.join("\n")+"\n";}
record("oversized member declaration rejects before inflate",()=>fromLog(headerChange(v=>{const n=Object.keys(v.files)[0];v.files[n].bytes=4*1048576+1;})));
record("transport limits cannot broaden",()=>fromLog(headerChange(v=>{v.limits.max_raw_bytes=32*1048576;})));
record("wrong candidate envelope rejects",()=>fromLog(headerChange(v=>{v.candidate.tree_sha="0".repeat(40);})));
record("wrong member hash rejects",()=>fromLog(headerChange(v=>{v.files[Object.keys(v.files)[0]].sha256="0".repeat(64);})));
record("wrong gzip ISIZE rejects before inflate",()=>{
 const packed=u.b64decode(lines.slice(1,-1).map(x=>x.slice(x.indexOf(" ",TAG.length+7)+1)).join(""));
 packed[packed.length-4]^=1;const header=clone(packet.header);header.gzip=u.rawMeta(packed);
 const b64=u.b64encode(packed),out=[TAG+"_BEGIN "+u.encoded(header).slice(0,-1)];
 for(let i=0;i<header.chunks;i++)out.push(TAG+"_CHUNK "+i+" "+b64.slice(4096*i,4096*(i+1)));out.push(TAG+"_END "+header.gzip.sha256);return fromLog(out.join("\n")+"\n");
});
return{format:"HARD24-PUBLIC-VALIDATION-RECEIVER-SYNTHETIC-TESTS-V1",synthetic_only:true,original_outputs_read:false,Lean_or_Python_executed:false,public_ref_changed:false,cases:tests,passed:tests.every(t=>t.passed),positive:{status:positive.status,original_files:positive.original_files,original_raw_bytes:positive.original_raw_bytes,accepted_source_files:positive.accepted_source_files,preserved_foundations:positive.public_foundations_preserved}};
}
