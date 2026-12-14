function hard73AdaptiveTransfer(u,git,inputs,options){
"use strict";options=options||{};
const eq=(a,b,m)=>u.ok(u.same(a,b),m),sort=a=>a.slice().sort((a,b)=>a-b),B=Array.from({length:125},(_,p)=>p),C=B.map(p=>[p/25|0,(p/5|0)%5,p%5]),L=[];
function lex(a,b){for(let i=0;i<Math.min(a.length,b.length);i++)if(a[i]!==b[i])return a[i]-b[i];return a.length-b.length;}
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){const d=[dx,dy,dz];if(d.find(v=>v)!==1)continue;for(const p of B){const c=C[p];if(c.some((v,k)=>v+4*d[k]<0||v+4*d[k]>4))continue;L.push(Array.from({length:5},(_,k)=>25*(c[0]+k*dx)+5*(c[1]+k*dy)+c[2]+k*dz));}}
L.sort(lex);u.ok(L.length===109&&new Set(L.map(l=>l.join(","))).size===109,"Independent109 lines");
const won=x=>L.some(l=>l.every(p=>x.includes(p))),free=(x,o)=>B.filter(p=>!x.includes(p)&&!o.includes(p)),inc=B.map(p=>L.flatMap((l,i)=>l.includes(p)?[i]:[])),counts=x=>L.map(l=>l.filter(p=>x.includes(p)).length),nextWin=(n,p)=>n.some(v=>v===5)||inc[p].some(i=>n[i]===4);
function choose(n,k){if(n<k)return 0;let v=1;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return v;}
const rank=(v,V)=>sort(v).reduce((s,p,k)=>{const j=V.indexOf(p);u.ok(j>=0,"Literal colex variable");return s+choose(j,k+1);},0);
function unrank(i,V){let n=V.length-1,a=[];for(let k=3;k>=1;k--){while(choose(n,k)>i)n--;a.unshift(V[n]);i-=choose(n,k);n--;}u.ok(i===0,"Exact unrank");return a;}
const pin=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)}),M=u.parse(inputs.union),R=u.parse(inputs.residual);
u.ok(git.gitBlob(inputs.union)==="3ca630c044d3132d14ea4cbe9c5631ba35c1999f","Frozen214-row adaptive union");
u.ok(git.gitBlob(inputs.residual)==="534cb5c84491fab91f176bb1ab8e18446362d28c","Current141 residual");
u.ok(git.gitBlob(inputs.local)==="34d8b8c2ff7754c601af9318363f8c454bf60b9f","Unchanged local recurrence");
const X4=[0,1,60,120],O4=[4,31,33,62],O6=[4,30,31,33,62,91],O7=sort([...O6,32]),V7=free(X4,O6),V8=free([...X4,34],O7);
eq(R.frame.base_x,sort([...X4,34]),"Residual X base");eq(R.frame.before_o,O7,"Residual O base");eq(R.frame.variables,V8,"Residual variable census");
const bytes=u.b64decode(R.target_mask.base64);u.ok(bytes.length===R.target_mask.bytes&&u.sha(bytes)===R.target_mask.sha256,"Residual mask identity");
const all=[];for(let i=0;i<R.frame.raw;i++)if(bytes[i>>3]&(1<<(i&7))){const v=unrank(i,V8);u.ok(rank(v,V8)===i,"Residual roundtrip");all.push({H7:rank(v,V7),H8:i,variables:v});}
u.ok(all.length===141,"141 exact current targets");const hard=all.filter(r=>r.variables.includes(20)&&r.variables.includes(100)).map((r,ordinal)=>({...r,ordinal,v:r.variables.find(p=>p!==20&&p!==100)}));u.ok(hard.length===73&&R.hard_pair_count===73,"Exact73 hard domain");u.ok(M.rows.length===214,"214 unique row union");
const local=eval("("+inputs.local+")"),games=new Map(),localLimits={nodes:250000,memo:250000,millis:15000};let localStates=0;
for(const entry of M.rows){const[o,a,m]=entry.row,bit=p=>{const uv=C[p].filter((_,k)=>k!==a);return 1<<(5*uv[0]+uv[1]);};u.ok(o.length===9&&new Set(o).size===9&&O7.every(p=>o.includes(p))&&!won(o),"Live library O9");u.ok([0,1,2].includes(a)&&m.length===5&&m.every(n=>Number.isInteger(n)&&n>=0&&n<33554432),"Mask shape");for(const q of o)u.ok(!(m[C[q][a]]&bit(q)),"O outside support");
 for(let h=0;h<5;h++){const edges=sort([...new Set(L.filter(l=>!l.some(q=>o.includes(q))&&l.every(q=>C[q][a]===h)).map(l=>l.reduce((n,q)=>n|bit(q),0)&m[h]))]),key=edges.join(",");if(games.has(key))continue;const r=local(edges.slice(),localLimits);u.ok(r.result===true,"Fresh local support nonloss");games.set(key,{edges,nodes:r.nodes,nonloss:true});localStates+=r.nodes;}
}
let matchChecks=0,nontrivial=0;
function prepare(entry,base,before){const[o,a,m]=entry.row;if(!before.every(p=>o.includes(p)))return null;const bit=p=>{const uv=C[p].filter((_,k)=>k!==a);return 1<<(5*uv[0]+uv[1]);},excluded=B.map(p=>o.includes(p)||!!(m[C[p][a]]&bit(p)));if(base.some(p=>excluded[p]))return null;const cross=L.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>C[p][a]===C[l[0]][a])),adj=cross.flatMap(l=>{const cells=l.filter(p=>!base.includes(p)&&!excluded[p]);return[cells,cells];});if(adj.some(a=>a.length<2))return null;return{entry,excluded,adj};}
function match(prep,p,xn){matchChecks++;if(!prep||prep.excluded[p]||nextWin(xn,p))return false;nontrivial++;const adj=prep.adj;if(adj.some(a=>a.length-(a.includes(p)?1:0)<2))return false;const own=new Int16Array(125),assigned=new Int16Array(adj.length);own.fill(-1);assigned.fill(-1);
 for(let start=0;start<adj.length;start++){const queue=[start],ss=new Set([start]),sc=new Set(),parent=new Int16Array(125);parent.fill(-1);let end=-1;for(let h=0;h<queue.length&&end<0;h++)for(const q of adj[queue[h]]){if(q===p||sc.has(q))continue;sc.add(q);parent[q]=queue[h];if(own[q]<0){end=q;break;}if(!ss.has(own[q])){ss.add(own[q]);queue.push(own[q]);}}if(end<0)return false;while(end>=0){const s=parent[end],old=assigned[s];assigned[s]=end;own[end]=s;end=old;}}
 const a=Array.from(assigned);u.ok(new Set(a).size===a.length&&a.every((q,k)=>q!==p&&adj[k].includes(q)),"Exact crossing matching witness");return true;
}
const start=options.start??0,end=options.end??hard.length;u.ok(Number.isInteger(start)&&Number.isInteger(end)&&start>=0&&start<=end&&end<=hard.length,"Census range");
const results=[];let historyChecks=0,x8Checks=0,x9Checks=0;
for(let ordinal=start;ordinal<end;ordinal++){const target=hard[ordinal],X7=sort([...X4,...target.variables]),X8=sort([...X7,34]),n7=counts(X7),n8=counts(X8),histories=[];
 for(const a of target.variables)for(const b of target.variables.filter(p=>p!==a)){const c=target.variables.find(p=>p!==a&&p!==b),x5=sort([...X4,a]),o5=sort([...O4,91]),x6=sort([...x5,b]);historyChecks++;u.ok(!won(x5)&&!won(o5)&&!won(x6)&&!won(O6)&&!won([...x6,c])&&!won(O7),"Earlier original history");histories.push([a,b,c]);}
 const initial=[];for(const p of free(X7,O7)){x8Checks++;const xwin=nextWin(n7,p);initial.push([p,xwin?"XWIN":p===34?"NODE":"OWIN",xwin?null:p===34?null:34]);if(!xwin&&p!==34)u.ok(won([...O7,34]),"Off-hole actual O8 win");}
 const initialSafe=initial.length===111&&initial.every(r=>r[1]!=="XWIN"),routes=[];
 for(const q of [24,104]){if(X8.includes(q)||O7.includes(q)){routes.push({O8:q,legal:false,reason:"O8_OCCUPIED",resolved:0,unresolved_X9:[]});continue;}const O8=sort([...O7,q]),domain=free(X8,O8);u.ok(domain.length===109&&!won(O8),"Live109 route domain");
 const matrix=[];for(const entry of M.rows){const prep=prepare(entry,X8,O8);if(!prep)continue;const covered=domain.filter(p=>match(prep,p,n8));if(covered.length)matrix.push({row:entry.id,covered_X9:covered});}
 const bindings=[],unresolved=[];for(const p of domain){x9Checks++;if(nextWin(n8,p)){bindings.push({X9:p,kind:"UNRESOLVED",reason:"X9_WINS_BEFORE_O9"});unresolved.push(p);continue;}const d=matrix.find(r=>r.covered_X9.includes(p));if(!d){bindings.push({X9:p,kind:"UNRESOLVED",reason:"NO_MATCH_IN_FROZEN_LIBRARY"});unresolved.push(p);continue;}const o=M.rows[d.row].row[0],reply=o.find(r=>!O8.includes(r));u.ok(reply!==undefined&&!X8.includes(reply)&&reply!==p,"Legal actual O9");bindings.push({X9:p,O9:reply,kind:"PURE",row:d.row});}
 routes.push({O8:q,legal:true,before_X9_O:O8,matrix,bindings,unresolved_X9:unresolved,resolved:109-unresolved.length,candidate_complete:initialSafe&&unresolved.length===0});
 }
 results.push({...target,X7,X8,earlier_histories:histories,initial_X8_records:initial,initial_X8_safe:initialSafe,routes});
}
return{format:"HARD73-ADAPTIVE-TRANSFER-CENSUS-V1",range:[start,end],inputs:{union:pin(inputs.union),residual:pin(inputs.residual),local:pin(inputs.local)},domain:hard,results,local_limits:localLimits,local_games:Array.from(games.values()),counters:{lines:109,library_rows:M.rows.length,fresh_unique_local_games:games.size,fresh_optimized_states:localStates,matching_checks:matchChecks,nontrivial_matching_checks:nontrivial,earlier_histories:historyChecks,original_X8_timings:x8Checks,original_X9_timings:x9Checks},candidate_complete_H7:results.filter(r=>r.routes.some(t=>t.candidate_complete)).map(r=>r.H7),candidate_only:true,source_admission:false,native_source_execution:false,ordinary_game_impossibility_claimed:false,original_endpoints_read:0};
}