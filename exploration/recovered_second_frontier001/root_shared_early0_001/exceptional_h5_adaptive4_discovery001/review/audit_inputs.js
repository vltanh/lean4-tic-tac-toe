function auditExceptionalFourLaunch(u,git,refs,files) {
"use strict";
const P=u.parse(refs.pins),port=u.parse(refs.port),basis=u.parse(refs.basis_readbacks),out={};
u.ok(P.prefix==="exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_discovery001","New namespace");
u.ok(P.basis_head==="316c27e9ad33adb65ef068ed9e412e444236b8b4"&&P.candidate_only===true&&P.complete_source===false,"Frozen candidate authority");
u.ok(Object.keys(P.files).length===29&&u.same(Object.keys(files).sort(),Object.keys(P.files).sort()),"Exact29 runtime inputs");
for(const [path,pin]of Object.entries(P.files)){u.ok(!path.startsWith("/")&&!path.split("/").includes(".."),"Safe input path");u.checked(u.bytes(files[path]),pin,2<<20);u.ok(git.gitBlob(u.bytes(files[path]))===pin.git_blob,"Runtime Git pin");}
u.ok(basis.basis===P.basis_head&&basis.paths.length===23&&basis.all_exact===true,"Exact176 readbacks");
for(const row of basis.paths){u.ok(row.exact_readback&&row.basis===P.basis_head&&P.files[row.path],"Existing path");u.ok(u.same(P.files[row.path],{bytes:row.bytes,sha256:row.sha256,git_blob:row.git_blob}),"Basis path pin");}
let groups=0,replacements=0;const patch=[],unified=eval("("+refs.diff_helper+")");
for(const key of ["worker","driver","workflow"]){
 const f=port.files[key];let text=refs["old_"+key];
 u.checked(u.bytes(text),f.baseline);u.ok(git.gitBlob(u.bytes(text))===f.baseline.git_blob,"Baseline Git");
 for(const e of f.edits){u.ok(text.split(e.old).length-1===e.count,"Exact literal port");text=text.split(e.old).join(e.new);groups++;replacements+=e.count;}
 u.ok(text===refs[key],"Exact production bytes");u.checked(u.bytes(text),f.target);u.ok(git.gitBlob(u.bytes(text))===f.target.git_blob,"Production Git");
 const path=key==="workflow"?"workflow.yml":key+".py";
 patch.push(unified(refs["old_"+key],text,"a/"+path,"b/"+path));
}
u.ok(groups===11&&replacements===18&&port.groups===groups&&port.replacements===replacements,"Exact11/18 port");
u.ok(patch.join("")===refs.diff,"Exact review diff");
u.ok(files[P.prefix+"/worker.py"]===refs.worker&&files[P.prefix+"/driver.py"]===refs.driver,"Runtime production binding");
const slice=(text,start,end)=>{const a=text.indexOf(start),b=text.indexOf(end,a);u.ok(a>=0&&b>a,"Section markers");return text.slice(a,b).trimEnd();};
for(const [start,end]of[
 ["def journals(path):","def proposals("],
 ["def proposals(","class PublicCheckUnknown"],
 ["class PublicCheckUnknown","def frame_main("],
 ["    def admit(","    with ExitStack() as stack:"],
 ["    with ExitStack() as stack:","def current_table("]
])u.ok(slice(refs.worker,start,end)===slice(refs.old_worker,start,end),"Unchanged fresh admission/lifecycle");
u.ok(slice(refs.worker,"def current_table(","def finalize(")===slice(refs.old_worker,"def current_table(","def pair_index("),"Unchanged strict current table");
u.ok(slice(refs.driver,"def group_rss(","def main(")===slice(refs.old_driver,"def group_rss(","def main("),"Unchanged process cleanup and bounded export");
u.ok(refs.workflow.includes("2>&1")&&refs.workflow.includes("cancel-in-progress: false")&&refs.workflow.includes("1680s python"),"Ordered bounded isolated workflow");
const rowPort=u.parse(refs.row_port);let ra=refs.old_row_audit;for(const e of rowPort.edits){u.ok(ra.split(e.old).length-1===e.count,"Exact row-audit port");ra=ra.split(e.old).join(e.new);}u.ok(ra===refs.row_audit,"Only documented row-audit delta");
u.ok(git.gitBlob(u.bytes(refs.row_audit))===rowPort.target.git_blob,"Row-audit Git");
const g=eval("("+refs.geometry+")")(),local=eval("("+refs.local+")"),derive=eval("("+refs.derive+")"),auditRows=eval("("+refs.row_audit+")");
const result=derive(u,g,local,auditRows,{targets:refs.old_targets,screen:refs.old_screen,donor_hints:refs.donor_hints,finder_hints:refs.finder_hints});
const names={targets:"inputs/targets.json",proposals:"inputs/proposals.json",hints:"inputs/global_mask_hints.json",schedule:"inputs/pilot_schedule.json"};
for(const [key,path]of Object.entries(names))u.ok(result[key]===files[P.prefix+"/"+path],"Fresh derived runtime "+key);
u.ok(result.audit===refs.seed_audit&&result.candidate_audit===refs.seed_candidates,"Fresh full row/crossing audit");
const A=u.parse(result.audit),T=u.parse(result.targets),S=u.parse(result.schedule),H=u.parse(result.hints),R=u.parse(result.proposals);
u.ok(A.rows===14&&A.local_games===70&&A.local_nodes===174669&&A.matching_calls===3399&&A.covered===147&&A.unknown===302,"Exact fresh audit counters");
u.ok(u.same(A.book_counts.map(b=>[b.covered,b.unknown]),[[46,67],[35,78],[54,59],[14,99]]),"Four separate113 books");
u.ok(T.books.length===4&&T.interfaces.length===452&&T.shared_target_count===449,"Exact literal union");
u.ok(u.same(T.frames.map(f=>[f.frame.degree,f.frame.raw,f.selected_count,f.raw_X_wins]),[[1,113,113,0],[2,6441,336,0]]),"Two actual frames");
for(let fi=0;fi<2;fi++){
 const f=T.frames[fi],order=S.schedules[fi].index_order;
 u.ok(new Set(order).size===f.selected_count&&u.same([...order].sort((a,b)=>a-b),f.selected_colex_cells.map(r=>r[0])),"Every selected target remains eligible");
 u.ok(S.support_caps[fi]===R.frames[fi].supports.length+2*512,"Two-pass positive bound");
}
u.ok(H.mask_count===1934&&H.masks.length===1934&&u.bytes(result.hints).length===17194&&u.bytes(result.hints).length<=32768,"Untrusted hint cap");
u.ok(u.same(P.scope.raw_by_frame,[113,6441])&&u.same(P.scope.selected_by_frame,[113,336])&&P.scope.import_rows===14&&P.scope.global_mask_hints===1934,"Input roster scope");
u.ok(u.same(P.bounds.support_caps,[1027,1035])&&P.bounds.aggregate_support_cap===2062&&P.bounds.processes===6,"Output schedule bounds");
u.ok(P.bounds.phase_wall_total_seconds===120+4*210+60&&P.bounds.phase_wall_total_seconds<1680,"Outer workflow duration");
u.ok(P.bounds.frame_seconds===170&&P.bounds.import_slice_seconds===45&&P.bounds.public_check_seconds===3&&P.bounds.native_query_seconds===2,"Inherited timers");
u.ok(P.bounds.worker_RSS_KiB===245760&&P.bounds.prepare_RSS_KiB===393216&&P.bounds.process_log_bytes===131072,"Inherited process guards");
u.ok(P.bounds.export_files===64&&P.bounds.max_file_bytes===2097152&&P.bounds.max_member_bytes===16777216&&P.bounds.max_gzip_bytes===8388608&&P.bounds.max_framing_bytes===12582912&&P.bounds.max_envelope_bytes===25165824,"Inherited measured export limits");
const maximumMembers=24,maximumRaw=2*(3*8192+524288+1048576+524288+32768)+6*131072+2097152+2*65536+8192;
u.ok(maximumMembers<64&&maximumRaw===7331840&&maximumRaw<P.bounds.max_member_bytes,"Complete raw export arithmetic");
return{format:"EXCEPTIONAL-H5-ADAPTIVE4-LAUNCH-AUDIT-V1",candidate_only:true,complete_source:false,basis:P.basis_head,runtime_inputs:29,existing_basis_readbacks:23,port_groups:groups,port_replacements:replacements,callbacks:452,distinct_boards:449,rows:14,seed_covered:147,seed_unknown:302,book_counts:A.book_counts,local_games:70,local_nodes:174669,matching_calls:3399,frames:A.frame_counts,maximum_support_rows:2062,maximum_current_attempts:2048,maximum_original_member_files:maximumMembers,maximum_raw_member_bytes:maximumRaw,measured_gzip_and_framing_caps_unchanged:true,per_frame_attempt_cap_may_stop_early:true,explicit_import_completion_reported:true,all_four_actual_prefixes_checked:true,all_proposals_freshly_rechecked:true,no_saved_selector_validity:true,prior_forced113_separate:true,deeper6327_alternative_separate:true,unchanged_native_public_admission:true,unchanged_stopped_process_guards:true,Python_or_native_execution:false,original_endpoint_reads:0,ref_changes:0};
}
