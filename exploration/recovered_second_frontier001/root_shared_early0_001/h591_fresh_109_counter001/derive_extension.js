function deriveH591TargetExtension(u,g,base,priorExtension,audits,target){
"use strict";
const ok=u.ok,sort=g.sort,X5=[0,1,60,91,120],O5=[4,20,31,33,62],O6=[4,20,30,31,33,62],O7=[4,20,30,31,32,33,62],U=base.variable_cells;
ok(u.same(U,g.B.filter(p=>!X5.includes(p)&&!O5.includes(p)))&&U.includes(target)&&target!==30,"Actual variable domain and target");
const rank=(a,b)=>{let i=U.indexOf(a),j=U.indexOf(b);if(i>j)[i,j]=[j,i];return i+j*(j-1)/2;};
function matching(row,x){
 const[o,axis,masks]=row;
 if(x.some(p=>o.includes(p))||g.won(x))return false;
 const support=new Set(g.B.filter(p=>{const c=g.C[p],ij=c.filter((_,i)=>i!==axis);return!!(masks[c[axis]]&(1<<(5*ij[0]+ij[1])));}));
 if(x.some(p=>support.has(p))||o.some(p=>support.has(p)))return false;
 const live=g.L.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>g.C[p][axis]===g.C[l[0]][axis]));
 const slots=live.flatMap(l=>{const a=l.filter(p=>!x.includes(p)&&!support.has(p));return[a,a];}).sort((a,b)=>a.length-b.length);
 if(slots.some(s=>s.length<2))return false;
 const owner=new Int16Array(125),matched=new Int16Array(slots.length);owner.fill(-1);matched.fill(-1);
 for(let root=0;root<slots.length;root++){const seen=new Uint8Array(125),seenS=new Uint8Array(slots.length),parent=new Int16Array(125),queue=[root];seenS[root]=1;let end=-1;
 for(let qi=0;qi<queue.length&&end<0;qi++){const s=queue[qi];for(const p of slots[s]){if(seen[p])continue;seen[p]=1;parent[p]=s;if(owner[p]<0){end=p;break;}if(!seenS[owner[p]]){seenS[owner[p]]=1;queue.push(owner[p]);}}}
 if(end<0)return false;while(end>=0){const s=parent[end],old=matched[s];matched[s]=end;owner[end]=s;end=old;}}
 return true;
}

const direct=[],missing=[],used=new Map(),X6=sort([...X5,target]);let directChecks=0;
for(const b of U.filter(p=>p!==target&&p!==30)){
 const x=sort([...X6,b]);ok(!g.won(x),"Every X7 before O7");let found=null;
 for(const item of base.row_metadata){if(!item.issued||!O6.every(p=>item.row[0].includes(p)))continue;directChecks++;if(matching(item.row,x)){found=item;break;}}
 const expected=base.issued_selections[30][rank(target,b)];ok((found?found.token:0)===expected,"Fresh BFS first selector agrees");
 if(found){const q=found.row[0].find(p=>!O6.includes(p));ok(Number.isInteger(q)&&!x.includes(q)&&!g.won(found.row[0]),"Direct ordinary reply");direct.push({X7:b,O7:q,union_token:found.token,row:found.row});used.set(found.token,found.row);}else missing.push(b);
}
const original=base.parents.find(p=>p.X6===target).choices.find(c=>c.O6===30);
ok(u.same(missing,original.missing_issued)&&direct.length===original.issued_direct&&direct.length+missing.length===113,"Exact fresh direct gap roster");
ok(audits.length===missing.length&&audits.every(a=>a.pair.includes(target)&&a.O7===32&&a.forced_X8===34&&a.all111_X_before_O_checked&&a.local_games.length===5&&a.local_games.every(t=>t.defender_wins)&&a.crossing_lines===22),"Fresh counter audits");
const counters=audits.map(a=>({X7:a.pair.find(p=>p!==target),O7:32,forced_X8:34,forced_O8:a.forced_O8,row:a.row,raw_X8_callbacks:111,immediate_OWIN:110,forced_pure:1,remaining:109})).sort((a,b)=>a.X7-b.X7);
ok(u.same(counters.map(c=>c.X7),missing),"Counter covers exact missing roster");
const extensions=[],counterUnion=new Set(base.counter_pairs.map(r=>r.index));for(const extension of priorExtension.extensions)for(const p of extension.pairs)counterUnion.add(p.index);
const priorCounterCount=counterUnion.size;let counterMatches=0,prefixChecks=0;
for(let n=0;n<audits.length;n++){
 const row=audits[n].row,forcedReply=audits[n].forced_O8,pairs=[];
 ok(u.same(row[0],sort([...O7,forcedReply])),"Exact forced final O board");
 for(let j=1;j<U.length;j++)for(let i=0;i<j;i++){
  const a=U[i],b=U[j];if([a,b].some(p=>[30,32,34].includes(p)))continue;
  const xx7=sort([...X5,a,b]),xx8=sort([...xx7,34]);counterMatches++;
  if(!matching(row,xx8))continue;
  const free=g.B.filter(p=>!xx7.includes(p)&&!O7.includes(p));ok(free.length===111,"Counter domain");
  if(free.some(p=>g.won(sort([...xx7,p]))))continue;
  for(const p of free){const xx=sort([...xx7,p]),q=p===34?forcedReply:34;ok(!g.won(xx)&&!xx.includes(q)&&!O7.includes(q),"Counter X-before-O and legality");ok(g.won(sort([...O7,q]))===(p!==34),"Counter terminal timing");prefixChecks++;}
  const index=rank(a,b);counterUnion.add(index);pairs.push({pair:[a,b],index});
 }
 extensions.push({counter:n,target_pair:audits[n].pair,forced_reply:forcedReply,row,pairs});
}
const parents=base.parents.map(p=>{const choice=p.choices.find(c=>c.O6===30);if(!choice)return{X6:p.X6,retained_O6_choices:p.extended_counter_complete_O6};const missing=choice.missing_issued.filter(b=>!counterUnion.has(rank(p.X6,b)));return{X6:p.X6,O6:30,direct:choice.issued_direct,covered:113-missing.length,missing};});
const complete=base.parents.map(p=>{const retained=p.extended_counter_complete_O6.filter(q=>q!==30),fresh=parents.find(r=>r.X6===p.X6);if(fresh&&fresh.covered===113)retained.push(30);return{X6:p.X6,O6:sort(retained)};}).filter(p=>p.O6.length);
return{format:"H591-TARGET-FRESH-CANDIDATE-EXTENSION-V1",candidate_only:true,ordinary_source_accepted:false,complete_source:false,new_source_gate_required:true,actual_O5:20,X6:target,O6:30,actual_x6:X6,actual_o6:O6,direct_callbacks:direct.length,counter_callbacks:counters.length,total_X7_callbacks:113,direct_rows:sort([...used.keys()]).map(token=>({union_token:token,row:used.get(token)})),direct_bindings:direct,counters,independent_BFS_direct_row_checks:directChecks,all_113_X7_checked_before_O:true,all_counter_X8_checked_before_O:true,raw_counter_X8_callbacks:111*counters.length,raw_counter_OWIN_children:110*counters.length,raw_forced_pure_children:counters.length,extensions,counter_matching_checks:counterMatches,counter_prefix_checks:prefixChecks,prior_unique_counter_pairs:priorCounterCount,unique_counter_pairs:counterUnion.size,updated_parents:parents,complete_candidate_children:complete,original_endpoint_reads:0};
}
