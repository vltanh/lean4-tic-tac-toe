function deriveCounter362Data(u,g,refs){
"use strict";
const{ok,same,parse,encoded,bytes,rawMeta,sha}=u,eq=(a,b,m)=>ok(same(a,b),m),sort=g.sort;
eq(rawMeta(bytes(refs.candidates)),{bytes:93872,sha256:"3b2884b327f573194028a2ef7ee4da076499ce14637d0f12af62fd28673c9c33"},"Frozen candidates");
const c=parse(refs.candidates),BASE=[0,1,60,120],BEFORE=[4,30,31,33,62,91],HBASE=[0,1,32,60,120],HBEFORE=[4,30,31,33,34,62,91];
const variables=g.B.filter(x=>!BASE.includes(x)&&!BEFORE.includes(x)),hvars=g.B.filter(x=>!HBASE.includes(x)&&!HBEFORE.includes(x));
function rank(x,base,vars){const r=sort(x.filter(p=>!base.includes(p)).map(p=>vars.indexOf(p)));ok(r.length===3&&r[0]>=0&&r[0]<r[1]&&r[1]<r[2],"colex");return r[0]+r[1]*(r[1]-1)/2+r[2]*(r[2]-1)*(r[2]-2)/6;}
const frame={name:"alternate30_h7",base_x:BASE,before_o:BEFORE,degree:3,variables,raw:246905},child={name:"alternate30_counter34_h8",base_x:HBASE,before_o:HBEFORE,degree:3,variables:hvars,raw:234136};
eq(c.frame,child,"Actual H8 frame");ok(c.supports.length===70&&c.targets.length===362,"Exact cardinality");
const indices=c.targets.map(e=>e.H7_index),hindices=c.targets.map(e=>e.H8_index);
eq(indices,sort([...new Set(indices)]),"Literal H7 order");eq(hindices,sort([...new Set(hindices)]),"Literal H8 order");
const scope={frame,raw_positions:246905,selected_positions:362,selected_indices:indices,
child_frame:child,child_indices:hindices,counter_O7:34,forced_X8:32,max_reply_remaining:1};
const statistics={roots:362,callbacks:40182,counter_nodes:362,actual_OWIN_deviations:39820,pure_handoffs:362,max_remaining:1};
const prep=c.supports.map(row=>{const p=g.prepare(row,HBASE,HBEFORE);ok(p&&!g.won(row[0]),"Pure row");return p;});
const bindings=[],hist=[0,0,0,0,0],transcript=[],used=new Set();let queries=0;
for(const item of c.targets){
 const x=item.x7,xx=sort([...x,32]);eq(x,sort([...new Set(x)]),"X7 sorted");eq(xx,item.x8,"Actual forced X8");
 ok(x.length===7&&BASE.every(p=>x.includes(p))&&!x.some(p=>BEFORE.includes(p))&&!x.includes(32)&&!x.includes(34),"Start");
 ok(!g.won(x)&&g.status(x,BEFORE).live_max<4&&!g.won(HBEFORE),"Counter timing");
 eq(rank(x,BASE,variables),item.H7_index,"H7 rank");eq(rank(xx,HBASE,hvars),item.H8_index,"H8 rank");
 const n=g.status(xx,HBEFORE).live_max;ok(n<4,"Quiet H8");hist[n]++;
 let token=0;for(let i=0;i<prep.length;i++){queries++;if(g.match(prep[i],xx)){token=i+1;break;}}ok(token,"Fresh selected matching");
 const row=c.supports[token-1],q=row[0].find(p=>!HBEFORE.includes(p));ok(!xx.includes(q),"Legal O8");used.add(token);
 bindings.push({index:item.H7_index,H8_index:item.H8_index,token,reply:q});
 for(const xp of g.B.filter(p=>!x.includes(p)&&!HBEFORE.includes(p))){
   const actual=sort([...x,xp]);ok(!g.won(actual),"X8 earlier win");const forced=xp===32,answer=forced?q:32;
   ok(!actual.includes(answer)&&!HBEFORE.includes(answer),"Actual O8 legal");
   if(!forced)ok(g.won([...HBEFORE,32]),"Actual O8 win");
   transcript.push([item.H7_index,xp,answer,forced?"pure":"OWIN",0]);
 }
}
eq(hist,[0,62,292,8,0],"H8 live maxima");ok(used.size===70&&transcript.length===40182,"Complete selected universe");
const byToken=bindings.slice().sort((a,b)=>a.token-b.token||a.index-b.index);
const callbackGrouped=[];const transByIndex=new Map();
for(const row of transcript){if(!transByIndex.has(row[0]))transByIndex.set(row[0],[]);transByIndex.get(row[0]).push(row);}
for(const b of byToken)callbackGrouped.push(...transByIndex.get(b.index));
const bindingRaw=byToken.map(b=>encoded([b.index,b.H8_index,b.token,b.reply])).join("");
const callbackRaw=callbackGrouped.map(encoded).join("");
let policies="";const records=[];for(let i=0;i<c.supports.length;i++){const raw=encoded(c.supports[i]);records.push({token:i+1,offset:bytes(policies).length,...rawMeta(bytes(raw))});policies+=raw;}
const index={format:"ALTERNATE30-COUNTER362-INDEX-V1",candidate_only:true,complete_source:false,scope,policies:rawMeta(bytes(policies)),rows:records,bindings};
const sourceText=[String(c.supports.length),...c.supports.map(([o,a,m])=>[o.find(p=>!HBEFORE.includes(p)),a,...m].join(" ")),String(bindings.length),...bindings.map(b=>[b.index,b.H8_index,b.token,b.reply].join(" "))].join("\n")+"\n";
const fixtures=[];for(let token=1;token<=70;token++){const b=byToken.find(r=>r.token===token);fixtures.push({source_index:b.index,token,initial_pure_X_marks:8,virtual_steps:55});}
return{format:"ALTERNATE30-COUNTER362-PREOUTPUT-DATA-AUDIT-V1",candidate_only:true,complete_source:false,
scope,statistics,selected_supports:70,fresh_crossing_queries:queries,H8_live_max:hist,
binding_sha256:sha(bytes(bindingRaw)),callback_sha256:sha(bytes(callbackRaw)),
bindings,fixtures,data:{"index.json":rawMeta(bytes(encoded(index))),"policies.jsonl":rawMeta(bytes(policies)),"source.txt":rawMeta(bytes(sourceText))},
files:{"index.json":encoded(index),"policies.jsonl":policies,"source.txt":sourceText},
ordinary_opening_complete:false,concrete_Lean_instance:false};
}