async function testAdaptiveTenLeanInputs(u,git,auditCode,base,first,last,options){
"use strict";options=options||{};const copy=x=>JSON.parse(JSON.stringify(x)),cases=[];
const structure=eval("("+base.structure_checker+")"),dagCheck=eval("("+base.dag_checker+")"),audit=eval("("+auditCode+")");
const seed=JSON.parse(base.candidate),D=JSON.parse(base.dag),initial=JSON.parse(base.structure).local_families_without_isomorphism;
const add=(name,kind,change,error)=>cases.push({name,kind,change,error});
add("complete_frozen_103_input_audit","audit",r=>r,null);
add("extra_H7_root","structure",s=>{s.root_count=11;return s;},"ten/142");
add("changed_literal_root_order","structure",s=>{s.H7.reverse();return s;},"literal scope");
add("v63_reflected_O8_excluded","structure",s=>{s.O8[4]=104;s.roots[4].O8=104;return s;},"literal scope");
add("wrong_forced_X8","structure",s=>{s.roots[0].forced_X8=33;return s;},"root address");
add("missing_adaptive_X9","structure",s=>{s.roots[0].selectors.pop();return s;},"all109 X9");
add("duplicate_adaptive_X9","structure",s=>{s.roots[0].selectors[1][0]=s.roots[0].selectors[0][0];return s;},"all109 X9");
add("illegal_O9_reuses_X9","structure",s=>{s.roots[0].selectors[0][2]=s.roots[0].selectors[0][0];return s;},"O9 exact legal");
add("wrong_final_O9_board","structure",s=>{s.support_rows[s.roots[0].selectors[0][1]-1][0].pop();return s;},"O9 exact legal");
add("support_occupies_actual_X9","structure",s=>{const[p,t]=s.roots[0].selectors[0],[,axis,m]=s.support_rows[t-1],xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5],ax=[0,1,2].filter(i=>i!==axis).concat(axis),z=25*xyz[ax[0]]+5*xyz[ax[1]]+xyz[ax[2]];m[z%5]|=1<<Math.floor(z/5);return s;},"support disjoint");
add("crossing_spare_pool_exhausted","structure",s=>{const root=s.roots[0],[p,t,q]=root.selectors[0],[oo,axis,m]=s.support_rows[t-1],occupied=new Set([...root.frame.x,p,...oo]);m.fill(0);for(let z=0;z<125;z++)if(!occupied.has(z)){const xyz=[Math.floor(z/25),Math.floor(z/5)%5,z%5],ax=[0,1,2].filter(i=>i!==axis).concat(axis),a=25*xyz[ax[0]]+5*xyz[ax[1]]+xyz[ax[2]];m[a%5]|=1<<Math.floor(a/5);}return s;},"crossing matching");
add("empty_local_plane_target","structure",s=>{s.support_rows[s.roots[0].selectors[0][1]-1][2].fill(0);return s;},"nonempty target");
add("pair_proof_reuses_a_cell","dag",d=>{const r=d.rows.find(r=>r.entry.pairs&&r.entry.pairs.length>=2);r.entry.pairs[1]=r.entry.pairs[0].slice();return d;},"disjoint embedded domains");
add("local_reply_duplicate_X_case","dag",d=>{const r=d.rows.find(r=>Array.isArray(r.entry[0]));r.entry[1][0]=r.entry[0][0];return d;},"all local X replies");
add("local_reply_reuses_X_cell","dag",d=>{const r=d.rows.find(r=>Array.isArray(r.entry[0]));r.entry[0][1]=r.entry[0][0];return d;},"legal O local reply");
add("local_child_proof_missing","dag",d=>{const row=d.rows.find(r=>Array.isArray(r.entry[0])&&r.entry.some(z=>z[2].length===1&&z[2][0]===3));if(!row)throw Error("mutation setup");const step=row.entry.find(z=>z[2].length===1&&z[2][0]===3);step[2]=[2];return d;},"existing strict smaller child");
add("changed_authority_bytes","audit",r=>({...r,authority:r.authority+" "}),"Authenticated raw input authority");
add("changed_group_RSS_budget","audit",r=>({...r,runner:r.runner.replace("peak<=4<<30","peak<=5<<30")}),"Authenticated raw input runner");
add("changed_independent_structure_checker","audit",r=>({...r,structure_checker:r.structure_checker+"\n"}),"Authenticated raw input structure_checker");
add("changed_static_Books_response_binding","audit",r=>({...r,"fixed:Books.lean":r["fixed:Books.lean"].replace("response0,","response1,")}),"Authenticated raw input fixed:Books.lean");
add("wrong_root_O7_reply","structure",s=>{s.roots[0].O7=31;return s;},"root address");

