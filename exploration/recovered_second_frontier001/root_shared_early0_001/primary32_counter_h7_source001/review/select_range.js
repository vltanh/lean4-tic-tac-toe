function selectPrimary32Range(poolRaw,domainRaw,u,g,start,end){
"use strict";
const {ok}=u,pool=u.parse(poolRaw),domain=u.parse(domainRaw),rows=pool.supports;
ok(pool.format==="PRIMARY012014016-COMPACT-PROPOSALS-V1"&&pool.candidate_only===true&&pool.complete_source===false&&rows.length===3800,"Exact candidate-only pool");
ok(domain.format==="PRIMARY32-53262-COUNTER-DOMAIN-V1"&&domain.selected_positions===53262,"Exact literal domain");
const bitset=u.b64decode(domain.H8_mask.base64);u.checked(bitset,domain.H8_mask,29267);
const base=domain.child_frame.base_x,before=domain.child_frame.before_o,variables=domain.child_frame.variables;
const rank=new Map(domain.frame.variables.map((p,i)=>[p,i])),choose=(n,k)=>k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
const preps=rows.map(row=>{const p=g.prepare(row,base,before);ok(!!p,"Fixed support geometry");return p;});
const own=new Int16Array(125),seen=new Int16Array(125),occupied=new Uint8Array(125);
let queries=0,rowAttempts=0,ordinal=0;
function matching(prep){
 for(const s of prep.slots){let free=0;for(const p of s)if(!occupied[p])free++;if(free<2)return false;}
 own.fill(-1);seen.fill(0);let stamp=0;
 function aug(i){for(const p of prep.slots[i])if(!occupied[p]&&seen[p]!==stamp){seen[p]=stamp;if(own[p]<0||aug(own[p])){own[p]=i;return true;}}return false;}
 for(let i=0;i<prep.slots.length;i++){stamp++;if(!aug(i))return false;}
 const used=new Uint8Array(prep.slots.length);
 for(let p=0;p<125;p++)if(own[p]>=0){const i=own[p];ok(!occupied[p]&&!prep.excluded[p]&&prep.slots[i].includes(p),"Fresh selected crossing cell");used[i]++;}
 ok(used.every(n=>n===1),"Every duplicated crossing slot has one distinct cell");
 return true;
}
const bindings=[],tokens={};
ok(Number.isSafeInteger(start)&&Number.isSafeInteger(end)&&0<=start&&start<=end&&end<=53262,"Bounded selected range");
outer:for(let k=2;k<113;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){
 const h8=i+choose(j,2)+choose(k,3);if(!(bitset[h8>>3]&(1<<(h8&7))))continue;
 const current=ordinal++;if(current<start)continue;if(current>=end)break outer;
 const extra=[variables[i],variables[j],variables[k]],x=g.sort([...base,...extra]),r=extra.map(p=>rank.get(p)),index=r[0]+choose(r[1],2)+choose(r[2],3);
 ok(!g.won(x),"Actual selected X8 nonwinning");occupied.fill(0);for(const p of x)occupied[p]=1;
 let token=0;
 for(let t=0;t<preps.length;t++){const prep=preps[t];rowAttempts++;if(extra.some(p=>prep.excluded[p]))continue;queries++;if(matching(prep)){token=t+1;break;}}
 ok(token>0,"Every declared selected board freshly matched");const oo=rows[token-1][0],q=oo.filter(p=>!before.includes(p));ok(q.length===1&&!x.includes(q[0]),"Actual legal O8");
 bindings.push({index,H8_index:h8,token,reply:q[0]});tokens[token]=(tokens[token]||0)+1;
}
ok(bindings.length===end-start,"Exact checked range");
return{format:"PRIMARY32-FRESH-CANDIDATE-SELECTION-RANGE-V1",start,end,selected:bindings.length,row_attempts:rowAttempts,matching_queries:queries,bindings,token_counts:tokens,candidate_only:true,complete_source:false,local_games_checked:false,public_runtime_executed:false};
}
