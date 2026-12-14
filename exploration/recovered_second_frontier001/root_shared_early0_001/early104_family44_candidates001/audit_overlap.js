function auditFamily44RootOverlap(u,git,refs){
const pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),c=JSON.parse(refs.candidates),fixed=JSON.parse(refs.fixed6250),nine=JSON.parse(refs.shared9_authority);
u.ok(pin(refs.fixed6250).git_blob==="b5613774b460cc495755e3792ded5392099d0390"&&pin(refs.shared9_authority).git_blob==="20a1685193ec86e36f1133951fe7626463e7c9ad","Exact comparison rosters");
u.ok(c.candidate_only===true&&c.families.length===1&&fixed.count===6250&&fixed.rows.length===6250,"Exact roster shape");
const roots=c.families.flatMap(f=>[f.canonical_H6_index,f.XY_H6_index]),o30=new Set(fixed.rows.map(r=>r[0])),s9=new Set(nine.scope.families.flatMap(f=>[f.H6_index,f.XY_companion.H6_index]));
u.ok(u.same(roots,[26993,132824])&&s9.size===18&&o30.size===6250,"Literal comparison identities");
const overlap30=roots.filter(r=>o30.has(r)),overlap9=roots.filter(r=>s9.has(r));u.ok(!overlap30.length&&!overlap9.length,"Both alternate roots disjoint");
return u.encoded({format:"EARLY104-FAMILY44-TYPED-ROOT-OVERLAP-V1",candidate_only:true,candidates:pin(refs.candidates),fixed_O6_30_roster:pin(refs.fixed6250),shared9_authority:pin(refs.shared9_authority),roots,canonical_reply:104,mirrored_reply:24,overlap_fixed6250:overlap30,overlap_shared9:overlap9,fixed_O6_30_expansion:false,ordinary_admission:false,no_acceptance_inherited:true});
}