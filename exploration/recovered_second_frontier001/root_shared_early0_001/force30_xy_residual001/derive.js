function force30XYResidualProposal(raw,u) {
 const same=(a,b)=>u.ok(u.same(a,b),"force30 XY exact equality");
 same(u.rawMeta(u.bytes(raw)),{bytes:24098,sha256:"e30c9c2d1d20087bf23f4310ccee4c220f2dca2a5e483f268496c9b886d37ce2"});
 const source=u.parse(raw),B=[0,1,60,90,120],O=[4,30,31,33,62,91],N=6441;
 if(source.candidate_only!==true||source.complete_source!==false||source.supports.length!==284||source.unknown_indices.length!==662)throw Error("source scope");
 same(source.frame.base_x,B);same(source.frame.before_o,O);
 const coords=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5,lines=[];
 for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const c=coords(a),d=coords(b).map((v,i)=>(v-c[i])/4);if(d.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(c[0]+k*d[0])+5*(c[1]+k*d[1])+c[2]+k*d[2]));}
 const lineKeys=new Set(lines.map(e=>e.join(",")));if(lines.length!==109||lines.some(e=>!lineKeys.has(e.map(xy).sort((a,b)=>a-b).join(","))))throw Error("XY line geometry");
 same(B.map(xy).sort((a,b)=>a-b),B);same(O.map(xy).sort((a,b)=>a-b),O);
 const supports=[],origins=[],seen=new Set();
 function add(row,index,swap){const [oo,axis,masks]=row;if(oo.length!==7||new Set(oo).size!==7||!O.every(p=>oo.includes(p))||oo.some(p=>B.includes(p))||![0,1,2].includes(axis)||masks.length!==5||masks.some(m=>!Number.isSafeInteger(m)||m<0||m>=33554432))throw Error("row");
  const axis2=swap?(axis<2?1-axis:2):axis,hs=[0,0,0,0,0],other=[0,1,2].filter(a=>a!==axis),other2=[0,1,2].filter(a=>a!==axis2);
  for(let p=0;p<125;p++){const c=coords(p);if(!(masks[c[axis]]&(1<<(5*c[other[0]]+c[other[1]]))))continue;if(B.includes(p)||oo.includes(p))throw Error("occupied support");const q=swap?xy(p):p,d=coords(q);hs[d[axis2]]|=1<<(5*d[other2[0]]+d[other2[1]]);}
  const value=[swap?oo.map(xy).sort((a,b)=>a-b):[...oo],axis2,hs],key=JSON.stringify(value);if(seen.has(key))return;seen.add(key);supports.push(value);origins.push({source_row:index,xy:swap});
 }
 source.supports.forEach((r,i)=>add(r,i,false));const originalRows=supports.length;source.supports.forEach((r,i)=>add(r,i,true));
 const vars=Array.from({length:125},(_,p)=>p).filter(p=>!B.includes(p)&&!O.includes(p)),pos=new Map(vars.map((p,i)=>[p,i])),unknown=new Set(source.unknown_indices);
 same(vars,source.frame.variables);if(unknown.size!==662||source.unknown_indices.some((v,i)=>!Number.isSafeInteger(v)||v<0||v>=N||(i&&v<=source.unknown_indices[i-1])))throw Error("unknown");
 const pairs=[],mirror=[];for(let j=1;j<114;j++)for(let i=0;i<j;i++){pairs.push([vars[i],vars[j]]);const r=[pos.get(xy(vars[i])),pos.get(xy(vars[j]))].sort((a,b)=>a-b);mirror.push(r[0]+r[1]*(r[1]-1)/2);}
 const remaining=[],added=[];for(const index of source.unknown_indices){if(unknown.has(mirror[index]))remaining.push(index);else added.push(index);}
 const live=lines.filter(e=>!e.some(p=>O.includes(p))),hist={},targets=[],orbits=[],won=x=>lines.some(e=>e.every(p=>x.includes(p)));
 let actualWins=0,interfaces=0;
 for(const index of remaining){const extra=pairs[index],x=[...B,...extra].sort((a,b)=>a-b),max=Math.max(...live.map(e=>e.filter(p=>x.includes(p)).length)),threes=live.filter(e=>e.filter(p=>x.includes(p)).length===3);
  if(max>3||threes.length>1||x.includes(32)||x.includes(34)||won(x))throw Error("fallback guard");hist[max]=(hist[max]||0)+1;if(index<=mirror[index])orbits.push(index);
  const children={};for(const q of [32,34]){const forced=q===32?34:32,o=[...O,q].sort((a,b)=>a-b);if(won(o))throw Error("premature Owin");let wins=0,forcedCount=0;
   for(let p=0;p<125;p++){if(x.includes(p)||o.includes(p))continue;const xx=[...x,p];if(won(xx))throw Error("early X8 win");if(p===forced){forcedCount++;if(won(o))throw Error("forced predecessor");}else{if(xx.includes(forced)||o.includes(forced)||!won([...o,forced]))throw Error("actual O8 win");wins++;}}
   if(wins!==110||forcedCount!==1)throw Error("111 interfaces");children[q]={actual_O7:q,forced_X8:forced,x8:[...x,forced].sort((a,b)=>a-b),before_o8:o,other_X8_count:wins,actual_OWIN_reply:forced,required:"one free legal O8 and pure or finite continuation on this exact equal-eight board"};if(q===32){actualWins+=wins;interfaces+=wins+forcedCount;}
  }
  targets.push({index,variables:extra,x7:x,xy_index:mirror[index],live_max:max,live_threes:threes.map(line=>({line,holes:line.filter(p=>!x.includes(p))})),counter_choices:children});
 }
 if(remaining.length!==198||added.length!==464||targets.length!==198)throw Error("census");
 const result={
 candidate:{format:"FORCE30-XY-PROPOSAL-POOL-V1",candidate_only:true,complete_source:false,frame:source.frame,supports,origins},
 report:{format:"FORCE30-XY-RESIDUAL-PROPOSAL-V1",candidate_only:true,complete_source:false,original_covered:5779,original_unknown:662,XY_added:464,union_covered:6243,remaining:198,original_rows:originalRows,added_XY_rows:supports.length-originalRows,total_rows:supports.length,live_max_histogram:hist,counter_endpoints_free_on_every_residual:true,XY_orbits:orbits.length,orbit_representatives:orbits,actual_X8_interfaces_for_one_orientation:interfaces,actual_O8_wins_for_one_orientation:actualWins,forced_H8_targets_for_one_orientation:198,fresh_native_or_public_replay:false,scope:"Recorded producer candidate coverage plus verified XY geometry; new finite fallback geometry is exhaustive, but the198 H8 continuation policies remain missing."},
 residual:{format:"FORCE30-XY-RESIDUAL-TARGETS-V1",candidate_only:true,complete_source:false,base_x:B,before_o6:O,indices:remaining,targets}
 };

 const orientation={32:{live_max_histogram:{},kind_histogram:{},forced_O8_holes:0,quiet_forks:0,actual_O8_win_choices:0},34:{live_max_histogram:{},kind_histogram:{},forced_O8_holes:0,quiet_forks:0,actual_O8_win_choices:0}};
 for(const target of result.residual.targets)for(const q of [32,34]){
  const child=target.counter_choices[q],x=child.x8,o=child.before_o8,live8=lines.filter(e=>!e.some(p=>o.includes(p))),maximum=Math.max(...live8.map(e=>e.filter(p=>x.includes(p)).length));
  const fours=live8.filter(e=>e.filter(p=>x.includes(p)).length===4).map(line=>({line,hole:line.find(p=>!x.includes(p))}));
  const threes=live8.filter(e=>e.filter(p=>x.includes(p)).length===3).map(line=>({line,holes:line.filter(p=>!x.includes(p))})),forks=[];
  for(let i=1;i<threes.length;i++)for(let j=0;j<i;j++)if(threes[i].holes.join(",")!==threes[j].holes.join(",")&&threes[i].holes.some(p=>threes[j].holes.includes(p)))forks.push([threes[j],threes[i]]);
  const holes=[...new Set(fours.map(f=>f.hole))].sort((a,b)=>a-b),legal=Array.from({length:125},(_,p)=>p).filter(p=>!x.includes(p)&&!o.includes(p)),owins=legal.filter(p=>won([...o,p])),kind=fours.length?"four":forks.length?"fork":"quiet";
  child.geometry={live_max:maximum,live_threes:threes,live_fours:fours,forced_O8_holes:holes,quiet_forks:forks,actual_OWIN_O8_candidates:owins,legal_O8_count:legal.length};
  const s=orientation[q];s.live_max_histogram[maximum]=(s.live_max_histogram[maximum]||0)+1;s.kind_histogram[kind]=(s.kind_histogram[kind]||0)+1;s.forced_O8_holes+=holes.length;s.quiet_forks+=forks.length;s.actual_O8_win_choices+=owins.length;
 }
 result.report.orientation_geometry=orientation;
 result.report.orientation_recommendation="Start with O7=32 / forced X8=34: both orientations are quiet at all198 targets, but this orientation leaves only6 live-max3 boards versus10 for the opposite orientation. This is search guidance, not a policy.";
 return result;
}
