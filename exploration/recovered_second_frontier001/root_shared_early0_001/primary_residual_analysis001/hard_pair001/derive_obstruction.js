function deriveHardPairEndpointObstruction(u,g,capacity,witnesses,refs){
 "use strict";
 const pins={
  mapping:{bytes:484327,sha256:"841947e0f1559821f151d4bb6c6e4705a863d45c9e11339980d3d6e0b7b52481"},
  table:{bytes:9598,sha256:"975228bf58e6747b492c7b49260e4de8ca830639dcbaac351ad224a06d15c036"},
  receipt:{bytes:39325,sha256:"ab8e4b4ec394c3fdfb29d6b8fefec25ff3fa29c957561db1bbe90db362931ad6"}
 };
 for(const k of Object.keys(pins))u.checked(u.bytes(refs[k]),pins[k],1<<20);
 const m=u.parse(refs.mapping),table=u.parse(refs.table),receipt=u.parse(refs.receipt);
 u.ok(receipt.template_count===24&&receipt.templates.every(t=>t.fresh_pass===true),"existing completed template evidence");
 const roots=m.residual_rows.filter(r=>r.slice(2,5).includes(20)&&r.slice(2,5).includes(100));
 u.ok(roots.length===100&&roots.every(r=>r[8]===1),"hard pair hundred");
 const before7=[4,30,31,32,33,62,91],before8=g.sort([...before7,122]),fixed=[0,1,20,34,60,100,120];
 const open=roots.filter(r=>!r.slice(2,5).some(p=>[2,92,122].includes(p))),blocked=roots.filter(r=>!open.includes(r));
 u.ok(open.length===97&&blocked.length===3,"pair-line availability");
 const pop=v=>{let n=0;for(;v;v&=v-1)n++;return n;};
 const localMask=(line,axis)=>line.reduce((mask,p)=>{const ij=g.C[p].filter((_,k)=>k!==axis);return mask|(1<<(5*ij[0]+ij[1]));},0);
 function actualPlane(x,o,axis,layer){
  const xs=new Set(x),os=new Set(o),raw=g.L.filter(l=>l.every(p=>g.C[p][axis]===layer)&&!l.some(p=>os.has(p)));
  const actual=raw.map(l=>localMask(l.filter(p=>!xs.has(p)),axis)).sort((a,b)=>a-b);
  let available=0;for(const p of g.B)if(g.C[p][axis]===layer&&!xs.has(p)&&!os.has(p))available|=localMask([p],axis);
  return {raw,actual,available};
 }
 // Four disjoint five-cell row targets plus their four-cell transversal.
 const rowIds=[0,2,3,4],rowMasks=rowIds.map(r=>31<<(5*r)),transversal=rowIds.reduce((v,r)=>v|(1<<(5*r+4)),0),allRows=rowMasks.reduce((a,b)=>a|b,0);
 const options=rowMasks.map(mask=>{
  const ps=Array.from({length:25},(_,p)=>p).filter(p=>mask&(1<<p)),out={2:[],3:[]};
  for(let i=0;i<5;i++)for(let j=i+1;j<5;j++){out[2].push((1<<ps[i])|(1<<ps[j]));for(let k=j+1;k<5;k++)out[3].push((1<<ps[i])|(1<<ps[j])|(1<<ps[k]));}
  return out;
 });
 const transcript=new Uint8Array(50000*8);let at=0,enumerated=0,trivial=0,forced=0,maxMoves=0;
 function verifySupport(H){
  enumerated++;const C=H&transversal;let packed=0,n=0;
  if(pop(C)<2){trivial++;}
  else{
   const order=[];for(let i=0;i<4;i++)if(pop(H&rowMasks[i])===2&&(C&rowMasks[i]))order.push(C&rowMasks[i]);
   for(let i=0;i<4;i++)if(pop(H&rowMasks[i])>2&&(C&rowMasks[i]))order.push(C&rowMasks[i]);
   u.ok(order.length===pop(C),"transversal order");let x=0,o=0,won=false;
   for(const bit of order){
    u.ok(!(bit&(x|o))&&pop(bit)===1,"legal Maker move");x|=bit;n++;
    const p=31-Math.clz32(bit);packed|=p<<(5*(n-1));
    if((x&C)===C){won=true;break;}
    const i=rowMasks.findIndex(r=>r&bit),target=H&rowMasks[i],hole=target&~(x|o);
    u.ok(pop(target)===2&&pop(hole)===1&&!(hole&transversal),"forced disjoint row response");
    // Every response other than hole leaves an immediate completed row on Maker's next move.
    o|=hole;
   }
   u.ok(won&&n<=4,"explicit Maker win");forced++;maxMoves=Math.max(maxMoves,n);
  }
  for(const v of [H,packed|(n<<20)])for(let b=0;b<4;b++)transcript[at++]=(v>>>(8*b))&255;
 }
 function enumerate(sizes,layer=0,H=0){if(layer===4){verifySupport(H);return;}for(const mask of options[layer][sizes[layer]])enumerate(sizes,layer+1,H|mask);}
 enumerate([2,2,2,2]);for(let i=0;i<4;i++){const s=[2,2,2,2];s[i]=3;enumerate(s);}
 u.ok(enumerated===50000&&at===transcript.length&&trivial+forced===50000,"complete viable-small-support enumeration");
 const bound10={row_masks:rowMasks,transversal_mask:transversal,available_mask:allRows,
  support_lower_bound:10,enumerated_size8_or9_supports:enumerated,trivial_transversal_shortage:trivial,
  explicit_forced_row_strategies:forced,max_Maker_moves:maxMoves,strategy_transcript:u.rawMeta(transcript),
  argument:"A defender-winning support needs at least two cells in every disjoint row and in the transversal. With at most nine cells, at most one row has three or more. Maker plays transversal cells in the two-cell rows first; every nonwinning move forces the unique row partner outside the transversal. The possible transversal cell in the larger row is played last and completes the transversal. Supports below eight cells have a row with fewer than two. This covers every support of size at most nine; additional occupied X cells only remove permitted supports."};
 const frames=[],needed=new Set(),targets=[],hist={};
 for(const [endpoint,reply]of [[2,92],[92,2]]){
  const base=g.sort([...fixed,endpoint]),o=g.sort([...before8,reply]),generic=capacity(table,base,before8,9).replies.find(r=>r.reply===reply);
  u.ok(generic&&generic.allowed_axes.length===3,"original unrefined capacity");
  const ledgers=[];
  for(const led of generic.axes){
   for(const b of led.blocked)needed.add(b);
   const local=led.local_bounds.slice();let extra;
   if(led.axis<2){
    const plane=actualPlane(base,o,led.axis,1);
    u.ok(plane.available===allRows&&u.same(plane.actual,[...rowMasks,transversal].sort((a,b)=>a-b)),"actual row/transversal equality");
    local[1]=Math.max(local[1],10);extra={layer:1,kind:"four_disjoint_rows_and_transversal",bound:10,actual_targets:plane.actual};
   }else{
    const plane=actualPlane(base,o,2,2);
    u.ok(plane.actual.length===2&&!(plane.actual[0]&plane.actual[1])&&plane.actual.every(mask=>pop(mask)===4),"two actual disjoint endpoint targets");
    local[2]=Math.max(local[2],4);extra={layer:2,kind:"two_disjoint_actual_targets",bound:4,actual_targets:plane.actual};
   }
   const total=local.reduce((a,b)=>a+b,0)+2*led.crossing;
   u.ok(total===[108,108,109][led.axis]&&total>107,"strict flat capacity deficit");
   ledgers.push({...led,original_total:led.total,refined_local_bounds:local,refined_total:total,actual_X_refinement:extra});
  }
  frames.push({fixed_X9:base,before_O8:before8,forced_X9_endpoint:endpoint,O9_reply:reply,final_O9:o,free_cells:107,axes:ledgers});
  for(const r of open){
   const third=r.slice(2,5).find(p=>p!==20&&p!==100),x8=g.sort([...fixed,third]),x9=g.sort([...x8,endpoint]);
   u.ok(x8.length===8&&x9.length===9&&!x9.some(p=>o.includes(p))&&!g.won(x9)&&!g.won(o),"actual nonterminal board");
   const n=g.status(x9,o).live_max;u.ok(n<4,"endpoint no current four");hist[n]=(hist[n]||0)+1;
   targets.push([r[0],third,endpoint,reply,x9]);
  }
 }
 u.ok(targets.length===194,"endpoint target census");
 const templateWitnesses=witnesses(table,receipt.templates,[...needed].sort((a,b)=>a-b));
 const report={format:"PRIMARY-HARD-PAIR-ENDPOINT-FLAT-OBSTRUCTION-V1",candidate_only:true,complete_source:false,
  input_pins:pins,H6_index:131268,H6_X:[0,1,20,60,100,120],before_O5:[4,31,33,62,91],
  original_primary_H8_parents:100,open_counter_line_parents:97,endpoint_obligations:194,
  pair_line:[2,32,62,92,122],proposed_O8:122,blocked_parents:blocked.map(r=>[r[0],r.slice(2,5).find(p=>p!==20&&p!==100)]),
  actual_X9_live_max:hist,frames,transversal_bound:bound10,checked_template_witnesses:templateWitnesses,
  all_194_fixed_reply_flat_certificates_excluded:true,new_native_or_public_execution:false,
  ordinary_strategy_impossibility_claimed:false,concrete_Lean_instance:false,
  scope:"Only flat five-plane support plus disjoint crossing-pair certificates at the stated fixed endpoint boards. Ordinary finite controllers and different early O replies remain open."};
 return {report,targets:{format:"PRIMARY-HARD-PAIR-EXCLUDED-ENDPOINT-TARGETS-V1",columns:["primary_H8_index","third_variable","X9_endpoint","O9_reply","actual_X9"],rows:targets},report_utf8:u.encoded(report),targets_utf8:u.encoded({format:"PRIMARY-HARD-PAIR-EXCLUDED-ENDPOINT-TARGETS-V1",columns:["primary_H8_index","third_variable","X9_endpoint","O9_reply","actual_X9"],rows:targets})};
}
