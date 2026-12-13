function auditHard24Inputs(u,g,git,bind,deriveData,refs){
const check=(x,m)=>{if(!x)throw Error(m);},a=JSON.parse(refs.authority),part=p=>({bytes:p.bytes,sha256:p.sha256});
const checked=[];
function pinned(text,p,label){check(typeof text==="string"&&u.same(u.rawMeta(u.bytes(text)),part(p))&&git.gitBlob(u.bytes(text))===p.git_blob,"Exact pin "+label);checked.push(label);}
check(a.format==="HARD131268-EARLY24-AUTHORITY-V1"&&a.basis==="c6099fdb1f8a56ca857817860cfea3e6e4b8a377","Basis");
check(Object.keys(a.files).length===32&&Object.keys(a.code).length===10&&a.existing_files.length===21&&a.new_files.length===11,"Roster");
for(const[path,p]of Object.entries(a.files)){const name=path.split("/").at(-1);const raw=path===a.candidate_input.path?refs.candidates:path.startsWith(a.prefix+"/")?refs.code[name]:refs.existing[path];pinned(raw,p,path);}
check(Object.keys(refs.existing).length===21&&Object.keys(refs.code).length===10,"Raw input count");
check(u.same(a.expected_closures,{static:32,initial:33,prepared:37,receipt:41,explicit:42,default:43}),"Closure");
check(a.scope.rank_semantics==="actual_free_cells"&&a.scope.max_start_remaining===113&&a.concrete_Lean_instance===false,"Scope");
const ledger=JSON.parse(refs.core_changes),hunks={};
for(const[name,item]of Object.entries(ledger.files)){
 const raw=refs.baselines[name];pinned(raw,item.baseline,"baseline/"+name);pinned(refs.code[name],item.target,"target/"+name);
 const lines=raw.split("\n");let at=0,out=[];
 for(const h of item.hunks){check(Number.isInteger(h.old_start)&&h.old_start>=at&&u.same(lines.slice(h.old_start,h.old_start+h.old_lines.length),h.old_lines),"Exact core hunk");out.push(...lines.slice(at,h.old_start),...h.new_lines);at=h.old_start+h.old_lines.length;}
 out.push(...lines.slice(at));check(out.join("\n")===refs.code[name],"Exact core replay "+name);hunks[name]=item.hunks.length;
}
const infra=JSON.parse(refs.infrastructure_changes),ports={};
for(const name of ["driver.py","delivery.py","workflow.template.yml"]){
 let raw=refs.baselines[name];pinned(raw,infra.baselines[name],"infrastructure baseline/"+name);let count=0;
 for(const e of infra.changes.filter(v=>v.file===name)){check(raw.split(e.old).length-1===e.count,"Infrastructure occurrence "+e.label);raw=raw.split(e.old).join(e.new);count++;}
 check(raw===(name==="workflow.template.yml"?refs.workflow_template:refs.code[name]),"Infrastructure exact replay");ports[name]=count;
}
let w=refs.workflow_template;
for(const[old,value]of[["__AUTHORITY_SHA256__",u.rawMeta(u.bytes(refs.authority)).sha256],["__BASIS_COMMIT__",a.basis]]){check(w.split(old).length-1===1,"One binding placeholder");w=w.replace(old,value);}
check(w===refs.workflow,"Bound workflow");
check(refs.code["source.py"].includes("refs=[];self._json_refs(value.policy,refs)")&&refs.code["source.py"].includes("refs.append(v);refs.extend(vv)"),"Weak-key lifetime and outer identity");
const bound=bind(u,g,refs.candidates);check(bound===refs.expected_bindings,"Exact330 binding output");
const data=deriveData(u,g,(uu,gg,text)=>{check(text===refs.candidates,"Same candidate input");return bound;},{authority:refs.authority,candidates:refs.candidates});
check(data.expected===refs.expected_data,"Exact pre-output data and transcripts");
const match=/fx=frozenset\((\[[^\n]+?\])\);fo=frozenset\((\[[^\n]+?\])\)/.exec(refs.code["verify.py"]);check(match,"Full-pass guard arrays");
const x=JSON.parse(match[1]),o=JSON.parse(match[2]);check(x.length===61&&o.length===61&&!x.some(p=>o.includes(p))&&u.same(g.B.filter(p=>!x.includes(p)&&!o.includes(p)),[2,32,34]),"Guard boards");
check(!g.won(x)&&!g.won(o)&&!g.won([...o,32])&&!g.won([...o,34])&&g.won([...o,32,34]),"Actual guard O timing");
check(!g.won([...x,2,32])&&!g.won([...x,2,34]),"Actual guard X timing");
const expected=JSON.parse(data.expected);
return u.encoded({format:"HARD131268-EARLY24-INPUT-AUDIT-V1",passed:true,source_execution_claim:false,python_or_native_execution:false,concrete_Lean_instance:false,basis:a.basis,authority:u.rawMeta(u.bytes(refs.authority)),checked_static_inputs:32,checked_existing_inputs:21,core_line_hunks:hunks,infrastructure_port_edits:ports,workflow_binding_exact:true,selected_bindings:330,candidate_rows:105,frame_rows:[34,33,38],selected_tokens:96,fresh_row_board_pairs:11547,initial_counter_cases:{endpoint:2,equal:79,unequal:30,full_pass:0},actual_safeNext_checks:3300,pending_callbacks:3270,pending_OWIN:3240,virtual_book_entries:[109,109],rank_semantics:"actual_free_cells",max_start_remaining:113,synthetic_full_pass_rank:[3,1,0],full_pass_synthetic_geometry_passed:true,synthetic_guard_is_not_certificate_validity:true,expected_data:expected.data,proof_input_closures:a.expected_closures,complete_outputs:expected.complete_outputs,all_candidate_selectors_and_old_receipts_ignored_for_validity:true});
}