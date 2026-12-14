function censusH5AvailableRoutes(u,geometryFactory,raws){
 const g=geometryFactory(),B=g.B,sort=g.sort,BASE=[0,1,60,120],BEFORE=[4,31,33,62],O5=[4,31,33,62,91],GLOBAL=[0,1,120],variables=B.filter(p=>!GLOBAL.includes(p)&&!O5.includes(p)),ranks=new Map(variables.map((p,i)=>[p,i]));
 const index=x=>{u.ok(x.length===6&&GLOBAL.every(p=>x.includes(p))&&!x.some(p=>O5.includes(p)),"Global colex board");const [i,j,k]=sort(x.filter(p=>!GLOBAL.includes(p)).map(p=>ranks.get(p)));return i+j*(j-1)/2+k*(k-1)*(k-2)/6;};
 const roots=new Map(),counts={},roles=["o30","o30_3100","o30_362","o30_184","o30_52","o30_34"];
 for(const role of roles){const input=u.parse(raws[role]);u.ok(input.roots.length===input.count,"Root count "+role);counts[role]=input.count;
  for(const row of input.roots){u.ok(row.length===3&&Number.isSafeInteger(row[0]),"Root shape");const x=sort(BASE.concat(row.slice(1)));u.ok(new Set(x).size===6&&!x.includes(30)&&index(x)===row[0]&&!roots.has(row[0]),"Exact disjoint colex root "+role);roots.set(row[0],{role,index:row[0],x6:x,reply:30});}}
 u.ok(roots.size===6284,"Accepted fixed-O30 child union");
 const sharedLine=raws.sevenDomains.split("\n").filter(s=>s.startsWith("SHARED_FAMILIES="));u.ok(sharedLine.length===1,"Literal shared family definition");const families=u.parse(sharedLine[0].slice("SHARED_FAMILIES=".length));u.ok(families.length===9,"Nine shared families");
 const early=new Map();
 function addEarly(row,role,family,orientation){u.ok(index(row.x6)===row.H6_index&&!early.has(row.H6_index)&&u.same(row.before_o5,O5),"Early exact frame");u.ok(row.reply_O6===(orientation==="canonical"?104:24),"Early reply");early.set(row.H6_index,{role,index:row.H6_index,x6:row.x6,reply:row.reply_O6,family,orientation});}
 for(const f of families){addEarly(f,"shared9",f.family_value,"canonical");u.ok(u.same(sort(f.x6.map(g.xy)),f.XY_companion.x6),"XY child projection");addEarly(f.XY_companion,"shared9",f.family_value,"xy");}
 u.ok(raws.family44Domains.includes("FAMILY_INFO=tuple(tuple(row) for row in [[44,26993,132824,74,35]])"),"Frozen Family44 coordinates");
 const f44={H6_index:26993,x6:[0,1,20,44,60,120],before_o5:O5,reply_O6:104};
 addEarly(f44,"family44",44,"canonical");addEarly({H6_index:132824,x6:sort(f44.x6.map(g.xy)),before_o5:O5,reply_O6:24},"family44",44,"xy");u.ok(early.size===20,"Twenty alternate roots");
 const acceptedParents=[9,29,32,34,37,39,40,41,47,57,59,61,64,80,81,92,93,94,107,121,123],candidates=[],allRoutes=[],excluded=[],parents=[];let allPrefixes=0,timingChecks=0,localNoImmediateX=0;
 for(const h5 of B.filter(p=>!BASE.includes(p)&&!BEFORE.includes(p))){
  if(h5===91){excluded.push({H5:h5,reason:"selected_O5_is_occupied"});continue;}
  const x5=sort(BASE.concat(h5));u.ok(!g.won(x5)&&!g.won(BEFORE)&&!g.won(O5),"H5 actual terminal timing");
  const threats=g.status(x5,O5).holes;if(threats.length){excluded.push({H5:h5,reason:"selected_O5_leaves_immediate_X_threat",holes:threats});continue;}
  const legal=B.filter(p=>!x5.includes(p)&&!O5.includes(p));u.ok(legal.length===115,"H5 free cells");const missing=[],routeCounts={},rows=[];
  for(const x6cell of legal){allPrefixes++;const x6=sort(x5.concat(x6cell)),ix=index(x6);u.ok(!g.won(x6),"X6 checked before O6");let r=early.get(ix);
   if(!r&&x6.includes(30))r={role:"narrow90",index:ix,x6,reply:90};
   if(!r)r=roots.get(ix);
   if(!r){missing.push({X6:x6cell,H6_index:ix,x6});continue;}
   u.ok(u.same(r.x6,x6)&&!x6.includes(r.reply)&&!O5.includes(r.reply),"Legal exact child handoff");const o6=sort(O5.concat(r.reply));u.ok(!g.won(o6),"O6 live child");
   const threats6=g.status(x6,o6).holes;u.ok(threats6.length===0,"Child has no immediate X7 win");localNoImmediateX++;
   routeCounts[r.role]=(routeCounts[r.role]||0)+1;
   const row={H5:h5,X6:x6cell,H6_index:ix,x6,role:r.role,reply_O6:r.reply,after_o6:o6};if(r.family!==undefined){row.family=r.family;row.orientation=r.orientation;}
   rows.push(row);
   if(h5===44||h5===84){for(const x7 of B.filter(p=>!x6.includes(p)&&!o6.includes(p))){u.ok(!g.won(x6.concat(x7)),"Literal X7 before callback");timingChecks++;}}
  }
  const result={H5:h5,O5:91,first_callbacks:legal.length,covered:rows.length,missing,roles:routeCounts,complete_candidate:missing.length===0};parents.push(result);if(!missing.length)candidates.push(h5);if(h5===44||h5===84)allRoutes.push(...rows);
 }
 const expected=[9,29,32,34,37,39,40,41,44,47,57,59,61,64,80,81,84,93,107,121,123];u.ok(u.same(candidates,expected),"Candidate parent roster");
 const newlyComplete=candidates.filter(v=>!acceptedParents.includes(v));u.ok(u.same(newlyComplete,[44,84]),"New parent compositions");
 u.ok(parents.length===114&&allPrefixes===13110&&allRoutes.length===230&&timingChecks===25990,"Exact census counts");
 for(const h5 of [44,84]){const p=parents.find(p=>p.H5===h5);u.ok(u.same(p.roles,{o30:40,o30_3100:72,narrow90:1,shared9:1,family44:1}),"44/84 provider counts");}
 const nearest=parents.filter(p=>[19,79].includes(p.H5));u.ok(nearest.every(p=>p.missing.length===1),"19/79 one remaining child");
 u.ok(nearest[0].missing[0].H6_index===26387&&nearest[1].missing[0].H6_index===132449,"19/79 indices");
 u.ok(u.same(sort(nearest[0].missing[0].x6.map(g.xy)),nearest[1].missing[0].x6),"19/79 shared XY task");
 return {format:"H5-ACCEPTED-CHILD-ROUTING-CANDIDATE-CENSUS-V1",frame:{base_x:BASE,before_o4:BEFORE,selected_O5:91},fixed_O30_counts:counts,fixed_O30_union:roots.size,shared9_and_family44_roots:early.size,examined_H5:parents.length,examined_X6:allPrefixes,covered_child_no_immediate_X7_checks:localNoImmediateX,complete_candidates:candidates,new_relative_to_accepted_21:newlyComplete,accepted_H5_roster_at_checkpoint183:acceptedParents,excluded,parents,h54484:{first_callbacks:230,distinct_post_O6_boards:new Set(allRoutes.map(r=>u.encoded([r.x6,r.after_o6]))).size,literal_X7_before_O7_checks:timingChecks,routes:allRoutes},nearest_symmetry_pair:nearest,candidate_only:true,full_parent_controller_executed:false,source_admission_pending:true,whole_game_solved:false,limitations:["The enumerated provider union omits other accepted alternate-O6 families.","A complete routing composition requires a fresh wrapper execution with exact issued child authentication before parent admission.","No search failure or missing route proves impossibility."]};
}