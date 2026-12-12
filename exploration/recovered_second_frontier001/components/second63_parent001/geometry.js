// Finite geometry only: no source import, certificate replay, or file mutation.
(function(){
 const catalogue=(function assess(inventory) {
  function perm(a){if(!a.length)return [[]];return a.flatMap((v,i)=>perm(a.filter((_,j)=>i!==j)).map(t=>[v,...t]));}
  function key(a){return [...a].sort((a,b)=>a-b).join(",");}
  function lex(a,b){for(let i=0;i<a.length;i++)if(a[i]!==b[i])return a[i]-b[i];return 0;}
  const cells=Array.from({length:125},(_,i)=>i),lines=new Map();
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)
  for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
    if(!(dx||dy||dz)||[x+4*dx,y+4*dy,z+4*dz].some(v=>v<0||v>4))continue;
    const l=Array.from({length:5},(_,t)=>25*(x+t*dx)+5*(y+t*dy)+z+t*dz).sort((a,b)=>a-b);
    lines.set(key(l),l);
  }
  if(lines.size!==109)throw Error("lines");
  const motionSet=new Map(),axes=perm([0,1,2]);
  const ranks=perm([0,1,2,3,4]).filter(r=>r.every((v,i)=>r[4-i]===4-v));
  if(ranks.length!==8)throw Error("ranks");
  for(const rank of ranks)for(const ax of axes)for(let bits=0;bits<8;bits++){
    const m=cells.map(p=>{
      const c=[Math.floor(p/25),Math.floor(p/5)%5,p%5];
      const q=ax.map((a,j)=>(bits>>j)&1?4-rank[c[a]]:rank[c[a]]);
      return 25*q[0]+5*q[1]+q[2];
    });
    motionSet.set(m.join(","),m);
  }
  const motions=[...motionSet.values()].sort(lex);
  if(motions.length!==192)throw Error("motions");
  for(const m of motions){
    if(new Set(m).size!==125||m[62]!==62)throw Error("bijection");
    for(const l of lines.values())if(!lines.has(key(l.map(p=>m[p]))))throw Error("line");
  }
  const old=new Map(),witnesses=new Map();
  for(const [mi,m]of motions.entries()){
    const q=m[33];if(!old.has(q))old.set(q,new Set());
    for(const x of inventory.roots){
      const xx=x.map(p=>m[p]);if(!xx.includes(1)||xx.includes(q)||xx.includes(62))continue;
      const k=key(xx);old.get(q).add(k);
      const full=q+"|"+k;if(!witnesses.has(full))witnesses.set(full,{source_x3:x,motion:mi,origin:inventory.origin[key(x)]});
    }
  }
  const images=new Map(),allImages=new Set();
  for(const [mi,m]of motions.entries()){
    const x=[1,33,63].map(p=>m[p]),o=[31,62].map(p=>m[p]);
    const k=key(x)+"|"+key(o);allImages.add(k);
    if(x.includes(1)&&o.includes(62)&&!images.has(k))images.set(k,{x3:x.sort((a,b)=>a-b),o2:o.sort((a,b)=>a-b),reply:m[0],motion:mi});
  }
  const after=new Map([...old].map(([q,t])=>[q,new Set(t)]));
  for(const v of images.values()){
    const q=v.o2.find(p=>p!==62);if(!after.has(q))after.set(q,new Set());after.get(q).add(key(v.x3));
  }
  const targetPairs=[[33,31],[63,31],[63,91],[93,91]];
  const pairs=targetPairs.map(([b,q])=>{
    const legal=cells.filter(p=>![1,b,q,62].includes(p));
    const a=old.get(q)||new Set(),z=after.get(q)||new Set();
    const covered=legal.filter(p=>a.has(key([1,b,p]))),newly=legal.filter(p=>!a.has(key([1,b,p]))&&z.has(key([1,b,p])));
    const gaps=legal.filter(p=>!z.has(key([1,b,p])));
    const stabilizer=motions.map((m,i)=>({m,i})).filter(({m})=>key([m[1],m[b]])===key([1,b])&&key([m[q],m[62]])===key([q,62]));
    const unseen=new Set(gaps),orbits=[];
    while(unseen.size){
      const t=Math.min(...unseen),orb=[...new Set(stabilizer.map(({m})=>m[t]))].sort((a,b)=>a-b);
      if(orb.some(p=>!unseen.has(p)&&!gaps.includes(p)))throw Error("gap orbit");
      for(const p of orb)unseen.delete(p);orbits.push(orb);
    }
    return {X2:[1,b],O2:[q,62].sort((a,b)=>a-b),third_choices:121,
      existing_inventory_covered:covered,new_third_arrivals:newly,
      conditional_after_new_third_covered:covered.length+newly.length,
      remaining_arrivals:gaps,remaining_count:gaps.length,
      covered_witnesses:Object.fromEntries(covered.map(t=>[t,witnesses.get(q+"|"+key([1,b,t]))])),
      parent_stabilizer:stabilizer.map(v=>v.i),remaining_motion_orbits:orbits};
  });
  const minima=[33,63,93].map(b=>{
    const options=[...after].filter(([q])=>![1,b,62].includes(q)).map(([q,table])=>{
      const legal=cells.filter(p=>![1,b,q,62].includes(p)),covered=legal.filter(p=>table.has(key([1,b,p])));
      return {O2:q,covered:covered.length,remaining:121-covered.length,covered_arrivals:covered};
    }).sort((a,b)=>a.remaining-b.remaining||a.O2-b.O2);
    return {X2:b,best:options[0],options};
  });
  return {format:"THIRD633-COMPLETED-CATALOG-PARENT-GAP-GEOMETRY-V1",
    actual_policy_or_gate_executed:false,inventory_count:inventory.roots.length,
    lines:109,automorphisms:192,new_position_distinct_images:allImages.size,
    fixed_first_images:[...images.values()].sort((a,b)=>lex(a.x3,b.x3)),
    catalog_second_reply_cells:[...old.keys()].sort((a,b)=>a-b),
    target_parents:pairs,minima,
    scope:"Completed659 fixed-O2 catalogue plus the new completed third and exact line-preserving transports only. Whole-second contracts outside that catalogue are a separate screen. Transport wrappers are not executed here.",
    complete_second_claim:false,complete_first_claim:false,empty_board_claim:false};
});
 const wholeSeconds=(function assess(inventory) {
  const assert=(v,m)=>{if(!v)throw Error(m)};
  const key=a=>[...a].sort((a,b)=>a-b).join(",");
  const perm=a=>!a.length?[[]]:a.flatMap((v,i)=>perm(a.filter((_,j)=>i!==j)).map(t=>[v,...t]));
  const lex=(a,b)=>{for(let i=0;i<a.length;i++)if(a[i]!==b[i])return a[i]-b[i];return 0};
  const cells=Array.from({length:125},(_,i)=>i),lines=new Map();
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)
  for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
    if(!(dx||dy||dz)||[x+4*dx,y+4*dy,z+4*dz].some(v=>v<0||v>4))continue;
    const l=Array.from({length:5},(_,t)=>25*(x+t*dx)+5*(y+t*dy)+z+t*dz);
    lines.set(key(l),l);
  }
  assert(lines.size===109,"lines");
  const motionMap=new Map();
  for(const r of perm([0,1,2,3,4]).filter(r=>r.every((v,i)=>r[4-i]===4-v)))
  for(const ax of perm([0,1,2]))for(let mask=0;mask<8;mask++){
    const m=cells.map(p=>{const c=[Math.floor(p/25),Math.floor(p/5)%5,p%5];
      const v=ax.map((a,j)=>(mask>>j)&1?4-r[c[a]]:r[c[a]]);
      return 25*v[0]+5*v[1]+v[2]});
    motionMap.set(key(m.map((p,i)=>i*125+p)),m);
  }
  const motions=[...motionMap.values()].sort(lex);
  assert(motions.length===192,"motions");
  for(const m of motions){assert(new Set(m).size===125&&m[62]===62,"bijection");
    for(const l of lines.values())assert(lines.has(key(l.map(p=>m[p]))),"line motion");}
  const providers=[
    {name:"second121",x2:[1,121],o2:[31,62],reply:p=>({0:4,120:124,124:120}[p]??0),
      api:"two_round_121.strategy.start()/advance(state,xp)"},
    {name:"second123",x2:[1,123],o2:[31,62],reply:p=>({0:93,120:124,124:93}[p]??0),
      api:"recovered_second_1_123.root_opening123.strategy.Family.start()/step(state,xp)"},
    {name:"second30",x2:[1,30],o2:[31,62],reply:p=>p===0?4:0,
      api:"recovered_second_1_30.root_opening30.strategy.Family.start()/step(state,xp)"}
  ];
  const direct=new Map(),swapped=new Map(),old=new Map();
  const add=(map,o,x,w)=>{const k=key(o)+"|"+key(x);if(!map.has(k))map.set(k,[]);
    const ws=map.get(k);if(!ws.some(z=>z.provider===w.provider&&z.source_third===w.source_third&&z.motion===w.motion))ws.push(w);};
  for(const p of providers)for(const a of cells.filter(c=>!p.x2.includes(c)&&!p.o2.includes(c))){
    const q=p.reply(a);assert(![...p.x2,...p.o2,a].includes(q),"source legal O3");
    for(const [mi,m] of motions.entries()){
      const x=[...p.x2,a].map(t=>m[t]),o=p.o2.map(t=>m[t]),r=m[q];
      if(!x.includes(1))continue;
      const w={provider:p.name,source_x2:p.x2,source_third:a,source_O3:q,motion:mi,
        mapped_source_pair:p.x2.map(t=>m[t]).sort((a,b)=>a-b),reply:r};
      add(direct,o,x,w);
      const prior=o.find(t=>t!==62);
      assert(prior!==undefined&&prior!==r&&!x.includes(prior)&&!x.includes(r),"swap legal");
      add(swapped,[62,r],x,{...w,reply:prior,source_prior_O2:prior,
        actual_O3:prior,source_image_O3:r,exact_post_O3:key([...o,r])});
    }
  }
  for(const [mi,m]of motions.entries())for(const x of inventory.roots){
    const xx=x.map(p=>m[p]),o=[33,62].map(p=>m[p]);
    if(xx.includes(1))add(old,o,xx,{provider:"completed659",source_x3:x,motion:mi,origin:inventory.origin[key(x)]});
  }
  const newThird=new Map();
  for(const [mi,m]of motions.entries()){
    const x=[1,33,63].map(p=>m[p]),o=[31,62].map(p=>m[p]);
    if(x.includes(1))add(newThird,o,x,{provider:"third633",motion:mi,reply:m[0]});
  }
  const targetPairs=[[33,31],[63,31],[63,91],[93,91]];
  const parents=targetPairs.map(([b,q])=>{
    const o=[62,q],legal=cells.filter(t=>![1,b,62,q].includes(t));
    const rows=legal.map(t=>{const k=key(o)+"|"+key([1,b,t]);return {third:t,
      catalogue:old.get(k)||[],third633:newThird.get(k)||[],whole_second_direct:direct.get(k)||[],
      whole_second_post_O3_swap:swapped.get(k)||[]};});
    const covered=rows.filter(r=>r.catalogue.length||r.third633.length||r.whole_second_direct.length);
    const plusSwap=rows.filter(r=>r.catalogue.length||r.third633.length||r.whole_second_direct.length||r.whole_second_post_O3_swap.length);
    return {X2:[1,b],O2:o.sort((a,b)=>a-b),catalogue_arrivals:rows.filter(r=>r.catalogue.length).map(r=>r.third),
      new_third_arrivals:rows.filter(r=>r.third633.length).map(r=>r.third),
      whole_second_direct_arrivals:rows.filter(r=>r.whole_second_direct.length).map(r=>r.third),
      whole_second_swap_arrivals:rows.filter(r=>r.whole_second_post_O3_swap.length).map(r=>r.third),
      direct_union_arrivals:covered.map(r=>r.third),direct_union_remaining:121-covered.length,
      post_O3_union_arrivals:plusSwap.map(r=>r.third),post_O3_union_remaining:121-plusSwap.length,
      exact_witnesses:rows.filter(r=>r.catalogue.length||r.third633.length||r.whole_second_direct.length||r.whole_second_post_O3_swap.length)};
  });
  const obligations=[[0,1,63],[1,63,124]].map(x=>{
    const o=[31,62],k=key(o)+"|"+key(x);
    const sourceRoots=[];
    for(const [mi,m]of motions.entries())for(const s of inventory.roots)if(key(s.map(p=>m[p]))===key(x))
      sourceRoots.push({source_x3:s,motion:mi,mapped_O2:[m[33],62].sort((a,b)=>a-b),
        required_source_reply_for_target_O2:m.indexOf(31),actual_O3_if_swap:m[33],origin:inventory.origin[key(s)]});
    return {x3:x,before_o2:o,catalogue_direct:old.get(k)||[],new_third_direct:newThird.get(k)||[],
      whole_second_direct:direct.get(k)||[],whole_second_post_O3_swap:swapped.get(k)||[],
      catalogue_possible_post_O3_transports:sourceRoots};
  });
  return {format:"THIRD633-WHOLE-SECOND-PARENT-REUSE-SCREEN-V1",line_count:109,automorphisms:192,
    inventory_count:inventory.roots.length,provider_contracts:providers.map(p=>({name:p.name,x2:p.x2,o2:p.o2,api:p.api,
      replies:cells.filter(c=>!p.x2.includes(c)&&!p.o2.includes(c)).map(c=>[c,p.reply(c)])})),
    second94_redundant_under_full_motion_closure:true,parents,obligations,
    scope:"Finite contract geometry only. Direct O2 matches and post-O3 order exchanges are separate. Every adopted runtime needs its exact opaque-state transport and fresh ordinary gate.",
    source_or_controller_executed:false,complete_second_claim:false};
});
 const prefix=(function geometry() {
 const board=Array.from({length:125},(_,i)=>i),key=x=>[...x].sort((a,b)=>a-b).join(","),lm=new Map();
 for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)
 for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
  if(!(dx||dy||dz)||[x+4*dx,y+4*dy,z+4*dz].some(v=>v<0||v>4))continue;
  const l=Array.from({length:5},(_,t)=>25*(x+t*dx)+5*(y+t*dy)+z+t*dz);lm.set(key(l),l);
 }
 const lines=[...lm.values()];if(lines.length!==109)throw Error("lines");
 const won=x=>lines.some(l=>l.every(v=>x.has(v)));
 const holes=(x,o)=>[...new Set(lines.filter(l=>!l.some(v=>o.has(v))&&l.filter(v=>x.has(v)).length===4).map(l=>l.find(v=>!x.has(v))))].sort((a,b)=>a-b);
 const O2=new Set([31,62]),X2=new Set([1,63]),O3=new Set([0,31,62]),O4=new Set([0,31,62,124]),O5=new Set([0,31,33,62,124]);
 const thirds=board.filter(p=>!X2.has(p)&&!O2.has(p));
 const normalThirds=thirds.filter(p=>p!==0&&p!==124);
 if(thirds.length!==121||normalThirds.length!==119)throw Error("thirds");
 let fourths=0,interceptions=0;
 for(const t of normalThirds){
  const x3=new Set([...X2,t]);
  for(const a of board.filter(p=>!x3.has(p)&&!O3.has(p))){
   fourths++;const x4=new Set([...x3,a]);
   if(won(x4)||holes(x4,O3).length)throw Error("unexpected fourth four");
   if(a===124){interceptions++;if(key(x4)!==key([1,63,124,t]))throw Error("retime");}
  }
 }
 if(fourths!==14161||interceptions!==119)throw Error("fourths");
 const B5=new Set([1,63,93]),v5=board.filter(p=>!B5.has(p)&&!O4.has(p));
 let midpoint=0,normal=0;const forced5=[],midpoints=[],normal_roots=[];
 for(let a=0;a<v5.length;a++)for(let b=a+1;b<v5.length;b++){
  const x=new Set([...B5,v5[a],v5[b]]);if(won(x))throw Error("fifth win");
  const hs=holes(x,O4);if(hs.length>1)throw Error("double");
  if(hs.length)forced5.push({x5:[...x].sort((a,b)=>a-b),hole:hs[0]});
  if(x.has(33)){
   midpoint++;const q=x.has(3)?123:3;
   if(x.has(q)||O4.has(q)||hs.length&&hs[0]!==q)throw Error("midpoint reply");
   midpoints.push(key(x));
  }else{
   normal++;if(hs.length&&hs[0]!==33)throw Error("normal fifth block");normal_roots.push(key(x));
  }
 }
 if(midpoint!==117||normal!==6786||v5.length!==118)throw Error("fifth count");
 const live=lines.filter(l=>!l.some(p=>O5.has(p)));
 const maxinc=Math.max(...live.map(l=>l.filter(p=>B5.has(p)).length));if(maxinc!==1)throw Error("sixth source exclusion");
 const v6=board.filter(p=>!B5.has(p)&&!O5.has(p)),fours=new Map();
 for(const l of live)if(l.filter(p=>B5.has(p)).length===1){
  for(const h of l.filter(p=>!B5.has(p))){
   const x=new Set([...B5,...l.filter(p=>p!==h)]);if(x.size!==6)throw Error("four seed");
   const hs=holes(x,O5);if(hs.length!==1||hs[0]!==h)throw Error("single");
   const k=key(x);if(fours.has(k)&&fours.get(k).hole!==h)throw Error("two holes");
   fours.set(k,{x6:[...x].sort((a,b)=>a-b),hole:h,route:x.has(91)?"early91":"normal"});
  }
 }
 let six=0,norm6=0,early6=0;
 for(let i=0;i<v6.length;i++)for(let j=i+1;j<v6.length;j++)for(let k=j+1;k<v6.length;k++){
  const x=new Set([...B5,v6[i],v6[j],v6[k]]);six++;
  if(x.has(91))early6++;else norm6++;
 }
 if(six!==260130||norm6!==253460||early6!==6670)throw Error("sixth count");
 const prefixHistories=119*118*117,survivors=6*(midpoint+normal),normalSixHistories=6*normal*115;
 return {format:"SECOND63-CONDITIONAL-PREFIX-REDUCTION-V1",
  X2:[1,63],O2:[31,62],lines:109,
  early_thirds:{zero:{x3:[0,1,63],before_o2:[31,62],complete_contract_required:true},
    owned124:{x3:[1,63,124],before_o2:[31,62],required_first_reply:0,complete_contract_required:true}},
  fourth_counts:{thirds:121,standard_thirds:119,standard_ordered_fourths:fourths,
    owned124_fourth_interceptions:interceptions,remaining_standard_ordered_fourths:fourths-interceptions},
  owned124_retiming:{source_x3:[1,63,124],source_before_o2:[31,62],source_O3:0,
    actual_x3:[1,63,"t"],actual_O3:0,actual_X4:124,source_X4:"t",
    legal_delayed_t:normalThirds,bindings:119,exact_before_and_after_X4_sets:true,
    completion_not_assumed:true},
  standard_prefix:{O3:0,O4:124,ordered_X3_X4_X5:prefixHistories,
    actual_O5_wins:prefixHistories-survivors,O5_winning_reply:93,
    physical_surviving_X5:midpoint+normal,ordered_surviving_X5:survivors,
    no_initial_X4_four:true,all_current_X5_fours:forced5},
  completed_midpoint_route:{physical_X5:midpoint,ordered_histories:6*midpoint,
    required_BASE:[1,33,63,93],before_o4:[0,31,62,124],
    API:"shared_early33_ordinary.midpoint117.source.Family.start_fifth(x5,before_o4)",
    roots:midpoints.sort(),actual_ordinary_terminal_semantics:"Inherited from completed provider; opaque returned state retained."},
  normal_route:{physical_X5:normal,ordered_histories:6*normal,O5:33,
    before_o5:[0,31,33,62,124],all_current_holes_are_33:true,
    physical_X6:six,ordinary_normal_X6:norm6,early91_X6:early6,
    ordered_X6_histories:normalSixHistories,
    each_physical_X6_has_18_arrivals:true,
    live_line_fixed_base_max:maxinc,nonwinning_all_X6:true,
    forced_X6:[...fours.values()].sort((a,b)=>key(a.x6).localeCompare(key(b.x6))),
    normal_controller:"exploration.recovered_second_frontier001.components.generic_prefix001.controller_proof.controller.Family.start(x6)",
    early91_controller:"exploration.recovered_second_frontier001.adversarial.generic_early91_001.controller.Family.start(x6)",
    completed_controller_receipts_required:true},
  shared_early33_main_or_quiet6900_controller_needed:false,
  source_or_controller_executed:false,whole_second_complete:false};
});
 return {catalogue,wholeSeconds,prefix};
})()
