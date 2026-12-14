function censusAdaptiveLibrary(u,git,refs,options){
"use strict";options=options||{};
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=a=>a.slice().sort((a,b)=>a-b),P=u.parse,B=Array.from({length:125},(_,p)=>p),C=B.map(p=>[p/25|0,(p/5|0)%5,p%5]),c2=n=>n*(n-1)/2,c3=n=>n*(n-1)*(n-2)/6;
eq(git.gitBlob(u.bytes(refs.residual)),"91597dd559634e4889d34fa32d66731ce16b9f94","Exact current158 residual");
eq(git.gitBlob(u.bytes(refs.library)),"6dbcb0e5a5341a3a7242734ba6b396bd13607bda","Exact complete candidate library");
const residual=P(refs.residual),library=P(refs.library),rows=library.rows;
ok(residual.target_count===158&&residual.hard_pair_count===88&&residual.regular_query_count===70,"Current residual split");
const mask=u.b64decode(residual.target_mask.base64);u.checked(mask,residual.target_mask);
const Xbase=[0,1,20,34,60,100,120],O7=[4,30,31,32,33,62,91],O8=sort([...O7,24]),H7base=[0,1,60,120],beforeO7=[4,30,31,33,62,91],V=residual.frame.variables,V7=B.filter(p=>!H7base.includes(p)&&!beforeO7.includes(p));
const xy=p=>25*C[p][1]+5*C[p][0]+C[p][2],lines=[],seenLines=new Set();
for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){const ds=[a,b,c];if(!ds.some(x=>x)||ds.find(x=>x)!==1)continue;for(const p of B){const q=C[p],end=q.map((v,i)=>v+4*ds[i]);if(end.some(v=>v<0||v>4))continue;const l=sort(Array.from({length:5},(_,j)=>25*(q[0]+j*a)+5*(q[1]+j*b)+q[2]+j*c)),key=l.join(",");ok(!seenLines.has(key),"Unique independent line");seenLines.add(key);lines.push(l);}}
eq(lines.length,109,"Independent109 lines");const won=x=>{const a=new Set(x);return lines.some(l=>l.every(p=>a.has(p)));},free=(x,o)=>B.filter(p=>!x.includes(p)&&!o.includes(p));
const hard=[];let regular=0,selected=0;
for(let k=2;k<V.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){const index=i+c2(j)+c3(k);if(!(mask[index>>>3]&(1<<(index&7))))continue;selected++;const t=[V[i],V[j],V[k]];if(t.includes(20)&&t.includes(100)){const v=t.find(p=>p!==20&&p!==100),r=sort(t.map(p=>V7.indexOf(p)));hard.push({v,H8:index,H7:r[0]+c2(r[1])+c3(r[2]),variables:t});}else regular++;}
eq([selected,hard.length,regular],[158,88,70],"Exact hard/regular mask census");hard.sort((a,b)=>a.v-b.v);const hardMap=new Map(hard.map(x=>[x.v,x]));
function transform(row){const[o,axis,m]=row,a=axis===0?1:axis===1?0:2,ms=[0,0,0,0,0];for(const p of B){const ij=C[p].filter((_,k)=>k!==axis);if(m[C[p][axis]]&(1<<(5*ij[0]+ij[1]))){const q=xy(p),uv=C[q].filter((_,k)=>k!==a);ms[C[q][a]]|=1<<(5*uv[0]+uv[1]);}}return[sort(o.map(xy)),a,ms];}
const rowsXY=rows.map(transform),O8XY=sort(O8.map(xy));eq(sort(Xbase.map(xy)),Xbase,"XY base invariant");eq(O8XY,sort([...O7,104]),"XY104 reply");
function prepare(row,o8){const[o,a,m]=row;ok(o.length===9&&new Set(o).size===9&&o8.every(p=>o.includes(p))&&[0,1,2].includes(a)&&m.length===5,"Literal row frame");const reply=o.find(p=>!o8.includes(p));const excluded=new Uint8Array(125);for(const p of B){const ij=C[p].filter((_,k)=>k!==a);excluded[p]=Number(o.includes(p)||!!(m[C[p][a]]&(1<<(5*ij[0]+ij[1]))));}ok(!Xbase.some(p=>excluded[p]),"Library common X base");for(const p of o){const ij=C[p].filter((_,k)=>k!==a);ok(!(m[C[p][a]]&(1<<(5*ij[0]+ij[1]))),"No O in reserved mask");}
const slots=lines.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>C[p][a]===C[l[0]][a])).map(l=>l.filter(p=>!Xbase.includes(p)&&!excluded[p])).sort((a,b)=>a.length-b.length).flatMap(l=>[l,l]);return{reply,excluded,slots,row};}
const preps=rows.map(r=>prepare(r,O8)),prepsXY=rowsXY.map(r=>prepare(r,O8XY));let checked=0;
function match(prep,v,xp){
 checked++;if(prep.excluded[v]||prep.excluded[xp])return false;
 const slots=prep.slots;if(slots.some(s=>s.filter(p=>p!==v&&p!==xp).length<2))return false;
 const owner=new Int16Array(125),assigned=new Int16Array(slots.length),seen=new Uint16Array(125),parentCell=new Int16Array(125);owner.fill(-1);assigned.fill(-1);
 for(let root=0;root<slots.length;root++){const queue=[root];let found=-1;
  for(let at=0;at<queue.length&&found<0;at++){const s=queue[at];for(const p of slots[s]){if(p===v||p===xp||seen[p]===root+1)continue;seen[p]=root+1;parentCell[p]=s;if(owner[p]<0){found=p;break;}queue.push(owner[p]);}}
  if(found<0)return false;while(found>=0){const s=parentCell[found],old=assigned[s];owner[found]=s;assigned[s]=found;found=old;}
 }
 ok(assigned.every(p=>p>=0&&p!==v&&p!==xp&&!prep.excluded[p])&&new Set(assigned).size===slots.length,"Fresh BFS witness validity");return true;
}
function cover(item,o8,ps){const x8=sort([...Xbase,item.v]);if(x8.some(p=>o8.includes(p)))return{O8:o8.includes(24)?24:104,legal_reply:false,covered:0,total:109,missing_X9:null,selectors:[]};ok(!won(x8)&&!won(o8),"Live after forced O8");const legal=free(x8,o8);eq(legal.length,109,"All109 X9");const selectors=[],missing=[];for(const xp of legal){const xx=[...x8,xp];ok(!won(xx),"X9 checked before adaptive O9");let chosen=-1;for(let t=0;t<ps.length;t++)if(match(ps[t],item.v,xp)){chosen=t;break;}if(chosen<0)missing.push(xp);else{const q=ps[chosen].reply;ok(!xx.includes(q)&&!o8.includes(q)&&!won(ps[chosen].row[0]),"Actual legal nonterminal O9");selectors.push([xp,chosen+1,q]);}}
return{O8:o8.includes(24)?24:104,legal_reply:true,covered:selectors.length,total:109,missing_X9:missing,selectors};}
const start=options.start||0,count=options.count===undefined?hard.length-start:options.count;ok(Number.isSafeInteger(start)&&Number.isSafeInteger(count)&&start>=0&&count>=0&&start+count<=hard.length,"Bounded hard range");const results=[];let firstX8=0,OWIN=0,forced=0;
for(const item of hard.slice(start,start+count)){const x7=sort([...H7base,20,100,item.v]);ok(x7.length===7&&new Set(x7).size===7&&!x7.some(p=>beforeO7.includes(p))&&!x7.includes(32)&&!won(x7)&&!won(beforeO7)&&!won(O7),"Native-shaped O7=32 prefix");const x8s=free(x7,O7);eq(x8s.length,111,"All111 X8 after counter");let terminal=0;for(const p of x8s){const xx=sort([...x7,p]);ok(!won(xx),"X8 cannot win before O8");firstX8++;if(p!==34){ok(!xx.includes(34)&&won([...O7,34]),"Immediate actual off-hole OWIN");terminal++;OWIN++;}else{ok(!won(O7),"Forced34 remains live");forced++;}}eq(terminal,110,"110 deviations");
ok(hardMap.has(xy(item.v)),"Reflected hard target remains current residual");
const canonical=cover(item,O8,preps),reflected=cover(item,O8XY,prepsXY);
results.push({...item,XY_v:xy(item.v),counter_X8_callbacks:111,off_hole_OWIN:110,forced_X8:34,canonical,reflected});
}
return{format:"CURRENT158-ADAPTIVE-LIBRARY-HARD-CENSUS-CHUNK-V1",candidate_only:true,start,count:results.length,hard_total:88,regular_total:70,residual_total:158,row_count:rows.length,line_count:109,independent_matching:"BFS alternating paths",row_board_checks:checked,first_X8_callbacks:firstX8,off_hole_actual_OWIN:OWIN,forced_X8_prefixes:forced,results,local_certificate_validity_from_frozen_fresh_audits:true,local_games_replayed_in_this_census:false,native_source_execution:false,source_admission:false,ordinary_opening_complete:false,original_endpoints_read:0};
}
