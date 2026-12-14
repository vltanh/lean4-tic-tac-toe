function correctShared44ClosureDiagnostics(u,git,refs){
const pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),source=JSON.parse(refs.remaining);
u.ok(pin(refs.remaining).git_blob==="08a90b88b1f24fd8ffc51e4f43d796a256c9e9fe","Exact original Shared44 remaining snapshot");
u.ok(source.candidate_only===true&&source.complete_source===false&&source.shared_unknown===505&&source.family_unknown===564,"Candidate-only original census");
const frameNames=["h7","virtual_x32","virtual_x34"],families=new Map(source.families.map(r=>[r.family_value,r]));
u.ok(families.size===44&&source.frames.length===3,"Exact family/frame count");
const global=new Map(),familyTargets=new Map(),all=new Set();let incidence=0;
for(let f=0;f<3;f++){
 const frame=source.frames[f];u.ok(frame.name===frameNames[f]&&u.same(frame.indices,frame.targets.map(t=>t[0])),"Frame target order");
 for(const t of frame.targets){u.ok(t.length===4&&t[1]<t[2]&&Array.isArray(t[3])&&t[3].length>0,"Canonical shared pair");
  const key=f+":"+t[0];u.ok(!global.has(key),"Unique shared target");
  global.set(key,{frame:f,name:frame.name,index:t[0],cells:[t[1],t[2]],families:t[3]});
 }
}
u.ok(global.size===505,"505 unique shared gaps");
for(const [v,family]of families){
 const targets=[];
 for(let f=0;f<3;f++)for(const move of family.unknown_cells[frameNames[f]]){
  const cells=[v,move].sort((a,b)=>a-b),matches=[...global.values()].filter(t=>t.frame===f&&u.same(t.cells,cells));
  u.ok(matches.length===1&&matches[0].families.includes(v),"Every literal family gap has its exact shared target");
  const key=f+":"+matches[0].index;targets.push(key);all.add(key);incidence++;
 }
 u.ok(new Set(targets).size===targets.length,"Unique family incidences");familyTargets.set(v,targets);
}
u.ok(incidence===564&&all.size===505&&[...global.keys()].every(k=>all.has(k)),"Exact global/family gap equality");
const complete=[...families.keys()].filter(v=>familyTargets.get(v).length===0).sort((a,b)=>a-b);
u.ok(u.same(complete,[41,61,64,79,81,84,93,121,123]),"Unchanged nine complete candidate values");
const changes=[],bundleTargets=[];
const bundles=source.closure_bundles.map((b,i)=>{
 const keys=new Set();for(const v of b.canonical_families){u.ok(familyTargets.has(v),"Known canonical family");for(const k of familyTargets.get(v))keys.add(k);}
 const targets=[...keys].map(k=>global.get(k)).sort((x,y)=>x.frame-y.frame||x.index-y.index);
 const counts=frameNames.map((_,f)=>targets.filter(t=>t.frame===f).length),candidateComplete=b.canonical_families.filter(v=>complete.includes(v));
 u.ok(u.same(candidateComplete,b.candidate_complete_families)&&b.all_early_families_have_candidates===(targets.length===0),"Existing completion labels agree with literal gaps");
 const corrected={...b,unknown_by_frame:counts,distinct_unknown:targets.length};
 if(!u.same(b.unknown_by_frame,counts)||b.distinct_unknown!==targets.length)changes.push({bundle:i,H5_values:b.H5_values,canonical_families:b.canonical_families,old_unknown_by_frame:b.unknown_by_frame,old_distinct_unknown:b.distinct_unknown,unknown_by_frame:counts,distinct_unknown:targets.length});
 bundleTargets.push({H5_values:b.H5_values,canonical_families:b.canonical_families,targets});
 return corrected;
});
const corrected={...source,closure_bundles:bundles,diagnostic_correction:{format:"SHARED44-HISTORICAL-CLOSURE-COUNTS-CORRECTION-V1",source_snapshot:pin(refs.remaining),counts_derived_from_literal_family_unknown_cells:true,other_child_premises_are_historical_and_not_revalidated:true,ordinary_source_accepted:false,Shared9_source_changed:false,later_family44_candidate_not_folded:true}};
u.ok(u.same(corrected.frames,source.frames)&&u.same(corrected.families,source.families),"Literal unresolved boards unchanged");
const audit={format:"SHARED44-CLOSURE-DIAGNOSTIC-AUDIT-V1",source:pin(refs.remaining),candidate_only:true,shared_unknown:505,family_unknown:564,complete_candidate_values:complete,closure_bundles:bundles.length,changed_bundles:changes.length,changes,
 literal_family_rows_unchanged:true,literal_shared_rows_unchanged:true,other_child_premises_not_revalidated:true,no_new_candidate_row_or_matching_claim:true,no_ordinary_admission:true,no_source_changes:true,no_original_endpoint_reads:true,
 priority:bundles.map((b,i)=>({bundle:i,H5_values:b.H5_values,canonical_families:b.canonical_families,distinct_unknown:b.distinct_unknown,unknown_by_frame:b.unknown_by_frame})).sort((a,b)=>a.distinct_unknown-b.distinct_unknown||a.H5_values[0]-b.H5_values[0])};
return{corrected:u.encoded(corrected),bundle_targets:u.encoded({format:"SHARED44-EXACT-BUNDLE-GAP-TARGETS-V1",source:pin(refs.remaining),candidate_only:true,ordinary_admission:false,bundles:bundleTargets}),audit:u.encoded(audit)};
}