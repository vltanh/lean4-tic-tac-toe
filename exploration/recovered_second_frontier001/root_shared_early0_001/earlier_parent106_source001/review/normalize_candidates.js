function normalizeParent106ColdCandidates(u,git,refs){
"use strict";
const expected={"h7":{"bytes":4480,"git_blob":"907ecd9cec131922eb20e96c65fdd6a7954d9513","sha256":"c88b72ab37c93ab0d2a215aa2f03e315e69f8d000f76ea86c7f4f4e39820a591"},"recovery_receipt":{"bytes":2288,"git_blob":"08bd99abcec8b946d637d44f8ca49ccbaf5a0e0a","sha256":"673e428f204fd1fb106d8f7ea9086e2faea99b6f4bd0e444497db7ddb9ac576c"},"route":{"bytes":21002,"git_blob":"1d8f4b71e3082c33a9d108867aa44ffe6480bf81","sha256":"45e7b4e3cff60dcadcf50335befe44356b98c01dad6ab62e3316209941485986"},"source_binding":{"bytes":380,"git_blob":"44256cb9e23a9648579e4b877d3855a6ed659d56","sha256":"dafc7aa3c3b5afe9e55f17c2c5cb312b351ba5279c8f236801b2777e6b793e79"},"virtual_x32":{"bytes":4046,"git_blob":"3dbb419f52167e4a7da7c2ad6a0a005471a27acf","sha256":"0f56778015dfeed750b5a32d4024babe7d8f6e2ec8994523b80e9c5bd45ac0a9"},"virtual_x34":{"bytes":4436,"git_blob":"adf3ca44b75d2cf56f9db6cbdbf6c939c17c4b7f","sha256":"e4bc3b8aa4df8374bf76e829e17299ed9b86de56435005262ebcdff1e5b19c3e"}},names=["h7","virtual_x32","virtual_x34"],counts=[35,31,36],B=Array.from({length:125},(_,i)=>i);
const bases=[[0,1,20,60,106,120],[0,1,20,32,60,90,106,120],[0,1,20,34,60,90,106,120]];
const before=[[4,31,33,62,91,104],[4,30,31,33,34,62,91,104],[4,30,31,32,33,62,91,104]];
const frameNames=["earlier_parent106_early104_h7","earlier_parent106_virtual_x32_h9","earlier_parent106_virtual_x34_h9"];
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
return u.encoded({format:"EARLIER-PARENT106-EARLY104-CONTINUATION-SEEDS-V1",candidate_only:true,complete_source:false,all_old_rows_are_proposals_only:true,no_original_validity_inherited:true,source_inputs:expected,frames});
}
