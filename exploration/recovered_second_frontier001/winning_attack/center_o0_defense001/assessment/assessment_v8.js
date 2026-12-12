function assessCenterO0(geometry) {
 const ensure=(v,m)=>{if(!v)throw Error(m);};
 const cells=Array.from({length:125},(_,p)=>p),lines=[];
 for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
  const d=[dx,dy,dz];if(d.find(v=>v!==0)!==1)continue;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
   const a=[x,y,z];if(a.some((v,i)=>v+4*d[i]<0||v+4*d[i]>=5))continue;
   lines.push(Array.from({length:5},(_,k)=>25*(x+k*dx)+5*(y+k*dy)+z+k*dz).sort((a,b)=>a-b));
  }
 }
 const lineKeys=new Set(lines.map(l=>l.join(",")));
 ensure(lines.length===109&&lineKeys.size===109,"109 lines");
 ensure(geometry.line_count===109&&geometry.motions.length===192,"frozen geometry counts");
 ensure(new Set(geometry.lines.map(l=>l.slice().sort((a,b)=>a-b).join(","))).size===109,"stored lines unique");
 ensure(geometry.lines.every(l=>lineKeys.has(l.slice().sort((a,b)=>a-b).join(","))),"stored geometry");
 const roots=geometry.roots.filter(r=>r.id==="center_o0");
 ensure(roots.length===1,"one O0 geometry");
 const root=roots[0],motions=geometry.motions;
 const motionKeys=new Set();
 for(const m of motions){
  ensure(m.length===125&&new Set(m).size===125&&m.every(p=>Number.isInteger(p)&&p>=0&&p<125),"motion permutation");
  ensure(m[62]===62&&lines.every(l=>lineKeys.has(l.map(p=>m[p]).sort((a,b)=>a-b).join(","))),"motion lines/center");
  motionKeys.add(m.join(","));
 }
 ensure(motionKeys.size===192,"distinct motions");
 const all=new Set(),used=new Set(),tasks=[];
 for(const t of root.x2_orbits){
  ensure(t.orbit.length===t.witnesses.length&&t.orbit.includes(t.representative),"orbit witness size");
  const own=new Set();
  for(const w of t.witnesses){
   const m=motions[w.motion];
   ensure(m&&m[0]===0&&m[62]===62&&m[t.representative]===w.cell,"exact root witness");
   ensure(!own.has(w.cell)&&!all.has(w.cell)&&w.cell!==0&&w.cell!==62,"orbit overlap");
   own.add(w.cell);all.add(w.cell);used.add(w.motion);
  }
  ensure(t.orbit.every(p=>own.has(p)),"orbit set equality");
  tasks.push({x2:t.representative,x:[62,t.representative].sort((a,b)=>a-b),o:[0],turn:"O",orbit:t.orbit,witnesses:t.witnesses,status:"UNKNOWN",search_performed:false});
 }
 ensure(tasks.length===22&&all.size===123&&cells.filter(p=>p!==0&&p!==62).every(p=>all.has(p)),"complete123 X2 domain");
 const live=lines.filter(l=>!l.includes(0)),groups={};
 for(const p of cells.filter(p=>p!==0&&p!==62)){
  const degree=live.filter(l=>l.includes(p)).length;(groups[degree]??=[]).push(p);
 }
 ensure(live.length===102&&Math.max(...Object.keys(groups).map(Number))===7,"initial live incidence");
 ensure(groups[7].length===6&&groups[6].length===9,"high incidence counts");
 const high=groups[7],overlap=live.filter(l=>l.filter(p=>high.includes(p)).length>1);
 ensure(overlap.length===15&&overlap.every(l=>l.filter(p=>high.includes(p)).length===2),"six high points have distinct pairwise overlaps");
 for(let i=0;i<high.length;i++)for(let j=i+1;j<high.length;j++)
  ensure(overlap.filter(l=>l.includes(high[i])&&l.includes(high[j])).length===1,"every high pair shares one distinct line");
 const cov=xs=>live.reduce((n,l)=>n+(l.some(p=>xs.includes(p))?1:0),0);
 const small=[];
 for(let d=0;d<=6;d++){ensure(7*d<41+d,"early density");small.push({additional_o_marks:d,needed:41+d,upper:7*d});}
 const allHighUnion=cov(high);
 ensure(47<48&&allHighUnion+6<48,"O8 density");
 function combinations(arr,k){
  const out=[];function visit(i,a){if(a.length===k){out.push(a);return;}for(let j=i;j<=arr.length-(k-a.length);j++)visit(j+1,a.concat(arr[j]));}visit(0,[]);return out;
 }
 const distributions=[],exact=[];
 for(let a=0;a<=6;a++){
  const upper=7*a+6*(8-a)-a*(a-1)/2;
  distributions.push({degree7_selected:a,upper_covered:upper,needs_exact_check:upper>=49});
  if(upper>=49){
   ensure(a===1||a===2,"only1/2 high-point exceptions");
   const lowerDegreeUpper=upper-1;ensure(lowerDegreeUpper<49,"all remaining points must have degree6");
   let count=0,maximum=-1,best=null;
   for(const x of combinations(groups[7],a))for(const y of combinations(groups[6],8-a)){
    const points=x.concat(y),covered=cov(points);count++;if(covered>maximum){maximum=covered;best=points;}
   }
   ensure(maximum<49,"O9 candidate unexpectedly meets density");
   exact.push({degree7_selected:a,degree6_selected:8-a,cases:count,maximum_newly_blocked_lines:maximum,best});
  }
 }
 ensure(exact.reduce((n,r)=>n+r.cases,0)===1476,"1476 exact high-incidence cases");
 return {
  format:"CENTER-O0-PAIRING-DEPTH-AND-DAG-FEASIBILITY-V1",
  initial_x:[62],initial_o:[0],exact_lines:109,
  source_geometry:{git_blob:"178d5ce8cd9cc3a10e823c40052fe7571d625c41",bytes:115402,sha256:"b6ca19dfd18d9437ac9a5d3b9c29ab0fa6303ba80058f41fde95b03cc2a8f24b"},
  live_lines:102,cell_incidence:Object.fromEntries(Object.entries(groups).map(([k,v])=>[k,{count:v.length,cells:v}])),
  density_equation:"After d additional O moves: 2*(102-covered) <= 123-2*d, hence covered >= 41+d.",
  through_O7:small,
  O8:{needed:48,upper_without_all_six_degree7:47,all_six_degree7_union:allHighUnion,upper_with_all_six_degree7:allHighUnion+6},
  O9:{needed:49,high_count_upper_bounds:distributions,exact_cases:exact,total_exact_cases:1476},
  pairing_format_infeasible_through_o_count:9,
  scope:"Only globally disjoint two-free-cell pairs for every X-live line. No other nonloss format or game value is excluded. Future X occupation was ignored, making these optimistic upper bounds.",
  plain_DAG_first_levels:{selected_O2:1,legal_X3:121,legal_X4_after_each_legal_O3:119,ordered_X3_X4:14399,minimum_distinct_X4_boards_without_symmetry:7200,
   explanation:"Before O4 there is no O four-threat, O win or feasible pairing leaf. Each unordered pair of added X3/X4 marks appears in at most two orders. This is a certificate-representation bound, not a game-value bound."},
  root_tasks:tasks,root_witnesses:123,used_motions:Object.fromEntries([...used].sort((a,b)=>a-b).map(i=>[String(i),motions[i]])),
  native_or_python_executed:false,opening_search_performed:false,closed_root_tasks:0,unclosed_status:"UNKNOWN"
 };
}