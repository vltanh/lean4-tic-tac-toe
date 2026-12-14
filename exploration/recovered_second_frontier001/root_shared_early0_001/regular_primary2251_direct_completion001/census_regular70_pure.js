function censusRegularPure41Rows(u,git,inputs,options){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),sort=a=>a.slice().sort((a,b)=>a-b),B=Array.from({length:125},(_,p)=>p),C=B.map(p=>[p/25|0,(p/5|0)%5,p%5]),L=[];
function lex(a,b){for(let i=0;i<Math.min(a.length,b.length);i++)if(a[i]!==b[i])return a[i]-b[i];return a.length-b.length;}
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const d=[dx,dy,dz];if(d.find(v=>v)!==1)continue;
 for(const p of B){const c=C[p],end=c.map((v,k)=>v+4*d[k]);if(end.some(v=>v<0||v>4))continue;L.push(Array.from({length:5},(_,k)=>25*(c[0]+k*dx)+5*(c[1]+k*dy)+c[2]+k*dz));}
}
L.sort(lex);u.ok(L.length===109&&new Set(L.map(l=>l.join(","))).size===109,"Independent109 lines");
const won=x=>L.some(l=>l.every(p=>x.includes(p))),free=(x,o)=>B.filter(p=>!x.includes(p)&&!o.includes(p)),inc=B.map(p=>L.flatMap((l,i)=>l.includes(p)?[i]:[])),counts=x=>L.map(l=>l.filter(p=>x.includes(p)).length),nextWin=(n,p)=>n.some(v=>v===5)||inc[p].some(i=>n[i]===4),xy=p=>25*C[p][1]+5*C[p][0]+C[p][2];
function choose(n,k){if(n<k)return 0;let v=1;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return v;}
const rank=(v,V)=>sort(v).reduce((s,p,k)=>{const j=V.indexOf(p);u.ok(j>=0,"Literal colex variable");return s+choose(j,k+1);},0);
function unrank(i,V){let n=V.length-1,a=[];for(let k=3;k>=1;k--){while(choose(n,k)>i)n--;a.unshift(V[n]);i-=choose(n,k);n--;}u.ok(i===0,"Exact unrank");return a;}
const pin=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)}),M=u.parse(inputs.model),R=u.parse(inputs.residual);
u.ok(git.gitBlob(inputs.model)==="a81a7d91313564383628a82593a3194694c5d335","Frozen complete two-root pure model");
u.ok(git.gitBlob(inputs.residual)==="83cceddbc196fb2011e089e7805337f0cb4b7068","Frozen current143 residual");
u.ok(git.gitBlob(inputs.local)==="34d8b8c2ff7754c601af9318363f8c454bf60b9f","Unchanged optimized recurrence");
const X4=[0,1,60,120],O4=[4,31,33,62],O6=[4,30,31,33,62,91],O7=sort([...O6,32]),O8=sort([...O7,2]),O9=sort([...O8,92]),V7=free(X4,O6),V8=free([...X4,34],O7);
eq(R.frame.base_x,sort([...X4,34]),"Residual literal X base");eq(R.frame.before_o,O7,"Residual literal O base");eq(R.frame.variables,V8,"Residual variable census");u.ok(R.frame.degree===3&&R.frame.raw===choose(V8.length,3),"Residual colex universe");
const bytes=u.b64decode(R.target_mask.base64);u.ok(bytes.length===R.target_mask.bytes&&u.sha(bytes)===R.target_mask.sha256,"Residual mask identity");
const all=[];for(let i=0;i<R.frame.raw;i++)if(bytes[i>>3]&(1<<(i&7))){const v=unrank(i,V8);u.ok(rank(v,V8)===i,"Residual roundtrip");all.push({H7:rank(v,V7),H8:i,variables:v});}
u.ok(all.length===143&&R.target_count===143,"143 exact targets");const regular=all.filter(x=>!(x.variables.includes(20)&&x.variables.includes(100)));u.ok(regular.length===70&&R.regular_query_count===70,"Exact70 regular domain");
function transform(row){const[o,axis,m]=row,a=axis===0?1:axis===1?0:2,ms=[0,0,0,0,0];for(const p of B){const ij=C[p].filter((_,k)=>k!==axis);if(m[C[p][axis]]&(1<<(5*ij[0]+ij[1]))){const q=xy(p),uv=C[q].filter((_,k)=>k!==a);ms[C[q][a]]|=1<<(5*uv[0]+uv[1]);}}return[sort(o.map(xy)),a,ms];}
u.ok(Array.isArray(M.library)&&M.library.length===82&&M.roots.length===2,"Frozen82 oriented pure rows");
const rows={direct:M.library.map((entry,id)=>({id,orientation:entry.root===0?"canonical":"xy",original_row:entry.row,row:entry.certificate})),tail:[]};
const local=eval("("+inputs.local+")"),games=new Map();let localStates=0;
for(const kind of ["direct","tail"])for(const entry of rows[kind]){
 const [o,a,m]=entry.row,before=kind==="direct"?O8:O9,bit=p=>{const uv=C[p].filter((_,k)=>k!==a);return 1<<(5*uv[0]+uv[1]);};
 u.ok(o.length===before.length+1&&new Set(o).size===o.length&&before.every(q=>o.includes(q))&&!won(o),"Live literal library O board");
 u.ok([0,1,2].includes(a)&&m.length===5&&m.every(n=>Number.isInteger(n)&&n>=0&&n<33554432),"Library mask shape");
 for(const q of o)u.ok(!(m[C[q][a]]&bit(q)),"O outside reserved mask");
 for(let h=0;h<5;h++){const edges=sort([...new Set(L.filter(l=>!l.some(q=>o.includes(q))&&l.every(q=>C[q][a]===h)).map(l=>l.reduce((n,q)=>n|bit(q),0)&m[h]))]),key=edges.join(",");if(games.has(key))continue;const r=local(edges.slice(),{nodes:250000,memo:250000,millis:1000000000});u.ok(r.result===true,"Fresh transferred local game");games.set(key,{edges,nodes:r.nodes,nonloss:true});localStates+=r.nodes;}
}
let matchChecks=0,actualMatches=0;
function prepare(entry,base,before){
 const [o,a,m]=entry.row,bit=p=>{const uv=C[p].filter((_,k)=>k!==a);return 1<<(5*uv[0]+uv[1]);},excluded=B.map(p=>o.includes(p)||!!(m[C[p][a]]&bit(p)));
 if(base.some(p=>excluded[p]))return null;
 const cross=L.map((l,i)=>({l,i})).filter(z=>!z.l.some(p=>o.includes(p))&&!z.l.every(p=>C[p][a]===C[z.l[0]][a])),adj=cross.flatMap(z=>{const cells=z.l.filter(p=>!base.includes(p)&&!excluded[p]);return[cells,cells];});
 if(adj.some(x=>x.length<2))return null;return{entry,excluded,cross,adj};
}
function match(prep,p,xn){matchChecks++;if(!prep||prep.excluded[p]||nextWin(xn,p))return false;actualMatches++;
 const adj=prep.adj;if(adj.some(a=>a.length-(a.includes(p)?1:0)<2))return false;
 const own=new Int16Array(125),assigned=new Int16Array(adj.length);own.fill(-1);assigned.fill(-1);
 for(let start=0;start<adj.length;start++){const queue=[start],ss=new Set([start]),sc=new Set(),parent=new Int16Array(125);parent.fill(-1);let end=-1;
  for(let h=0;h<queue.length&&end<0;h++)for(const q of adj[queue[h]]){if(q===p||sc.has(q))continue;sc.add(q);parent[q]=queue[h];if(own[q]<0){end=q;break;}if(!ss.has(own[q])){ss.add(own[q]);queue.push(own[q]);}}
  if(end<0)return false;while(end>=0){const s=parent[end],old=assigned[s];assigned[s]=end;own[end]=s;end=old;}
 }
 const a=Array.from(assigned);u.ok(new Set(a).size===a.length&&a.every((q,k)=>q!==p&&adj[k].includes(q)),"BFS exact matching witness");return true;
}
const start=options.start??0,end=options.end??regular.length;u.ok(Number.isInteger(start)&&Number.isInteger(end)&&start>=0&&start<=end&&end<=regular.length,"Census range");
const results=[];let historyChecks=0,x8Checks=0,x9Checks=0,x10Checks=0;
for(let ordinal=start;ordinal<end;ordinal++){
 const target=regular[ordinal],v=target.variables,X7=sort([...X4,...v]),X8=sort([...X7,34]),baseTail=sort([...X8,122]),n7=counts(X7),n8=counts(X8),nt=counts(baseTail),domain=free(X8,O8),td=free(baseTail,O9);
 u.ok(domain.length===109&&td.length===107&&v.every(p=>![2,92,122].includes(p)),"Literal selected route legal");
 const histories=[];for(const a of v)for(const b of v.filter(p=>p!==a)){const c=v.find(p=>p!==a&&p!==b),x5=sort([...X4,a]),o5=sort([...O4,91]),x6=sort([...x5,b]),o6=sort([...o5,30]);historyChecks++;u.ok(!won(x5)&&!won(o5)&&!won(x6)&&!won(o6)&&!won([...x6,c])&&!won(O7),"Original earlier history");histories.push([a,b,c]);}
 const initial=[];for(const p of free(X7,O7)){x8Checks++;const xwin=nextWin(n7,p);initial.push([p,xwin?"XWIN":p===34?"NODE":"OWIN",xwin?null:p===34?2:34]);if(!xwin&&p!==34)u.ok(won([...O7,34]),"Off-hole actual O8 win");}
 const initialSafe=initial.length===111&&initial.every(r=>r[1]!=="XWIN")&&!won(O8)&&!X8.some(p=>O8.includes(p));
 const directMatrix=rows.direct.map(entry=>{const prep=prepare(entry,X8,O8),covered=domain.filter(p=>match(prep,p,n8));return{id:entry.id,covered_X9:covered};});
 const tailMatrix=rows.tail.map(entry=>{const prep=prepare(entry,baseTail,O9),covered=td.filter(p=>match(prep,p,nt));return{id:entry.id,covered_X9:covered};});
 const selectors=[],counterTiming=[],unresolved=[];let direct=0,counter=0;
 for(const p of domain){x9Checks++;const x=sort([...X8,p]),nx=counts(x),xwin=nx.some(n=>n===5);if(xwin){selectors.push({X9:p,kind:"UNRESOLVED",reason:"X9_WINS_BEFORE_O9"});unresolved.push(p);continue;}
  const d=directMatrix.find(z=>z.covered_X9.includes(p));
  if(d){const entry=rows.direct[d.id],q=entry.row[0].find(q=>!O8.includes(q));u.ok(!x.includes(q)&&!O8.includes(q),"Literal direct O9 reply");selectors.push({X9:p,kind:"PURE",O9:q,row:d.id});direct++;continue;}
  selectors.push({X9:p,kind:"UNRESOLVED",reason:"NO_MATCH_IN_FROZEN_PURE_LIBRARY"});unresolved.push(p);
 }
 const complete=initialSafe&&unresolved.length===0,census={direct_PURE:direct,counter_PURE:counter,resolved_X9:direct+counter,unresolved_X9:unresolved.length,root_X8_callbacks:111,X9_callbacks:109,X10_callbacks:counter*107,OWIN_callbacks:110+counter*106,pure_handoffs:direct+counter,node_handoffs:1+counter,controller_nodes:2+counter,total_callbacks:220+counter*107};
 const positive=M.roots.find(r=>r.H7===target.H7);if(positive){eq(selectors,positive.bindings.map(b=>({X9:b.X9,O9:b.O9,kind:"PURE",row:positive.root*41+b.row})),"Independent complete pure selectors");u.ok(complete&&direct===109&&counter===0&&census.total_callbacks===220,"Exact two-node pure positive control");}
 results.push({...target,ordinal,X7,X8,before_X9_O:O8,earlier_histories:histories,initial_X8_records:initial,initial_X8_safe:initialSafe,direct_matrix:directMatrix,tail_matrix:tailMatrix,counter_timing:counterTiming,bindings:selectors,unresolved_X9:unresolved,candidate_complete:complete,counts:census});
}
return{format:"REGULAR70-PURE41-ROW-TRANSFER-CENSUS-V1",range:[start,end],inputs:{model:pin(inputs.model),residual:pin(inputs.residual),local:pin(inputs.local)},library:rows,domain:regular,results,counters:{independent_lines:109,raw_rows:41,with_XY_rows:82,fresh_unique_local_games:games.size,fresh_optimized_states:localStates,raw_matching_checks:matchChecks,nontrivial_matching_checks:actualMatches,earlier_histories_checked:historyChecks,original_X8_timings:x8Checks,original_X9_timings:x9Checks,original_X10_timings:x10Checks},candidate_complete_H7:results.filter(r=>r.candidate_complete).map(r=>r.H7),selector_order:"First compatible pure row; canonical discovery order before XY discovery order; no deeper counter is used",source_admission:false,source_executed:false,ordinary_game_impossibility_claimed:false,original_endpoints_read:0};
}
