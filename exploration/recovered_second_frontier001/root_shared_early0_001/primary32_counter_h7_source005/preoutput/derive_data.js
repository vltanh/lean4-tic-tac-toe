function derivePrimary32Data(u,g,refs){
"use strict";
const {ok,parse,encoded,bytes,rawMeta,sha}=u,eq=(a,b,m)=>ok(u.same(a,b),m),sort=g.sort;
const PIN={
 candidates:{bytes:2463,sha256:"2baec99458a25454d8119141af3ab46057f2b5ddc7dda8af3d5d4bedf3e9b69a"},
 domain:{bytes:81976,sha256:"26dae3b4427f782782c0df2c65efd1e34cec11e371260ec66eb40ae574dc0512"},
 candidate_bindings:{bytes:1644,sha256:"e04a536a0637ba001a9c7af1854050616cbb94ffa5a25d0b835054c6e1689f1a"},
 authority:{bytes:26419,sha256:"fe6ebcf29e82ee90764987d070e525fb60355921b95c9cef828d23ae55ab0158"}};
for(const[k,p]of Object.entries(PIN))eq(rawMeta(bytes(refs[k])),p,"Frozen "+k);
const c=parse(refs.candidates),domain=parse(refs.domain),old=parse(refs.candidate_bindings),spec=parse(refs.authority);
ok(c.format==="PRIMARY022-ADDITIVE-COLD-PROPOSALS-V1"&&c.supports.length===12&&c.candidate_only===true&&c.complete_source===false,"Unchanged proposal pool");
ok(old.length===30&&domain.selected_positions===30,"Exact declared size");
const BASE=[0,1,60,120],BEFORE=[4,30,31,33,62,91],HBASE=[0,1,34,60,120],HBEFORE=[4,30,31,32,33,62,91];
const variables=g.B.filter(p=>!BASE.includes(p)&&!BEFORE.includes(p)),hvars=g.B.filter(p=>!HBASE.includes(p)&&!HBEFORE.includes(p));
const frame={name:"alternate30_h7",base_x:BASE,before_o:BEFORE,degree:3,variables,raw:246905};
const child={name:"alternate30_counter32_h8",base_x:HBASE,before_o:HBEFORE,degree:3,variables:hvars,raw:234136};
eq(domain.frame,frame,"H7 frame");eq(domain.child_frame,child,"H8 frame");eq(c.frame,child,"Candidate frame");
function mask(name,n){const m=domain[name],v=u.b64decode(m.base64);u.checked(v,m,Math.ceil(n/8));ok(m.encoding==="LSB0-COLEX-BITSET-V1"&&m.universe===n,"Mask shape");if(n%8)ok(v[v.length-1]>>(n%8)===0,"Mask padding");return v;}
const hm=mask("H7_mask",246905),cm=mask("H8_mask",234136),indices=[],hindices=[];
for(let i=0;i<246905;i++)if(hm[i>>3]&(1<<(i&7)))indices.push(i);
for(let i=0;i<234136;i++)if(cm[i>>3]&(1<<(i&7)))hindices.push(i);
ok(indices.length===30&&hindices.length===30,"Literal masks");
const maskpin=m=>Object.fromEntries(["encoding","universe","bytes","sha256"].map(k=>[k,m[k]]));
const scope={frame,raw_positions:246905,selected_positions:30,selected_H7_mask:maskpin(domain.H7_mask),child_frame:child,selected_H8_mask:maskpin(domain.H8_mask),counter_O7:32,forced_X8:34,max_reply_remaining:1};
const statistics={roots:30,callbacks:3330,counter_nodes:30,actual_OWIN_deviations:3300,pure_handoffs:30,max_remaining:1};
eq(spec.scope,scope,"Authority scope");eq(spec.statistics,statistics,"Authority statistics");
const choose=(n,k)=>k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
function decode(i){let k=2;while(k+1<115&&choose(k+1,3)<=i)k++;let r=i-choose(k,3),j=1;while(j+1<k&&choose(j+1,2)<=r)j++;return sort([...BASE,variables[r-choose(j,2)],variables[j],variables[k]]);}
const rank=new Map(hvars.map((p,i)=>[p,i]));
const origins=sort([...new Set(old.map(v=>v.token))]);ok(origins.length===12&&origins.every(t=>Number.isSafeInteger(t)&&1<=t&&t<=12),"Retained tokens");
const remap=new Map(origins.map((t,i)=>[t,i+1])),rows=origins.map(t=>c.supports[t-1]);
const prep=rows.map(row=>{const v=g.prepare(row,HBASE,HBEFORE);ok(v&&!g.won(row[0]),"Exact row geometry");return v;});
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
 ok(g.won([...HBEFORE,34]),"Ordinary counter completion");
 const value={index:item.index,H8_index:item.H8_index,token,reply:item.reply};bindings.push(value);xs.push(x);
 if(!first.has(token))first.set(token,value);
 bindingLines.push(encoded([value.index,value.H8_index,token,value.reply]));
}
eq(H7hist,[0,0,10,20,0],"H7 live maxima");eq(H8hist,[0,0,10,20,0],"H8 live maxima");
ok(first.size===12,"Every retained support used");
let policies="",offset=0;const records=[];
for(let i=0;i<rows.length;i++){const raw=encoded(rows[i]),pin=rawMeta(bytes(raw));records.push({token:i+1,offset,...pin});policies+=raw;offset+=pin.bytes;}
ok(offset<=1<<20,"Policy stream cap");
const index={format:"PRIMARY32-COUNTER-INDEX-V1",candidate_only:true,complete_source:false,scope,policies:rawMeta(bytes(policies)),rows:records,bindings,candidate_tokens:origins};
const sourceText=[String(rows.length),...rows.map(([o,a,m])=>[o.find(p=>!HBEFORE.includes(p)),a,...m].join(" ")),String(bindings.length),...bindings.map(b=>[b.index,b.H8_index,b.token,b.reply].join(" "))].join("\n")+"\n";
const initial=Object.fromEntries(Object.entries(spec.files).map(([path,p])=>[path,{bytes:p.bytes,sha256:p.sha256}]));
initial[spec.prefix+"/authority.json"]=rawMeta(bytes(refs.authority));ok(Object.keys(initial).length===34,"Initial closure");
const description={format:"PRIMARY32-COUNTER-DATA-V1",candidate_only:true,complete_source:false,scope,proof_inputs:initial,statistics};
const files={"source.json":encoded(description),"index.json":encoded(index),"policies.jsonl":policies,"source.txt":sourceText};
const fixtures=[],publicBatches=[],runtimeBatches=[];
for(let batch=0;batch<1;batch++){
 const tokens=[],cert=[];for(let token=batch*128+1;token<=Math.min((batch+1)*128,12);token++){
  const b=first.get(token);tokens.push(token);cert.push([token,b.index,b.H8_index,b.reply]);
  fixtures.push({source_index:b.index,token,initial_pure_X_marks:8,virtual_steps:55});
 }
 publicBatches.push({batch,tokens,public_certificate_witnesses:tokens.length,certificate_transcript_sha256:sha(bytes(cert.map(encoded).join("")))});
}
for(let batch=0;batch<1;batch++){
 const firstOrdinal=batch*2048,endOrdinal=Math.min((batch+1)*2048,30),part=bindings.slice(firstOrdinal,endOrdinal),samples=[];
 for(let n=firstOrdinal;n<endOrdinal;n++){const b=bindings[n],x=xs[n],xp=g.B.find(p=>!x.includes(p)&&!HBEFORE.includes(p)&&p!==34);ok(xp!==undefined,"Ordinary sample");
  samples.push([b.index,34,b.reply,"pure",0],[b.index,xp,34,"OWIN",0]);}
 runtimeBatches.push({batch,first_ordinal:firstOrdinal,end_ordinal:endOrdinal,source_replies:part.length,pure_handoffs:part.length,counter_callbacks:2*part.length,actual_OWIN_samples:part.length,binding_sha256:sha(bytes(part.map(b=>encoded([b.index,b.H8_index,b.token,b.reply])).join(""))),sample_callback_sha256:sha(bytes(samples.map(encoded).join("")))});
}
return{format:"PRIMARY32-COUNTER-PREOUTPUT-DATA-AUDIT-V1",candidate_only:true,complete_source:false,
 scope,statistics,raw_candidate_rows:12,retained_supports:12,unused_candidate_rows:0,
 actual_selected_matchings_rechecked:30,first_fit_selection_origin:"Frozen candidate audit; producer independently repeats selection and matching",
 H7_live_max:H7hist,H8_live_max:H8hist,binding_sha256:sha(bytes(bindingLines.join(""))),
 initial_proof_inputs:initial,candidate_tokens:origins,public_batches:publicBatches,runtime_batches:runtimeBatches,
 fixtures,data:Object.fromEntries(Object.entries(files).map(([n,raw])=>[n,rawMeta(bytes(raw))])),files,bindings,
 local_games_checked:false,public_runtime_executed:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}
