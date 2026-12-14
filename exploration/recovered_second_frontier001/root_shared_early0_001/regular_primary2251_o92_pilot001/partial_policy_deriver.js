function deriveRegular2251Partial(u,currentRaw,priorRaw,initialReply){
"use strict"; const eq=(a,b,m)=>u.ok(u.same(a,b),m);
const B=Array.from({length:125},(_,p)=>p),C=B.map(p=>[p/25|0,(p/5|0)%5,p%5]),L=[],sort=a=>a.slice().sort((a,b)=>a-b),enc=p=>25*p[0]+5*p[1]+p[2];
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const d=[dx,dy,dz],first=d.find(v=>v!==0);if(first!==1)continue;
 for(const p of B){const c=C[p],end=c.map((v,k)=>v+4*d[k]);if(end.some(v=>v<0||v>4))continue;L.push(Array.from({length:5},(_,k)=>enc(c.map((v,j)=>v+k*d[j]))));}
}
u.ok(L.length===109&&new Set(L.map(l=>sort(l).join(","))).size===109,"Independent 109 directions");
const won=x=>L.some(l=>l.every(p=>x.includes(p))),free=(x,o)=>B.filter(p=>!x.includes(p)&&!o.includes(p)),choose=(n,k)=>{let a=1;for(let j=1;j<=k;j++)a=a*(n-j+1)/j;return a;};
const X4=[0,1,60,120],O4=[4,31,33,62],O6=[4,30,31,33,62,91],vars=[20,24,27],X7=sort([...X4,...vars]),O7=sort([...O6,32]),X8=sort([...X7,34]),frameVariables=free([...X4,34],O7);
const rank=(v,V)=>sort(v).reduce((s,p,k)=>s+choose(V.indexOf(p),k+1),0);
u.ok(rank(vars,free(X4,O6))===2251&&rank(vars,frameVariables)===2251,"Exact colex2251 addresses");
function decode(raw){const r=JSON.parse(raw),m=u.b64decode(r.target_mask.base64);u.ok(m.length===r.target_mask.bytes&&u.sha(m)===r.target_mask.sha256,"Residual mask integrity");eq(r.frame.variables,frameVariables,"Residual literal frame");const all=[],regular=[];for(let i=0;i<r.frame.raw;i++)if(m[i>>3]&(1<<(i&7))){let left=i,top=frameVariables.length-1,indices=[];for(let k=3;k>=1;k--){while(choose(top,k)>left)top--;indices.unshift(top);left-=choose(top,k);top--;}const v=indices.map(i=>frameVariables[i]);all.push(i);if(!(v.includes(20)&&v.includes(100)))regular.push(i);}u.ok(all.length===r.target_count&&regular.length===70,"Exact residual counts");return{r,all,regular};}
const current=decode(currentRaw),prior=decode(priorRaw);eq(current.regular,prior.regular,"All70 regular roots unchanged");u.ok(current.all.includes(2251),"Pilot in current residual");
let histories=0;for(const a of vars)for(const b of vars.filter(v=>v!==a)){const c=vars.find(v=>v!==a&&v!==b),x5=sort([...X4,a]),o5=sort([...O4,91]),x6=sort([...x5,b]),o6=sort([...o5,30]);u.ok(!won(x5)&&!won(o5)&&!won(x6)&&!won(o6)&&!won([...x6,c])&&!won(O7),"Every earlier X-before-O history");histories++;}
u.ok([2,92].includes(initialReply),"Research O8 choices");const O8=sort([...O7,initialReply]),endpoints=[2,92,122].filter(p=>p!==initialReply),counterReply=endpoints[0],forced=122,nodes=[],unresolved=[],records=[];
function node(id,x,o){u.ok(x.length===o.length&&!won(x)&&!won(o)&&new Set([...x,...o]).size===x.length+o.length,"Live ordinary node");const n={id,x:sort(x),o:sort(o),actual_free_cells:125-x.length-o.length,callbacks:[]};nodes.push(n);return n;}
function edge(n,p,q,kind,next){const xx=sort([...n.x,p]);u.ok(!n.x.includes(p)&&!n.o.includes(p)&&!won(xx),"Literal X-before-O");if(q!==null){u.ok(!xx.includes(q)&&!n.o.includes(q),"Legal exposed O reply");u.ok((kind==="OWIN")===won([...n.o,q]),"Literal O terminal status");}const e=[p,q,kind,next];n.callbacks.push(e);records.push([n.id,...e]);}
function unknown(n,p,kind,history){const id="u"+String(unresolved.length).padStart(3,"0");unresolved.push({id,kind,history,x:sort([...n.x,p]),before_o:n.o,reply:null,certificate:null,proved:false});edge(n,p,null,"UNKNOWN",id);}
const root=node("after_O7",X7,O7),middle=node("after_O8",X8,O8);
for(const p of free(root.x,root.o))if(p!==34)edge(root,p,34,"OWIN",null);else edge(root,p,initialReply,"NODE",middle.id);
for(const p of free(middle.x,middle.o)){
 if(endpoints.includes(p)){unknown(middle,p,"endpoint_fallback",[34,p]);continue;}
 const x=sort([...X8,p]),o=sort([...O8,counterReply]),id="after_O9_x"+p,n=node(id,x,o);u.ok(o.join(",")==="2,4,30,31,32,33,62,91,92","Shared preferred O9 board");edge(middle,p,counterReply,"NODE",id);
 for(const t of free(x,o))if(t===forced)unknown(n,t,"forced_tail",[34,p,t]);else edge(n,t,forced,"OWIN",null);
}
for(const n of nodes)eq(n.callbacks.map(r=>r[0]),free(n.x,n.o),"Complete callback domain at each partial node");
const counts={nodes:nodes.length,callbacks:records.length,OWIN:records.filter(r=>r[3]==="OWIN").length,NODE:records.filter(r=>r[3]==="NODE").length,UNKNOWN:unresolved.length,endpoint_fallbacks:unresolved.filter(r=>r.kind==="endpoint_fallback").length,forced_tails:unresolved.filter(r=>r.kind==="forced_tail").length};
eq(counts,{nodes:109,callbacks:11669,OWIN:11452,NODE:108,UNKNOWN:109,endpoint_fallbacks:2,forced_tails:107},"Exact partial policy census");
return{format:"REGULAR2251-EXPLICIT-PARTIAL-POLICY-V1",candidate_only:true,H7:2251,H8:2251,variables:vars,initial_O7:32,forced_X8:34,O8:initialReply,preferred_O9:counterReply,forced_X10:forced,independent_geometry_lines:109,earlier_histories:histories,current_residual_count:current.r.target_count,external_accepted_primary_positions:current.r.accepted_primary_positions,regular_domain_unchanged:true,regular_indices:current.regular,counts,nodes,unresolved,callback_stream_sha256:u.sha(u.bytes(records.map(r=>u.encoded(r)).join(""))),source_admission:false,source_execution:false,ordinary_controller_complete:false,UNKNOWN_has_no_strategy_claim:true,original_endpoints_read:0};
}