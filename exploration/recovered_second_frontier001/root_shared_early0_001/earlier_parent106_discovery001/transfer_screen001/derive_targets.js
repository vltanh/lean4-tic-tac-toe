function deriveParent106TransferTargets(u,mappingRaw){
"use strict";
const mappingPin={git_blob:"d5af83f92546698e398957cb911ce525f7711c25",bytes:244040,sha256:"f4122b2aefab75a04fd601f6d5e85782448f134e13211c903370613025f85e82"};
u.ok(u.same(u.rawMeta(u.bytes(mappingRaw)),{bytes:mappingPin.bytes,sha256:mappingPin.sha256}),"Frozen hard-parent incidence");
const m=u.parse(mappingRaw),hard=m.residual_rows.filter(r=>r.slice(2,5).includes(20)&&r.slice(2,5).includes(100));
u.ok(hard.length===100,"Exact100 hard triples");
const xy=p=>25*((p/5|0)%5)+5*(p/25|0)+p%5,sort=a=>a.slice().sort((a,b)=>a-b),byV=new Map(hard.map(r=>[r.slice(2,5).find(p=>![20,100].includes(p)),r])),cases=[];
u.ok(byV.size===100,"Distinct hard variable cells");
for(const[v,r]of [...byV].sort((a,b)=>a[0]-b[0]))for(const q of[24,104]){if(v===q)continue;const mr=byV.get(xy(v));u.ok(mr,"XY-closed hard scope");
cases.push({index:cases.length,variable:v,early_O6:q,H6_X:sort([0,1,20,60,120,v]),H6_parent_index:r[5+r.slice(2,5).indexOf(100)],source_hard_H8_index:r[0],source_hard_H7_index:r[1],mirrored_H6_X:sort([0,1,60,100,120,xy(v)]),mirrored_O6:q===24?104:24,mirrored_H6_parent_index:mr[5+mr.slice(2,5).indexOf(20)]});}
u.ok(cases.length===198,"Every legal earlier O6 choice");
return u.encoded({format:"EARLIER-PARENT106-TRANSFER-TARGETS-V1",candidate_only:true,complete_source:false,source_mapping:mappingPin,hard_variables:[...byV.keys()].sort((a,b)=>a-b),before_O5:[4,31,33,62,91],special_X7:90,mandatory_O7:30,counter_endpoints:[32,34],frame_order:["h7","virtual_x32","virtual_x34"],frame_targets:[112,109,109],cases,total_cases:198,total_candidate_bindings:65340,ordinary_controller_validated:false});
}
