function deriveCompanion015Inputs(u,refs){
"use strict";
const{ok,parse,bytes,rawMeta,encoded,sha,same}=u,eq=(a,b,m)=>ok(same(a,b),m),sort=a=>a.slice().sort((a,b)=>a-b);
const required={h8:{bytes:150671,sha256:"a4e0a8bb1af8a575d6b628c3b93164e1587a26076f9d51da3d8d1d34370036bd"},h9:{bytes:46245,sha256:"471484f6e8d05fb26babba3b5d3ae00c92f66ad3b076542a9468e7b94d310afd"},targets:{bytes:11728,sha256:"1ce94814f73ca99f7f3a96afc86256def39dda701f0b80ace825953344433cf7"},masks:{bytes:7643,sha256:"815e1f3ff34ddd5ebd2e9c5e44a0234daadccbd1caedba90245b60de08229d9f"},finite013:{bytes:231002,sha256:"38f2917f631f397e2dd63726605fdc1cfe3d543d436dcfc1236395dc10ecc717"},four:{bytes:27383,sha256:"87042d2214c4df09ffc54e74b38ebce03cafdd26e26311bd7b882969c9204328"}};
for(const[k,p]of Object.entries(required))u.checked(bytes(refs[k]),p,2<<20);
const S=parse(refs.h8),H=parse(refs.h9),T=parse(refs.targets),M=parse(refs.masks),F=parse(refs.finite013),FOUR=parse(refs.four),source=parse(refs.source_index),tables={};
ok(source.format==="COMPANION-DISCOVERY015-ORIGINAL013-TABLE-PINS-V1"&&source.original_log.git_blob==="5c94ee5cfdb56bf8fb1c04160135ae3b071e6155","Fixed original archive index");
eq(Object.keys(refs.tables).sort(),Object.keys(source.tables).sort(),"Exact original table roster");
for(const[n,p]of Object.entries(source.tables)){u.checked(bytes(refs.tables[n]),p,1<<16);const table=parse(refs.tables[n]);ok(table.candidate_only===true&&table.complete_source===false&&table.frame_role==="H9_COUNTER32","Original candidate only");tables[n]=table;}
ok(Object.keys(tables).length===18&&Object.values(tables).reduce((n,t)=>n+t.supports.length,0)===100,"Original100 H9 rows");
const A=[753,106877,108032,123740,203431,203833],B=Array.from({length:125},(_,i)=>i),coord=B.map(p=>[p/25|0,(p/5|0)%5,p%5]),xy=p=>25*coord[p][1]+5*coord[p][0]+coord[p][2],lines=[];
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const x=coord[a],y=coord[b],d=y.map((p,i)=>(p-x[i])/4);if(d.some(p=>!Number.isInteger(p)||Math.abs(p)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(x[0]+k*d[0])+5*(x[1]+k*d[1])+x[2]+k*d[2]));}
ok(lines.length===109,"Independent geometry");const won=x=>lines.some(l=>l.every(p=>x.includes(p)));
function transform(row){const[o,axis,m]=row,a=axis===0?1:axis===1?0:2,ms=[0,0,0,0,0];for(let p=0;p<125;p++){const ij=coord[p].filter((_,k)=>k!==axis);if(m[coord[p][axis]]&(1<<(5*ij[0]+ij[1]))){const q=xy(p),uv=coord[q].filter((_,k)=>k!==a);ms[coord[q][a]]|=1<<(5*uv[0]+uv[1]);}}return[sort(o.map(xy)),a,ms];}
function cmp(a,b){if(Array.isArray(a)){for(let i=0;i<Math.min(a.length,b.length);i++){const d=cmp(a[i],b[i]);if(d)return d;}return a.length-b.length;}return a-b;}
const pop=n=>{let k=0;for(;n;n&=n-1)k++;return k;},rowSort=(a,b)=>a[2].reduce((n,h)=>n+pop(h),0)-b[2].reduce((n,h)=>n+pop(h),0)||cmp(a,b);
let queries=0,witnesses=0;
function mark(rows,f){const selector=Array(f.raw).fill(0),base=f.base_x;
for(let ri=0;ri<rows.length;ri++){const[o,axis,masks]=rows[ri];ok(o.length===f.before_o.length+1&&f.before_o.every(p=>o.includes(p))&&!base.some(p=>o.includes(p)),"Current row O set");const layer=coord.map(c=>c[axis]),excluded=B.map(p=>{const ij=coord[p].filter((_,k)=>k!==axis);return o.includes(p)||!!(masks[layer[p]]&(1<<(5*ij[0]+ij[1])));});ok(base.every(p=>!excluded[p]),"Fixed X outside H/O");for(const p of o){const ij=coord[p].filter((_,k)=>k!==axis);ok(!(masks[layer[p]]&(1<<(5*ij[0]+ij[1]))),"O outside H");}
const slots=lines.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>layer[p]===layer[l[0]])).map(l=>l.filter(p=>!base.includes(p)&&!excluded[p])).sort((a,b)=>a.length-b.length).flatMap(l=>[l,l]);
for(let i=0;i<f.raw;i++){if(selector[i])continue;const xp=f.variables[i],x=[...base,xp];queries++;if(excluded[xp]||won(x)||slots.some(s=>s.filter(p=>p!==xp).length<2))continue;
const owner=new Int16Array(125);owner.fill(-1);const seen=new Int16Array(125);let stamp=0;function aug(s){for(const p of slots[s])if(p!==xp&&seen[p]!==stamp){seen[p]=stamp;if(owner[p]<0||aug(owner[p])){owner[p]=s;return true;}}return false;}let yes=true;for(let s=0;s<slots.length;s++){stamp++;if(!aug(s)){yes=false;break;}}if(!yes)continue;const counts=new Uint8Array(slots.length);for(let p=0;p<125;p++)if(owner[p]>=0){const s=owner[p];ok(!x.includes(p)&&!excluded[p]&&slots[s].includes(p),"Actual matching witness");counts[s]++;}ok(counts.every(n=>n===1),"Every crossing slot assigned");selector[i]=ri+1;witnesses++;}
}return selector;}
const h8entries=S.entries.filter(e=>A.includes(e.H7_index)),targetEntries=T.entries.filter(e=>A.includes(e.H7_index)),h9entries=[],report=[];
eq(h8entries.map(e=>e.H7_index),A,"Exact six H8 inputs");
for(let k=0;k<A.length;k++){const i=A[k],old=H.entries.find(e=>e.H7_index===i),f=old.frame,name="h9_"+i+"/candidates.json",current=tables[name];eq(current.frame,f,"Exact current frame");
const mate=Object.entries(tables).find(([,t])=>same(sort(t.frame.base_x.map(xy)),f.base_x)&&same(sort(t.frame.before_o.map(xy)),f.before_o));
ok(mate&&A.includes(mate[1].H7_index),"XY mate inside six");
const map=new Map();
for(const[n,t,motion]of [[name,current,"identity"],[mate[0],mate[1],"XY"]])for(let r=0;r<t.supports.length;r++){const row=motion==="XY"?transform(t.supports[r]):t.supports[r],key=encoded(row);if(!map.has(key))map.set(key,{row,origin:{original_member:n,source:source.tables[n],source_row:r,motion}});}
const rows=[...map.values()].map(v=>v.row).sort(rowSort),origins=rows.map(row=>map.get(encoded(row)).origin),selector=mark(rows,f),selected=old.target_indices,missing=selected.filter(j=>!selector[j]).map(j=>f.variables[j]),original=selected.filter(j=>!current.proposal_selector[j]).map(j=>f.variables[j]);
const directRows=h8entries[k].supports.slice().sort(rowSort),direct=mark(directRows,h8entries[k].frame);
eq(h8entries[k].frame.variables.filter((p,j)=>!direct[j]),targetEntries[k].unknown_X8,"Original H8 seed recovers exact target complement");
h9entries.push({H7_index:i,forced_O7:old.forced_O7,counter_O8:32,forced_X9:34,frame:f,target_indices:selected,target_X8_cells:old.target_X8_cells,supports:rows,origins,proposal_selector:selector,candidate_covered_targets:selected.length-missing.length,unknown_X8:missing,source_validity_inherited:false,native_public_admission_required:true});
report.push({H7_index:i,XY_source_parent:mate[1].H7_index,H8_seed_rows:directRows.length,H8_candidate_covered:direct.filter(Boolean).length,H9_selected:selected.length,original_H9_rows:current.supports.length,union_H9_rows:rows.length,original_H9_unknown:original,union_H9_unknown:missing,import_pool_sha256:sha(bytes(encoded(rows))),selector_sha256:sha(bytes(encoded(selector)))});
}
const count=h9entries.reduce((n,e)=>n+e.supports.length,0),unknown=h9entries.reduce((n,e)=>n+e.unknown_X8.length,0);
ok(h8entries.reduce((n,e)=>n+e.supports.length,0)===198&&h9entries.reduce((n,e)=>n+e.target_indices.length,0)===40&&unknown===4,"Exact narrowed scope");
eq(h9entries.filter(e=>e.unknown_X8.length).map(e=>[e.H7_index,e.unknown_X8]),[[753,[100,119]],[123740,[20,99]]],"Four hard cells");
const allRows=Object.values(tables).flatMap(t=>t.supports),masks=sort([...new Set([...M.masks,...allRows.flatMap(r=>r[2]),...allRows.map(transform).flatMap(r=>r[2])])]);
const common={candidate_only:true,complete_source:false,ordinary_opening_complete:false,complete_local_retiming_controller:false,concrete_Lean_instance:false,source_validity_inherited:false};
const h8={format:"RETIMING44-015-PURE-PROPOSAL-SEEDS-V1",...common,total_frames:6,total_targets:666,candidate_covered_targets:626,unknown_H8:40,fresh_public_checks_required:true,saved_selectors_used:false,original_seed:required.h8,entries:h8entries};
const h9={format:"RETIMING44-015-H9-PROPOSAL-SEEDS-V1",...common,frame_count:6,target_count:40,retained_rows:count,candidate_covered_targets:36,unknown:4,counter_O8:32,forced_X9:34,saved_selectors_are_diagnostic_only:true,native_public_admission_required:true,original_source_index:rawMeta(bytes(refs.source_index)),entries:h9entries};
const targets={format:"RETIMING44-015-TARGETS-V1",...common,active_parents:A,target_count:666,full_current_H8_domain_per_parent:111,diagnostic_unknown_H8:40,diagnostic_H9_unknown:4,entries:targetEntries,ordinary_counter_fallback:{O8_choices:[32],opposite_X9_forced:true,callbacks_per_node:109,actual_O9_OWIN_deviations_per_node:108,fixed_H9_continuations:40},saved_selectors_are_diagnostic_only:true};
const mh={format:"RETIMING44-015-LOCAL-MASK-HINTS-V1",...common,mask_count:masks.length,masks,original_masks:required.masks,original_source_index:rawMeta(bytes(refs.source_index)),all_current013_H9_rows:allRows.length,XY_images_included:true,hint_only:true};
const retained=[...F.entries,...FOUR.entries].sort((a,b)=>a.index-b.index);ok(F.entries.length===12&&FOUR.entries.length===4&&new Set(retained.map(e=>e.index)).size===16&&!retained.some(e=>A.includes(e.index)),"Disjoint16 preserved candidates");
const preserved={format:"RETIMING44-015-PRESERVED-POLICY-CANDIDATES-V1",...common,frame:F.frame,entries:retained,original013_complete_roots:F.entries.map(e=>e.index),earlier_complete_roots:FOUR.entries.map(e=>e.index),original013_finite:required.finite013,earlier_four:required.four,used_as_current015_admission:false,fresh_cold_gate_required:true};
const files={"seeds/h8_candidates.json":encoded(h8),"seeds/h9_candidates.json":encoded(h9),"seeds/targets.json":encoded(targets),"seeds/global_mask_hints.json":encoded(mh),"preserved_candidates.json":encoded(preserved)};
return{files,pins:Object.fromEntries(Object.entries(files).map(([n,s])=>[n,rawMeta(bytes(s))])),report:{format:"COMPANION-DISCOVERY015-INPUT-DERIVATION-V1",...common,parents:6,H8_targets:666,H8_seed_rows:198,H8_candidate_covered:626,H8_unknown:40,H9_targets:40,H9_original_rows:34,H9_union_rows:count,H9_candidate_covered:36,H9_unknown:4,global_masks:masks.length,preserved_candidate_roots:16,new_original_job_log_retrievals:0,archived_original_log_read:true,actual_crossing_matching_queries:queries,actual_matching_witnesses_checked:witnesses,local_games_replayed:false,frames:report}};
}

