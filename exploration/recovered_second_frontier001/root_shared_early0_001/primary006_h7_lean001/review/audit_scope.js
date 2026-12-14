function auditPrimary006LeanInputs(u,g,local,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),C=u.parse(refs.candidate),D=u.parse(refs.domain),B=u.parse(refs.bindings);
const BASE=[0,1,60,120],O6=[4,30,31,33,62,91],O7=g.sort(O6.concat(32)),V7=g.B.filter(p=>!BASE.includes(p)&&!O6.includes(p)),V8=V7.filter(p=>p!==32&&p!==34);
const H7SHA="07eca3e61bfeda68513988661ce4dc0694cf50437decb037de78a8d0c2de833b",H8SHA="100a8d596090db25e3166701f25ee2ef24e51e32665b747a9a44ca62907c9850";
function unrank(i,v){let c=2;while((c+1)*c*(c-1)/6<=i)c++;let n=i-c*(c-1)*(c-2)/6,b=1;while((b+1)*b/2<=n)b++;let a=n-b*(b-1)/2;ok(a>=0&&a<b&&b<c&&c<v.length,"colex");return[v[a],v[b],v[c]];}
function rank(t,v){const[a,b,c]=t.map(p=>v.indexOf(p)).sort((a,b)=>a-b);ok(a>=0&&a<b&&b<c,"rank");return a+b*(b-1)/2+c*(c-1)*(c-2)/6;}
function mask(desc,indices,n,sha){ok(desc.encoding==="LSB0-COLEX-BITSET-V1"&&desc.universe===n&&desc.set_bits===150&&desc.bytes===Math.ceil(n/8)&&desc.sha256===sha,"mask descriptor");const data=u.b64decode(desc.base64),expected=new Uint8Array(Math.ceil(n/8));for(const i of indices){ok(Number.isInteger(i)&&i>=0&&i<n,"mask index");expected[i>>3]|=1<<(i&7);}ok(new Set(indices).size===150,"distinct indices");ok(u.b64encode(data)===desc.base64&&u.b64encode(expected)===desc.base64&&u.sha(data)===sha,"literal mask");}
ok(C.format==="PRIMARY023-ADDITIVE-COLD-PROPOSALS-V1"&&C.supports.length===116,"candidate");
ok(D.format==="PRIMARY32-150-COUNTER-DOMAIN-V1"&&D.selected_positions===150&&D.counter_O7===32&&D.forced_X8===34,"domain");
eq(D.frame.base_x,BASE,"baseX");eq(D.frame.before_o,O6,"O6");eq(D.frame.variables,V7,"V7");eq(C.frame.base_x,g.sort(BASE.concat(34)),"childX");eq(C.frame.before_o,O7,"O7");eq(C.frame.variables,V8,"V8");eq(D.child_frame,C.frame,"child frame");
ok(D.frame.degree===3&&C.frame.degree===3&&B.length===150,"degree/count");
eq(B.map(r=>r.index),B.map(r=>r.index).sort((a,b)=>a-b),"sorted indices");
mask(D.H7_mask,B.map(r=>r.index),246905,H7SHA);mask(D.H8_mask,B.map(r=>r.H8_index),234136,H8SHA);
const localMemo=new Map(),rowData=[],localRecords=[];let slices=0,localNodes=0;
for(let t=0;t<C.supports.length;t++){
 const row=C.supports[t],[oo,a,ms]=row;ok(Number.isInteger(a)&&a>=0&&a<3&&ms.length===5&&ms.every(x=>Number.isInteger(x)&&x>=0&&x<2**25),"row");
 eq(oo,g.sort([...new Set(oo)]),"sorted O");ok(oo.length===8&&O7.every(p=>oo.includes(p)),"row O");const q=oo.find(p=>!O7.includes(p));ok(!BASE.includes(q)&&q!==34,"q");
 const ij=g.C.map(c=>c.filter((_,j)=>j!==a)),support=g.B.filter(p=>ms[g.C[p][a]]&(1<<(5*ij[p][0]+ij[p][1])));
 ok(!support.some(p=>oo.includes(p)||BASE.includes(p)||p===34),"support disjoint");
 const prepared=g.prepare(row,BASE.concat(34),O7);ok(prepared,"prepare");
 const layerParts=[];for(let layer=0;layer<5;layer++){
  const edges=g.L.filter(l=>!l.some(p=>oo.includes(p))&&l.every(p=>g.C[p][a]===layer)).map(l=>l.reduce((m,p)=>m|((1<<(5*ij[p][0]+ij[p][1]))&ms[layer]),0)).sort((a,b)=>a-b);
  slices++;const key=edges.join(",");if(!localMemo.has(key)){const r=local(edges,{nodes:1000000,memo:250000,millis:15000});ok(r.result===true,"fresh local game "+t+"/"+layer);localMemo.set(key,r);localNodes+=r.nodes;localRecords.push({edges,nodes:r.nodes,memo:r.memo,pairing:r.pairing});}
  if(edges.length)layerParts.push(edges);
 }
 rowData.push({prepared,support,q,planar_components:layerParts.length,crossings:prepared.slots.length/2});
}
let callbacks=0,wins=0,componentUses=0,crossings=0;const used=new Set(),hist7=[0,0,0,0,0],hist8=[0,0,0,0,0],witnesses=[];
for(const b of B){
 ok(Number.isInteger(b.token)&&b.token>=1&&b.token<=116,"token");const t=unrank(b.index,V7);ok(!t.includes(32)&&!t.includes(34),"endpoints absent");ok(rank(t,V8)===b.H8_index,"H7/H8 mapping");
 const x7=g.sort(BASE.concat(t)),x8=g.sort(x7.concat(34)),r=rowData[b.token-1];ok(r.q===b.reply,"reply");
 ok(!g.won(x7)&&!g.won(x8)&&!g.won(x7.concat(b.reply)),"actual X timing/safeQ");ok(g.won(O7.concat(34)),"counter win");ok(g.match(r.prepared,x8),"fresh selected crossing");
 used.add(b.token);componentUses+=r.planar_components+r.crossings;crossings+=r.crossings;
 hist7[g.status(x7,O6).live_max]++;hist8[g.status(x8,O7).live_max]++;
 const free=g.B.filter(p=>!x7.includes(p)&&!O7.includes(p));ok(free.length===111,"actual callbacks");
 for(const p of free){callbacks++;ok(!g.won(x7.concat(p)),"X-before-O");if(p!==34){ok(!x7.includes(34)&&!O7.includes(34)&&g.won(O7.concat(34)),"ordinary OWIN");wins++;}}
 witnesses.push({index:b.index,H8_index:b.H8_index,token:b.token,reply:b.reply,x7,x8,crossing_pairs:r.crossings,components:r.planar_components+r.crossings});
}
ok(used.size===116&&callbacks===16650&&wins===16500,"full scope");
eq(hist7,[0,0,74,76,0],"H7 histogram");eq(hist8,[0,0,74,76,0],"H8 histogram");
const ledger=u.parse(refs.generator_port);let replay=refs.baseline_generator;for(const e of ledger.edits){const count=replay.split(e.before).length-1;ok(count===e.count,"generator port count");replay=replay.split(e.before).join(e.after);}ok(replay===refs.generator&&ledger.groups===16,"exact generator port");
const report={format:"PRIMARY006-H7-LEAN-INPUT-AUDIT-V1",inputs:Object.fromEntries(["candidate","domain","bindings","generator","baseline_generator","generator_port"].map(k=>[k,u.rawMeta(u.bytes(refs[k]))])),H7_positions:150,pure_leaf_bindings:150,candidate_rows:116,used_supports:116,selected_crossing_matchings:150,planar_slices:slices,distinct_local_games:localMemo.size,local_states:localNodes,component_uses:componentUses,crossing_pairs:crossings,actual_X8_interfaces:callbacks,actual_OWIN_deviations:wins,own_reply_safety_checks:150,H7_live_max:hist7,H8_live_max:hist8,H7_mask_sha256:H7SHA,H8_mask_sha256:H8SHA,generator_groups:16,generator_replacements:16,explicit_book_compilation_required:true,native_or_public_receipts_are_not_Lean_premises:true,Python_or_Lean_executed:false,concrete_Lean_instance:false};
return {report,witnesses,local_games:localRecords};
}
