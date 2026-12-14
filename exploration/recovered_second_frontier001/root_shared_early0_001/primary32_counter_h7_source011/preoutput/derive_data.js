function derivePrimary011Data(u,g,refs){
"use strict";
const {ok,parse,bytes,rawMeta,sha}=u,eq=(a,b,m)=>ok(u.same(a,b),m),sort=g.sort;
const encoded=function encodePythonAsciiJson(value){
"use strict";
function enc(v){
 if(v===null)return"null";
 if(typeof v==="boolean")return v?"true":"false";
 if(typeof v==="number"){if(!Number.isSafeInteger(v)||Object.is(v,-0))throw Error("Only exact integer JSON is admitted");return String(v);}
 if(typeof v==="string"){if([...v].some(c=>c.charCodeAt(0)>127))throw Error("Only ASCII strings are admitted");return JSON.stringify(v);}
 if(Array.isArray(v))return"["+v.map(enc).join(",")+"]";
 if(v&&typeof v==="object"&&(Object.getPrototypeOf(v)===null||Object.getPrototypeOf(v)===Object.prototype))return"{"+Object.keys(v).sort().map(k=>enc(k)+":"+enc(v[k])).join(",")+"}";
 throw Error("Unsupported JSON value");
}
return enc(value)+"\n";
};
const PIN={"candidates":{"bytes":2413,"sha256":"3a45d66e98333982689c647ec8ebe39e12fbead0235396fa5421e7d61a9d2007"},"domain":{"bytes":82905,"sha256":"e2dd33a8060063a0d913037e91e4cc6b100eed02c696046260f1ef57a7c1217c"},"candidate_bindings":{"bytes":115,"sha256":"9601787696a3edb86b2e9f66315c63a725cc12c2ec8f0f93d78bce9da52da704"},"authority":{"bytes":29122,"sha256":"f312b1ab25fc90ac717952d146e7aa5662c38e5624ad477af0cfffb4ab3beea7"},"residual":{"bytes":40814,"sha256":"e326b65c71000f2b45bb66ada4fd660fe0694cb83180a00ac7885aa9aa5166a3"}};
for(const[k,p]of Object.entries(PIN))eq(rawMeta(bytes(refs[k])),p,"Frozen "+k);
const c=parse(refs.candidates),domain=parse(refs.domain),old=parse(refs.candidate_bindings),spec=parse(refs.authority);
ok(c.format==="PRIMARY011-ADDITIVE-COLD-PROPOSALS-V1"&&c.supports.length===2&&c.candidate_only===true&&c.complete_source===false,"Unchanged proposal pool");
ok(old.length===2&&domain.selected_positions===2,"Exact declared size");
const BASE=[0,1,60,120],BEFORE=[4,30,31,33,62,91],HBASE=[0,1,34,60,120],HBEFORE=[4,30,31,32,33,62,91];
const variables=g.B.filter(p=>!BASE.includes(p)&&!BEFORE.includes(p)),hvars=g.B.filter(p=>!HBASE.includes(p)&&!HBEFORE.includes(p));
const frame={name:"alternate30_h7",base_x:BASE,before_o:BEFORE,degree:3,variables,raw:246905};
const child={name:"alternate30_counter32_h8",base_x:HBASE,before_o:HBEFORE,degree:3,variables:hvars,raw:234136};
eq(domain.frame,frame,"H7 frame");eq(domain.child_frame,child,"H8 frame");eq(c.frame,child,"Candidate frame");
const residual=parse(refs.residual),rp={bytes:PIN.residual.bytes,sha256:PIN.residual.sha256,git_blob:"119745150b1ddd02b7f3447e25f4eb0ddc46071f"};
eq(domain.current_residual_input,rp,"Domain residual binding");eq(c.current_residual_input,rp,"Candidate residual binding");
eq(spec.residual_input,{path:spec.prefix+"/residual160.json",...rp},"Authority residual binding");
const exclusion={"accepted_sources":[{"bytes":4198,"git_blob":"a71ac1dc6ebcaa4d40ab00e685e4fb3b32532ba1","path":"exploration/recovery_checkpoint/progress188/review/nine_accepted_source.json","sha256":"59bdadd399917aeac95a1568443c9d8e7cc117be0b28b5b381b032e12762edd5"},{"bytes":4264,"git_blob":"b687fd811d707578df9255371e09834147db3571","path":"exploration/recovery_checkpoint/progress189/review/ten_accepted_source.json","sha256":"a3c1202a951a6597957b9680b9e4604a24833fd6c9e6b570cb7fa4cf1871583a"}],"H7_indices":[121632,121637,122630,123042,123332,123647,123987,124742,125072,191572],"H8_indices":[113711,113716,114616,115012,115292,115597,115927,116662,116984,180784],"accepted_positions_used_only_for_exclusion":true,"source_validity_inherited":false};
eq(domain.disjoint_from_accepted009010,exclusion,"Exact accepted009010 excluded scope");eq(c.disjoint_from_accepted009010,exclusion,"Candidate accepted009010 exclusion");eq(spec.accepted009010_exclusion,exclusion,"Authority accepted009010 exclusion");
ok(residual.format==="PRIMARY-AFTER009010-RESIDUAL-V1"&&residual.target_count===160&&residual.regular_query_count===70&&residual.hard_pair_count===90&&residual.accepted_primary_positions===60235&&residual.full_primary_positions===60395,"Full current residual");
ok(residual.accepted_positions_are_external_premises===true&&residual.accepted_sources_revalidated_here===false&&residual.whole_frame_complete===false&&residual.ordinary_opening_complete===false&&residual.concrete_Lean_instance===false,"Explicit accepted scope only");
eq(residual.accepted_sources,exclusion.accepted_sources,"Accepted predecessor identities");eq(residual.removed_H8_indices,exclusion.H8_indices,"Exact removed ten");
eq(residual.historical_residual,{"bytes":45978,"git_blob":"7f0c242221782da684350d2bbf57197f2ddb58aa","sha256":"e2955fbc734797399d668dbf1895476f5d506f83505fc1d6445da721addb947d"},"Historical170 identity");
eq(residual.frame,child,"Current residual child frame");
const target=residual.target_mask,tm=u.b64decode(target.base64);u.checked(tm,target,29267);
ok(target.encoding==="LSB0-COLEX-BITSET-V1"&&target.universe===234136&&u.b64encode(tm)===target.base64,"Current residual mask");
let targetCount=0;for(const x of tm)for(let bit=0;bit<8;bit++)targetCount+=(x>>bit)&1;ok(targetCount===160,"All residual mask bits");
function mask(name,n){const m=domain[name],v=u.b64decode(m.base64);u.checked(v,m,Math.ceil(n/8));ok(m.encoding==="LSB0-COLEX-BITSET-V1"&&m.universe===n,"Mask shape");if(n%8)ok(v[v.length-1]>>(n%8)===0,"Mask padding");return v;}
const hm=mask("H7_mask",246905),cm=mask("H8_mask",234136),indices=[],hindices=[];
for(let i=0;i<246905;i++)if(hm[i>>3]&(1<<(i&7)))indices.push(i);
for(let i=0;i<234136;i++)if(cm[i>>3]&(1<<(i&7)))hindices.push(i);
ok(indices.length===2&&hindices.length===2,"Literal masks");
ok(hindices.every(i=>tm[i>>3]&(1<<(i&7))),"Every selected H8 belongs to full current residual");
ok(indices.every(i=>!exclusion.H7_indices.includes(i))&&hindices.every(i=>!exclusion.H8_indices.includes(i)),"Both exact masks disjoint from accepted009010");
const maskpin=m=>Object.fromEntries(["encoding","universe","bytes","sha256"].map(k=>[k,m[k]]));
const scope={frame,raw_positions:246905,selected_positions:2,selected_H7_mask:maskpin(domain.H7_mask),child_frame:child,selected_H8_mask:maskpin(domain.H8_mask),counter_O7:32,forced_X8:34,max_reply_remaining:1};
const statistics={roots:2,callbacks:222,counter_nodes:2,actual_OWIN_deviations:220,pure_handoffs:2,max_remaining:1};
eq(spec.scope,scope,"Authority scope");eq(spec.statistics,statistics,"Authority statistics");
const choose=(n,k)=>k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
function decode(i){let k=2;while(k+1<115&&choose(k+1,3)<=i)k++;let r=i-choose(k,3),j=1;while(j+1<k&&choose(j+1,2)<=r)j++;return sort([...BASE,variables[r-choose(j,2)],variables[j],variables[k]]);}
const rank=new Map(hvars.map((p,i)=>[p,i]));
const origins=sort([...new Set(old.map(v=>v.token))]);ok(origins.length===2&&origins.every(t=>Number.isSafeInteger(t)&&1<=t&&t<=2),"Retained tokens");
const remap=new Map(origins.map((t,i)=>[t,i+1])),rows=origins.map(t=>c.supports[t-1]);
const prep=rows.map(row=>{const v=g.prepare(row,HBASE,HBEFORE);ok(v&&!g.won(row[0]),"Exact row geometry");return v;});
function decode8(i){let k=2;while(k+1<113&&choose(k+1,3)<=i)k++;let r=i-choose(k,3),j=1;while(j+1<k&&choose(j+1,2)<=r)j++;return sort([...HBASE,hvars[r-choose(j,2)],hvars[j],hvars[k]]);}
const freshSelections=[];
for(let i=0;i<234136;i++)if(tm[i>>3]&(1<<(i&7))){
 const xx=decode8(i),hits=[];for(let r=0;r<prep.length;r++)if(g.match(prep[r],xx))hits.push(r+1);
 if(hits.length)freshSelections.push([i,hits[0]]);
}
eq(freshSelections,[[114401,2],[156029,1]],"Complete current160 fresh first-fit coverage");
const bindings=[],xs=[],first=new Map(),H7hist=[0,0,0,0,0],H8hist=[0,0,0,0,0],bindingLines=[];
for(let n=0;n<old.length;n++){
 const item=old[n],x=decode(indices[n]),xx=sort([...x,34]),r=x.filter(p=>!BASE.includes(p)).map(p=>rank.get(p));
 ok(Number.isSafeInteger(item.token)&&remap.has(item.token),"Original token");eq(Object.keys(item).sort(),["H8_index","index","reply","token"],"Binding keys");
 ok(item.index===indices[n]&&item.H8_index===hindices[n],"Ordered bindings");
 ok(r[0]+choose(r[1],2)+choose(r[2],3)===item.H8_index,"Actual H8 colex");
 ok(x.length===7&&new Set(x).size===7&&!x.some(p=>BEFORE.includes(p)||p===32||p===34||p===90),"Actual counter domain");
 const a=g.status(x,BEFORE).live_max,z=g.status(xx,HBEFORE).live_max;ok(a<4&&z<4&&!g.won(HBEFORE),"Counter timing");H7hist[a]++;H8hist[z]++;
 const token=remap.get(item.token),row=rows[token-1],q=row[0].filter(p=>!HBEFORE.includes(p));
 ok(q.length===1&&q[0]===item.reply&&!xx.includes(q[0]),"Actual legal O8");
 ok(g.match(prep[token-1],xx),"Fresh selected actual crossing matching");
 eq(freshSelections[n],[item.H8_index,token],"Fresh first-fit binding");
 ok(g.won([...HBEFORE,34]),"Ordinary counter completion");
 const value={index:item.index,H8_index:item.H8_index,token,reply:item.reply};bindings.push(value);xs.push(x);
 if(!first.has(token))first.set(token,value);
 bindingLines.push(encoded([value.index,value.H8_index,token,value.reply]));
}
eq(H7hist,[0,0,0,2,0],"H7 live maxima");eq(H8hist,[0,0,0,2,0],"H8 live maxima");
ok(first.size===2,"Every retained support used");
let policies="",offset=0;const records=[];
for(let i=0;i<rows.length;i++){const raw=encoded(rows[i]),pin=rawMeta(bytes(raw));records.push({token:i+1,offset,...pin});policies+=raw;offset+=pin.bytes;}
ok(offset<=1<<20,"Policy stream cap");
const index={format:"PRIMARY32-COUNTER-INDEX-V1",candidate_only:true,complete_source:false,scope,policies:rawMeta(bytes(policies)),rows:records,bindings,candidate_tokens:origins};
const sourceText=[String(rows.length),...rows.map(([o,a,m])=>[o.find(p=>!HBEFORE.includes(p)),a,...m].join(" ")),String(bindings.length),...bindings.map(b=>[b.index,b.H8_index,b.token,b.reply].join(" "))].join("\n")+"\n";
const initial=Object.fromEntries(Object.entries(spec.files).map(([path,p])=>[path,{bytes:p.bytes,sha256:p.sha256}]));
initial[spec.prefix+"/authority.json"]=rawMeta(bytes(refs.authority));ok(Object.keys(initial).length===35,"Initial closure");
const description={format:"PRIMARY32-COUNTER-DATA-V1",candidate_only:true,complete_source:false,scope,proof_inputs:initial,statistics};
const files={"source.json":encoded(description),"index.json":encoded(index),"policies.jsonl":policies,"source.txt":sourceText};
const fixtures=[],publicBatches=[],runtimeBatches=[];
for(let batch=0;batch<1;batch++){
 const tokens=[],cert=[];for(let token=batch*128+1;token<=Math.min((batch+1)*128,2);token++){
  const b=first.get(token);tokens.push(token);cert.push([token,b.index,b.H8_index,b.reply]);
  fixtures.push({source_index:b.index,token,initial_pure_X_marks:8,virtual_steps:55});
 }
 publicBatches.push({batch,tokens,public_certificate_witnesses:tokens.length,certificate_transcript_sha256:sha(bytes(cert.map(encoded).join("")))});
}
for(let batch=0;batch<1;batch++){
 const firstOrdinal=batch*2048,endOrdinal=Math.min((batch+1)*2048,2),part=bindings.slice(firstOrdinal,endOrdinal),samples=[];
 for(let n=firstOrdinal;n<endOrdinal;n++){const b=bindings[n],x=xs[n],xp=g.B.find(p=>!x.includes(p)&&!HBEFORE.includes(p)&&p!==34);ok(xp!==undefined,"Ordinary sample");
  samples.push([b.index,34,b.reply,"pure",0],[b.index,xp,34,"OWIN",0]);}
 runtimeBatches.push({batch,first_ordinal:firstOrdinal,end_ordinal:endOrdinal,source_replies:part.length,pure_handoffs:part.length,counter_callbacks:2*part.length,actual_OWIN_samples:part.length,binding_sha256:sha(bytes(part.map(b=>encoded([b.index,b.H8_index,b.token,b.reply])).join(""))),sample_callback_sha256:sha(bytes(samples.map(encoded).join("")))});
}
return{format:"PRIMARY32-COUNTER-PREOUTPUT-DATA-AUDIT-V1",candidate_only:true,complete_source:false,
 scope,statistics,raw_candidate_rows:2,retained_supports:2,unused_candidate_rows:0,
 actual_selected_matchings_rechecked:2,full_current160_row_board_checks:320,first_fit_selection_origin:"Fresh complete160-by2 matrix; producer independently repeats selection and matching",
 H7_live_max:H7hist,H8_live_max:H8hist,binding_sha256:sha(bytes(bindingLines.join(""))),
 initial_proof_inputs:initial,candidate_tokens:origins,public_batches:publicBatches,runtime_batches:runtimeBatches,
 fixtures,data:Object.fromEntries(Object.entries(files).map(([n,raw])=>[n,rawMeta(bytes(raw))])),files,bindings,
 local_games_checked:false,public_runtime_executed:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}
