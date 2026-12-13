function makeAlternate30DirectH7SyntheticFactory(u,refs,selectorRaw){
"use strict";
const P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_direct_h7_source001",M=1048576,TOTAL=246905;
const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),enc=v=>u.encoded(v),meta=s=>u.rawMeta(u.bytes(s)),copy=v=>u.parse(enc(v));
const a=u.parse(refs.authority),binding=u.parse(refs.source_binding),OUT=binding.output,ID=binding.source,AUTH=meta(refs.authority),pool=u.parse(refs.candidates),md=u.parse(refs.mask),mask=u.b64decode(md.base64),rows=pool.supports,K=rows.length;
eq(meta(selectorRaw),{bytes:658607,sha256:"5225fa96aa6f6699524fbbab7a80a0b6992dec1810fb3217657d41438a2a70f3"},"Frozen candidate-only fixture selector");
const sel=u.parse(selectorRaw),s16=u.b64decode(sel.base64);eq(u.rawMeta(s16),{bytes:493810,sha256:"4affef6fab4984c908be69be77d2ada19fac18fc3435a910df878bfd0048ad7a"},"Fixture selector bytes");eq(K,1651,"Fixture row count");
const before=[4,30,31,33,62,91],base=[0,1,60,120],vars=Array.from({length:125},(_,i)=>i).filter(p=>!before.includes(p)&&!base.includes(p)),rank=new Map(vars.map((v,i)=>[v,i])),C2=n=>n*(n-1)/2,C3=n=>n*(n-1)*(n-2)/6;
const frame={name:"alternate30_h7",base_x:base,before_o:before,degree:3,variables:vars,raw:TOTAL},MASK={bytes:mask.length,sha256:md.sha256},scope={frame,selected_positions:186095,selected_mask:MASK,literal_selected_domain_only:true};
const coverage=new Uint8Array(4*TOTAL),groups=Array.from({length:K},()=>[]),reply=rows.map(r=>r[0].find(p=>!before.includes(p)));
for(let i=0;i<TOTAL;i++){const t=s16[2*i]|s16[2*i+1]<<8;coverage[4*i]=t&255;coverage[4*i+1]=t>>>8;if(t){ok(t<=K,"Fixture token");groups[t-1].push(i);}}
ok(groups.every(g=>g.length),"Every fixture support used");
const flags=new Uint8Array(TOTAL),xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],lines=[];
for(let x=0;x<125;x++)for(let y=x+1;y<125;y++){const q=xyz(x),r=xyz(y),d=r.map((v,i)=>v-q[i]);if(d.some(v=>v%4))continue;const s=d.map(v=>v/4);if(s.some(v=>Math.abs(v)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(q[0]+k*s[0])+5*(q[1]+k*s[1])+q[2]+k*s[2]));}
for(const line of lines){if(line.some(p=>before.includes(p))||line.filter(p=>base.includes(p)).length!==1)continue;const free=line.filter(p=>!base.includes(p));for(const omitted of free){const [i,j,k]=free.filter(p=>p!==omitted).map(p=>rank.get(p)).sort((a,b)=>a-b);flags[i+C2(j)+C3(k)]=2;}}
eq(u.rawMeta(flags),a.expected.raw_flags,"Fixture exact geometry flags");
const forced=a.expected.forced_initial.map(r=>({index:r.index,hole:r.hole})),rawCounts=a.expected.raw_counts,chosenCounts=a.expected.selected_counts;
const linesToHash=[];for(let r=0;r<K;r++)for(const i of groups[r])linesToHash.push(enc([i,reply[r],r+1]));
const bindingSHA=u.sha(u.bytes(linesToHash.join("")));
const native=select=>({format:"ALTERNATE30-DIRECT-H7-NATIVE-V1",complete_matching_binding_gate:!select,candidate_selection_only:select,raw_positions:TOTAL,selected_positions:186095,excluded_positions:60810,raw_counts:rawCounts,selected_counts:chosenCounts,uncovered:0,direct_positions:186095,used_originals:K,fresh_actual_matchings:186095,forced_initial_replies_checked:4,all_selected_X7_nonwinning:true,saved_matching_truth_used:false});
const initial=Object.fromEntries(Object.entries(a.files).map(([p,v])=>[p,{bytes:v.bytes,sha256:v.sha256}]));initial[P+"/authority.json"]=AUTH;
const geometry={frame,raw_positions:TOTAL,selected_positions:186095,raw_counts:rawCounts,selected_counts:chosenCounts,selected_forced:forced,all_selected_X7_nonwinning:true,all_initial_forced_holes_unique:true};
const plays=groups.map((g,r)=>({source_index:g[0],token:r+1,initial_X_marks:7,virtual_steps:56,virtual_result:"DRAW",ordinary_result:"OWIN",ordinary_already_terminal_at_reply:false}));
const loaded=[...Object.keys(a.runtime_inputs),...["verify.py","assemble.py","source.py","ordinary.py","common.py","domains.py","policy.py"].map(n=>P+"/"+n)].sort();
const observed={...ID,job_status:"completed",job_conclusion:"success"};
function gzip(raw){
 const n=Math.max(1,Math.ceil(raw.length/65535)),out=new Uint8Array(raw.length+18+5*n);out.set([31,139,8,0,0,0,0,0,0,255]);let at=10,off=0;
 for(let b=0;b<n;b++){const size=Math.min(65535,raw.length-off);out.set([b===n-1?1:0,size&255,size>>>8,(~size)&255,((~size)>>>8)&255],at);at+=5;out.set(raw.subarray(off,off+size),at);at+=size;off+=size;}
 let crc=0xffffffff;for(const v of raw){crc^=v;for(let k=0;k<8;k++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;for(let i=0;i<4;i++){out[at+i]=(crc>>>(8*i))&255;out[at+4+i]=(raw.length>>>(8*i))&255;}return out;
}
const packedCache=new Map();let cachedPackedBytes=0;
function cachedGzip(raw,rp){if(packedCache.has(rp.sha256))return packedCache.get(rp.sha256);const packed=gzip(raw),value={packed,pin:u.rawMeta(packed)};if(cachedPackedBytes+packed.length>32*M){packedCache.clear();cachedPackedBytes=0;}packedCache.set(rp.sha256,value);cachedPackedBytes+=packed.length;return value;}
const TAG="ALTERNATE30_DIRECT_H7_DURABLE";
function framing(kind,pin,extra){const n=4*Math.ceil(pin.bytes/3),chunks=Math.ceil(n/4096),head={format:"ALTERNATE30-DIRECT-H7-DURABLE-LOG-V1",kind,...pin,chunks,...extra};let size=u.bytes(TAG+"_BEGIN "+enc(head).slice(0,-1)).length+1+u.bytes(TAG+"_END "+pin.sha256).length+1;for(let i=0;i<chunks;i++)size+=(TAG+"_CHUNK "+i+" ").length+Math.min(4096,n-4096*i)+1;return {head,size};}
return function build(edit,withLog=false){
 edit=edit||function(){};const filePins={},captured={},binaryBase64={},binarySummaries={},rawFiles={},objects={};
 function textFile(name,text){const changed={text};edit(name+":text",changed);text=changed.text;const path=name==="complete.json"?P+"/"+name:OUT+"/"+name;ok(typeof text==="string","Fixture text");captured[path]=text;rawFiles[path]=u.bytes(text);filePins[path]=meta(text);}
 function json(name,value){const v=copy(value);edit(name,v);textFile(name,enc(v));return v;}
 const cov=new Uint8Array(coverage),flg=new Uint8Array(flags),msk=new Uint8Array(mask);edit("binaries",{coverage:cov,flags:flg,mask:msk});
 for(const[name,raw]of[["source.coverage",cov],["flags.bin",flg],["source.mask",msk]]){const path=OUT+"/"+name;rawFiles[path]=raw;filePins[path]=u.rawMeta(raw);binaryBase64[path]=u.b64encode(raw);}
 binarySummaries[OUT+"/source.coverage"]={bytes:cov.length,encoding:"uint32-le",entries:TOTAL};
 const fc=[0,0,0,0];let fs=0;for(const v of flg){if(v<4)fc[v]++;fs+=v;}binarySummaries[OUT+"/flags.bin"]={bytes:flg.length,encoding:"u8",entries:TOTAL,counts:fc,sum:fs};
 let mc=0;for(let v of msk)while(v){v&=v-1;mc++;}binarySummaries[OUT+"/source.mask"]={bytes:msk.length,encoding:"LSB0-COLEX-BITSET-V1",entries:TOTAL,set_bits:mc,padding_bits:7};
 json("source.json",{format:"ALTERNATE30-DIRECT-H7-SOURCE-V1",candidate_only:true,complete_source:false,scope,proof_inputs:initial,supports:rows});
 textFile("source.txt",K+"\n"+rows.map((row,i)=>[reply[i],row[1],...row[2]].join(" ")+"\n").join(""));
 const DATA=["source.json","source.coverage","source.mask","source.txt"],RESULTS=["native.json","flags.bin","certificates.json","runtime.json","ordinary.json"];
 const dataPins=Object.fromEntries(DATA.map(n=>[OUT+"/"+n,filePins[OUT+"/"+n]])),prepared={...initial,...dataPins};
 json("native.json",{native:native(false),independent_Python:geometry,flags:filePins[OUT+"/flags.bin"],selected_mask:MASK});
 const selection=json("selection.json",{format:"ALTERNATE30-DIRECT-H7-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope,initial_inputs:initial,raw_candidate_rows:1651,unique_candidate_rows:1651,locally_rejected_rows:0,locally_checked_rows:1651,native_selection:native(true),unresolved_count:0,unresolved_sample:[],saved_candidate_selector_used:false,candidate_validity_inherited:false});
 json("assembly.json",{...selection,data:dataPins,retained_supports:K,direct_positions:186095,all_selected_roots_have_candidates:true});
 json("certificates.json",{format:"ALTERNATE30-DIRECT-H7-CERTIFICATES-COMPLETE-V1",scope,direct_actual_checks:186095,direct_binding_sha256:bindingSHA,original_local_games:K,forced_initial_replies:forced,candidate_validity_inherited:false,saved_candidate_selector_used:false});
 json("runtime.json",{format:"ALTERNATE30-DIRECT-H7-RUNTIME-COMPLETE-V1",scope,source_replies:186095,direct_certificates:186095,outside_domain_rejections:60810,source_opaque_public_payloads:186095,max_reply_remaining:0,all_source_states_issued:true,closed_and_foreign_states_rejected:true,runtime_restored_after_nested_exception:true,loaded_repository_python:loaded,proof_inputs:prepared});
 const actualPlays=copy(plays);edit("fixture_plays",actualPlays);
 json("ordinary.json",{format:"ALTERNATE30-DIRECT-H7-ORDINARY-COMPLETE-V1",scope,domain_replies:186095,outside_domain_rejections:60810,all_selected_X7_nonwinning:true,all_initial_forced_holes_blocked:true,all_child_payload_identities_preserved:true,actual_ordinary_timing_checked:true,closed_and_foreign_states_rejected:true,premature_DRAW_rejected:true,virtual_full_board_plays:actualPlays,fixture_step_sha256:u.sha(u.bytes("synthetic fixture transcript; no public replay")),ordinary_terminal_kinds:["OWIN"],ordinary_OWIN_checked_only_when_observed:true,runtime_restored_after_nested_exception:true,authenticated_parent_bridge_checked:true,proof_inputs:prepared});
 const proof={...prepared,...Object.fromEntries(RESULTS.map(n=>[OUT+"/"+n,filePins[OUT+"/"+n]]))};
 json("verified.json",{format:"ALTERNATE30-DIRECT-H7-COMPLETE-V1",complete_source:true,complete_ordinary_H7:true,scope,raw_positions:TOTAL,selected_positions:186095,direct_positions:186095,excluded_positions:60810,original_supports:K,forced_initial_replies_checked:4,runtime_source_replies:186095,runtime_ordinary_replies:186095,runtime_outside_domain_rejections:60810,max_reply_remaining:0,all_selected_matchings_fresh:true,all_direct_certificates_public_checked:true,all_selected_X7_nonwinning:true,all_initial_forced_holes_blocked:true,all_child_payload_identities_preserved:true,all_ordinary_terminal_guards_checked:true,closed_and_foreign_states_rejected:true,runtime_restored_after_nested_exception:true,candidate_validity_inherited:false,saved_candidate_selector_used:false,ordinary_terminal_kinds:["OWIN"],virtual_full_board_plays:actualPlays,whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:proof});
 json("complete.json",{format:"ALTERNATE30-DIRECT-H7-DEFAULT-V1",root:OUT,authority:AUTH,verified:filePins[OUT+"/verified.json"]});
 json("performance.json",{seconds:100,rss_kib:120000,fresh_no_argument_source_and_ordinary_defaults_passed:true,default_proof_inputs:45,proof_inputs:43});
 json("termination_preflight.json",{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false});
 textFile("assemble.log",enc({direct_positions:186095,retained_supports:K,complete_source:false}));
 textFile("verify.log",enc({phase:"complete literal direct H7 source",selected_H7:186095,outside_domain:60810,forced_replies:4,ordinary_terminal_kinds:["OWIN"],whole_H7_frame_complete:false,whole_H6_router_complete:false}));
 const root="/synthetic/lean4-tic-tac-toe",python="/synthetic/python3",phases=["assemble","verify"].map((name,i)=>({name,argv:[python,"-B","-u",root+"/"+P+"/"+name+".py","--authority-sha256",AUTH.sha256,"--output",root+"/"+OUT],limit_seconds:i?5400:1200,returncode:0,seconds:i?100:20,log:filePins[OUT+"/"+name+".log"]}));
 json("driver_report.json",{format:"ALTERNATE30-DIRECT-H7-DRIVER-V1",frame,scope,complete_source:true,complete_ordinary_H7:true,whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,phases,artifact_downloads:0,candidate_validity_inherited:false,failed:false,seconds:120,all_managed_children_stopped_before_export:true,unreaped_children:[]});
 const files={},rawPartPins={};let rawTotal=0,textTotal=0,gzipBytes=0,objectStdout=0,partRefs=0,maxPart=0;
 for(const name of Object.keys(rawFiles).sort()){
  const raw=rawFiles[name],parts=[];rawTotal+=raw.length;if(Object.hasOwn(captured,name))textTotal+=raw.length;
  for(let offset=0,number=0;offset<raw.length;offset+=M,number++){
   const block=raw.slice(offset,offset+M),rp=offset===0&&block.length===raw.length?filePins[name]:u.rawMeta(block),packedInfo=cachedGzip(block,rp),packed=packedInfo.packed,gp=packedInfo.pin,file="objects/"+gp.sha256+".gz";
   parts.push({number,offset,raw:rp,gzip:gp,file});partRefs++;maxPart=Math.max(maxPart,block.length);
   if(!objects[file]){objects[file]={raw:rp,gzip:gp,file,packed};rawPartPins[file]=rp;gzipBytes+=packed.length;objectStdout+=framing("gzip-part",gp,{raw:rp,file}).size;}
  }
  files[name]={raw:filePins[name],parts};
 }
 const limits={max_files:24,max_file_bytes:8*M,max_raw_bytes:32*M,max_objects:64,max_gzip_bytes:8*M,max_stdout_bytes:12*M};
 const manifest={format:"ALTERNATE30-DIRECT-H7-DURABLE-RESTORE-V1",authority:AUTH,source_run:String(ID.run_id),source_attempt:String(ID.run_attempt),source_head:ID.head_sha,output:OUT,scope,complete_source:true,complete_ordinary_H7:true,whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,validation_error:null,raw_file_count:Object.keys(files).length,total_raw_bytes:rawTotal,objects:Object.keys(objects).length,files,limits,artifact_required_for_restoration:false,restore_recipe:{module:P+"/delivery.py",module_pin:{bytes:a.code[P+"/delivery.py"].bytes,sha256:a.code[P+"/delivery.py"].sha256},mode:"restore",manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true},emission:{gzip_bytes:gzipBytes,object_stdout_bytes:objectStdout,manifest_stdout_bytes:0,total_application_stdout_bytes:0}};
 let manifestRaw;for(let n=0;n<8;n++){manifestRaw=enc(manifest);const size=framing("manifest",meta(manifestRaw),{complete_source:true,raw_files:manifest.raw_file_count}).size;if(manifest.emission.manifest_stdout_bytes===size)break;manifest.emission.manifest_stdout_bytes=size;manifest.emission.total_application_stdout_bytes=objectStdout+size;}
 const manifestPin=meta(manifestRaw),sourceBinding=meta(refs.source_binding);
 const t={format:"ALTERNATE30-DIRECT-H7-STREAMED-FILES-V1",manifest:{value:manifest,rawText:manifestRaw,pin:manifestPin},filePins,captured,binaryBase64,binarySummaries,missingFiles:[],allFilesHashChecked:true,hasManifest:true,source:ID,sourceBinding,sourceJobSuccess:true,manifestClaimsComplete:true,unreferencedObjects:[],original_log:meta("synthetic trusted-transport fixture\n"),objectSummary:{unique_objects:Object.keys(objects).length,raw_objects_checked:Object.keys(objects).length,unique_gzip_bytes:gzipBytes,raw_part_pins:rawPartPins,part_inflations:partRefs,maximum_raw_part_bytes:maxPart,verified_raw_file_bytes:rawTotal,captured_metadata_bytes:textTotal,captured_binary_bytes:cov.length+flg.length+msk.length},sourceCompletionAccepted:false,whole_H7_frame_complete:false,ordinary_opening_complete:false,python_or_native_execution:false,public_certificate_replay:false,diagnostic_failures:[]};
 let log=null;if(withLog){
  const envelopes=[];function emit(kind,raw,extra){const p=u.rawMeta(raw),f=framing(kind,p,extra),b64=u.b64encode(raw);envelopes.push(TAG+"_BEGIN "+enc(f.head).slice(0,-1)+"\n");for(let n=0;n<f.head.chunks;n++)envelopes.push(TAG+"_CHUNK "+n+" "+b64.slice(n*4096,(n+1)*4096)+"\n");envelopes.push(TAG+"_END "+p.sha256+"\n");}
  for(const o of Object.values(objects))emit("gzip-part",o.packed,{raw:o.raw,file:o.file});emit("manifest",u.bytes(manifestRaw),{complete_source:true,raw_files:manifest.raw_file_count});log=envelopes.join("");t.original_log=meta(log);
 }
 edit("transport",t);return {transport:t,refs,observed:{...observed},log,synthetic_only:true,producer_outputs_used:false};
};
}
