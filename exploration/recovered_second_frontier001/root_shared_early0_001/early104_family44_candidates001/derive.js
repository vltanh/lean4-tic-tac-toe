function deriveFamily44Candidates(u,git,g,local,refs){
"use strict";
const pinCache=new Map(),pin=s=>{if(!pinCache.has(s))pinCache.set(s,{git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});return pinCache.get(s);},enc=u.encoded,eq=(a,b,m)=>u.ok(u.same(a,b),m),sort=g.sort;
const poolPins=["9ef1d7999639333274e9f8fcedd3adf7ebd42100","1021569202c7e035ac162c5979cf8531d3325e87","de19b990ce4ca2e20b188d0dde38fdd72a2c2212"];
const names=["h7","virtual_x32","virtual_x34"],shared=[0,1,20,60,120],o5=[4,31,33,62,91],o6=[4,31,33,62,91,104],o7=[4,30,31,33,62,91,104],X6=[0,1,20,44,60,120];
const base=[shared,[0,1,20,32,60,90,120],[0,1,20,34,60,90,120]],before=[o6,[4,30,31,33,34,62,91,104],[4,30,31,32,33,62,91,104]];
u.ok(g.L.length===109&&g.L.every(l=>g.L.some(k=>u.same(sort(l.map(g.xy)),k))),"Exact XY line automorphism");
const positive=JSON.parse(refs.positive_audit);
u.ok(pin(refs.positive_audit).git_blob==="b4666eddac4982fe2d9eb75cea830c80c993ba36","Exact independently replayed new-row audit");
u.ok(positive.candidate_only===true&&positive.ordinary_source_accepted===false,"Positive remains a proposal");
eq(positive.actual_x,[0,1,20,40,44,60,120],"Literal missing X7");
eq(positive.row,[[4,24,31,33,62,91,104],2,[16772806,5266998,11895411,22212893,466152]],"Literal new row");
const sources=refs.pools.map((raw,f)=>{u.ok(pin(raw).git_blob===poolPins[f],"Exact archived current pool");const p=JSON.parse(raw);u.ok(p.candidate_only===true&&p.complete_source===false,"Archived candidate-only boundary");return p;});
eq(sources.map(p=>p.supports.length),[318,467,438],"Original pool roster");
const frameData=[],selected=[],allInterfaces=[],oldGaps=[],forced=[];
let discoveryQueries=0,canonicalAssigned=0,mirroredAssigned=0;
for(let f=0;f<3;f++){
 const variables=g.B.filter(x=>!base[f].includes(x)&&!before[f].includes(x)),pairs=[];
 for(let j=1;j<variables.length;j++)for(let i=0;i<j;i++)pairs.push([variables[i],variables[j]]);
 const frame={name:"early104_shared44_"+names[f],base_x:base[f],before_o:before[f],degree:2,variables,raw:pairs.length};
 eq(frame,sources[f].frame,"Fresh literal frame geometry");
 const targets=pairs.map((p,i)=>[p,i]).filter(([p])=>p.includes(44)&&!(f===0&&p.includes(90)));
 u.ok(targets.length===(f===0?112:109),"Whole family target domain");
 const rows=sources[f].supports.concat(f===0?[positive.row]:[]),origins=rows.map((_,i)=>i<sources[f].supports.length?{kind:"archived_shared44",candidate_file:pin(refs.pools[f]),original_row_zero_based:i,original_token:i+1}:{kind:"new_missing_leaf",candidate_audit:pin(refs.positive_audit),candidate_search:pin(refs.positive_search),original_row_zero_based:0,original_token:1});
 const prepared=rows.map(row=>{u.ok(Array.isArray(row)&&row.length===3&&Array.isArray(row[0])&&u.same(row[0],sort([...new Set(row[0])]))&&[0,1,2].includes(row[1])&&row[2].length===5&&row[2].every(m=>Number.isInteger(m)&&m>=0&&m<33554432),"Strict original row shape");const pp=g.prepare(row,base[f],before[f]);u.ok(!!pp,"Original shared-frame row compatible");return pp;});
 const use=new Set(),bindings=[],unknownOld=[];
 for(const [cells,index]of targets){
  const x=sort([...base[f],...cells]),move=cells.find(v=>v!==44);u.ok(!g.won(x),"Actual selected X nonwinning");
  let chosen=-1;
  for(let t=0;t<rows.length;t++){discoveryQueries++;if(g.match(prepared[t],x)){chosen=t;break;}}
  u.ok(chosen>=0,"Every selected family target freshly covered");
  if(chosen>=sources[f].supports.length)unknownOld.push(move);
  const q=rows[chosen][0].filter(v=>!before[f].includes(v));u.ok(q.length===1&&!x.includes(q[0]),"Actual selected reply legal");
  const holes=g.status(x,before[f]).holes;u.ok(holes.length===0||holes.length===1&&holes[0]===q[0],"Actual forced reply honored");
  if(holes.length)forced.push({frame:f,index,cells,move,reply:q[0]});
  const mirror=g.transform(rows[chosen]),mx=sort(x.map(g.xy)),mb=sort(base[f].map(g.xy)),mo=sort(before[f].map(g.xy));
  u.ok(g.match(g.prepare(mirror,mb,mo),mx),"Fresh mirrored assigned crossing");mirroredAssigned++;
  u.ok(!g.won(mx),"Mirrored X nonwinning");canonicalAssigned++;
  use.add(chosen);bindings.push({frame:f,index,cells,move,original_row:chosen,reply:q[0]});
 }
 oldGaps.push(unknownOld);
 const used=sort([...use]),remap=new Map(used.map((n,i)=>[n,i+1]));
 const supports=used.map(i=>rows[i]),usedOrigins=used.map(i=>origins[i]);
 const compactBindings=bindings.map(b=>({...b,token:remap.get(b.original_row)}));
 frameData.push({name:names[f],frame,supports,origins:usedOrigins,bindings:compactBindings.map(b=>[44,b.move,b.index,b.token]),retained_rows:supports.length});
 selected.push(compactBindings);allInterfaces.push(...compactBindings.map(b=>[44,f,b.move,b.index,b.token,b.reply,b.original_row]));
}
eq(oldGaps,[[40],[],[]],"Original current pools miss only the fixed H7 leaf");
eq(selected.map(x=>x.length),[112,109,109],"330 selected leaf scope");
eq(forced,[{frame:0,index:selected[0].find(b=>b.move===30).index,cells:[30,44],move:30,reply:90}],"One forced direct reply");
const gameMap=new Map(),games=[],sliceRows=[];let totalNodes=0,localSlices=0,canonicalWitness=0,mirroredWitness=0,globalToken=0;
const bindings=[],witnesses=[],pureSteps=[];
function localSlice(row,plane){
 const [o,axis,masks]=row,mask=masks[plane],edges=[];
 for(const line of g.L){if(line.some(p=>o.includes(p))||!line.every(p=>g.C[p][axis]===plane))continue;let edge=0;
  for(const p of line){const c=g.C[p].filter((_,i)=>i!==axis);edge|=1<<(5*c[0]+c[1]);}
  edges.push(edge&mask);
 }
 return [...new Set(edges)].sort((a,b)=>a-b);
}
for(let f=0;f<3;f++){
 for(let i=0;i<frameData[f].supports.length;i++){
  const row=frameData[f].supports[i],token=++globalToken,mirror=g.transform(row);
  u.ok(!g.won(row[0])&&!g.won(mirror[0]),"All selected leaf O boards are nonwinning");
  for(const [orientation,r]of [["canonical",row],["XY",mirror]])for(let h=0;h<5;h++){
   const edges=localSlice(r,h),key=edges.join(",");let id=gameMap.get(key);
   if(id===undefined){const result=local(edges,{nodes:1000000,memo:250000,millis:1000000000});u.ok(result.result===true,"Fresh local defender game");id=games.length;gameMap.set(key,id);games.push({edges,result:true,nodes:result.nodes,memo:result.memo,pairing:result.pairing});totalNodes+=result.nodes;u.ok(totalNodes<=10000000,"Bounded aggregate local states");}
   sliceRows.push({token,frame:f,orientation,plane:h,game:id});localSlices++;
  }
  const witness=selected[f].find(b=>b.token===i+1);u.ok(!!witness,"Every retained row has a selected witness");
  const x=sort([...base[f],...witness.cells]);
  u.ok(g.match(g.prepare(row,base[f],before[f]),x),"Fresh retained-row canonical witness");canonicalWitness++;
  u.ok(g.match(g.prepare(mirror,sort(base[f].map(g.xy)),sort(before[f].map(g.xy))),sort(x.map(g.xy))),"Fresh retained-row XY witness");mirroredWitness++;
  witnesses.push({token,frame:f,index:witness.index,cells:witness.cells});pureSteps.push(f===0?56:54);
  for(const b of selected[f].filter(b=>b.token===i+1))bindings.push({frame:f,index:b.index,cells:b.cells,token,reply:b.reply});
 }
}
bindings.sort((a,b)=>a.frame-b.frame||a.index-b.index);
u.ok(bindings.length===330&&witnesses.length===globalToken,"Retained compact binding and witness roster");
const hvars=g.B.filter(v=>![0,1,120,...o5].includes(v)),id=xx=>{const a=xx.filter(v=>![0,1,120].includes(v)).map(v=>hvars.indexOf(v)).sort((a,b)=>a-b);u.ok(a.length===3&&a[0]>=0,"H6 colex");return a[0]+a[1]*(a[1]-1)/2+a[2]*(a[2]-1)*(a[2]-2)/6;};
const XY=sort(X6.map(g.xy));eq([id(X6),id(XY)],[26993,132824],"Literal actual before-O6 roots");
const books=frameData.map((fr,f)=>({x:sort([...base[f],44]),o:before[f],book:Object.fromEntries(selected[f].map(b=>{const row=fr.supports[b.token-1];return[b.move,[b.reply,[row[1],row[2]]]]})),unknown:[]}));
const family={family_value:44,X6,before_O5:o5,O6:104,canonical_H6_index:id(X6),XY_X6:XY,XY_O6:24,XY_H6_index:id(XY),special_X7:90,mandatory_O7:30,counter_actual_x:sort([...X6,90]),counter_actual_o:o7,counter_endpoints:[32,34],direct_selected_target_count:112,direct_partial_book:books[0],pure_virtual_books:{virtual_x32:books[1],virtual_x34:books[2]},selected_candidate_coverage:{h7:112,virtual_x32:109,virtual_x34:109},unknown_cells:{h7:[],virtual_x32:[],virtual_x34:[]},all330_selected_leaves_have_candidates:true,complete_pure_virtual_book_names:["virtual_x32","virtual_x34"],ordinary_strategy_claimed:false};
const scope={canonical_families:1,actual_H6_roots:2,shared_frames:3,pure_family_bindings:330,canonical_first_interfaces:113,canonical_initial_counter_interfaces:111,canonical_and_XY_first_interfaces:226,canonical_and_XY_initial_counter_interfaces:222,actual_free_cell_start_rank:113,no_shallow_counter_handoff_bound:true};
const common={candidate_only:true,complete_source:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
const candidate={...common,format:"EARLY104-FAMILY44-COMPLETE-PROPOSALS-V1",family_values:[44],scope,frames:frameData,families:[family]};
const census={endpoint:0,equal:0,unequal:0,full_pass:0},counter=[];
for(const p of g.B.filter(v=>!family.counter_actual_x.includes(v)&&!o7.includes(v))){
 const x=sort([...family.counter_actual_x,p]);u.ok(!g.won(x),"Actual initial counter X nonwinning");
 if(p===32||p===34){census.endpoint++;counter.push({move:p,kind:"endpoint",reply:p===32?34:32});}
 else {const ql=books[1].book[p][0],qr=books[2].book[p][0],kind=ql===qr?"equal":"unequal";census[kind]++;counter.push({move:p,kind,left:ql,right:qr,reply:kind==="equal"?ql:34});}
}
u.ok(census.endpoint===2&&counter.length===111,"Complete initial counter census");
let safeNext=0,pending=0,OWIN=0,handoffs=0;
for(const r of counter.filter(r=>r.kind==="unequal")){
 const xx=sort([...family.counter_actual_x,r.move]),oo=sort([...o7,34]);
 for(const p of g.B.filter(v=>!xx.includes(v)&&!o7.includes(v))){u.ok(!g.won([...xx,p]),"Unconditional unequal safeNext");safeNext++;}
 for(const p of g.B.filter(v=>!xx.includes(v)&&!oo.includes(v))){
  pending++;u.ok(!g.won([...xx,p]),"Actual pending X first");
  if(p===32){u.ok(!xx.includes(r.left)&&!oo.includes(r.left)&&r.left!==p,"Delayed pure reply legal");handoffs++;}
  else {u.ok(!xx.includes(32)&&!oo.includes(32)&&!g.won(oo)&&g.won([...oo,32]),"Actual endpoint OWIN only after X");OWIN++;}
 }
}
u.ok(safeNext===census.unequal*110&&pending===census.unequal*109&&OWIN===census.unequal*108&&handoffs===census.unequal,"Counter interface arithmetic");
const audit={format:"EARLY104-FAMILY44-CANDIDATE-AUDIT-V1",...common,original_pools:refs.pools.map(pin),new_leaf_audit:pin(refs.positive_audit),all_selected_values_unchanged:true,retained_rows:globalToken,frame_rows:frameData.map(f=>f.supports.length),selected_bindings:330,old_current_gaps:oldGaps,new_row_used_once:selected[0].filter(b=>b.original_row===318).length===1,discovery_matching_queries:discoveryQueries,canonical_assigned_matching_checks:canonicalAssigned,mirrored_assigned_matching_checks:mirroredAssigned,canonical_witness_checks:canonicalWitness,mirrored_witness_checks:mirroredWitness,local_slices:localSlices,distinct_local_games:games.length,local_states:totalNodes,pure_fixture_steps:pureSteps.reduce((a,b)=>a+b,0),initial_counter_cases:census,canonical_safeNext:safeNext,canonical_pending_callbacks:pending,canonical_pending_OWIN:OWIN,canonical_pending_pure_handoffs:handoffs,actual_H6_roots:[id(X6),id(XY)],reply_policy:"canonical104_XY24",fixed_O6_30_expansion:false,source_or_public_execution:false,ordinary_source_accepted:false,new_workflow:false,original_endpoint_reads:0};
return{candidates:enc(candidate),selection:enc({format:"EARLY104-FAMILY44-FRESH-SELECTION-V1",candidate_only:true,frames:selected.map((bs,f)=>({name:names[f],frame:f,bindings:bindings.filter(b=>b.frame===f),witnesses:witnesses.filter(b=>b.frame===f)})),queries:discoveryQueries}),interfaces:enc({format:"EARLY104-FAMILY44-CANDIDATE-INTERFACES-V1",candidate_only:true,columns:["family_value","frame","move","shared_index","frame_token","reply","original_row"],rows:allInterfaces,counter}),local_games:enc({format:"EARLY104-FAMILY44-FRESH-LOCAL-GAMES-V1",games,slices:sliceRows}),audit:enc(audit)};
}