(function(){
"use strict";
const stable=v=>Array.isArray(v)?"["+v.map(stable).join(",")+"]":v&&typeof v==="object"?"{"+Object.keys(v).sort().map(k=>JSON.stringify(k)+":"+stable(v[k])).join(",")+"}":JSON.stringify(v);
function check(ok,msg){if(!ok)throw Error(msg)}
function pin(text,p,c){check(c.utf8Bytes(text).length===p.bytes,"bytes");check(c.sha256Bytes(c.utf8Bytes(text))===p.sha256,"sha");return JSON.parse(text)}
return function(input,c){
const expected={
remaining:{bytes:108753,sha256:"9a6d8a2a5b0b66a113ee645c027b7aa2f11657bed8952bf45b9abaa44e9b060a"},
legacy:{bytes:6082,sha256:"d479ee0451ddaeab4a2940abe2acf0a2342f772227e2163cc1fe51f1bb608ba0"},
pilot:{bytes:16436,sha256:"9f7b6f1b409d53e7a36005e35182907292a97fe3717c504a3f7d3dbae2d5a24b"},
targets:{bytes:13527,sha256:"ffdb4f00dd4b846bc715d6a491b470ce257c61dfd667a82daf668216a2754c1b"},
plan:{bytes:826805,sha256:"7f3665b5954e6da7c3d0727eb9c1583c0d0dacea60f5d4f21190633193f554b8"}};
const data=Object.fromEntries(Object.entries(expected).map(([k,p])=>[k,pin(input[k],p,c)]));
const B=new Set([0,1,120]),O=new Set([4,31,33,60,62,91]),V=Array.from({length:125},(_,i)=>i).filter(i=>!B.has(i)&&!O.has(i));
const position=new Map(V.map((p,i)=>[p,i])),choose=(n,k)=>{if(k>n||k<0)return 0;let a=1;for(let i=1;i<=k;i++)a=a*(n-i+1)/i;return a};
check(V.length===116&&choose(116,4)===7160245,"degree");
const encode=x=>[...x].filter(i=>!B.has(i)).sort((a,b)=>a-b).reduce((s,p,i)=>s+choose(position.get(p),i+1),0);
function decode(n){check(Number.isInteger(n)&&n>=0&&n<7160245,"rank");const z=[];let top=115;for(let k=4;k>0;k--){while(choose(top,k)>n)top--;z.push(V[top]);n-=choose(top,k);top--}check(n===0,"decode");return [...B,...z].sort((a,b)=>a-b)}
const coord=i=>[i%5,Math.floor(i/5)%5,Math.floor(i/25)],cell=a=>a[0]+5*a[1]+25*a[2],lines=[],lineKeys=new Set();
for(let sx=0;sx<5;sx++)for(let sy=0;sy<5;sy++)for(let sz=0;sz<5;sz++)
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const d=[dx,dy,dz],nz=d.find(v=>v!==0);if(nz!==1)continue;const st=[sx,sy,sz],end=st.map((a,i)=>a+4*d[i]);if(end.some(v=>v<0||v>4))continue;
 const a=Array.from({length:5},(_,j)=>cell(st.map((v,i)=>v+j*d[i]))).sort((a,b)=>a-b),key=a.join(",");if(!lineKeys.has(key)){lineKeys.add(key);lines.push(a)}
}
check(lines.length===109,"109 lines");
for(let i=0;i<lines.length;i++)for(let j=0;j<i;j++)check(lines[i].filter(v=>lines[j].includes(v)).length<=1,"line intersection");
function tactical(x,o){let win=false;const holes=new Set(),tails=[];for(const l of lines){if(l.some(v=>o.has(v)))continue;const missing=l.filter(v=>!x.has(v));if(!missing.length)win=true;else if(missing.length===1)holes.add(missing[0]);else if(missing.length===2)tails.push(missing)}const seen=new Set();let fork=false;for(const t of tails)for(const v of t){if(seen.has(v))fork=true;seen.add(v)}return{win,holes:[...holes].sort((a,b)=>a-b),fork,tails}}
const candidates=new Set();
function extend(base,k,start=0){if(k===0){candidates.add(encode(base));return}for(let j=start;j<V.length;j++){const v=V[j];if(base.has(v))continue;base.add(v);extend(base,k-1,j+1);base.delete(v)}}
for(const l of lines){if(l.some(v=>O.has(v)))continue;for(const missing of l){const base=new Set([...B,...l.filter(v=>v!==missing)]);if(base.has(missing)||base.size>7)continue;extend(base,7-base.size)}}
const fours=new Map(),wins=new Set();
for(const index of candidates){const x=decode(index),t=tactical(new Set(x),O);if(t.win)wins.add(index);else if(t.holes.length===1)fours.set(index,{index,x7:x,reply:t.holes[0],before_o6:[...O].sort((a,b)=>a-b)})}
check(fours.size===5223&&wins.size===11,"global four/win census");
const tacticalParents=[];
for(const [i,t]of fours){const o=new Set([...O,t.reply]),x=new Set(t.x7);if(tactical(x,o).tails.length)tacticalParents.push(i)}
check(tacticalParents.length===108,"tactical parents");
const remaining=data.remaining.indices;check(remaining.length===7087&&stable(remaining)===stable([...new Set(remaining)].sort((a,b)=>a-b)),"zero set");
const zeroFours=remaining.filter(i=>fours.has(i)),old45=data.legacy.root_indices,pilot=data.pilot.complete_indices;
check(data.legacy.complete_exact_subset===true&&old45.length===45,"legacy domain");
check(data.pilot.complete_exact_subset===true&&pilot.length===128&&stable(pilot)===stable(data.targets.targets.map(t=>t.index)),"pilot domain");
check(data.targets.targets.every(t=>stable(t)===stable(fours.get(t.index))),"pilot task bindings");
const k45=new Set(old45),k128=new Set(pilot);check(old45.every(i=>!k128.has(i)),"disjoint exclusions");
check(zeroFours.length===3121&&zeroFours.filter(i=>k45.has(i)).length===31&&zeroFours.filter(i=>k128.has(i)).length===127,"zero intersections");
const eligible=zeroFours.filter(i=>!k45.has(i)&&!k128.has(i)),tasks=eligible.map(i=>fours.get(i));
check(eligible.length===2963&&stable(tasks)===stable(data.plan.targets),"literal target set");
check(eligible.every(i=>!tacticalParents.includes(i)),"no tactical parent");
let bindings=0;const batchCounts=[],pairLines=[];
for(let batch=0;batch<24;batch++){
const ids=eligible.slice(128*batch,128*(batch+1));check(stable(data.plan.batches[batch])===stable({batch,count:ids.length,indices:ids}),"batch "+batch);batchCounts.push(ids.length);
for(const index of ids){const t=fours.get(index),x=new Set(t.x7),o=new Set([...O,t.reply]);check(tactical(x,o).tails.length===0,"old open3");let children=0;
const live=lines.filter(l=>!l.some(v=>o.has(v))).map(l=>({l,count:l.reduce((s,v)=>s+Number(x.has(v)),0)}));
for(let xp=0;xp<125;xp++){if(x.has(xp)||o.has(xp))continue;children++;bindings++;const seen=new Set();
for(const{l,count}of live){const n=count+Number(l.includes(xp));check(n<4,"new H8 four/win");if(n===3){for(const v of l){if(x.has(v)||v===xp)continue;check(!seen.has(v),"new H8 fork");seen.add(v)}}}
}check(children===111,"all111");pairLines.push(index+":"+t.reply+":111");}
}
check(bindings===328893&&batchCounts.slice(0,23).every(n=>n===128)&&batchCounts[23]===19,"partition count");
return{format:"MAIN60-FANOUT-INDEPENDENT-DOMAIN-REVIEW-V1",geometry_only:true,complete_source:false,input_pins:expected,lines:109,degree:4,total:7160245,global_single_fours:5223,global_wins:11,global_tactical_parents:108,current_required_zeros:7087,current_four_zeros:3121,legacy45_intersection:31,pilot128_intersection:127,remaining_parents:2963,batch_counts:batchCounts,all_actual_H8_bindings:bindings,actual_H8_wins:0,actual_H8_fours:0,actual_H8_forks:0,selected_indices_sha256:c.sha256Bytes(c.utf8Bytes(stable(eligible)+"\n")),root_reply_childcount_sha256:c.sha256Bytes(c.utf8Bytes(pairLines.join("\n")+"\n")),native_or_certificate_replay:false};
};
})()
