function deriveShared9ControllerGeometry(u,git,refs){
"use strict";
const ok=u.ok,meta=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),enc=u.encoded;
ok(meta(refs.candidates).git_blob==="f101461528e2bc687bacf0cbbb0b512b1506b43d","Candidate input");
ok(meta(refs.geometry).git_blob==="20def01e310a5aff3fe19f0a6732c07dcebe3518","Geometry input");
const c=JSON.parse(refs.candidates),g=eval("("+refs.geometry+")")(),sort=g.sort,same=(a,b)=>u.same(a,b);
const values=[41,61,64,79,81,84,93,121,123],X0=[0,1,20,60,120],O5=[4,31,33,62,91],O6=sort([...O5,104]),O7=sort([...O6,30]);
ok(c.candidate_only===true&&c.complete_source===false&&same(c.family_values,values)&&c.families.length===9,"Candidate boundary");
const add=(x,...q)=>sort([...new Set([...x,...q])]),free=(x,o)=>g.B.filter(p=>!x.includes(p)&&!o.includes(p)),xy=x=>sort(x.map(g.xy)),quiet=(x,o)=>{ok(x.length===new Set(x).size&&o.length===new Set(o).size&&!x.some(p=>o.includes(p)),"Position");ok(!g.won(x)&&!g.won(o),"Initial terminal");};
const pools=Object.values(c.frames),rowCounts=pools.map(f=>f.supports.length),offset=[0,rowCounts[0],rowCounts[0]+rowCounts[1]],seen=new Set(),witnesses=new Map(),bindingRecords=[];
ok(same(rowCounts,[188,195,157]),"Rows");
let localSlices=0,pureSteps=0;const selectedShared=[];
for(let f=0;f<3;f++){
 const q=pools[f],variables=q.frame.variables,ids=new Set();
 ok(q.retained_rows===q.supports.length&&q.origins.length===q.supports.length,"Origin count");
 for(const [v,p,i,t] of q.bindings){
  const aa=variables.indexOf(v),bb=variables.indexOf(p),a=Math.min(aa,bb),b=Math.max(aa,bb);
  ok(a>=0&&a!==b&&i===b*(b-1)/2+a&&Number.isSafeInteger(t)&&t>=1&&t<=q.supports.length,"Shared binding");
  const family=c.families.find(z=>z.family_value===v),book=f===0?family.direct_partial_book:family.pure_virtual_books[f===1?"virtual_x32":"virtual_x34"];
  const row=q.supports[t-1],entry=book.book[String(p)],reply=row[0].filter(x=>!q.frame.before_o.includes(x));
  ok(reply.length===1&&same(entry,[reply[0],[row[1],row[2]]]),"Exact candidate payload");
  const x=add(q.frame.base_x,v,p);
  ok(same(book.x,add(q.frame.base_x,v))&&same(book.o,q.frame.before_o),"Book frame");
  ok(!x.includes(reply[0])&&!book.o.includes(reply[0])&&!g.won(x),"Legal reply/X-before-O");
  const holes=g.status(x,book.o).holes;ok(!holes.length||same(holes,[reply[0]]),"Forced reply");
  const token=offset[f]+t;seen.add(token);ids.add(i);bindingRecords.push([v,f,i,p,token,reply[0]]);
  if(!witnesses.has(token))witnesses.set(token,[v,f,i,p,token,reply[0]]);
 }
 selectedShared.push(ids.size);
 for(const row of q.supports){localSlices+=5;const postX=q.frame.base_x.length+2,postO=row[0].length;ok(postX===postO,"Flat parity");pureSteps+=Math.ceil((125-postX-postO)/2);}
}
ok(seen.size===540&&bindingRecords.length===2970&&same(selectedShared,[972,945,945]),"Complete selected rows");
const families=[],roots=new Set(),totals={first_interfaces:0,initial_counter_interfaces:0,endpoint:0,equal:0,unequal:0,full_pass:0,safe_next_checks:0,pending_callbacks:0,pending_OWIN:0,pending_pure_handoffs:0,opaque_adoptions:0};
const expectedCases=[[2,43,66],[2,60,49],[2,59,50],[2,53,56],[2,58,51],[2,74,35],[2,72,37],[2,69,40],[2,70,39]];
for(let fi=0;fi<c.families.length;fi++){
 const f=c.families[fi],v=values[fi],x6=add(X0,v),x7=add(x6,90),left=f.pure_virtual_books.virtual_x32,right=f.pure_virtual_books.virtual_x34;
 ok(f.family_value===v&&same(f.X6,x6)&&same(f.before_O5,O5)&&f.O6===104&&f.XY_O6===24,"Root frame");
 ok(same(f.XY_X6,xy(x6))&&same(f.counter_actual_x,x7)&&same(f.counter_actual_o,O7),"Counter frame");
 ok(f.special_X7===90&&f.mandatory_O7===30&&same(f.counter_endpoints,[32,34]),"Counter recipe");
 ok(same(left.x,add(x7,32))&&same(left.o,add(O7,34))&&same(right.x,add(x7,34))&&same(right.o,add(O7,32)),"Virtual endpoint frames");
 quiet(x6,O6);quiet(x7,O7);
 ok(g.won(add(O7,32,34))&&!g.won(add(O7,32))&&!g.won(add(O7,34)),"Two-endpoint line");
 roots.add(f.canonical_H6_index);roots.add(f.XY_H6_index);
 const records={first:[],counter:[],safe:[],pending:[],mirror_first:[],mirror_counter:[],mirror_safe:[],mirror_pending:[]};
 const counts={first_interfaces:0,initial_counter_interfaces:0,endpoint:0,equal:0,unequal:0,full_pass:0,safe_next_checks:0,pending_callbacks:0,pending_OWIN:0,pending_pure_handoffs:0,opaque_adoptions:0};
 for(const p of free(x6,O6)){
  const xx=add(x6,p);ok(!g.won(xx),"Actual first X");
  let q,kind,rank;if(p===90){q=30;kind="counter";rank=111;ok(same(g.status(xx,O6).holes,[30]),"Mandatory reply");}
  else{const entry=f.direct_partial_book.book[String(p)];ok(Array.isArray(entry)&&entry.length===2,"Direct book entry");q=entry[0];kind=g.won(add(O6,q))?"OWIN":"single";rank=kind==="OWIN"?0:111;}
  ok(free(xx,O6).includes(q),"Legal first O");records.first.push([p,q,kind,rank]);counts.first_interfaces++;
  const mx=xy(x6),mo=xy(O6),mp=g.xy(p),mq=g.xy(q);ok(free(mx,mo).includes(mp)&&!g.won(add(mx,mp))&&free(add(mx,mp),mo).includes(mq),"Mirror first timing");
  ok(g.won(add(mo,mq))===(kind==="OWIN"),"Mirror first terminal");records.mirror_first.push([mp,mq,kind,rank]);
 }
 for(const p of free(x7,O7)){
  const xx=add(x7,p);ok(!g.won(xx),"Initial counter X");
  let kind,q,sk,ql=null,qr=null;
  if(p===32||p===34){kind="endpoint";q=p===32?34:32;sk="single";counts.endpoint++;counts.opaque_adoptions++;}
  else{
   const el=left.book[String(p)],er=right.book[String(p)];ok(el&&er,"Both pure endpoint entries");ql=el[0];qr=er[0];
   ok(free(add(xx,32),add(O7,34)).includes(ql)&&free(add(xx,34),add(O7,32)).includes(qr),"Pure preview replies");
   ok(!g.won(add(xx,32))&&!g.won(add(xx,34)),"Unconditional preview X-safety");
   if(ql===qr){kind="equal";q=ql;sk="counter";counts.equal++;}
   else{
    kind="unequal";q=34;sk="pending";counts.unequal++;counts.opaque_adoptions++;
    for(const t of free(xx,O7)){
     ok(!g.won(add(xx,t)),"safeNext actual X");records.safe.push([p,t]);counts.safe_next_checks++;
     ok(!g.won(add(xy(xx),g.xy(t))),"Mirror safeNext actual X");records.mirror_safe.push([g.xy(p),g.xy(t)]);
    }
    for(const t of free(xx,add(O7,34))){
     const xxx=add(xx,t),op=t===32?ql:32,terminal=t===32?"single":"OWIN",rank=t===32?107:0;
     ok(!g.won(xxx)&&free(xxx,add(O7,34)).includes(op),"Pending X-before-O/legal");
     ok(g.won(add(O7,34,op))===(terminal==="OWIN"),"Pending exact actual terminal");
     records.pending.push([p,t,op,terminal,rank]);counts.pending_callbacks++;if(t===32)counts.pending_pure_handoffs++;else counts.pending_OWIN++;
     const mxxx=xy(xxx),moo=xy(add(O7,34)),mop=g.xy(op);ok(!g.won(mxxx)&&free(mxxx,moo).includes(mop)&&g.won(add(moo,mop))===(terminal==="OWIN"),"Mirror pending timing");
     records.mirror_pending.push([g.xy(p),g.xy(t),mop,terminal,rank]);
    }
   }
  }
  ok(free(xx,O7).includes(q)&&!g.won(add(O7,q)),"Initial counter O legal nonterminal");
  records.counter.push([p,kind,q,sk,109,ql,qr]);counts.initial_counter_interfaces++;
  const mx=xy(x7),mo=xy(O7),mp=g.xy(p),mq=g.xy(q);ok(!g.won(add(mx,mp))&&free(add(mx,mp),mo).includes(mq)&&!g.won(add(mo,mq)),"Mirror counter timing");
  records.mirror_counter.push([mp,kind,mq,sk,109,ql===null?null:g.xy(ql),qr===null?null:g.xy(qr)]);
 }
 ok(counts.first_interfaces===113&&counts.initial_counter_interfaces===111,"Interface count");
 ok(same([counts.endpoint,counts.equal,counts.unequal],expectedCases[fi]),"Case census");
 ok(counts.safe_next_checks===counts.unequal*110&&counts.pending_callbacks===counts.unequal*109&&counts.pending_OWIN===counts.unequal*108&&counts.pending_pure_handoffs===counts.unequal,"Pending census");
 for(const key of Object.keys(totals))totals[key]+=counts[key];
 families.push({family_value:v,canonical_H6_index:f.canonical_H6_index,XY_H6_index:f.XY_H6_index,X6:x6,XY_X6:xy(x6),counts,
  transcripts:Object.fromEntries(Object.entries(records).map(([name,rows])=>[name,{rows:rows.length,...u.rawMeta(u.bytes(enc(rows)))}]))});
}
ok(roots.size===18&&totals.first_interfaces===1017&&totals.initial_counter_interfaces===999,"Full scope");
ok(totals.endpoint===18&&totals.equal===558&&totals.unequal===423&&totals.safe_next_checks===46530&&totals.pending_callbacks===46107&&totals.pending_OWIN===45684,"Full counter totals");
ok(localSlices===2700&&pureSteps===29536,"Proposed retained-row fullplays");
return enc({format:"EARLY104-SHARED9-CONTROLLER-GEOMETRY-V1",candidate_input:meta(refs.candidates),geometry_input:meta(refs.geometry),
 candidate_only:true,complete_source:false,concrete_Lean_instance:false,ordinary_opening_complete:false,
 actual_H6_roots:sort([...roots]),family_values:values,families,canonical_totals:totals,mirrored_totals:{...totals},
 retained_row_counts:rowCounts,retained_rows:540,distinct_shared_boards:selectedShared,distinct_shared_board_count:selectedShared.reduce((a,b)=>a+b,0),
 per_family_selected_bindings:bindingRecords.length,binding_transcript:u.rawMeta(u.bytes(enc(bindingRecords))),
 first_selected_witnesses:sort([...witnesses.keys()]).map(k=>witnesses.get(k)),
 native_and_public_proposed_checks_per_orientation:selectedShared.reduce((a,b)=>a+b,0)+540,retained_local_slices_per_orientation:localSlices,
 canonical_pure_full_board_fixtures:540,canonical_pure_full_board_steps:pureSteps,
 ordinary_counter_fixtures_per_orientation:999,actual_free_cell_start_rank:113,
 repeated_previews_and_full_virtual_pass_required:true,initial_only_geometry_not_all_adaptive_execution:true,
 fresh_matching_local_replay_reference:"c8222fa3cb0843b9ae19c69101124b86261e9e42",
 original_endpoint_reads:0,runtime_policy_executed:false,public_or_native_executed:false});
}