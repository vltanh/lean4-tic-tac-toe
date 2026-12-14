function bindRegularTwoAcceptedNative(u,git,raws,refs){
"use strict";const ok=u.ok,same=(a,b,m)=>ok(u.same(a,b),m),parse=u.parse;
same(Object.keys(raws).sort(),Object.keys(refs).sort(),"exact binding inputs");
for(const[k,p]of Object.entries(refs)){ok(git.gitBlob(raws[k])===p.git_blob,"binding git "+k);same(u.rawMeta(u.bytes(raws[k])),{bytes:p.bytes,sha256:p.sha256},"binding raw "+k);}
const accepted=parse(raws.Accepted),archive=parse(raws.ActualArchive),recovery=parse(raws.ActualRecovery),comparison=parse(raws.ActualComparisons),gzip=parse(raws.ActualGzipReadback),freeze=parse(raws.source_freeze),authority=parse(raws.source_authority),model=parse(raws.model),seed=parse(raws.seed),translation=parse(raws.translation_audit);
const source={head_sha:"3781fcdd53eb8654cbde47d6ff0d6b63fa22600d",job_id:151975030506,run_attempt:1,run_id:49379797470,workflow_path:".github/workflows/regular_h7_source001.yml"};
for(const v of [accepted,archive,recovery,comparison,gzip])same(v.source,source,"one exact accepted actual source");
ok(accepted.status==="ACCEPTED_WITH_EXACT_ORIGINAL_ARCHIVE_READBACK"&&accepted.source_accepted===true,"root accepted actual source");
ok(accepted.archive.git_blob===refs.ActualArchive.git_blob&&accepted.recovery.git_blob===refs.ActualRecovery.git_blob&&accepted.independent_reference_comparison.git_blob===refs.ActualComparisons.git_blob&&accepted.staged_gzip_readback.git_blob===refs.ActualGzipReadback.git_blob,"accepted dependencies");
ok(recovery.sourceCompletionAccepted===true&&recovery.source_job_success===true,"successful immutable recovery");
ok(gzip.all_staged_sha256_git_and_original_base64_equal===true&&gzip.objects===20&&gzip.bytes===33153,"final original gzip exact readback");
ok(archive.files.length===45&&archive.original_file_count===20&&archive.original_gzip_objects===20&&archive.original_gzip_bytes===33153,"original archive census");
ok(accepted.original_log_retrievals===1&&accepted.original_files===20&&accepted.original_raw_bytes===118503,"accepted archive budgets");
ok(comparison.status==="PASS_ALL_INDEPENDENT_REFERENCE_COMPARISONS"&&accepted.mandatory_original_reference_hashes===5,"mandatory five actual references accepted");
ok(freeze.authority.git_blob===refs.source_authority.git_blob&&freeze.model.git_blob===refs.model.git_blob&&freeze.basis==="f604a26a87c16a152aad9d24de93f8b14440c13a"&&authority.basis===freeze.basis,"exact original frozen input basis");
same(accepted.H7,[2251,142514],"accepted literal roots");same(accepted.H8,[2251,133686],"accepted child indices");same(accepted.literal_X7,seed.roots.map(x=>x.X7),"accepted literal boards");same(accepted.literal_O6,[4,30,31,33,62,91],"accepted O6");same(accepted.O8,[2,2],"accepted O8");
ok(accepted.O7===32&&accepted.forced_X8===34&&accepted.complete_109_reply_books===2,"actual counter/book shape");
for(const[name,role]of [["finite.index.json","index"],["source.txt","normalized"],["finite.policies.jsonl","policies"],["source.json","source"]]){
 const p=refs["actual:"+name],q=freeze.prepared_files[role];ok(p.git_blob===q.git_blob&&p.sha256===q.sha256&&p.bytes===q.bytes,"actual exactly frozen prepared bytes "+name);
}
for(const[k,p]of Object.entries(refs))if(k.startsWith("actual:")){const a=archive.files.find(x=>x.path===p.path);ok(a&&a.git_blob===p.git_blob&&a.sha256===p.sha256&&a.bytes===p.bytes,"actual archive membership "+k);}
const policies=raws["actual:finite.policies.jsonl"].trimEnd().split("\n").map(parse);same(policies,model.entries,"actual emitted policies exactly model used for Lean seeds");
const index=parse(raws["actual:finite.index.json"]);ok(index.entries.length===2&&index.root_count===2,"actual two roots");
let offset=0;
for(let i=0;i<2;i++){const raw=raws["actual:finite.policies.jsonl"].split("\n")[i]+"\n",e=index.entries[i];same(u.rawMeta(u.bytes(raw)),{bytes:e.bytes,sha256:e.sha256},"actual policy slice");ok(e.offset===offset&&e.index===seed.H7[i]&&e.reply===32&&e.remaining===2,"actual indexed rank");offset+=e.bytes;}
ok(offset===u.bytes(raws["actual:finite.policies.jsonl"]).length,"complete policy byte partition");
const actualSource=parse(raws["actual:source.json"]),assembly=parse(raws["actual:assembly.json"]),native=parse(raws["actual:native.json"]),runtime=parse(raws["actual:runtime.json"]),verified=parse(raws["actual:verified.json"]),driver=parse(raws["actual:driver_report.json"]),perf=parse(raws["actual:performance.json"]),complete=parse(raws["actual:complete.json"]),defaultInputs=parse(raws.default_inputs);
for(const v of [actualSource,index,assembly,native,runtime,verified,driver]){same(v.scope.literal_indices,[2251,142514],"exact source report domain");ok(v.scope.positions===2&&v.scope.local_H7_only===true&&v.scope.concrete_Lean_instance===false&&v.scope.ordinary_opening_complete===false,"source scope remains local");}
const stats={OWIN_terminals:220,callbacks:440,finite_nodes:4,max_remaining:2,pure_terminals:218,root_child_bindings:222,roots:2,terminals:438};
for(const v of [accepted,model,index,actualSource,assembly,runtime,verified])same(v.statistics,stats,"exact source statistics");
same(runtime.callback_sha256,model.finite_callback_sha256,"actual callback hash equals model");same(runtime.terminal_sha256,model.finite_terminal_sha256,"actual terminal hash equals model");
ok(u.sha(u.bytes(model.finite_callbacks.map(u.encoded).join("")))===runtime.callback_sha256&&u.sha(u.bytes(model.finite_terminals.map(u.encoded).join("")))===runtime.terminal_sha256,"fresh complete model reference hashes");
ok(runtime.finite_callbacks===440&&runtime.finite_terminals===438&&runtime.opaque_public_payloads===2539&&runtime.unique_flat_rows===82,"actual runtime counters");
same(runtime.callback_sha256,comparison.runtime_callback_sha256,"mandatory callback reference");same(runtime.terminal_sha256,comparison.runtime_terminal_sha256,"mandatory terminal reference");
ok(runtime.ordinary_plays.length===82&&runtime.ordinary_plays.every(x=>x.ordinary_result==="OWIN"&&x.initial_X_marks===9),"all82 actual ordinary outcomes");
ok(runtime.ordinary_plays.reduce((n,x)=>n+x.ordinary_steps,0)===2236,"all2236 actual ordinary steps");
ok(u.sha(u.bytes(u.encoded(runtime.ordinary_plays)))===comparison.ordinary_plays_sha256,"mandatory actual ordinary play reference");
for(const n of [2251,142514]){
 const pub=parse(raws["actual:public-"+n+".json"]),e=comparison.public_actual_leaf_sha256.find(x=>x.index===n),i=index.entries.find(x=>x.index===n);
 ok(pub.index===n&&pub.actual_leaf_sha256===e.sha256&&pub.terminal_sha256===i.terminal_sha256,"mandatory actual public leaf reference "+n);
 ok(pub.all_OWIN_leaves_actual===true&&pub.all_leaves_public_checked===true&&pub.unique_flat_rows===41&&pub.statistics.pure_terminals===109&&pub.statistics.OWIN_terminals===110,"actual public leaf coverage");
}
ok(driver.failed===false&&driver.all_managed_children_stopped_before_export===true&&driver.unreaped_children.length===0,"actual native lifecycle clean");
same(driver.phases.map(({name,returncode,seconds})=>({name,returncode,seconds})),accepted.phases,"accepted exact phase summaries");ok(driver.phases.length===6&&driver.phases.every(x=>x.returncode===0),"six successful actual phases");
ok(accepted.seconds===driver.seconds&&accepted.seconds<3600&&perf.rss_kib===accepted.reported_source_RSS_KiB&&perf.rss_kib<245760,"actual native resource caps");
ok(perf.fresh_explicit_and_no_argument_defaults_passed===true&&perf.default_proof_inputs===44&&perf.explicit_proof_inputs===43,"actual defaults passed");
ok(Object.keys(defaultInputs).length===44,"exact44 default boundary");
same(complete.authority,u.rawMeta(u.bytes(raws.source_authority)),"complete source authority");same(complete.verified,u.rawMeta(u.bytes(raws["actual:verified.json"])),"complete internal receipt");
same(translation.H7,accepted.H7,"translated H7 actual binding");same(translation.H8,accepted.H8,"translated H8 actual binding");
ok(translation.bindings===218&&translation.supports===82&&translation.native_model_callbacks_preserved===440,"complete translated accepted source");
ok(accepted.concrete_Lean_instance===false&&accepted.ordinary_opening_complete===false&&accepted.full_game_complete===false,"source acceptance does not imply kernel or opening");
return{format:"REGULAR-TWO-H7-LEAN-ACCEPTED-SOURCE-BINDING-V1",status:"PASS_EXACT_ACCEPTED_NATIVE_OUTPUT_BINDING",source,
 accepted_record:refs.Accepted,archive:refs.ActualArchive,recovery:refs.ActualRecovery,mandatory_reference_comparison:refs.ActualComparisons,original_gzip_readback:refs.ActualGzipReadback,
 native_freeze:refs.source_freeze,native_authority:refs.source_authority,native_producer:refs.source_producer,native_frozen_basis:freeze.basis,
 actual_outputs:Object.fromEntries(Object.entries(refs).filter(([k])=>k.startsWith("actual:"))),default_boundary:refs.default_inputs,
 candidate_seed:refs.seed,model:refs.model,Lean_bindings:refs.bindings,Lean_domain:refs.domain,translation_audit:refs.translation_audit,
 exact_actual_policies_equal_frozen_model:true,all_four_actual_prepared_outputs_exact:true,all_five_actual_reference_comparisons_bound:true,
 H7:accepted.H7,H8:accepted.H8,literal_X7:accepted.literal_X7,O6:accepted.literal_O6,O7:32,forced_X8:34,O8:[2,2],statistics:stats,
 ordinary_OWIN:82,ordinary_DRAW:0,ordinary_steps:2236,opaque_payloads:2539,actual_native_seconds:driver.seconds,actual_source_RSS_KiB:perf.rss_kib,
 native_source_previously_accepted:true,source_acceptance_bound:true,source_acceptance_claimed_by_this_checker:false,
 checker_execution:"V8 immutable-byte and structural replay only",Python_execution_here:false,native_execution_here:false,Lean_kernel_execution:false,
 original_log_endpoints_read:0,source_receipts_are_not_Lean_premises:true,concrete_Lean_instance:false,ordinary_opening_complete:false,full_game_complete:false};
}