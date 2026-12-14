function auditPrimary006LeanLaunch(u,g,local,git,refs){
"use strict";const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(u.bytes(raw))});
const A=u.parse(refs.authority),P=u.parse(refs.infrastructure_port),GP=u.parse(refs.generator_port),PM=u.parse(refs.public_manifest);
ok(A.format==="PRIMARY006-H7-LEAN-AUTHORITY-V1"&&A.prefix==="exploration/recovered_second_frontier001/root_shared_early0_001/primary006_h7_lean001","identity");
ok(A.basis==="82ac553eb4abf36be4be70161c848879faa3a5ce"&&A.launch_basis==="06e6697e6983b882b9b4d0309efbdb5a06979e0b","bases");
const own={[A.prefix+"/generate_certificate.py"]:refs.generator,[A.prefix+"/runner.py"]:refs.runner,[A.prefix+"/AuditPrimary006H7.lean"]:refs.audit_lean,[A.auxiliary_source]:refs.lemma,[A.candidate.path]:refs.candidate,[A.bindings.path]:refs.bindings,[A.domain.path]:refs.domain};
ok(Object.keys(own).length===7&&A.new_files.length===7&&A.existing_files.length===29&&Object.keys(A.files).length===36,"input closure");
eq(A.new_files,Object.keys(own).sort(),"new roster");eq(A.existing_files,Object.keys(refs.public_files).sort(),"public roster");
for(const[name,p]of Object.entries(A.files)){const raw=name in own?own[name]:refs.public_files[name];ok(typeof raw==="string","missing "+name);eq(pin(raw),p,"raw pin "+name);}
eq(A.modified_files,{},"no modified public files");
eq(Object.keys(A.foundation_files).sort(),Object.keys(PM.preserve_public_foundation_git_ids).sort(),"22 foundation roster");
const imports=[];
for(const[name,p]of Object.entries(A.foundation_files)){
 ok(p.git_blob===PM.preserve_public_foundation_git_ids[name],"preserve public "+name);
 const actual=refs.public_files[name].split("\n").filter(l=>/^(?:public )?import /.test(l)).flatMap(l=>l.replace(/^(?:public )?import /,"").trim().split(/\s+/));
 const graph=A.foundation_import_graph.find(x=>x.path===name);ok(graph,"graph");eq(actual,graph.imports,"imports "+name);imports.push(graph);
}
ok(A.workspace.isolated_minimal_public_basis===true&&A.workspace.research_foundations_modified===false,"isolation");
eq(A.workspace.differing_research_foundations.map(x=>x.path).sort(),["TicTacToe/Common/Misere.lean","TicTacToe/Common/OrdinarySymmetry.lean","TicTacToe/Common/Pairing.lean"],"all three differences");
function replay(base,edits){let s=base;for(const e of edits){ok(s.split(e.before).length-1===e.count,"port occurrence");s=s.split(e.before).join(e.after);}return s;}
ok(replay(refs.baseline_runner,P.files.runner.edits)===refs.runner,"runner exact replay");ok(replay(refs.baseline_workflow,P.files.workflow.edits)===refs.workflow,"workflow exact replay");
eq(pin(refs.runner),P.files.runner.proposed,"runner proposed");eq(pin(refs.workflow),P.files.workflow.proposed,"workflow proposed");
eq(pin(refs.baseline_runner),P.files.runner.baseline,"runner baseline");eq(pin(refs.baseline_workflow),P.files.workflow.baseline,"workflow baseline");
const groups=P.files.runner.edits.length+P.files.workflow.edits.length,replacements=Object.values(P.files).flatMap(x=>x.edits).reduce((n,e)=>n+e.count,0);
ok(groups===30&&replacements===58&&P.groups===groups&&P.replacements===replacements,"port count");
ok(replay(refs.baseline_generator,GP.edits)===refs.generator,"generator replay");
function managed(s){return s.slice(s.indexOf("_STOP_REQUEST = None"),s.indexOf("def generation("));}
ok(managed(refs.baseline_runner).split("HARD24_LEAN").join("PRIMARY006_LEAN")===managed(refs.runner),"managed process block");
const E=eval("("+refs.expected_sources_code+")")(u,g,refs.bindings);
eq(E.metadata,A.expected_generated,"literal expected source pins");eq(E.files["ordinary-5x5x5/FiveCube/Primary006H7/Positions.lean"],refs.expected_positions,"literal Positions");eq(E.files["ordinary-5x5x5/FiveCube/Primary006H7/Strategy.lean"],refs.expected_strategy,"literal Strategy");
eq(A.required_theorems,E.required_theorems,"six names");ok(A.required_theorems.length===6,"six");
for(const name of A.required_theorems)ok(refs.audit_lean.includes("``"+name),"audit required "+name);
ok(refs.audit_lean.includes("collectAxioms decl")&&refs.audit_lean.includes("[``propext, ``Classical.choice, ``Quot.sound]")&&refs.audit_lean.includes("`FiveCube.OneEndpointDefense"),"axiom audit");
for(const raw of[refs.lemma,refs.audit_lean,refs.expected_positions,refs.expected_strategy])ok(!/^\s*(?:public |private )?(?:axiom |opaque .*sorry)/m.test(raw)&&!raw.includes("native_decide")&&!/\bsorry\b/.test(raw),"no new axiom or shortcut");
ok(refs.lemma.includes("((book.to_book.play 1).2 p virtualFree).1"),"unconditional one-step safety");
ok(refs.lemma.includes("(safeQ : ¬HasLine (put x q))"),"own-reply safety");
ok(refs.workflow.includes("AUTHORITY_SHA256: "+u.sha(u.bytes(refs.authority))),"workflow authority");
for(const term of[
'assert workspace.resolve()==workspace and not workspace.exists()',
'["git","show",spec["basis"]+":"+name]',
'check(target.read_bytes(),pin)',
'assert not any(workspace.rglob("*.olean"))',
'py_compile.compile(str(target),cfile=str(compiled),doraise=True)',
'lake-package-directory: ${{ env.COMPILE_ROOT }}/ordinary-5x5x5',
'use-github-cache: \'false\'','use-mathlib-cache: \'false\'',
'5460s python3 -B -u "$COMPILE_ROOT/$TASK_PREFIX/runner.py" run --authority-sha256 "$AUTHORITY_SHA256" --output "$SOURCE_OUTPUT" 2>&1'
])ok(refs.workflow.includes(term),"workflow boundary "+term);
for(const term of[
'assert not any(ROOT.rglob("*.olean"))',
'paths.append(AUXILIARY)',
'for name in [*report["files"],str(AUXILIARY.relative_to(ROOT))]:',
'assert total<=512<<20 and len(pins)==len(report["files"])',
'int(matches[0][1])==6',
'complete_exact_H7_domain_nonloss=True',
'assert report["files"][name]==pin',
'report["component_uses"]==4200 and report["crossing_pairs"]==3450'
])ok(refs.runner.includes(term),"runner boundary "+term);
eq(A.limits,{max_files:160,max_file_bytes:4<<20,max_raw_bytes:32<<20,max_envelope_bytes:72<<20,max_gzip_bytes:8<<20,max_stdout_bytes:12<<20},"unchanged transport");
const localModules=Math.ceil(10000/112),generatedFiles=localModules+10+1+1+1,completeMembers=generatedFiles+1+1+4+1;
ok(localModules===90&&generatedFiles===103&&completeMembers===110&&completeMembers+1<=A.limits.max_files,"file arithmetic");
const R=A.resource_plan;ok(R.overall_seconds===5400&&R.outer_timeout_seconds===5460&&R.generation_seconds===600&&R.compiler_phase_seconds===3600&&R.axiom_phase_seconds===900&&R.phase_log_capture_bytes===2<<20,"time/log bounds");
ok(R.compiler_address_space_bytes_per_process===8*2**30&&R.compiler_group_rss_watchdog_bytes===4*2**30&&R.generation_address_space_bytes===768*2**20,"memory");
eq(R.audit_argv,["lake","env","lean","-j1","-s65536","scripts/AuditPrimary006H7.lean"],"audit argv");
const scope=eval("("+refs.scope_audit_code+")")(u,g,local,{candidate:refs.candidate,domain:refs.domain,bindings:refs.bindings,generator:refs.generator,baseline_generator:refs.baseline_generator,generator_port:refs.generator_port});
eq(scope.report,u.parse(refs.expected_scope_audit),"fresh scope replay");
return{format:"PRIMARY006-H7-LEAN-LAUNCH-AUDIT-V1",input_files:36,authority_plus_inputs:37,public_foundations:22,public_config_renderer_inputs:7,new_inputs:7,public_foundations_preserved:true,isolated_public_basis:A.basis,research_foundation_modifications:0,foundation_differences:A.workspace.differing_research_foundations.map(x=>x.path),runner_groups:P.files.runner.edits.length,runner_replacements:P.files.runner.edits.reduce((n,e)=>n+e.count,0),workflow_groups:P.files.workflow.edits.length,workflow_replacements:P.files.workflow.edits.reduce((n,e)=>n+e.count,0),generator_groups:16,generator_replacements:16,managed_process_block_unchanged_except_labels:true,scope:scope.report,expected_generated:E.metadata,required_theorems:A.required_theorems,maximum_generated_Lean_files:103,maximum_complete_export_members:110,maximum_diagnostic_export_members:111,actual_gzip_and_stdout_limits_checked:true,compression_ratio_not_assumed:true,source_receipts_not_formal_premises:true,Python_or_Lean_execution:false,concrete_Lean_instance:false};
}
