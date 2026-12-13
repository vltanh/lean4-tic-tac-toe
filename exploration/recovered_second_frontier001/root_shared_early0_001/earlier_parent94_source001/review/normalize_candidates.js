function normalizeParent94ColdCandidates(u,git,refs){
"use strict";
const expected={"h7":{"git_blob":"6740933df0e96d5e9419700503cbc53d8d8c0b6d","bytes":4617,"sha256":"f72e7b9620189efe3af00ee1a67918235460588cb9c71118f9d8a746493c804f"},"virtual_x32":{"git_blob":"fc9f5b693ce7a061f079ebf6c0c13f977c6fbf32","bytes":4589,"sha256":"0ce2065fde116e45930819690bad896e63319419485e175c0bf1e6de89287031"},"virtual_x34":{"git_blob":"8852fdb94522f3716f5b1e3464570e6f8c75d583","bytes":4425,"sha256":"29fb327f8814afd945098297f29efeaa8aacc75a9f0ef60c2d3ba3a8336b8a76"},"route":{"git_blob":"16a5fcabdc4e0f8db49cef4a75f04b9208169fc2","bytes":21016,"sha256":"2a9da738819d47f37145b810922b5e448b7192b77ac63c51c459bbad0c667dc7"},"source_binding":{"git_blob":"b6bb012540b66211180c47f899000cd25cbee44c","bytes":377,"sha256":"d914d0e04ec39235751e9534711603e195b1c798dfdec5c3860dd7f716b50c9d"},"recovery_receipt":{"git_blob":"73353d58104967ee923d47b18739a0642a4c5e8b","bytes":2285,"sha256":"312c9ddb25f42f3b96aedb975fb2c4266c33abaa4401b67e2aac498b8e20c09e"}},names=["h7","virtual_x32","virtual_x34"],counts=[37,38,36],B=Array.from({length:125},(_,i)=>i);
const bases=[[0,1,20,60,94,120],[0,1,20,32,60,90,94,120],[0,1,20,34,60,90,94,120]];
const before=[[4,31,33,62,91,104],[4,30,31,33,34,62,91,104],[4,30,31,32,33,62,91,104]];
const frameNames=["earlier_parent94_early104_h7","earlier_parent94_virtual_x32_h9","earlier_parent94_virtual_x34_h9"];
const pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),eq=(a,b,m)=>u.ok(u.same(a,b),m);
eq(Object.keys(refs).sort(),Object.keys(expected).sort(),"Six archived source inputs");
for(const[k,p]of Object.entries(expected))eq(pin(refs[k]),p,"Exact original "+k);
const frames=names.map((name,f)=>{
 const t=u.parse(refs[name]),variables=B.filter(p=>!bases[f].includes(p)&&!before[f].includes(p)),selected=variables.map((p,i)=>i).filter(i=>f!==0||variables[i]!==90);
 const frame={name:frameNames[f],base_x:bases[f],before_o:before[f],degree:1,variables,raw:variables.length};
 eq(t.frame,frame,"Exact frame");u.ok(t.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&t.candidate_only===true&&t.complete_source===false,"Proposal-only input");
 eq(t.target_selection,f===0?{mode:"only",indices:selected}:{mode:"all"},"Selected domain");
 u.ok(t.supports.length===counts[f]&&new Set(t.supports.map(u.encoded)).size===counts[f],"Exact retained rows");
 return{name,frame,required:selected.length,selected_indices:selected,supports:t.supports,origins:t.supports.map((r,i)=>({git_blob:expected[name].git_blob,original_member:name+"/candidates.json",source_row:i}))};
});
return u.encoded({format:"EARLIER-PARENT94-EARLY104-CONTINUATION-SEEDS-V1",candidate_only:true,complete_source:false,all_old_rows_are_proposals_only:true,no_original_validity_inherited:true,source_inputs:expected,frames});
}
