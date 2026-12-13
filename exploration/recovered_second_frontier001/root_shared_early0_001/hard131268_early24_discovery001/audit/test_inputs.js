function testHardEarly24Inputs(audit,u,g,git,refs){
 "use strict";
 const cases=[],clone=x=>JSON.parse(JSON.stringify(x)),prefix="exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_discovery001";
 function put(r,key,value){
  r[key]=u.encoded(value);
  const suffix={seeds:"seeds/proposals.json",targets:"seeds/targets.json",masks:"seeds/global_mask_hints.json"}[key];
  if(suffix){const p=u.parse(r.pins);p.files[prefix+"/"+suffix]={...u.rawMeta(u.bytes(r[key])),git_blob:git.gitBlob(u.bytes(r[key]))};r.pins=u.encoded(p);}
 }
 function reject(name,change){const r=clone(refs);change(r);let rejected=false;try{audit(u,g,git,r);}catch(e){rejected=true;}u.ok(rejected,name+" rejected");cases.push({name,result:"REJECT"});}
 const baseline=audit(u,g,git,refs);u.ok(baseline.selected_targets===330&&baseline.initial_unknown===150,"positive exact input");cases.push({name:"exact330_candidate_inputs",result:"PASS"});
 reject("rehashed_direct_selection_includes_special90",r=>{const s=u.parse(r.seeds),t=u.parse(r.targets),i=t.special_H7_index;s.frames[0].selected_indices=s.frames[0].selected_indices.slice(1).concat([i]).sort((a,b)=>a-b);t.direct_selected_indices=s.frames[0].selected_indices;put(r,"seeds",s);put(r,"targets",t);});
 reject("rehashed_virtual_endpoint_occupancy_swapped",r=>{const s=u.parse(r.seeds),t=u.parse(r.targets);s.frames[1].frame.before_o=s.frames[1].frame.before_o.map(x=>x===34?32:x);t.pure_virtual_frames[0]=s.frames[1].frame;put(r,"seeds",s);put(r,"targets",t);});
 reject("rehashed_wrong_mandatory_O7",r=>{const t=u.parse(r.targets);t.mandatory_O7=80;put(r,"targets",t);});
 reject("rehashed_virtual_domain_count",r=>{const t=u.parse(r.targets);t.all_virtual_X9_interfaces=219;put(r,"targets",t);});
 reject("rehashed_hidden_virtual_unknown",r=>{const s=u.parse(r.seeds);s.frames[2].candidate_covered=109;s.frames[2].unknown_indices=[];s.frames[2].unknown_cells=[];put(r,"seeds",s);});
 reject("rehashed_support_owns_fixed_X0",r=>{const s=u.parse(r.seeds);s.frames[0].supports[0][2][0]|=1;put(r,"seeds",s);});
 reject("rehashed_ordinary_OWIN_replaces_pure_leaf",r=>{const s=u.parse(r.seeds);s.frames[2].supports[0][2]="OWIN";put(r,"seeds",s);});
 reject("rehashed_duplicate_mask_hint",r=>{const m=u.parse(r.masks);m.masks.push(m.masks[0]);m.mask_count++;put(r,"masks",m);});
 reject("complete_source_claim_rejected",r=>{const p=u.parse(r.pins);p.complete_source=true;r.pins=u.encoded(p);});
 reject("unrelated_basis_rejected",r=>{const p=u.parse(r.pins);p.basis_head="0".repeat(40);r.pins=u.encoded(p);});
 return {format:"HARD131268-EARLY24-INPUT-TESTS-V1",tests:cases.length,passed:cases.length,cases,method:"bounded V8 runtime-input audit including rehashed semantic mutations",Python_native_public_execution_claimed:false,candidate_only:true,complete_source:false};
}
