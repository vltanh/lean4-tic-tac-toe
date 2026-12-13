function auditParent94Source002Repair(u,git,g,bind,derive,refs){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
const a=u.parse(refs.authority),oldA=u.parse(refs.baseline_authority),l=u.parse(refs.ledger),P=a.prefix,OLD=oldA.prefix;
u.ok(P===OLD.replace(/source001$/,"source002")&&a.basis==="cbef7d8ff28b73ebaa6c1d43a13212c13e928008","Exact new namespace/basis");
u.ok(l.format==="EARLIER-PARENT94-SOURCE002-REPAIR-PORT-V1"&&l.groups===5&&l.replacements===5,"Five exact repair groups");
eq(Object.keys(refs.current).sort(),Object.keys(l.current).sort(),"Exact current modules");
eq(Object.keys(refs.baseline).sort(),Object.keys(l.baseline).sort(),"Exact baseline modules");
const replay=[];let changes=0;
for(const name of Object.keys(l.current).sort()){
 eq(pin(refs.current[name]),l.current[name],"Current pin "+name);eq(pin(refs.baseline[name]),l.baseline[name],"Baseline pin "+name);
 let text=refs.baseline[name],edits=l.edits.filter(e=>e.file===name);
 for(const e of edits){u.ok(e.count===1&&e.from.length>0&&text.split(e.from).length===2,"Exact unique repair "+name);text=text.replace(e.from,e.to);changes++;}
 u.ok(text===refs.current[name],"Exact code replay "+name);replay.push({name,edits:edits.length,pin:pin(text)});
}
u.ok(changes===5&&l.edits.length===5,"Complete minimal port");
for(const name of ["source.py","policy.py","common.py","domains.py","driver.py","delivery.py","__init__.py"])u.ok(refs.current[name]===refs.baseline[name],"Unchanged behavior/guards "+name);
const expectedAuthority=JSON.parse(JSON.stringify(oldA).split(OLD).join(P));expectedAuthority.basis=a.basis;
for(const [name,text]of Object.entries(refs.current))expectedAuthority.files[P+"/"+name]=expectedAuthority.code[P+"/"+name]=pin(text);
eq(a,expectedAuthority,"Only namespace/basis/code-pin authority changes");
u.ok(a.candidate_inputs_supply_no_validity===true&&a.expected_candidate_rows===111&&a.concrete_Lean_instance===false,"Candidate-only evidence");
eq(a.expected_closures,{static:32,initial:33,prepared:37,receipt:41,explicit:42,default:43},"Unchanged closures");
eq(pin(refs.candidates),{git_blob:a.candidate_input.git_blob,bytes:a.candidate_input.bytes,sha256:a.candidate_input.sha256},"Unchanged exact111 candidates");
eq(a.scope,oldA.scope,"Unchanged two roots");eq(a.statistics,oldA.statistics,"Unchanged all counters");
u.ok(a.scope.H6_index===107497&&a.scope.XY_companion.H6_index===133562,"Exact canonical/mirror pair");
const template=refs.baseline_workflow_template.split("earlier_parent94_source001").join("earlier_parent94_source002");
u.ok(template===refs.workflow_template,"Namespace-only workflow template");
u.ok(refs.workflow===template.replace("__AUTHORITY_SHA256__",pin(refs.authority).sha256).replace("__BASIS_COMMIT__",a.basis),"Exact workflow binding");
eq(pin(refs.workflow),l.workflow.current,"Workflow final pin");eq(pin(template),l.workflow.template,"Workflow template pin");
u.ok(refs.workflow.includes('spec["scope"]["H6_index"]==107497')&&refs.workflow.includes('spec["scope"]["XY_companion"]["H6_index"]==133562'),"Workflow actual root assertions");
u.ok(refs.workflow.includes('spec["expected_candidate_rows"]==111'),"Workflow exact111 assertion");
eq(Object.keys(a.files).sort(),[...Object.keys(a.code),...Object.keys(a.runtime_inputs),...Object.keys(a.native_inputs),a.candidate_input.path,a.theorem_input.path].sort(),"Exact32 static inputs");
u.ok(a.existing_files.length===21&&a.new_files.length===11&&Object.keys(a.files).length===32,"Exact basis/new closure");
eq(Object.keys(refs.existing).sort(),a.existing_files.slice().sort(),"All existing bytes supplied");
for(const name of a.existing_files)eq(pin(refs.existing[name]),a.files[name],"Existing input "+name);
for(const name of a.new_files){const rel=name.slice(P.length+1);eq(pin(rel==="seeds/candidates.json"?refs.candidates:refs.current[rel]),a.files[name],"New input "+name);}
const b=JSON.parse(bind(u,g,refs.candidates));u.ok(u.encoded(b)===refs.expected_bindings,"Fresh canonical/mirrored matching derivation unchanged");
const counts=a.statistics.frame_rows,total=counts.reduce((n,v)=>n+v,0);
eq(counts,[37,38,36],"Exact frame counts");u.ok(total===111&&b.rows.length===total&&b.bindings.length===330&&b.row_witnesses.length===total,"Complete row/binding/witness census");
eq(b.summary.frame_rows,counts,"Independent matching frame census");
u.ok(b.summary.row_board_pairs_examined===12210&&b.mirrored.actual_matching_checks===441,"Fresh independent matching checks");
const rowCounts=raw=>{const m=raw.match(/const std::array<int,3> row_counts\{([0-9,]+)\};/);u.ok(m,"Native row-count declaration");return m[1].split(",").map(Number);};
const domainCounts=refs.current["domains.py"].match(/\nROW_COUNTS=\(([0-9,]+)\)\n/);u.ok(domainCounts,"Python row-count declaration");
eq(domainCounts[1].split(",").map(Number),counts,"Python/domain frame counts");
eq(rowCounts(refs.current["source_check.cpp"]),counts,"Native/domain frame counts");
eq(rowCounts(refs.baseline["source_check.cpp"]),[32,35,35],"Archived parser defect");
u.ok(refs.current["source_check.cpp"].includes("constexpr int supports=111,bindings_total=330;"),"Native exact support declaration");
const textLines=b.normalized.trimEnd().split("\n");u.ok(textLines[0]==="111","Normalized support header");
const rowFrames=textLines.slice(1,1+total).map((line,i)=>{const z=line.split(" ").map(Number);u.ok(z.length===8&&z.every(Number.isInteger),"Eight exact row integers "+i);return z[0];});
eq(rowFrames,counts.flatMap((n,f)=>Array(n).fill(f)),"All111 normalized frame records");
function grouping(counts){let at=0;for(let f=0;f<counts.length;f++)for(let j=0;j<counts[f];j++,at++)if(rowFrames[at]!==f)return{ok:false,row_token:at+1,line_number:at+2,expected_frame:f,actual_frame:rowFrames[at]};return{ok:at===total,records:at};}
const oldFailure=grouping(rowCounts(refs.baseline["source_check.cpp"])),newParse=grouping(rowCounts(refs.current["source_check.cpp"]));
eq(oldFailure,{ok:false,row_token:33,line_number:34,expected_frame:1,actual_frame:0},"Independent first parser failure");
eq(newParse,{ok:true,records:111},"Repaired parser consumes all111 rows");
const v=refs.current["verify.py"],helper="def declared_tokens(family):\n    tokens=tuple(range(1,sum(d.ROW_COUNTS)+1))\n    assert set(family._rows)==set(tokens)==set(family._witnesses)\n    return tokens\n";
u.ok(v.includes(helper)&&!v.includes("range(1,103)"),"Verified declared token helper, no stale cutoff");
u.ok(v.includes("rows=[family._row(t) for t in declared_tokens(family)]")&&v.includes("for token in declared_tokens(family):"),"Both data and runtime paths consume the verified full roster");
u.ok(v.split("declared_tokens(family)").length===4,"Exactly definition plus both uses");
u.ok(v.includes('assert (out/"source.txt").read_bytes()==b.normalized(rows,bindings,witnesses)'),"Exact native input byte equality retained");
const roster=Array.from({length:total},(_,i)=>i+1),keys=x=>[...new Set(x)].sort((a,b)=>a-b),valid=(r,w)=>u.same(keys(r),roster)&&u.same(keys(w),roster);
u.ok(valid(roster,roster)&&valid(roster.slice().reverse(),roster),"Complete and permuted token roster accepted");
const bad=[
 ["missing_row",roster.slice(0,-1),roster],["missing_witness",roster,roster.slice(0,-1)],
 ["extra_row",[...roster,112],roster],["same_size_substitution",[...roster.slice(0,-1),112],[...roster.slice(0,-1),112]],
 ["inherited_102_cutoff",roster.slice(0,102),roster.slice(0,102)]
];for(const [name,r,w]of bad)u.ok(!valid(r,w),"Reject malformed roster "+name);
u.ok(b.row_witnesses.every((x,i)=>x.token===i+1)&&new Set(b.bindings.map(x=>x.token)).size===111,"All retained tokens independently witnessed and selected");
const expectedSteps=counts[0]*56+(counts[1]+counts[2])*54;u.ok(expectedSteps===6068,"Full111 virtual fixture length");
u.ok(v.includes("len(pure_plays)==111")&&v.includes('for v in pure_plays)==6068'),"Fullplay count/length gates retained");
const asm=refs.current["assemble.py"];
u.ok(asm.includes("import sys\n")&&asm.includes("except subprocess.CalledProcessError as error:\n            if error.stderr:\n                sys.stderr.buffer.write(error.stderr);sys.stderr.buffer.flush()\n            raise"),"Durable native stderr before original exception re-raised");
u.ok(asm.includes('check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=120)'),"Same checked selector and limits");
const failed=u.parse(refs.failed_recovery);
u.ok(failed.status==="RECOVERED_DIAGNOSTICS_ONLY"&&failed.complete_source===false&&failed.verified_files===4,"Archived failed001 is diagnostic-only");
u.ok(refs.assembly_log.includes("'--select'")&&refs.assembly_log.includes("returned non-zero exit status 1"),"Observed archived selector failure");
const derived=derive(u,g,bind,{authority:refs.authority,candidates:refs.candidates});
u.ok(derived.expected===refs.expected_data,"Exact new pre-output data");
const oldExpected=u.parse(refs.baseline_expected_data),expected=u.parse(derived.expected),changed=Object.keys(expected).filter(k=>!u.same(expected[k],oldExpected[k]));
eq(changed.sort(),["data","initial_inputs"],"Only data authority/path pins change in expected metadata");
u.ok(derived.files["source.txt"]===b.normalized,"Exact independently reconstructed normalized bytes");
for(const name of ["source.txt","policies.jsonl","index.json"])eq(expected.data[name],oldExpected.data[name],"Unchanged selected data "+name);
for(const name of ["source.py","policy.py","common.py","domains.py","driver.py","delivery.py","__init__.py"])u.ok(refs.current[name]===refs.baseline[name],"No behavior/limit changes "+name);
return{format:"EARLIER-PARENT94-SOURCE002-REPAIR-AUDIT-V1",basis:a.basis,prefix:P,source001_failure_preserved:true,production_groups:5,production_replacements:5,replay,static_inputs:32,existing_inputs:21,all_input_pins_checked:true,frame_rows:counts,rows:111,bindings:330,row_board_pairs_examined:12210,mirrored_matching_checks:441,old_native_first_mismatch:oldFailure,repaired_native_records:newParse.records,declared_token_roster:roster,roster_negative_cases:bad.map(([name])=>({name,rejected:true})),fixture_count:111,virtual_fixture_steps:6068,both_full_token_loops:true,exact_normalized_byte_equality_preserved:true,native_stderr_forwarded_before_reraise:true,workflow_H6_indices:[107497,133562],workflow_candidate_rows:111,prepared_data:expected.data,closures:a.expected_closures,phases:6,complete_exports:22,source_policy_and_cache_unchanged:true,limits_and_acceptance_checks_preserved:true,Python_or_native_executed:false,source_execution_claim:false,concrete_Lean_instance:false};
}