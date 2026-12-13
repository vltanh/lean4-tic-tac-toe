function normalizeParent92ColdCandidates(u,git,refs){
"use strict";
const expected={"h7":{"git_blob":"d0d7ba7a566a869d91dafc86fc9d7c54820aeb57","bytes":4400,"sha256":"184ef9918cbdc42dd03e8d7f5eece90697c974d5fb9fb22b7ea09c6f20803483"},"virtual_x32":{"git_blob":"55cdb5e32df11b4dff5d7160a3e54066654ed811","bytes":4435,"sha256":"7df249d53944dc6e7d2f050402fbbd7ad0037071f7f1b2fea216dc83572adac1"},"virtual_x34":{"git_blob":"33560f3d239a42350b81043fd777141ea1d82370","bytes":4274,"sha256":"da841c00c918f1f80b6d3011527b0017ac5cecbd4fcf2bb139bfce889f650f94"},"route":{"git_blob":"5057862fce2dbde011499f5d4b90aa36f741d96b","bytes":21040,"sha256":"245f0a52431408d48c5499d4055b1a1606bddc5183d7a1f713693b4a895d8a3f"},"source_binding":{"git_blob":"e211263be148a8896f709f77c74f2fac7ce7047d","bytes":377,"sha256":"49b091f31180c6b2873a5eeaf28db4d8170f1b72c7536a124f901df7a91f58f5"},"recovery_receipt":{"git_blob":"5a9605294d8923b2dfef03d01ec4929717dc48bb","bytes":2285,"sha256":"fe7ae3ee23f338fe24f0a18fd77aa0ec05591f883c18526af910360cad0ae298"}},names=["h7","virtual_x32","virtual_x34"],counts=[34,36,34],B=Array.from({length:125},(_,i)=>i);
const bases=[[0,1,20,60,92,120],[0,1,20,32,60,90,92,120],[0,1,20,34,60,90,92,120]];
const before=[[4,31,33,62,91,104],[4,30,31,33,34,62,91,104],[4,30,31,32,33,62,91,104]];
const frameNames=["earlier_parent92_early104_h7","earlier_parent92_virtual_x32_h9","earlier_parent92_virtual_x34_h9"];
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
return u.encoded({format:"EARLIER-PARENT92-EARLY104-CONTINUATION-SEEDS-V1",candidate_only:true,complete_source:false,all_old_rows_are_proposals_only:true,no_original_validity_inherited:true,source_inputs:expected,frames});
}
