function normalizeParent116ColdCandidates(u,git,refs){
"use strict";
const expected={"h7":{"bytes":4254,"git_blob":"be800b3f5016b888f331853efc13e960237f62a4","sha256":"b25b8140d9eac25b8980013f3732ea59f4418218b94857cce6ee5c368ff53e52"},"recovery_receipt":{"bytes":2288,"git_blob":"ebab045ec36940cbbb764ddfe7019f2b172903dd","sha256":"5fc2123005f4529cc705c65d0ac7af72c7951ea7a431f4df89c7a26ce8df12c0"},"route":{"bytes":20997,"git_blob":"1ab66200d8496e4c6a8455fdaae68eea2300e500","sha256":"a5f0faa7a677b2be250b77d623b22a2f7eca9ee1bbe50cd45931dae0b1853e83"},"source_binding":{"bytes":380,"git_blob":"f791e7761ed874c0fb2fd2fe33f35fe12097bf3c","sha256":"24f6f0e9dd4ffe92a88abf9e6dfb275bffacd6746475148147cbb7569c723370"},"virtual_x32":{"bytes":4355,"git_blob":"4487588a7a91cb24a26ce638dbb51645aa8035a8","sha256":"950f25a90ae2a52aca686b3e5309bc721eae3c782795b675228862eb3c7e1613"},"virtual_x34":{"bytes":4351,"git_blob":"1d7bd8e4bd5b5f55ce845129d538f1f3d4c88007","sha256":"588213d0d81b69c8288211d26442bb480003d9402e8fff3b30f61be127cc3cff"}},names=["h7","virtual_x32","virtual_x34"],counts=[32,35,35],B=Array.from({length:125},(_,i)=>i);
const bases=[[0,1,20,60,116,120],[0,1,20,32,60,90,116,120],[0,1,20,34,60,90,116,120]];
const before=[[4,31,33,62,91,104],[4,30,31,33,34,62,91,104],[4,30,31,32,33,62,91,104]];
const frameNames=["earlier_parent116_early104_h7","earlier_parent116_virtual_x32_h9","earlier_parent116_virtual_x34_h9"];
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
return u.encoded({format:"EARLIER-PARENT116-EARLY104-CONTINUATION-SEEDS-V1",candidate_only:true,complete_source:false,all_old_rows_are_proposals_only:true,no_original_validity_inherited:true,source_inputs:expected,frames});
}
