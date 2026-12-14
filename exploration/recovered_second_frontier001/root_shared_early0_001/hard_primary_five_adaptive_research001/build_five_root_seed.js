function buildHardFiveCandidate(u,git,raws){
"use strict";
const expected={triple:"9c0a02f1f3c2b61ef766f12acfdf555a11fabd19",pair_state:"4cc91a73c53affad3a0f2cb1b684a4291cfd0f39",geometry:"20def01e310a5aff3fe19f0a6732c07dcebe3518",residual:"1ade2ad81b6865bb99e905f557c346d0a2d09607",accepted_regular002:"42a4cd1e7b2fba7753326bfc3fad243eec6c0be3"};
const eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)});
for(const k of Object.keys(expected))u.ok(git.gitBlob(raws[k])===expected[k],"Frozen five-root construction input "+k);
const T=u.parse(raws.triple),P=u.parse(raws.pair_state),R=u.parse(raws.residual),g=eval("("+raws.geometry+")")(),rows=[],origins=[],tokens=new Map(),roots=[];
u.ok(T.candidate_only===true&&T.source_admission===false&&P.candidate_only===true&&P.source_admission===false,"Candidate-only inputs");
eq(T.H7,[122097,122933,124130],"Exact prior triple");eq(P.missing,[],"Completed pair");eq(P.covered,P.domain,"Complete canonical pair domain");u.ok(P.H7===121673&&P.H8===113752&&P.symmetric_H7===133878&&P.symmetric_H8===125418,"Literal new pair");
const put=(row,origin)=>{const key=u.encoded(row);let id=tokens.get(key);if(id===undefined){id=rows.length;tokens.set(key,id);rows.push(row);origins.push([]);}origins[id].push(origin);return id;};
for(const H7 of [121673,122097,122933,124130,133878]){
 const old=T.roots.find(r=>r.H7===H7);
 if(old){const r=JSON.parse(JSON.stringify(old));r.root=roots.length;r.selectors=old.selectors.map(([xp,id,op])=>[xp,put(T.support_rows[id],{source:"ImmutableHardTriple",H7,X9:xp,old_support:id}),op]);roots.push(r);}
 else{
  const reflected=H7===133878,v=reflected?102:22,H8=reflected?125418:113752,transform=reflected?g.xy:p=>p,rowTransform=reflected?g.transform:r=>r;
  const chosen=P.domain.map(xp=>{const i=P.direct_leaves.findIndex(leaf=>leaf.covered_X9.includes(xp));u.ok(i>=0,"Every pair input assigned");const leaf=P.direct_leaves[i],op=leaf.row[0].filter(p=>!P.frame.o.includes(p));u.ok(op.length===1,"One actual O9");return{xp:transform(xp),row:rowTransform(leaf.row),op:transform(op[0]),source_leaf:i,new_positive:leaf.source_union_row===undefined,source_union_row:leaf.source_union_row??null};}).sort((a,b)=>a.xp-b.xp);
  const selectors=chosen.map(c=>[c.xp,put(c.row,{source:"CompletedHard22State",H7,X9:c.xp,source_leaf:c.source_leaf,new_positive:c.new_positive,source_union_row:c.source_union_row,projection:reflected?"XY":"identity"}),c.op]);
  roots.push({root:roots.length,H7,H8,v,X7:g.sort([0,1,20,60,100,120,v]),before_O7:[4,30,31,33,62,91],O7:32,forced_X8:34,O8:reflected?104:24,frame:{x:g.sort(P.frame.x.map(transform)),o:g.sort(P.frame.o.map(transform))},projection:reflected?"reflected":"canonical",selectors});
 }
}
for(const old of T.roots){const r=roots.find(r=>r.H7===old.H7);eq(old.selectors.map(([xp,id,op])=>[xp,T.support_rows[id],op]),r.selectors.map(([xp,id,op])=>[xp,rows[id],op]),"Prior triple certificates unchanged");}
const mask=u.b64decode(R.target_mask.base64);u.ok(mask.length===R.target_mask.bytes&&u.sha(mask)===R.target_mask.sha256,"Residual137 mask hash");
for(const r of roots)u.ok(mask[r.H8>>3]&(1<<(r.H8&7)),"All new roots remain unresolved");
return{format:"HARD22-41-61-81-102-FIVE-ADAPTIVE-CANDIDATE-SEED-V1",candidate_only:true,root_count:5,H7:roots.map(r=>r.H7),H8:roots.map(r=>r.H8),O8:roots.map(r=>r.O8),roots,support_rows:rows,support_origins:origins,support_row_count:rows.length,selected_adaptive_X9_callbacks:545,first_counter_X8_callbacks:555,immediate_OWIN_X8_callbacks:550,forced_X8_branches:5,scope_provenance:Object.fromEntries(Object.keys(expected).map(k=>[k,pin(raws[k])])),unchanged_triple_bindings:327,new_pair_bindings:218,native_source_execution:false,source_admission:false,ordinary_opening_complete:false,whole_primary_frame_complete:false,original_endpoints_read:0};
}