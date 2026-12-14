function deriveShared9TypedH5Branches(u,git,refs){
const pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
const wanted={candidates:"f101461528e2bc687bacf0cbbb0b512b1506b43d",geometry:"20def01e310a5aff3fe19f0a6732c07dcebe3518",roster6198:"4f6e745baa1637f4b271142a70f687ba44e8410e",roster6250:"b5613774b460cc495755e3792ded5392099d0390"};
for(const[k,v]of Object.entries(wanted))u.ok(pin(refs[k]).git_blob===v,"Input "+k);
const c=JSON.parse(refs.candidates),g=eval("("+refs.geometry+")")(),a=JSON.parse(refs.roster6198),b=JSON.parse(refs.roster6250);
const A=new Set(a.rows.map(r=>r[0])),B=new Set(b.rows.map(r=>r[0]));
u.ok(A.size===6198&&B.size===6250&&a.rows.every(r=>B.has(r[0])),"Rosters");
const fixed=[0,1,120],o4=[4,31,33,62],o5=[...o4,91],x4=[0,1,60,120],vs=g.B.filter(p=>!fixed.includes(p)&&!o5.includes(p));
function rank(x){const z=x.filter(p=>!fixed.includes(p)).map(p=>vs.indexOf(p)).sort((a,b)=>a-b);u.ok(z.length===3&&z[0]>=0,"Root rank");return z[0]+z[1]*(z[1]-1)/2+z[2]*(z[2]-1)*(z[2]-2)/6;}
for(const f of c.families)u.ok(rank(f.X6)===f.canonical_H6_index&&rank(f.XY_X6)===f.XY_H6_index,"Root rank pin");
const rows=[41,81,61,64,93,121,123].map(v=>{
 const x5=g.sort([...x4,v]);u.ok(!g.won(x5)&&!x5.includes(91)&&!g.won(o5),"O5 legal timing");
 const branches=g.B.filter(p=>!x5.includes(p)&&!o5.includes(p)).map(p=>{
  const x6=g.sort([...x5,p]),id=rank(x6);u.ok(!g.won(x6),"X6 before reply");
  if(p===20){const f=c.families.find(f=>f.family_value===v);u.ok(f&&id===f.canonical_H6_index,"Canonical child");return {X6:p,H6_index:id,provider:"pending_shared9",reply_O6:104,family_value:v,orientation:"canonical",child_start_rank:113};}
  if(p===100){const f=c.families.find(f=>f.family_value===g.xy(v));u.ok(f&&id===f.XY_H6_index,"Mirror child");return {X6:p,H6_index:id,provider:"pending_shared9",reply_O6:24,family_value:f.family_value,orientation:"XY",child_start_rank:113};}
  if(p===30)return {X6:p,H6_index:id,provider:"accepted_narrow90",reply_O6:null,reply_from_authenticated_child:true};
  u.ok(A.has(id),"Existing O30 branch");return {X6:p,H6_index:id,provider:"roster6198_fixed_O6_30",reply_O6:30};
 });
 u.ok(branches.length===115&&branches.filter(r=>r.provider==="pending_shared9").length===2&&branches.filter(r=>r.provider==="roster6198_fixed_O6_30").length===112,"H5 counts");
 return {X5:v,x5,before_o4:o4,reply_O5:91,after_o5:o5,branches,outer_start_rank:115,shared9_initial_child_rank:113,pending_52_children:[]};
});
return u.encoded({format:"SHARED9-TYPED-SEVEN-H5-BRANCH-PLAN-V1",inputs:Object.fromEntries(Object.keys(wanted).map(k=>[k,pin(refs[k])])),H5_values:rows.map(r=>r.X5),rows,
 shared9_scope:"18 before-O6 root defenses choosing O6=104 canonically or24 under XY; not new fixed-O6=30 post-reply certificates",
 inherited_rosters_scope:"fixed-O6=30 family; this plan does not enlarge those rosters",
 wrapper_baseline:"accepted H5 92/94 actual-free-cell-rank adapter",outer_rank_semantics:"actual_free_cells",outer_initial_rank:115,shared9_child_initial_rank:113,
 pending_shared9_admission:true,pending_separate_H5_composition_gate:true,ordinary_opening_complete:false,concrete_Lean_instance:false,accepted_coverage_increment:0});
}