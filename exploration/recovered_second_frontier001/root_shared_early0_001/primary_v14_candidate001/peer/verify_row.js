function verifyPrimary010Row(u,g,literalFactory,target,historical,row){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=g.sort;
function choose(n,k){if(k===0)return 1;if(n<k)return 0;let v=1;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return v;}
function encode(cells,frame){const a=sort(cells.filter(p=>!frame.base_x.includes(p)).map(p=>frame.variables.indexOf(p)));ok(a.length===frame.degree&&a.every((v,i)=>v>=0&&(!i||a[i-1]<v)),"Colex board domain");return a.reduce((n,v,i)=>n+choose(v,i+1),0);}
function decode(index,frame){let q=index,limit=frame.variables.length-1;const a=[];for(let k=frame.degree;k>=1;k--){while(choose(limit,k)>q)limit--;ok(limit>=k-1,"Colex range");a.unshift(frame.variables[limit]);q-=choose(limit,k);limit--;}ok(q===0,"Colex remainder");const x=sort([...frame.base_x,...a]);ok(encode(x,frame)===index,"Colex inverse");return x;}
const before=[4,30,31,32,33,62,91],o6=[4,30,31,33,62,91],o5=[4,31,33,62,91],base=[0,1,34,60,120];
eq(target.frame.base_x,base,"Current fixed X");eq(target.frame.before_o,before,"Current before O");ok(target.frame.degree===3&&target.frame.raw===234136,"Primary frame");
for(const k of ["base_x","before_o","degree","raw","variables"])eq(target.frame[k],historical.H8_frame[k],"Historical address frame only: "+k);
const bits=u.b64decode(target.target_mask.base64);u.checked(bits,{bytes:target.target_mask.bytes,sha256:target.target_mask.sha256},1<<20);
const indices=[];for(let i=0;i<target.frame.raw;i++)if(bits[i>>3]&(1<<(i&7)))indices.push(i);
ok(indices.length===170&&target.target_count===170&&target.accepted_primary_positions===60225,"Exact current residual");eq(sort(target.scan_order),indices,"Scan domain");
const rows=[row,g.transform(row)];ok(rows[0][1]===0&&rows[1][1]===1,"XY axes");eq(g.transform(rows[1]),row,"XY involution");
const components=[],localGames=[],uniqueGames=new Set();
for(let token=1;token<=2;token++){
 const [o,axis,masks]=rows[token-1];ok(o.length===8&&before.every(p=>o.includes(p))&&new Set(o).size===8&&!g.won(o),"Live O8 row");
 const reply=o.find(p=>!before.includes(p));ok(reply===(token===1?24:104),"Exact reply");
 const support=[];for(const p of g.B){const c=g.C[p],v=c.filter((_,j)=>j!==axis);if(masks[c[axis]]&(1<<(5*v[0]+v[1])))support.push(p);}
 ok(!support.some(p=>o.includes(p)),"Local cells avoid O");
 const cross=g.L.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>g.C[p][axis]===g.C[l[0]][axis]));
 for(let layer=0;layer<5;layer++){
  const edges=[];for(const l of g.L){if(l.some(p=>o.includes(p))||!l.every(p=>g.C[p][axis]===layer))continue;let e=0;for(const p of l){const c=g.C[p].filter((_,j)=>j!==axis);e|=1<<(5*c[0]+c[1]);}edges.push(e&masks[layer]);}
  edges.sort((a,b)=>a-b);uniqueGames.add(edges.join(","));
  const literal=literalFactory(32768,80000000,45000);ok(literal.solve(edges.slice())===true,"Fresh literal defender");
  const stats=literal.stats();delete stats.millis;localGames.push({token,layer,edges,result:true,stats});
 }
 components.push({token,reply,axis,support,cross});
}
function match(x,c){
 const occupied=new Set([...x,...rows[c.token-1][0]]);
 if(g.won(x)||c.support.some(p=>occupied.has(p))||x.some(p=>rows[c.token-1][0].includes(p)))return null;
 const spare=new Set(g.B.filter(p=>!occupied.has(p)&&!c.support.includes(p))),slots=c.cross.flatMap(l=>[l.filter(p=>spare.has(p)),l.filter(p=>spare.has(p))]);
 if(slots.some(s=>s.length<2))return null;
 const owner=new Int16Array(125),matched=new Int16Array(slots.length);owner.fill(-1);matched.fill(-1);
 for(let root=0;root<slots.length;root++){
  const seenP=new Uint8Array(125),seenS=new Uint8Array(slots.length),parent=new Int16Array(125),queue=[root];seenS[root]=1;let end=-1;
  for(let at=0;at<queue.length&&end<0;at++)for(const p of slots[queue[at]]){if(seenP[p])continue;seenP[p]=1;parent[p]=queue[at];if(owner[p]<0){end=p;break;}if(!seenS[owner[p]]){seenS[owner[p]]=1;queue.push(owner[p]);}}
  if(end<0)return null;
  while(end>=0){const s=parent[end],previous=matched[s];matched[s]=end;owner[end]=s;end=previous;}
 }
 const pairs=c.cross.map((l,i)=>[matched[2*i],matched[2*i+1]]);
 ok(new Set(pairs.flat()).size===slots.length&&pairs.every((p,i)=>p.every(v=>spare.has(v)&&c.cross[i].includes(v))),"Fresh matching witness");
 return{pairs,reserved_local_cells:c.support.length,crossing_lines:c.cross.length,slots:slots.length,unassigned_free_cells:spare.size-slots.length};
}
const hits=[[],[]],covered=[],uncovered=[],timing=[],addresses=[],oldBy=new Map(historical.residual_rows.map(r=>[r[0],r]));let checks=0;
for(const index of indices){
 const x8=decode(index,target.frame),x7=x8.filter(p=>p!==34),vars=x8.filter(p=>!base.includes(p)),h7=encode(x7,historical.H7_frame),parents=vars.map(p=>encode(x7.filter(v=>v!==p),historical.H6_frame)),old=oldBy.get(index);
 ok(x8.length===8&&!g.won(x8)&&!x8.some(p=>before.includes(p)),"Live current H8");ok(old&&old[1]===h7,"Fresh H7 address");eq(old.slice(2,5),vars,"Fresh triple");eq(old.slice(5,8),parents,"Fresh H6 addresses");
 addresses.push({H8_index:index,H7_index:h7,variables:vars,H6_parent_indices:parents});
 const tokens=[],witnesses=[];for(const c of components){checks++;const m=match(x8,c);if(m){hits[c.token-1].push(index);tokens.push(c.token);witnesses.push({token:c.token,...m});}}
 if(!tokens.length){uncovered.push(index);continue;}
 ok(x7.length===7&&!g.won(x7)&&!g.won(o6)&&!x7.includes(32)&&!g.won(before),"Live H7/O7 prefix");
 const token=tokens[0],reply=components[token-1].reply,callbacks=[];
 for(const xp of g.B.filter(p=>!x7.includes(p)&&!before.includes(p))){
  const xx=sort([...x7,xp]);ok(!g.won(xx),"Actual X8 before O8");
  const q=xp===34?reply:34,oo=sort([...before,q]);ok(!xx.includes(q)&&!before.includes(q),"Legal O8");ok(g.won(oo)===(xp!==34),"Actual terminal timing");
  callbacks.push([xp,q,xp===34?"pure":"OWIN",xp===34?109:0]);
 }
 ok(callbacks.length===111,"Complete H7 callback domain");
 covered.push({H8_index:index,H7_index:h7,x8,x7,variables:vars,H6_parent_indices:parents,compatible_tokens:tokens,selected_token:token,reply_O8:reply,matchings:witnesses});
 timing.push({H8_index:index,H7_index:h7,callbacks});
}
const canonicalAnchor={x:[0,1,14,20,60,120],X7:100},mirrorAnchor={x:sort(canonicalAnchor.x.map(g.xy)),X7:g.xy(canonicalAnchor.X7)};
const roots=[canonicalAnchor,mirrorAnchor].map(r=>({...r,H6:encode(r.x,historical.H6_frame),H8:encode(sort([...r.x,r.X7,34]),target.frame)}));
for(const r of roots){ok(!g.won(r.x)&&!r.x.some(p=>o5.includes(p))&&!r.x.includes(30)&&!g.won(o6),"V14 anchor H6 timing");const v=covered.find(v=>v.H8_index===r.H8);ok(v&&v.H6_parent_indices.includes(r.H6),"Target parent");eq(sort([...r.x,r.X7,34]),v.x8,"Forced target");}
const earlierPrefixTimings=[];
for(const v of covered)for(const a of v.variables)for(const b of v.variables.filter(p=>p!==a)){
 const c=v.variables.find(p=>p!==a&&p!==b),sequence=[["X5",a],["O5",91],["X6",b],["O6",30],["X7",c],["O7",32],["X8",34],["O8",v.reply_O8]];
 let x=[0,1,60,120],o=[4,31,33,62];const states=[];
 for(const[label,p]of sequence){ok(!x.includes(p)&&!o.includes(p),"Earlier prefix legal move");if(label[0]==="X")x=sort([...x,p]);else o=sort([...o,p]);ok(!g.won(x)&&!g.won(o),"Earlier prefix nonterminal");states.push([label,p,x.length,o.length]);}
 eq(x,v.x8,"Earlier prefix exact X8");eq(o,rows[v.selected_token-1][0],"Earlier prefix exact O8");
 earlierPrefixTimings.push({H7_index:v.H7_index,H8_index:v.H8_index,variables_in_move_order:[a,b,c],states});
}
const coveredSet=new Set(covered.map(v=>v.H8_index)),parentIds=sort([...new Set(covered.flatMap(v=>v.H6_parent_indices))]),incidence=parentIds.map(i=>({H6_index:i,prior_primary_gaps:addresses.filter(v=>v.H6_parent_indices.includes(i)).map(v=>v.H8_index),remaining_primary_gaps:addresses.filter(v=>v.H6_parent_indices.includes(i)&&!coveredSet.has(v.H8_index)).map(v=>v.H8_index)}));
return{format:"PRIMARY010-V14-ROW-INDEPENDENT-AUDIT-V1",candidate_only:true,passed:true,rows,anchor_roots:roots,earlier_prefix_timings:earlierPrefixTimings,current_primary_accepted:60225,current_primary_residual:170,row_board_checks:checks,row_hits:hits,distinct_candidate_covered:covered.length,candidate_residual_after:uncovered.length,projected_primary_scope_if_admitted:60225+covered.length,covered,uncovered,timing,actual_X8_prefix_checks:timing.length*111,local_games:localGames,distinct_local_games:uniqueGames.size,independently_replayed_literal_slices:10,current_primary_residual_H6_incidence_after_candidate:incidence,original_endpoint_reads:0,refs_changed:false,source_admission:false,full_H6_or_H5_controller_admission:false,historical_map_used_for_addresses_only:true};
}
