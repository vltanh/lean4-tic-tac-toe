function localDefender(edges,limits){
"use strict";limits=limits||{nodes:1000000,memo:250000,millis:15000};let nodes=0,pairing=0;const memo=new Map(),start=Date.now();
function pc(n){let k=0;for(;n;n&=n-1)k++;return k;}
function reduce(es){es.sort((a,b)=>pc(a)-pc(b)||a-b);const r=[];for(const e of es)if(!r.some(a=>(a&e)===a))r.push(e);return r.sort((a,b)=>a-b);}
function reps(active,es){const sigs=new Set(),r=[];for(let p=active;p;p&=p-1){const bit=p&-p;let s=0;for(let i=0;i<es.length;i++)if(es[i]&bit)s|=1<<i;if(!sigs.has(s)){sigs.add(s);r.push([bit,pc(s)]);}}return r.sort((a,b)=>b[1]-a[1]||a[0]-b[0]).map(r=>r[0]);}
function pairable(es){const slots=es.flatMap(e=>[e,e]).sort((a,b)=>pc(a)-pc(b)),owner=new Int8Array(25);owner.fill(-1);let seen=0;function aug(i){for(let a=slots[i];a;a&=a-1){const p=a&-a,k=31-Math.clz32(p);if(seen&p)continue;seen|=p;if(owner[k]<0||aug(owner[k])){owner[k]=i;return true;}}return false;}for(let i=0;i<slots.length;i++){seen=0;if(!aug(i))return false;}return true;}
function solve(es){if(++nodes>limits.nodes||(nodes%1024===0&&Date.now()-start>limits.millis))throw Error("BUDGET");es=reduce(es);if(!es.length)return true;let active=0;for(const e of es){if(pc(e)<2)return false;active|=e;}const key=es.join(",");if(memo.has(key))return memo.get(key);let answer=true;
if(pairable(es))pairing++;else for(const xp of reps(active,es)){const short=es.map(e=>e&~xp);let forced=0;for(const e of short)if(pc(e)===1){if(forced&&forced!==e){answer=false;break;}forced=e;}if(!answer)break;let found=false;for(const op of forced?[forced]:reps(active&~xp,short)){if(solve(short.filter(e=>!(e&op)))){found=true;break;}}if(!found){answer=false;break;}}
if(memo.size<limits.memo)memo.set(key,answer);return answer;}
let result;try{result=solve(edges);}catch(e){if(e.message!=="BUDGET")throw e;result="UNKNOWN";}return{result,nodes,memo:memo.size,pairing,seconds:(Date.now()-start)/1000};
}
