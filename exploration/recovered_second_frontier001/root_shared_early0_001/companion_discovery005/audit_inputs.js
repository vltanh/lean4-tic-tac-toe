function auditCompanion005Inputs(targetRaw,hintRaw,seed32Raw,seed34Raw,u){
"use strict";
const {ok,same}=u,T=u.parse(targetRaw),H=u.parse(hintRaw),S=[u.parse(seed32Raw),u.parse(seed34Raw)],B=Array.from({length:125},(_,i)=>i),xy=p=>Math.floor(p/5)%5*25+Math.floor(p/25)*5+p%5;
function moved(r){const ax=[1,0,2][r[1]],m=[0,0,0,0,0];for(const p of B){const z=[Math.floor(p/25),Math.floor(p/5)%5,p%5],a=[0,1,2].filter(v=>v!==r[1]);if(r[2][z[r[1]]]&(1<<(5*z[a[0]]+z[a[1]]))){const q=xy(p),w=[Math.floor(q/25),Math.floor(q/5)%5,q%5],b=[0,1,2].filter(v=>v!==ax);m[w[ax]]|=1<<(5*w[b[0]]+w[b[1]]);}}return[r[0].map(xy).sort((a,b)=>a-b),ax,m];}
function cmp(a,b){if(typeof a==="number")return a-b;for(let i=0;i<Math.min(a.length,b.length);i++){const n=cmp(a[i],b[i]);if(n)return n;}return a.length-b.length;}
function pop(n){let k=0;while(n){n&=n-1;k++;}return k;}
const frames=[];
for(let j=0;j<2;j++){
 const f=T.targets[j].frame,q=j?34:32,other=j?32:34,seed=S[j],hint=H.scopes[j],before=[4,30,31,33,62,91,q].sort((a,b)=>a-b);
 ok(f.name==="alternate30_counter"+q+"_h8"&&same(f.base_x,[0,1,other,60,120])&&same(f.before_o,before),"Exact frame");
 ok(f.degree===3&&f.raw===234136&&same(f.variables,B.filter(p=>!f.base_x.includes(p)&&!before.includes(p))),"Exact113-variable universe");
 ok(same(f.base_x.map(xy).sort((a,b)=>a-b),f.base_x)&&same(before.map(xy).sort((a,b)=>a-b),before),"Frame XY");
 const small=j?T.targets[j].selection.indices:T.targets[j].selection.excluded_indices;ok(small.length===(j?8:64),"Compact selection size");
 const bits=new Uint8Array(29267);let count=0;for(let i=0;i<234136;i++)if(j?small.includes(i):!small.includes(i)){bits[i>>3]|=1<<(i&7);count++;}
 ok(count===T.targets[j].target_count&&count===(j?8:234072)&&bits.reduce((s,v)=>s+pop(v),0)===count,"Exact selected bitset");
 ok(seed.format==="COMPANION-PURE-CANDIDATES-V1"&&seed.candidate_only===true&&seed.complete_source===false&&seed.supports.length===(j?202:302),"Seed candidate scope");
 ok(same(seed.frame.before_o,before)&&same(seed.frame.base_x,f.base_x.concat(90).sort((a,b)=>a-b))&&seed.frame.degree===2&&seed.frame.raw===6216,"Only fixedX90 removed");
 const rows=new Map();for(const r of seed.supports)for(const v of[r,moved(r)]){ok(v[0].length===8&&before.every(p=>v[0].includes(p))&&!v[0].some(p=>f.base_x.includes(p)),"Unchanged legal O8");rows.set(u.encoded(v),v);}
 const imports=[...rows.values()].sort((a,b)=>a[2].reduce((s,v)=>s+pop(v),0)-b[2].reduce((s,v)=>s+pop(v),0)||cmp(a,b));
 ok(same(hint.frame,f)&&hint.ranking.length===(j?80:78)&&hint.available_free_cells_after_reply===109,"Hint scope");
 frames.push({name:"counter"+q,target_count:count,selection:T.targets[j].selection,initial_unknown_bitset:u.rawMeta(bits),original_rows:seed.supports.length,imports:imports.length,import_pool_sha256:u.sha(u.bytes(u.encoded(imports))),masks:new Set(imports.flatMap(r=>r[2])).size,capacity_allowed_replies:hint.ranking.length});
}
let a=7919,b=234136;while(b)[a,b]=[b,a%b];ok(a===1,"Full-cycle modular scan");
ok(same(T.targets[1].selection.indices,T.targets[0].excluded_switched_indices),"Exact8 switches");
return{format:"COMPANION-DISCOVERY005-INPUT-AUDIT-V1",candidate_only:true,complete_source:false,input_pins:{targets:u.rawMeta(u.bytes(targetRaw)),hints:u.rawMeta(u.bytes(hintRaw)),seed32:u.rawMeta(u.bytes(seed32Raw)),seed34:u.rawMeta(u.bytes(seed34Raw))},frames,selected_H8_total:234080,modular_scan:{step:7919,universe:234136,gcd:1,materialized_agenda:false},unknown_bitset_bytes_per_frame:29267,native_or_public_certificate_replay:false,finite_books_materialized:false};
}
