function repairOneRemainingFourH9(u,g,makeLocal,refs,which){
"use strict";const {ok,same,parse,encoded,bytes,rawMeta}=u;
const pins={targets:[4420,"881d72e22d5ee461bef91c9ff7ea04f273934d56c3d920c385f324731d347bfe"],four:[21200,"91c49751246b4b89eaebc5afed6ced4c7688dcdac1beed1de04496ce0090532c"],pool:[445267,"58b5d3f90e184cfd3d5f21a0af74046d398788c29662df3b72a18fac0508e61b"],alternate:[55797,"e20bf81243155b48f88f4d7432ac7b9a6e7ed97f4a27afe2846cda35222cf277"],finite004:[9302,"62d24584212dc5353195eed8eeb6967643992b14707b3e9c63c1536da9a23e44"]};
for(const[k,[n,h]]of Object.entries(pins))ok(same(rawMeta(bytes(refs[k])),{bytes:n,sha256:h}),"Frozen "+k);
const targets=parse(refs.targets),four=parse(refs.four),pool=parse(refs.pool),alternate=parse(refs.alternate),f4=parse(refs.finite004).entries[0].node.book["34"][1];
ok(Number.isInteger(which)&&which>=0&&which<4,"Four representative scope");
const target=targets.representatives[which],f=four.entries.find(e=>e.H7_index===target.H7_index),local=makeLocal(g,{maxStates:800000,maxMillis:15000});
let proposalMatching=0,repairMatching=0,checks=0,unknown=0,positive=null;const reports=[];
function crop(row,x,o){const[,axis,m]=row,ms=m.slice();let removedX=0,removedO=0;for(const p of [...x,...o]){const ij=g.C[p].filter((_,k)=>k!==axis),bit=1<<(5*ij[0]+ij[1]),layer=g.C[p][axis];if(ms[layer]&bit){if(x.includes(p))removedX++;else removedO++;ms[layer]&=~bit;}}return{row:[o,axis,ms],removedX,removedO};}
for(const alt of target.alternatives){if(positive||unknown)break;const x=alt.x9,before=alt.before_o8,endpoint=alt.O8,forced=alt.forced_X9,poss=new Map(),startRepair=repairMatching;
const liveThree=g.L.filter(l=>!l.some(p=>before.includes(p))&&l.filter(p=>x.includes(p)).length===3),holes=g.sort([...new Set(liveThree.flatMap(l=>l.filter(p=>!x.includes(p))))]);
ok(holes.length===2,"Single X live three");
function add(row,origin,retarget){const old=row[0].find(p=>!before.includes(p));for(const q of retarget?holes:[old]){if(!Number.isInteger(q)||x.includes(q)||before.includes(q))continue;const o=g.sort([...before,q]),cr=crop(row,x,o),key=encoded(cr.row);if(!poss.has(key))poss.set(key,{...cr,reply:q,origin:{...origin,retargeted_final_O:retarget,old_O:row[0],reply:q},priority:holes.includes(q)?0:1});}}
for(let i=0;i<f.supports.length;i++){const r=f.supports[i],o=g.sort([...new Set([...r[0],endpoint])]);if(o.length===9)for(const retarget of [false,true])add([o,...r.slice(1)],{source:"own_H8",source_row:i,added_O8:endpoint},retarget);}
for(const[src,rows,oldEndpoint]of [["compact016",pool.supports,32],["alternate005",alternate.supports,34]])for(let i=0;i<rows.length;i++){const r=rows[i],o=g.sort([...new Set([...r[0].map(p=>p===oldEndpoint?endpoint:p),f.forced_O7])]);if(o.length!==9||!before.every(p=>o.includes(p)))continue;for(const retarget of [false,true])add([o,...r.slice(1)],{source:src,source_row:i,retargeted_endpoint:oldEndpoint!==endpoint,added_forced_O7:f.forced_O7},retarget);}
for(const[key,[q,cert]]of Object.entries(f4.book)){const r=[g.sort([...f4.o,q]),...cert];for(const motion of ["identity","XY"])add(motion==="identity"?r:g.transform(r),{source:"finite004",X9:Number(key),motion},true);}
ok(poss.size<=14000,"Bounded donor materialization");
const groups=new Map();for(const p of [...poss.values()].sort((a,b)=>a.priority-b.priority||a.removedX-b.removedX||a.removedO-b.removedO)){if(!groups.has(p.reply))groups.set(p.reply,[]);groups.get(p.reply).push(p);}
const replies=[...groups.keys()].sort((a,b)=>(holes.includes(a)?0:1)-(holes.includes(b)?0:1)||a-b);
let initialCount=0,one=0,two=0;const initialPerReply={},visited=new Set();
function evalRow(p,added){if(positive||unknown||repairMatching-startRepair>=2048)return null;const key=encoded(p.row);if(visited.has(key))return null;visited.add(key);repairMatching++;
if(!g.match(g.prepare(p.row,x,before),x))return null;checks++;const v=local.check(p.row);
if(v.result==="TRUE"){positive={H7_index:target.H7_index,historical_X8:target.historical_X8,O8:endpoint,forced_X9:forced,x9:x,before_o8:before,row:p.row,origin:p.origin,removed_X_cells:p.removedX,removed_O_cells:p.removedO,added_support_cells:added};return null;}
if(v.result==="UNKNOWN"){unknown++;return null;}return {p,added,layer:v.layer};}
function children(bad){if(!bad)return[];const{p,added,layer}=bad,axis=p.row[1];return g.B.filter(q=>g.C[q][axis]===layer&&!x.includes(q)&&!p.row[0].includes(q)&&!added.includes(q)).filter(q=>{const ij=g.C[q].filter((_,k)=>k!==axis);return !(p.row[2][layer]&(1<<(5*ij[0]+ij[1])));}).map(q=>{const ij=g.C[q].filter((_,k)=>k!==axis),m=p.row[2].slice();m[layer]|=1<<(5*ij[0]+ij[1]);return{p:{...p,row:[p.row[0],axis,m]},added:[...added,q]};});}
function repair(p){const start=repairMatching,first=evalRow(p,[]),bad=[];for(const child of children(first)){if(positive||unknown||repairMatching-startRepair>=2048)break;one++;const next=evalRow(child.p,child.added);if(next)bad.push(next);}
for(const b of bad.slice(0,4))for(const child of children(b)){if(positive||unknown||repairMatching-startRepair>=2048||repairMatching-start>=96)break;two++;evalRow(child.p,child.added);}}
for(let cycle=0;cycle<16&&!positive&&!unknown&&initialCount<64;cycle++)for(const q of replies){if(positive||unknown||initialCount>=64||repairMatching-startRepair>=2048)break;const list=groups.get(q);let proposal=null;while(list.length){const p=list.shift();proposalMatching++;if(g.match(g.prepare(p.row,x,before),x)){proposal=p;break;}}
if(!proposal)continue;initialCount++;initialPerReply[q]=(initialPerReply[q]??0)+1;repair(proposal);}
reports.push({O8:endpoint,forced_X9:forced,X_live_three_holes:holes,unique_initial_candidates:poss.size,matching_initial_candidates:initialCount,initial_per_reply:initialPerReply,one_cell_repairs:one,two_cell_repairs:two,repair_cap_reached:repairMatching-startRepair>=2048,positive:!!positive});
}
let image=null;if(positive){const pair={39460:169583,122063:124058}[target.H7_index],other=four.entries.find(e=>e.H7_index===pair),xp=g.xy(target.historical_X8),xx=g.sort(positive.x9.map(g.xy)),oo=g.sort(positive.before_o8.map(g.xy)),row=g.transform(positive.row);
ok(same(xx,g.sort([...other.frame.base_x,xp,positive.forced_X9]))&&same(oo,g.sort([...other.frame.before_o,positive.O8])),"Exact transformed board");
ok(g.match(g.prepare(row,xx,oo),xx),"Fresh repaired XY matching");checks++;ok(local.check(row).result==="TRUE","Fresh repaired XY local games");
image={...positive,H7_index:pair,historical_X8:xp,x9:xx,before_o8:oo,row,origin:{source:"XY_of_repaired_positive",parent:positive.H7_index,historical_X8:positive.historical_X8},added_support_cells:positive.added_support_cells.map(g.xy)};
}
const stats=local.stats();delete stats.elapsed_ms;
return{format:"REMAINING-FOUR-H9-BOUNDED-MASK-REPAIR-V1",candidate_only:true,complete_source:false,representative:which,target:{H7_index:target.H7_index,historical_X8:target.historical_X8},reports,proposal_matching_queries:proposalMatching,repair_matching_queries:repairMatching,local_checks:checks,local_unknown:unknown,positive,XY_image:image,local_statistics:stats,bounds:{matching_initial_per_orientation:64,matching_initial_per_reply:16,repair_probes_per_orientation:2048,added_support_cells:2},native_or_public_python_execution:false,source_validity_inherited:false,no_impossibility_inference:true};
}