add("v93_reflected_O8_excluded","structure",s=>{s.O8[8]=104;s.roots[8].O8=104;return s;},"literal scope");
function rebindAuthority(r,change){
 const a=JSON.parse(r.authority),oldHash=u.rawMeta(u.bytes(r.authority)).sha256;change(a);r.authority=u.encoded(a);
 const pin=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)}),ap=pin(r.authority);
 if(r.workflow.split(oldHash).length!==2)throw Error("Unique authority workflow anchor");
 r.workflow=r.workflow.replace(oldHash,ap.sha256);const wp=pin(r.workflow),f=JSON.parse(r.freeze);
 for(const p of f.files){if(p.path.endsWith("/authority.json"))Object.assign(p,ap);if(p.path.endsWith("/adaptive_ten_h7_lean001.yml"))Object.assign(p,wp);}
 Object.assign(f.authority,ap);Object.assign(f.workflow,wp);f.scope=a.expected;f.resource_plan=a.resource_plan;f.required_theorems=a.required_theorems;f.limits=a.limits;f.proof_premise_basis=a.basis;f.launch_basis=a.launch_basis;r.freeze=u.encoded(f);return r;
}
add("rebound_legacy_generator_cap128","rebound",r=>rebindAuthority(r,a=>a.resource_plan.generated_source_files=128),"Exact preserved/derived resource generated_source_files");
add("rebound_wrong_dynamic_inventory","rebound",r=>rebindAuthority(r,a=>a.resource_plan.generated_lean_files_exact_formula="ceil(local_proofs/112)+38"),"Exact preserved/derived resource generated_lean_files_exact_formula");
add("rebound_increased_generated_byte_budget","rebound",r=>rebindAuthority(r,a=>a.resource_plan.generated_source_bytes=17*1048576),"Exact preserved/derived resource generated_source_bytes");
add("rebound_research_foundation_basis","rebound",r=>rebindAuthority(r,a=>a.basis=a.launch_basis),"Explicit premise/launch bases");
add("rebound_changed_foundation_pin","rebound",r=>rebindAuthority(r,a=>a.foundation_files["TicTacToe/Common/Misere.lean"].git_blob="e057621661713db25ebeeecd9492d06730ef4eee"),"All23 foundations and imports unchanged");
function reboundAuditor(value){
 const marker="const PIN=",begin=auditCode.indexOf(marker)+marker.length,end=auditCode.indexOf(",ok=u.ok",begin);
 if(begin<marker.length||end<begin)throw Error("Private PIN table anchor");
 const old=auditCode.slice(begin,end),pins=JSON.parse(old);
 for(const[k,raw]of Object.entries(value))if(raw!==base[k])pins[k]={...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)};
 const changed=auditCode.slice(0,begin)+JSON.stringify(pins)+auditCode.slice(end);
 return eval("("+changed+")");
}

if(!Number.isInteger(first)||!Number.isInteger(last)||first<0||last>cases.length||first>=last)throw Error("case range");
const results=[];
for(let i=first;i<last;i++){const t=cases[i],input=(t.kind==="audit"||t.kind==="rebound")?base:t.kind==="dag"?D:seed;let value=t.change((t.kind==="audit"||t.kind==="rebound")?{...input}:copy(input));
 if(i&&(t.kind==="audit"||t.kind==="rebound")&&Object.keys(base).every(k=>base[k]===value[k]))throw Error("mutation no-op "+t.name);
 let error=null,accepted=false,out;
 try{out=await (t.kind==="rebound"?reboundAuditor(value)(u,git,value):t.kind==="audit"?audit(u,git,value):t.kind==="dag"?dagCheck(u,value,initial):structure(u,value));accepted=true;}catch(e){error=String(e.message||e);}
 const passed=t.error===null?accepted:!accepted&&error.includes(t.error);
 if(!passed)throw Error("TEST_WRONG_STAGE "+i+" "+t.name+" "+error);
 results.push({index:i,name:t.name,layer:t.kind,expected:t.error===null?"accept":"reject",passed,error,status:out?.status||null});if(options.progress)await options.progress(results.at(-1));
}
return{format:"ADAPTIVE-TEN-LEAN-PRODUCER-CONTROLS-V1",range:[first,last],total:cases.length,passed:results.length,results,catalog:cases.map((t,i)=>({index:i,name:t.name,layer:t.kind,expected:t.error===null?"accept":"reject"})),synthetic_only:true,production_edits:false,Python_or_pynauty_execution:false,Lean_kernel_compilation:false,original_outputs_read:false,source_admission:false};
}