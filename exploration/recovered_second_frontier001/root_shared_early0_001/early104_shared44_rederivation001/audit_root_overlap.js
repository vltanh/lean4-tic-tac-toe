function auditShared9RootOverlap(u,git,refs){
const pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
const expected={candidates:"f101461528e2bc687bacf0cbbb0b512b1506b43d",roster6198:"4f6e745baa1637f4b271142a70f687ba44e8410e",roster6250:"b5613774b460cc495755e3792ded5392099d0390"};
for(const [key,sha]of Object.entries(expected))u.ok(pin(refs[key]).git_blob===sha,"Input "+key);
const c=JSON.parse(refs.candidates),a=JSON.parse(refs.roster6198),b=JSON.parse(refs.roster6250);
const A=new Set(a.rows.map(r=>r[0])),B=new Set(b.rows.map(r=>r[0]));
u.ok(a.count===6198&&A.size===6198&&b.count===6250&&B.size===6250,"Roster sizes");
u.ok(a.rows.every(r=>B.has(r[0])),"Monotone O30 rosters");
const rows=c.families.flatMap(f=>[
{family_value:f.family_value,orientation:"canonical",H6_index:f.canonical_H6_index,X6:f.X6,O6:f.O6},
{family_value:f.family_value,orientation:"XY",H6_index:f.XY_H6_index,X6:f.XY_X6,O6:f.XY_O6}
]).map(r=>({...r,in_roster6198:A.has(r.H6_index),in_roster6250:B.has(r.H6_index)}));
u.ok(rows.length===18&&new Set(rows.map(r=>r.H6_index)).size===18,"Distinct proposed roots");
const overlap6198=rows.filter(r=>r.in_roster6198).map(r=>r.H6_index),overlap6250=rows.filter(r=>r.in_roster6250).map(r=>r.H6_index);
u.ok(overlap6198.length===0&&overlap6250.length===0,"Expected disjoint candidates");
return u.encoded({format:"SHARED9-H6-ROOT-OVERLAP-CENSUS-V1",inputs:Object.fromEntries(Object.keys(expected).map(k=>[k,pin(refs[k])])),
rows,overlap6198,overlap6250,outside6198:18,outside6250:18,
roster6198_is_subset_of6250:true,historical_roster_candidate_flags_preserved:{roster6198:a.candidate_only,roster6250:b.candidate_only},
acceptance_of_rosters_not_reaudited_here:true,cold_shared9_source_accepted:false,accepted_coverage_increment_claimed:0});
}