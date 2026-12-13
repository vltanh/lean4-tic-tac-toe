function auditParent92RepairInputs(u,git,g,normalize,bind,derive,refs){
"use strict";
const ok=u.ok,eq=(x,y,m)=>ok(u.same(x,y),m),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),a=u.parse(refs.authority),old=u.parse(refs.old_authority),l=u.parse(refs.ledger),P=a.prefix;
ok(l.format==="EARLIER-PARENT92-SOURCE002-PRODUCTION-REPAIR-V1"&&l.groups===3&&l.replacements===4,"Exact repair scope");
eq(Object.keys(refs.current).sort(),Object.keys(l.current).sort(),"Current modules");eq(Object.keys(refs.baseline).sort(),Object.keys(l.baseline).sort(),"Baseline modules");
let groups=0,replacements=0;const changed=[];
for(const name of Object.keys(l.current).sort()){
 eq(pin(refs.current[name]),l.current[name],"Current code "+name);eq(pin(refs.baseline[name]),l.baseline[name],"Old code "+name);let text=refs.baseline[name];
 for(const e of l.edits.filter(e=>e.file===name)){ok(text.split(e.from).length-1===e.count&&e.count>0,"Repair occurrence "+name);text=text.split(e.from).join(e.to);groups++;replacements+=e.count;}
 ok(text===refs.current[name],"Complete repair replay "+name);if(text!==refs.baseline[name])changed.push(name);
}
eq(changed,["source_check.cpp","verify.py"],"Only verifier semantics and native diagnostic label");ok(groups===3&&replacements===4,"Repair totals");
const d=refs.current["domains.py"],native=refs.current["source_check.cpp"],v=refs.current["verify.py"];
const rowCounts=d.match(/^ROW_COUNTS=\((\d+),(\d+),(\d+)\)$/m);ok(rowCounts,"Literal Python frame counts");
const counts=rowCounts.slice(1).map(Number),total=counts.reduce((s,n)=>s+n,0);eq(counts,[34,36,34],"Canonical frame counts");ok(total===a.expected_candidate_rows&&total===104,"Declared authority total");
const cc=native.match(/const std::array<int,3> row_counts\{(\d+),(\d+),(\d+)\};/);ok(cc,"Literal native frame counts");eq(cc.slice(1).map(Number),counts,"Native/Python frame-count equality");
ok(native.includes("constexpr int supports="+total+",bindings_total=330;"),"Native total matches declared frames");
const roster='def declared_tokens(family):\n    tokens=tuple(range(1,sum(d.ROW_COUNTS)+1))\n    assert set(family._rows)==set(tokens)==set(family._witnesses)\n    return tokens\n';
ok(v.split(roster).length-1===1,"Complete declared-token guard");
ok(v.includes("rows=[family._row(t) for t in declared_tokens(family)]")&&v.includes("for token in declared_tokens(family):"),"Both verifier consumers use declared roster");
ok(!/range\(1,103\)/.test(v)&&v.split("declared_tokens(family)").length-1===3,"No stale row enumerator");
ok(v.includes('assert (out/"source.txt").read_bytes()==b.normalized(rows,bindings,witnesses)'),"Unchanged exact normalization equality");
const tokens=Array.from({length:total},(_,i)=>i+1),sameKeys=xs=>u.same(xs.slice().sort((a,b)=>a-b),tokens);
function rosterModel(rows,witnesses){ok(sameKeys(rows)&&sameKeys(witnesses),"Exact model token roster");return tokens;}
eq(rosterModel(tokens,tokens),tokens,"Complete104 token model");
let rejected=0;for(const [rs,ws]of [[tokens.slice(0,-1),tokens],[tokens,tokens.slice(0,-1)],[[...tokens,105],tokens],[tokens,[...tokens,0]],[tokens.map(t=>t===103?104:t),tokens]]){let threw=false;try{rosterModel(rs,ws);}catch(e){threw=true;}ok(threw,"Malformed token roster rejected");rejected++;}
eq(a.scope,old.scope,"Ordinary domain unchanged");eq(a.statistics,old.statistics,"Statistics unchanged");eq(a.candidate_origin,old.candidate_origin,"Exact original discovery provenance");eq(a.expected_closures,old.expected_closures,"Closure unchanged");
ok(a.prefix===old.prefix.replace("source001","source002")&&a.basis==="cbef7d8ff28b73ebaa6c1d43a13212c13e928008","New source identity and169 basis");
ok(Object.keys(a.files).length===32&&a.existing_files.length===21&&a.new_files.length===11&&Object.keys(a.code).length===10,"Exact authority closure");
eq([...a.existing_files,...a.new_files].sort(),Object.keys(a.files).sort(),"Exact static partition");
eq(a.existing_files,Object.keys(refs.existing).sort(),"Exact inherited path roster");
for(const path of a.existing_files)eq(pin(refs.existing[path]),a.files[path],"Current-basis static input "+path);
for(const[name,r]of Object.entries(refs.current))eq(pin(r),a.code[P+"/"+name],"Authority own pin "+name);
eq(pin(refs.candidates),{git_blob:a.candidate_input.git_blob,bytes:a.candidate_input.bytes,sha256:a.candidate_input.sha256},"Unchanged normalized candidate bytes");
ok(a.candidate_input.path===P+"/seeds/candidates.json"&&refs.candidates===refs.old_candidates,"Candidate value/order unchanged");
ok(normalize(u,git,refs.originals)===refs.candidates,"Fresh exact six-original normalization");
ok(normalize.toString()===refs.normalizer.trim()&&bind.toString()===refs.binder.trim()&&derive.toString()===refs.derive.trim(),"Executed derivation identities");
const b=bind(u,g,refs.candidates);ok(b===refs.expected_bindings,"Fresh canonical/mirrored binding derivation");
const local=eval("("+refs.local_audit_code+")")(u,refs.geometry_min,refs.local_solver,b);eq(local,u.parse(refs.local_audit),"Fresh local recurrence audit");
const made=derive(u,g,bind,{authority:refs.authority,candidates:refs.candidates});ok(made.expected===refs.expected_data,"Four exact cold data files and transcripts");
ok(made.files["source.txt"]===refs.archived_source_txt&&made.files["policies.jsonl"]===refs.archived_policies&&made.files["index.json"]===refs.archived_index,"All selected-policy bytes preserved from original assembly");
const t=l.workflow_template;eq(pin(refs.old_workflow_template),t.baseline,"Old workflow template");ok(refs.old_workflow_template.split(t.from).length-1===t.count&&refs.old_workflow_template.split(t.from).join(t.to)===refs.workflow_template,"Path-only workflow template port");eq(pin(refs.workflow_template),t.target,"New workflow template");
ok(refs.workflow===refs.workflow_template.replace("__AUTHORITY_SHA256__",pin(refs.authority).sha256).replace("__BASIS_COMMIT__",a.basis),"Exact authority and basis workflow binding");eq(pin(refs.workflow),l.workflow_binding.final,"Final workflow identity");
const line='assert spec["scope"]["H6_index"]=='+a.scope.H6_index+' and spec["scope"]["XY_companion"]["H6_index"]=='+a.scope.XY_companion.H6_index;
eq(refs.workflow.split("\n").map(s=>s.trim()).filter(s=>s.startsWith('assert spec["scope"]["H6_index"]')),[line],"Exact workflow root IDs");
ok(refs.workflow.includes('assert spec["statistics"]["H6_roots"]==2 and spec["expected_candidate_rows"]==104'),"Workflow declared rows");
const e=u.parse(made.expected);
return{format:"EARLIER-PARENT92-SOURCE002-INPUT-AUDIT-V1",basis:a.basis,groups,replacements,changed_modules:changed,ordinary_runtime_algorithm_unchanged:true,admission_and_equality_preserved:true,frame_rows:counts,declared_rows:total,declared_token_helper_uses:2,malformed_token_rosters_rejected:rejected,static_inputs:32,existing_inputs:21,new_inputs:11,canonical_bindings:330,mirrored_certificate_checks:434,canonical_row_board_pairs:u.parse(b).summary.row_board_pairs_examined,local_games:local.distinct_local_games,local_nodes:local.local_nodes,canonical_and_mirrored_data_freshly_reproduced:true,original_selected_bytes_preserved:true,data:e.data,workflow_indices:[a.scope.H6_index,a.scope.XY_companion.H6_index],closure:a.expected_closures,phases:6,exports:22,Python_or_native_execution:false,source002_outputs_read:false,source_completion_accepted:false};
}