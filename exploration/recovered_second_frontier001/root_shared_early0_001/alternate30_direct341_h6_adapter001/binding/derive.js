function deriveAdditional341Binding(refs,u){
"use strict";
const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),enc=v=>u.encoded(v),meta=t=>u.rawMeta(u.bytes(t)),part=p=>({bytes:p.bytes,sha256:p.sha256});
const P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_direct_h7_source001",OUT=P+"/runs/actions-49088580528-1";
const AUTH={bytes:20315,sha256:"f30fc42c6d2e7c1d4922c0be9b76ee714ef5d9e4b10e5c08d3d04d61c9934d06"};
const MASK={bytes:30864,sha256:"78fb1f5ffe15a4130014c201d246cef9fa1aafb2b05f8d8269f95ae514d2ee36"};
const ID={run_id:49088580528,job_id:150999666066,run_attempt:1,head_sha:"5bc9589fcb2e31be7564d6cdfc93e60d45176288",workflow_path:".github/workflows/alternate30_direct_h7_source001.yml"};
const ACCEPT="ACCEPT_COMPLETE_PRODUCER_LITERAL_ORDINARY_H7_SOURCE";
for(const key of ["accepted","authority","source","verified","descriptor","mask_document","closure_report"]){
 ok(typeof refs[key]==="string"&&u.bytes(refs[key]).length<=8*1048576,"Bounded raw "+key);
}
eq(meta(refs.accepted),part(refs.accepted_pin),"Externally authenticated acceptance receipt");
eq(meta(refs.authority),AUTH,"Frozen child authority");
eq(meta(refs.mask_document),{bytes:41351,sha256:"ce5ef2f3527ad026750a73cbe8973869f44282c5aeb688f9b8eb022a899be7d7"},"Frozen literal mask document");
eq(meta(refs.closure_report),{bytes:55146,sha256:"821ab26ef9b4c0e08f99e9f601326142e48164203982f1c59396c0d905d3cde6"},"Independently reproduced H6 closure");
const accepted=u.parse(refs.accepted),authority=u.parse(refs.authority),source=u.parse(refs.source),verified=u.parse(refs.verified),descriptor=u.parse(refs.descriptor),maskDoc=u.parse(refs.mask_document),closure=u.parse(refs.closure_report);
eq(accepted.status,ACCEPT,"Accepted producer boundary");
eq(accepted.source,ID,"Exact original source");eq(accepted.authority,AUTH,"Accepted authority");eq(accepted.output,OUT,"Exact source output");
eq([accepted.sourceCompletionAccepted,accepted.complete_source,accepted.complete_ordinary_H7],[true,true,true],"Completed ordinary child required");
eq([accepted.selected_positions,accepted.max_reply_remaining,accepted.closures.default],[186095,0,45],"Exact completed child scope");
eq([accepted.whole_H7_frame_complete,accepted.whole_H6_router_complete,accepted.ordinary_opening_complete,accepted.concrete_Lean_instance],[false,false,false,false],"No broader completion");
const files=accepted.accepted_output_files,proof=accepted.accepted_default_proof_inputs;
ok(Object.keys(files).length===18&&Object.keys(proof).length===45,"Exact accepted closures");
for(const [name,raw] of [["source.json",refs.source],["verified.json",refs.verified]]){
 eq(meta(raw),files[OUT+"/"+name],"Accepted original "+name);eq(proof[OUT+"/"+name],files[OUT+"/"+name],"Proof pin "+name);
}
eq(meta(refs.descriptor),files[P+"/complete.json"],"Accepted original descriptor");
eq(proof[P+"/complete.json"],files[P+"/complete.json"],"Default descriptor input");
eq(proof[P+"/authority.json"],AUTH,"Authority input");
eq(descriptor,{format:"ALTERNATE30-DIRECT-H7-DEFAULT-V1",root:OUT,authority:AUTH,verified:files[OUT+"/verified.json"]},"Actual default descriptor");
const merged={...verified.proof_inputs,[OUT+"/verified.json"]:meta(refs.verified),[P+"/complete.json"]:meta(refs.descriptor)};
eq(Object.keys(verified.proof_inputs).length,43,"Child receipt closure");eq(merged,proof,"Exact45 child input union");
eq(verified.format,"ALTERNATE30-DIRECT-H7-COMPLETE-V1","Completed child receipt");
eq([verified.complete_source,verified.complete_ordinary_H7,verified.selected_positions,verified.direct_positions,verified.max_reply_remaining],[true,true,186095,186095,0],"Completed child fields");
const base=[0,1,60,120],before=[4,30,31,33,62,91],variables=Array.from({length:125},(_,i)=>i).filter(p=>!base.includes(p)&&!before.includes(p)),rank=new Map(variables.map((p,i)=>[p,i])),C2=n=>n*(n-1)/2,C3=n=>n*(n-1)*(n-2)/6;
const frame={name:"alternate30_h7",base_x:base,before_o:before,degree:3,variables,raw:246905};
const scope={frame,selected_positions:186095,selected_mask:MASK,literal_selected_domain_only:true};
const xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],lines=[];
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const A=xyz(a),B=xyz(b),delta=B.map((v,j)=>v-A[j]);if(delta.some(v=>v%4))continue;
 const step=delta.map(v=>v/4);if(step.some(v=>Math.abs(v)>1))continue;
 lines.push(Array.from({length:5},(_,k)=>25*(A[0]+k*step[0])+5*(A[1]+k*step[1])+A[2]+k*step[2]));
}
eq(lines.length,109,"Independent line count");
ok(Math.max(...lines.filter(l=>!l.some(p=>base.includes(p))).map(l=>l.filter(p=>before.includes(p)).length))<=3,"Every initial O7 is nonterminal");
ok(Math.max(...lines.filter(l=>!l.some(p=>before.includes(p))).map(l=>l.filter(p=>base.includes(p)).length))===1,"Every H6 and X7 is nonwinning");
eq(authority.frame,frame,"Exact child frame");eq(verified.scope,scope,"Completed literal scope");eq(source.scope,scope,"Literal source scope");
eq(source.format,"ALTERNATE30-DIRECT-H7-SOURCE-V1","Pure source table");
ok(Array.isArray(source.supports)&&source.supports.length>0&&source.supports.length<=4096,"Bounded retained row count");
eq(source.supports.length,verified.original_supports,"Retained count");
const initial=Object.fromEntries(Object.entries(authority.files).map(([p,v])=>[p,part(v)]));initial[P+"/authority.json"]=AUTH;
eq(source.proof_inputs,initial,"Exact source input closure");
const mask=u.b64decode(maskDoc.base64);eq(u.rawMeta(mask),MASK,"Literal mask bytes");eq(u.b64encode(mask),maskDoc.base64,"Canonical mask");eq(mask[mask.length-1]>>>1,0,"Mask padding");
ok(typeof refs.coverage_base64==="string"&&refs.coverage_base64.length===1316828,"Bounded coverage base64");
const coverage=u.b64decode(refs.coverage_base64);eq(u.b64encode(coverage),refs.coverage_base64,"Canonical coverage");
eq(coverage.length,987620,"Exact selector size");eq(u.rawMeta(coverage),files[OUT+"/source.coverage"],"Accepted actual selector");eq(proof[OUT+"/source.coverage"],files[OUT+"/source.coverage"],"Selector proof pin");
const dv=new DataView(coverage.buffer,coverage.byteOffset,coverage.byteLength),selected=i=>!!(mask[i>>>3]&(1<<(i&7))),used=new Set();
let covered=0;
for(let i=0;i<246905;i++){const t=dv.getUint32(4*i,true);ok(t<=source.supports.length&&!!t===selected(i),"Exact selector domain");if(t){used.add(t);covered++;}}
eq([covered,used.size],[186095,source.supports.length],"Complete selected partition");
const pairs=[],admitted=[],triples=[],handoffs=[],multiplicity=new Uint8Array(246905);
const childIndex=(a,b,p)=>{const s=[a,b,rank.get(p)].sort((x,y)=>x-y);return s[0]+C2(s[1])+C3(s[2]);};
for(let j=1;j<115;j++)for(let i=0;i<j;i++){
 const index=i+C2(j),x=[...base,variables[i],variables[j]].sort((a,b)=>a-b);
 if(x.includes(90))continue;
 const moves=Array.from({length:125},(_,p)=>p).filter(p=>!x.includes(p)&&!before.includes(p));
 ok(moves.length===113,"Exact H6 degree");
 if(moves.some(p=>!selected(childIndex(i,j,p))))continue;
 admitted.push(index);pairs.push([index,x]);
 for(const p of moves){
  const hi=childIndex(i,j,p),token=dv.getUint32(4*hi,true),row=source.supports[token-1];
  ok(Array.isArray(row)&&row.length===3&&Array.isArray(row[0])&&row[0].length===7,"Flat source row");
  const extra=row[0].filter(q=>!before.includes(q));ok(extra.length===1,"Unique actual O7");
  const q=extra[0];ok(Number.isInteger(q)&&q>=0&&q<125&&!x.includes(q)&&q!==p,"Actual O7 legal");
  eq([...row[0]].sort((a,b)=>a-b),[...before,q].sort((a,b)=>a-b),"Actual final O set");
  triples.push([index,p,hi]);handoffs.push([index,p,hi,q,0,"CONTINUE"]);multiplicity[hi]++;
 }
}
eq(admitted,closure.closure.additional_direct_roots_without90.H6_indices,"Exact additional341 domain");
eq([admitted.length,triples.length],[341,38533],"Exact341/38533 counts");
const transcript=meta(enc(triples));eq(transcript,{bytes:623758,sha256:"f85ae6c64df534bb821a3a49c15339b1379395cfa36d560725c6a661242f926f"},"Frozen complete geometric interface transcript");
const hash=u.sha(u.bytes(handoffs.map(enc).join(""))),hist=Object.fromEntries([0,1,2,3].map(n=>[String(n),0]));
for(const n of multiplicity){ok(n<=3,"At most three H6 predecessors");hist[String(n)]++;}
const dep={format:"ALTERNATE30-DIRECT341-H6-COMPLETED-CHILD-V1",provider_prefix:P,original_source:ID,accepted_completed_source:true,max_reply_remaining:0,scope,authority:AUTH,
 receipt:{path:OUT+"/verified.json",...files[OUT+"/verified.json"]},descriptor:{path:P+"/complete.json",...files[P+"/complete.json"]},proof_inputs:proof,
 source_completion_acceptance:{status:ACCEPT,receipt:meta(refs.accepted)}};
return {format:"ALTERNATE30-DIRECT341-H6-BINDING-DERIVATION-V1",dependency:dep,
 expected:{initial_inputs:52,geometry_transcript:transcript,handoff_sha256:hash},
 admitted_indices:admitted,child_multiplicity:hist,H6_starts:341,X7_interfaces:38533,
 inputs:{accepted:meta(refs.accepted),authority:AUTH,source:meta(refs.source),coverage:u.rawMeta(coverage),verified:meta(refs.verified),descriptor:meta(refs.descriptor),mask_document:meta(refs.mask_document),closure_report:meta(refs.closure_report)},
 complete_local_H6_controller:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
 native_or_public_replay:false,interpretation:"Metadata and exact-board binding only. The completed child is a prerequisite; the new H6 gate must still execute."};
}
