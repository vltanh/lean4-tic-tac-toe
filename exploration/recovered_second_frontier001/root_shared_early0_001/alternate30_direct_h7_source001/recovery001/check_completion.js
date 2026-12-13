function checkAlternate30DirectH7Recovery(t,u,refs,observed){
"use strict";
const P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_direct_h7_source001";
const WORKFLOW=".github/workflows/alternate30_direct_h7_source001.yml",M=1048576,TOTAL=246905,SELECTED=186095;
const AUTH={bytes:20315,sha256:"f30fc42c6d2e7c1d4922c0be9b76ee714ef5d9e4b10e5c08d3d04d61c9934d06"};
const POOL={bytes:159627,sha256:"9ecff9d8f7311ec52dac5910df7f498908a298b64d511414ab961e771f0b9644"};
const MASK_JSON={bytes:41351,sha256:"ce5ef2f3527ad026750a73cbe8973869f44282c5aeb688f9b8eb022a899be7d7"};
const MASK={bytes:30864,sha256:"78fb1f5ffe15a4130014c201d246cef9fa1aafb2b05f8d8269f95ae514d2ee36"};
const FLAGS={bytes:246905,sha256:"9f3d1d9d914123e1578a2632d470ba0845b673a9142223946705009407655b04"};
const B=[0,1,60,120],O=[4,30,31,33,62,91],V=Array.from({length:125},(_,i)=>i).filter(p=>!B.includes(p)&&!O.includes(p));
const FRAME={name:"alternate30_h7",base_x:B,before_o:O,degree:3,variables:V,raw:TOTAL};
const SCOPE={frame:FRAME,selected_positions:SELECTED,selected_mask:MASK,literal_selected_domain_only:true};
const ok=u.ok,eq=(a,b,label)=>ok(u.same(a,b),label);
const object=v=>v!==null&&typeof v==="object"&&!Array.isArray(v);
const keys=(v,expected,label)=>{ok(object(v),label+" object");eq(Object.keys(v).sort(),expected.slice().sort(),label+" keys");};
const textMeta=s=>{ok(typeof s==="string","UTF8 text");return u.rawMeta(u.bytes(s));};
const enc=v=>{const s=u.encoded(v);ok(typeof s==="string","Canonical encoding returns text");return s;};
const integer=(n,a,b,label)=>ok(Number.isSafeInteger(n)&&n>=a&&n<=b,label);
const finite=(n,a,b,label)=>ok(typeof n==="number"&&Number.isFinite(n)&&n>=a&&n<=b,label);
const pin=(p,limit=32*M)=>{keys(p,["bytes","sha256"],"pin");u.pinShape(p,limit);return p;};
const rawRef=(key,expected)=>{eq(textMeta(refs[key]),expected,"Frozen "+key+" bytes");return u.parse(refs[key]);};
const a=rawRef("authority",AUTH),candidates=rawRef("candidates",POOL),maskDoc=rawRef("mask",MASK_JSON);
ok(a.format==="ALTERNATE30-DIRECT-H7-AUTHORITY-V1"&&a.prefix===P,"Authority scope");eq(a.frame,FRAME,"Authority frame");
eq(a.selected_mask_bytes,MASK,"Authority selected bytes");eq(a.selected_positions,SELECTED,"Authority selected count");
ok(a.candidate_inputs_supply_no_validity===true,"Candidate nonauthority");
for(const k of ["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[k]===false,"Authority false "+k);
keys(maskDoc,["encoding","universe","bytes","sha256","set_bits","base64"],"Literal mask document");
eq([maskDoc.encoding,maskDoc.universe,maskDoc.bytes,maskDoc.sha256,maskDoc.set_bits],["LSB0-COLEX-BITSET-V1",TOTAL,MASK.bytes,MASK.sha256,SELECTED],"Literal mask identity");
const selected=u.b64decode(maskDoc.base64);eq(u.rawMeta(selected),MASK,"Literal mask bytes");eq(u.b64encode(selected),maskDoc.base64,"Canonical mask base64");ok((selected.at(-1)&254)===0,"Literal mask padding");
const included=i=>(selected[i>>3]>>(i&7))&1;let selectedCount=0;for(let i=0;i<TOTAL;i++)selectedCount+=included(i);eq(selectedCount,SELECTED,"Literal mask count");
ok(candidates.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&candidates.candidate_only===true&&candidates.complete_source===false&&candidates.fixed_reply===null,"Candidate schema");
eq(candidates.frame,{...FRAME,name:"alternate30_quiet_endpoint_h7"},"Candidate frame");
ok(Array.isArray(candidates.supports)&&candidates.supports.length===1651,"Candidate row count");
const candidateIndices=new Map();for(let i=0;i<candidates.supports.length;i++){const k=enc(candidates.supports[i]);ok(!candidateIndices.has(k),"Unique original candidate");candidateIndices.set(k,i);}
ok(typeof refs.source_binding==="string"&&u.bytes(refs.source_binding).length<=4096,"Bounded source binding");
const binding=u.parse(refs.source_binding);keys(binding,["format","source","authority","output","source_outputs_read"],"Source binding");
ok(binding.format==="ALTERNATE30-DIRECT-H7-SOURCE-BINDING-V1"&&binding.source_outputs_read===false,"Blind source binding");eq(binding.authority,AUTH,"Bound authority");
const ID=binding.source;keys(ID,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Original identity");
for(const k of ["run_id","job_id","run_attempt"])integer(ID[k],1,Number.MAX_SAFE_INTEGER,"Positive original "+k);
ok(typeof ID.head_sha==="string"&&/^[0-9a-f]{40}$/.test(ID.head_sha)&&ID.workflow_path===WORKFLOW,"Original head/workflow");
const OUT=P+"/runs/actions-"+ID.run_id+"-"+ID.run_attempt;eq(binding.output,OUT,"Bound original output");
for(const[k,v]of Object.entries(ID))eq(observed[k],v,"Observed original "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(object(t)&&t.format==="ALTERNATE30-DIRECT-H7-STREAMED-FILES-V1","Frozen transport handoff");
eq(t.source,ID,"Transport source");eq(t.sourceBinding,textMeta(refs.source_binding),"Transport binding pin");eq(t.sourceJobSuccess,success,"Observed source result");
ok(t.sourceCompletionAccepted===false&&t.python_or_native_execution===false&&t.public_certificate_replay===false,"Transport no source proof adoption");
pin(t.original_log,32*M);
const diagnostic=(why)=>({format:"ALTERNATE30-DIRECT-H7-INDEPENDENT-RECOVERY-V1",status:"DIAGNOSTIC_ONLY",reason:why,source:ID,source_binding:textMeta(refs.source_binding),original_log:t.original_log,sourceJobSuccess:success,sourceCompletionAccepted:false,complete_source:false,complete_ordinary_H7:false,whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,python_or_native_execution:false,public_certificate_replay:false});
if(!t.manifest){ok(t.hasManifest===false&&t.manifestClaimsComplete===false&&t.allFilesHashChecked===false,"No-manifest state");return diagnostic("No complete authenticated manifest");}
ok(t.hasManifest===true,"Manifest present");const bundle=t.manifest;pin(bundle.pin,2*M);eq(textMeta(bundle.rawText),bundle.pin,"Manifest raw pin");const m=u.parse(bundle.rawText);eq(m,bundle.value,"Manifest raw/value equality");
ok(m.format==="ALTERNATE30-DIRECT-H7-DURABLE-RESTORE-V1","Manifest format");
eq([m.source_run,m.source_attempt,m.source_head,m.output],[String(ID.run_id),String(ID.run_attempt),ID.head_sha,OUT],"Manifest original source");
eq(m.authority,AUTH,"Manifest authority");eq(m.scope,SCOPE,"Manifest literal scope");
ok(typeof m.complete_source==="boolean"&&m.complete_ordinary_H7===m.complete_source,"Manifest local completion flags");
for(const k of ["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(m[k]===false,"Manifest false "+k);
eq(t.manifestClaimsComplete,m.complete_source,"Transport completeness label");
ok(Array.isArray(t.missingFiles)&&Array.isArray(t.unreferencedObjects),"Missing/orphan lists");
if(!t.allFilesHashChecked||t.missingFiles.length)return diagnostic("Incomplete authenticated file reconstruction");
if(!m.complete_source)return diagnostic("Producer export is partial");
ok(success&&t.sourceJobSuccess===true&&t.original_log.bytes>0,"Successful completed original source job and nonempty log");
eq(m.validation_error,null,"Complete validation error");eq(t.missingFiles,[],"No missing files");eq(t.unreferencedObjects,[],"No orphan objects");
eq(t.diagnostic_failures,[],"No transport diagnostic failures");
const DATA=["source.json","source.coverage","source.mask","source.txt"];
const RESULTS=["native.json","flags.bin","certificates.json","runtime.json","ordinary.json"];
const REST=["verified.json","performance.json","driver_report.json","assemble.log","verify.log","termination_preflight.json","selection.json","assembly.json"];
const expectedNames=[...DATA,...RESULTS,...REST].map(n=>OUT+"/"+n).concat(P+"/complete.json").sort();
eq(expectedNames.length,18,"Success file count");eq(Object.keys(m.files).sort(),expectedNames,"Exact18 manifest members");eq(m.raw_file_count,18,"Manifest member count");
eq(Object.keys(t.filePins).sort(),expectedNames,"Exact18 complete file pins");
const binaryNames=[OUT+"/source.coverage",OUT+"/flags.bin",OUT+"/source.mask"].sort();
eq(Object.keys(t.binaryBase64).sort(),binaryNames,"Exact three binary captures");eq(Object.keys(t.binarySummaries).sort(),binaryNames,"Exact three binary summaries");
const textNames=expectedNames.filter(n=>!binaryNames.includes(n));eq(Object.keys(t.captured).sort(),textNames,"Exact15 text captures");
const filePins={};let rawTotal=0,textTotal=0;
for(const name of expectedNames){pin(t.filePins[name],8*M);eq(t.filePins[name],m.files[name].raw,"Manifest/current file pin "+name);filePins[name]=t.filePins[name];rawTotal+=t.filePins[name].bytes;}
for(const name of textNames){eq(textMeta(t.captured[name]),filePins[name],"Captured UTF8 pin "+name);textTotal+=filePins[name].bytes;}
eq(rawTotal,m.total_raw_bytes,"All raw bytes");ok(rawTotal<=32*M,"Raw bound");
const binary=(name,size)=>{const key=OUT+"/"+name,raw=u.b64decode(t.binaryBase64[key]);eq(u.b64encode(raw),t.binaryBase64[key],"Canonical binary "+name);eq(u.rawMeta(raw),filePins[key],"Binary hash "+name);eq(raw.length,size,"Binary length "+name);return raw;};
const coverage=binary("source.coverage",4*TOTAL),flags=binary("flags.bin",TOTAL),mask=binary("source.mask",MASK.bytes);
eq(u.rawMeta(mask),MASK,"Source mask exact original");eq(u.rawMeta(flags),FLAGS,"Frozen exact geometry flags");
eq(t.binarySummaries[OUT+"/source.coverage"],{bytes:4*TOTAL,encoding:"uint32-le",entries:TOTAL},"Selector summary");
let flagsSum=0;const rawCounts=[0,0,0,0],chosenCounts=[0,0,0,0];for(let i=0;i<TOTAL;i++){integer(flags[i],0,3,"Geometry code");rawCounts[flags[i]]++;flagsSum+=flags[i];if(included(i))chosenCounts[flags[i]]++;}
eq(rawCounts,[246849,0,56,0],"Raw geometry counts");eq(chosenCounts,[186091,0,4,0],"Selected geometry counts");
eq(t.binarySummaries[OUT+"/flags.bin"],{bytes:TOTAL,encoding:"u8",entries:TOTAL,counts:rawCounts,sum:flagsSum},"Flags summary");
eq(t.binarySummaries[OUT+"/source.mask"],{bytes:MASK.bytes,encoding:"LSB0-COLEX-BITSET-V1",entries:TOTAL,set_bits:SELECTED,padding_bits:7},"Mask summary");
const summary=t.objectSummary;ok(object(summary),"Object summary");integer(summary.unique_objects,1,64,"Object count");eq(summary.unique_objects,m.objects,"All manifest objects");eq(summary.raw_objects_checked,summary.unique_objects,"Every object checked");const rawRefs={},partRefs=[];for(const file of Object.values(m.files))for(const part of file.parts){partRefs.push(part);if(Object.hasOwn(rawRefs,part.file))eq(rawRefs[part.file],part.raw,"Repeated raw part identity");else rawRefs[part.file]=part.raw;}eq(summary.part_inflations,partRefs.length,"One bounded inflate per file-part reference");eq(summary.raw_part_pins,rawRefs,"Exact raw part hash closure");eq(summary.unique_gzip_bytes,m.emission.gzip_bytes,"Exact unique gzip bytes");integer(summary.maximum_raw_part_bytes,1,M,"Raw part cap");eq(summary.verified_raw_file_bytes,rawTotal,"Verified bytes");eq(summary.captured_metadata_bytes,textTotal,"Text bytes");eq(summary.captured_binary_bytes,4*TOTAL+TOTAL+MASK.bytes,"Binary bytes");
eq(Object.keys(summary.raw_part_pins).length,summary.unique_objects,"Raw part pin count");
for(const value of Object.values(summary.raw_part_pins))pin(value,M);

const jsonFile=name=>{const full=name==="complete.json"?P+"/complete.json":OUT+"/"+name;ok(Object.hasOwn(t.captured,full),"Metadata file "+name);return u.parse(t.captured[full]);};
const partPin=p=>{ok(object(p),"Input pin");return {bytes:p.bytes,sha256:p.sha256};};
const merge=(...maps)=>{const out={};for(const map of maps)for(const[k,v]of Object.entries(map)){const p=partPin(v);pin(p,32*M);if(Object.hasOwn(out,k))eq(out[k],p,"Conflicting input "+k);else out[k]=p;}return out;};
const initial=merge(a.files,{[P+"/authority.json"]:AUTH});eq(Object.keys(a.files).length,33,"Static file count");eq(Object.keys(initial).length,34,"Initial closure");
const dataPins=Object.fromEntries(DATA.map(n=>[OUT+"/"+n,filePins[OUT+"/"+n]])),resultPins=Object.fromEntries(RESULTS.map(n=>[OUT+"/"+n,filePins[OUT+"/"+n]]));
const prepared=merge(initial,dataPins),proof=merge(prepared,resultPins),defaults=merge(proof,{[OUT+"/verified.json"]:filePins[OUT+"/verified.json"],[P+"/complete.json"]:filePins[P+"/complete.json"]});
eq([Object.keys(prepared).length,Object.keys(proof).length,Object.keys(defaults).length],[38,43,45],"Exact prepared/receipt/default closures");
const src=jsonFile("source.json");keys(src,["format","candidate_only","complete_source","scope","proof_inputs","supports"],"Source data");
ok(src.format==="ALTERNATE30-DIRECT-H7-SOURCE-V1"&&src.candidate_only===true&&src.complete_source===false,"Prepared source status");eq(src.scope,SCOPE,"Source scope");eq(src.proof_inputs,initial,"Source initial inputs");
ok(Array.isArray(src.supports),"Retained source rows");const K=src.supports.length;integer(K,1,1651,"Retained row count");
const rows=src.supports,reply=[],locals=[],initialOWIN=[],candidateOrder=[];let previousCandidate=-1;
const xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],lines=[];
for(let x=0;x<125;x++)for(let y=x+1;y<125;y++){const q=xyz(x),r=xyz(y),delta=r.map((v,j)=>v-q[j]);if(delta.some(v=>v%4))continue;const step=delta.map(v=>v/4);if(step.some(v=>Math.abs(v)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(q[0]+k*step[0])+5*(q[1]+k*step[1])+q[2]+k*step[2]));}
eq(lines.length,109,"Ordinary line geometry");const live=lines.filter(l=>!l.some(p=>O.includes(p)));eq(live.length,71,"Live initial lines");eq(Math.max(...live.map(l=>l.filter(p=>B.includes(p)).length)),1,"No X7 win by fixed-base occupancy");
const won=x=>lines.some(l=>l.every(p=>x.has(p)));
ok(!won(new Set(O)),"No earlier O6 win");
for(let i=0;i<K;i++){
 const row=rows[i];ok(Array.isArray(row)&&row.length===3,"Flat row shape");const[oo,axis,masks]=row;
 ok(Array.isArray(oo)&&oo.length===7&&oo.every((p,j)=>Number.isInteger(p)&&p>=0&&p<125&&(j===0||oo[j-1]<p)),"Sorted final O");
 ok(O.every(p=>oo.includes(p))&&!B.some(p=>oo.includes(p)),"Exact final O set");const extra=oo.filter(p=>!O.includes(p));eq(extra.length,1,"One initial reply");
 integer(axis,0,2,"Slice axis");ok(Array.isArray(masks)&&masks.length===5,"Five masks");for(const mask of masks)integer(mask,0,(1<<25)-1,"25-bit support mask");
 const key=enc(row);ok(candidateIndices.has(key),"Retained exact original row");const ci=candidateIndices.get(key);ok(ci>previousCandidate,"Retained original candidate order");previousCandidate=ci;candidateOrder.push(ci);
 reply.push(extra[0]);const support=new Uint8Array(125);
 for(let p=0;p<125;p++){const coord=xyz(p);let local=0;for(let a=0;a<3;a++)if(a!==axis)local=5*local+coord[a];if((masks[coord[axis]]>>>local)&1){support[p]=1;ok(!B.includes(p)&&!oo.includes(p),"Free fixed local support");}}
 locals.push(support);initialOWIN.push(won(new Set(oo)));
}
const normalized=K+"\n"+rows.map((row,i)=>[reply[i],row[1],...row[2]].join(" ")+"\n").join("");
eq(t.captured[OUT+"/source.txt"],normalized,"Exact native normalized input");
const groups=Array.from({length:K},()=>[]),forced=[],forcedDetails=[],C2=n=>n*(n-1)/2,C3=n=>n*(n-1)*(n-2)/6;
let index=0,actualBindings=0;
for(let k=2;k<115;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){
 eq(index,i+C2(j)+C3(k),"Selector colex");const off=4*index,token=(coverage[off]|coverage[off+1]<<8|coverage[off+2]<<16|coverage[off+3]<<24)>>>0;
 if(!included(index)){eq(token,0,"Zero token outside literal domain");index++;continue;}
 integer(token,1,K,"Selected token");const q=reply[token-1],extra=[V[i],V[j],V[k]];
 ok(!extra.includes(q)&&extra.every(p=>!locals[token-1][p]),"Actual free reply/local support");
 if(flags[index]===2){
  const x=new Set([...B,...extra]),holes=[...new Set(live.filter(l=>l.filter(p=>x.has(p)).length===4).map(l=>l.find(p=>!x.has(p))))].sort((a,b)=>a-b);
  eq(holes,[q],"Actual unique hole blocked");forced.push({index,hole:q});forcedDetails.push({index,hole:q,x:[...x].sort((a,b)=>a-b)});
 }
 groups[token-1].push(index);actualBindings++;index++;
}
eq([index,actualBindings],[TOTAL,SELECTED],"Exact selector domain");
eq(forced,[{index:243,hole:20},{index:48873,hole:100},{index:60218,hole:100},{index:124075,hole:20}],"Four selected forced bindings");
eq(forcedDetails,a.expected.forced_initial,"Frozen actual forced boards");ok(groups.every(g=>g.length>0),"Every retained row used");
const bindingLines=[];for(let r=0;r<K;r++)for(const index of groups[r])bindingLines.push(enc([index,reply[r],r+1]));
const bindingSHA=u.sha(u.bytes(bindingLines.join("")));
const nativeExpected=selecting=>({format:"ALTERNATE30-DIRECT-H7-NATIVE-V1",complete_matching_binding_gate:!selecting,candidate_selection_only:selecting,raw_positions:TOTAL,selected_positions:SELECTED,excluded_positions:TOTAL-SELECTED,raw_counts:rawCounts,selected_counts:chosenCounts,uncovered:0,direct_positions:SELECTED,used_originals:K,fresh_actual_matchings:SELECTED,forced_initial_replies_checked:4,all_selected_X7_nonwinning:true,saved_matching_truth_used:false});
const geometry={frame:FRAME,raw_positions:TOTAL,selected_positions:SELECTED,raw_counts:rawCounts,selected_counts:chosenCounts,selected_forced:forced,all_selected_X7_nonwinning:true,all_initial_forced_holes_unique:true};
const n=jsonFile("native.json");eq(n,{native:nativeExpected(false),independent_Python:geometry,flags:FLAGS,selected_mask:MASK},"Exact fresh native/Python receipt");
const selection=jsonFile("selection.json"),assembly=jsonFile("assembly.json");
const selectionKeys=["format","candidate_only","complete_source","scope","initial_inputs","raw_candidate_rows","unique_candidate_rows","locally_rejected_rows","locally_checked_rows","native_selection","unresolved_count","unresolved_sample","saved_candidate_selector_used","candidate_validity_inherited"];
keys(selection,selectionKeys,"Assembly selection");integer(selection.locally_checked_rows,K,1651,"Fresh local checked rows");integer(selection.locally_rejected_rows,0,1651-K,"Rejected local rows");eq(selection.locally_checked_rows+selection.locally_rejected_rows,1651,"Local candidate partition");
eq(selection,{format:"ALTERNATE30-DIRECT-H7-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope:SCOPE,initial_inputs:initial,raw_candidate_rows:1651,unique_candidate_rows:1651,locally_rejected_rows:selection.locally_rejected_rows,locally_checked_rows:selection.locally_checked_rows,native_selection:nativeExpected(true),unresolved_count:0,unresolved_sample:[],saved_candidate_selector_used:false,candidate_validity_inherited:false},"Exact pre-retention selection report");
eq(assembly,{...selection,data:dataPins,retained_supports:K,direct_positions:SELECTED,all_selected_roots_have_candidates:true},"Exact completed assembly");
const cert=jsonFile("certificates.json");eq(cert,{format:"ALTERNATE30-DIRECT-H7-CERTIFICATES-COMPLETE-V1",scope:SCOPE,direct_actual_checks:SELECTED,direct_binding_sha256:bindingSHA,original_local_games:K,forced_initial_replies:forced,candidate_validity_inherited:false,saved_candidate_selector_used:false},"Exact actual-board certificate receipt");
const runtime=jsonFile("runtime.json");keys(runtime,["format","scope","source_replies","direct_certificates","outside_domain_rejections","source_opaque_public_payloads","max_reply_remaining","all_source_states_issued","closed_and_foreign_states_rejected","runtime_restored_after_nested_exception","loaded_repository_python","proof_inputs"],"Runtime receipt");
ok(Array.isArray(runtime.loaded_repository_python)&&runtime.loaded_repository_python.length>0,"Loaded Python closure");const loaded=runtime.loaded_repository_python;eq(loaded,[...new Set(loaded)].sort(),"Sorted unique loaded modules");
for(const path of loaded)ok(typeof path==="string"&&path.endsWith(".py")&&Object.hasOwn(prepared,path),"Bound loaded repository module");
for(const name of ["verify.py","assemble.py","source.py","ordinary.py","common.py","domains.py","policy.py"])ok(loaded.includes(P+"/"+name),"Own runtime module "+name);
for(const name of ["exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/source_proof/source.py","ordinary-5x5x5/last4_early104_guards/runtime.py","ordinary-5x5x5/three_round/verify.py","ordinary-5x5x5/delayed_counter/response.py"])ok(loaded.includes(name),"Pinned public runtime module");
eq(runtime,{format:"ALTERNATE30-DIRECT-H7-RUNTIME-COMPLETE-V1",scope:SCOPE,source_replies:SELECTED,direct_certificates:SELECTED,outside_domain_rejections:TOTAL-SELECTED,source_opaque_public_payloads:SELECTED,max_reply_remaining:0,all_source_states_issued:true,closed_and_foreign_states_rejected:true,runtime_restored_after_nested_exception:true,loaded_repository_python:loaded,proof_inputs:prepared},"Exact runtime receipts and38-input closure");

const ordinary=jsonFile("ordinary.json"),plays=ordinary.virtual_full_board_plays;
ok(Array.isArray(plays)&&plays.length===K,"One full virtual fixture per retained support");const kinds=new Set();let firstContinuation=null;
for(let r=0;r<K;r++){
 const play=plays[r];keys(play,["source_index","token","initial_X_marks","virtual_steps","virtual_result","ordinary_result","ordinary_already_terminal_at_reply"],"Fixture record");
 eq([play.source_index,play.token,play.initial_X_marks,play.virtual_steps,play.virtual_result,play.ordinary_already_terminal_at_reply],[groups[r][0],r+1,7,56,"DRAW",initialOWIN[r]],"Fixture source and virtual scope");
 ok(play.ordinary_result==="OWIN"||play.ordinary_result==="DRAW","Ordinary fixture terminal");
 if(initialOWIN[r])eq(play.ordinary_result,"OWIN","Initial ordinary win");else if(firstContinuation===null)firstContinuation=groups[r][0];
 kinds.add(play.ordinary_result);
}
ok(firstContinuation!==null,"Real nonterminal ordinary fixture exists");
const ordinaryKinds=[...kinds].sort();ok(typeof ordinary.fixture_step_sha256==="string"&&/^[0-9a-f]{64}$/.test(ordinary.fixture_step_sha256),"Authenticated fixture transcript hash");
eq(ordinary,{format:"ALTERNATE30-DIRECT-H7-ORDINARY-COMPLETE-V1",scope:SCOPE,domain_replies:SELECTED,outside_domain_rejections:TOTAL-SELECTED,all_selected_X7_nonwinning:true,all_initial_forced_holes_blocked:true,all_child_payload_identities_preserved:true,actual_ordinary_timing_checked:true,closed_and_foreign_states_rejected:true,premature_DRAW_rejected:true,virtual_full_board_plays:plays,fixture_step_sha256:ordinary.fixture_step_sha256,ordinary_terminal_kinds:ordinaryKinds,ordinary_OWIN_checked_only_when_observed:true,runtime_restored_after_nested_exception:true,authenticated_parent_bridge_checked:true,proof_inputs:prepared},"Exact ordinary receipt and38-input closure");
const verified=jsonFile("verified.json");
eq(verified,{format:"ALTERNATE30-DIRECT-H7-COMPLETE-V1",complete_source:true,complete_ordinary_H7:true,scope:SCOPE,raw_positions:TOTAL,selected_positions:SELECTED,direct_positions:SELECTED,excluded_positions:TOTAL-SELECTED,original_supports:K,forced_initial_replies_checked:4,runtime_source_replies:SELECTED,runtime_ordinary_replies:SELECTED,runtime_outside_domain_rejections:TOTAL-SELECTED,max_reply_remaining:0,all_selected_matchings_fresh:true,all_direct_certificates_public_checked:true,all_selected_X7_nonwinning:true,all_initial_forced_holes_blocked:true,all_child_payload_identities_preserved:true,all_ordinary_terminal_guards_checked:true,closed_and_foreign_states_rejected:true,runtime_restored_after_nested_exception:true,candidate_validity_inherited:false,saved_candidate_selector_used:false,ordinary_terminal_kinds:ordinaryKinds,virtual_full_board_plays:plays,whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:proof},"Exact complete producer receipt and43-input closure");
const descriptor=jsonFile("complete.json");eq(descriptor,{format:"ALTERNATE30-DIRECT-H7-DEFAULT-V1",root:OUT,authority:AUTH,verified:filePins[OUT+"/verified.json"]},"Exact completed default descriptor");
const performance=jsonFile("performance.json");keys(performance,["seconds","rss_kib","fresh_no_argument_source_and_ordinary_defaults_passed","default_proof_inputs","proof_inputs"],"Performance/default receipt");
finite(performance.seconds,0,5400,"Verifier elapsed bound");integer(performance.rss_kib,1,245760,"Verifier RSS bound");
eq([performance.fresh_no_argument_source_and_ordinary_defaults_passed,performance.default_proof_inputs,performance.proof_inputs],[true,45,43],"Both defaults and exact closures");
eq(jsonFile("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Real isolated termination cases");
const driver=jsonFile("driver_report.json");keys(driver,["format","frame","scope","complete_source","complete_ordinary_H7","whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","phases","artifact_downloads","candidate_validity_inherited","failed","seconds","all_managed_children_stopped_before_export","unreaped_children"],"Driver report");
ok(Array.isArray(driver.phases)&&driver.phases.length===2,"Exactly two source phases");let repoRoot=null,python=null;
for(let i=0;i<2;i++){
 const phase=driver.phases[i],name=i?"verify":"assemble",budget=i?5400:1200;
 keys(phase,["name","argv","limit_seconds","returncode","seconds","log"],"Successful phase record");
 eq([phase.name,phase.returncode],[name,0],"Successful phase order");finite(phase.limit_seconds,0.000001,budget,"Phase time limit");finite(phase.seconds,0,budget+60,"Phase elapsed bound");
 eq(phase.log,filePins[OUT+"/"+name+".log"],"Exact phase log");
 ok(Array.isArray(phase.argv)&&phase.argv.length===8&&phase.argv.every(v=>typeof v==="string"&&v.length<=4096&&!v.includes("\0")),"Bounded phase argv");
 const argv=phase.argv,suffix="/"+P+"/"+name+".py";ok(argv[3].startsWith("/")&&argv[3].endsWith(suffix),"Exact phase script");
 const root=argv[3].slice(0,-suffix.length);ok(root.length>0&&!root.includes("\\")&&!root.split("/").includes(".."),"Canonical absolute checkout");
 if(repoRoot===null){repoRoot=root;python=argv[0];ok(python.startsWith("/"),"Absolute Python executable");}else eq([root,argv[0]],[repoRoot,python],"Shared source checkout/runtime");
 eq(argv,[python,"-B","-u",repoRoot+suffix,"--authority-sha256",AUTH.sha256,"--output",repoRoot+"/"+OUT],"Exact phase invocation");
}
finite(driver.seconds,0,6960,"Driver elapsed bound");
eq(driver,{format:"ALTERNATE30-DIRECT-H7-DRIVER-V1",frame:FRAME,scope:SCOPE,complete_source:true,complete_ordinary_H7:true,whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,phases:driver.phases,artifact_downloads:0,candidate_validity_inherited:false,failed:false,seconds:driver.seconds,all_managed_children_stopped_before_export:true,unreaped_children:[]},"Completed stopped producer process");
const assemblyLine=enc({direct_positions:SELECTED,retained_supports:K,complete_source:false});
const verifyLine=enc({phase:"complete literal direct H7 source",selected_H7:SELECTED,outside_domain:TOTAL-SELECTED,forced_replies:4,ordinary_terminal_kinds:ordinaryKinds,whole_H7_frame_complete:false,whole_H6_router_complete:false});
ok(t.captured[OUT+"/assemble.log"].endsWith(assemblyLine),"Assembly completed stdout marker");
ok(t.captured[OUT+"/verify.log"].endsWith(verifyLine),"Verification completed stdout marker");
return {
 format:"ALTERNATE30-DIRECT-H7-INDEPENDENT-RECOVERY-V1",status:"ACCEPT_COMPLETE_PRODUCER_LITERAL_ORDINARY_H7_SOURCE",
 source:ID,source_binding:textMeta(refs.source_binding),authority:AUTH,candidates:POOL,literal_mask_document:MASK_JSON,literal_mask:MASK,
 original_log:t.original_log,manifest:bundle.pin,output:OUT,
 accepted_output_files:filePins,accepted_default_proof_inputs:defaults,accepted_verified:filePins[OUT+"/verified.json"],accepted_descriptor:filePins[P+"/complete.json"],
 raw_positions:TOTAL,selected_positions:SELECTED,outside_domain:TOTAL-SELECTED,retained_supports:K,
 forced_initial_bindings:forced,direct_binding_sha256:bindingSHA,source_runtime_replies:SELECTED,ordinary_runtime_replies:SELECTED,
 outside_domain_rejections:TOTAL-SELECTED,virtual_full_board_fixtures:K,virtual_steps_per_fixture:56,ordinary_terminal_kinds:ordinaryKinds,
 authenticated_fixture_step_sha256:ordinary.fixture_step_sha256,closures:{initial:34,prepared:38,receipt:43,default:45},max_reply_remaining:0,
 sourceCompletionAccepted:true,complete_source:true,complete_ordinary_H7:true,literal_selected_domain_only:true,
 whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
 independent_checks:{exact_original_source_identity:true,all18_files_and_three_binary_pins:true,full_literal_selector_partition:true,retained_rows_exact_candidate_members:true,actual_free_replies_and_supports:true,four_actual_unique_holes_blocked:true,exact_aggregate_phase_default_closures:true,producer_receipts_and_process_logs:true},
 validity_basis:"Fresh native, public-certificate and runtime execution by the successful pinned producer. This receiver independently checks authenticated bytes, exact domains, actual-board bindings and receipt closure; it does not replay native matching, planar minimax or continuation fixtures.",
 python_or_native_execution:false,public_certificate_replay:false,continuation_fixture_replay:false
};
}

