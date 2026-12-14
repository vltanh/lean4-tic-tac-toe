function reviewH54080BudgetDelta(u,git,inputs,producerRaw,referencesRaw){
 "use strict";
 const eq=(a,b,m)=>u.ok(u.same(a,b),m),part=p=>({bytes:p.bytes,sha256:p.sha256}),meta=s=>({git_blob:git.gitBlob(s),...u.rawMeta(u.bytes(s))});
 const producer=u.parse(producerRaw),doc=u.parse(referencesRaw),old=u.parse(inputs.before_authority),a=u.parse(inputs.authority),P=a.prefix,P0=old.prefix;
 u.ok(git.gitBlob(producerRaw)==="1471dae6309ceabeaf07545fcf81fc5138555227"&&git.gitBlob(referencesRaw)==="7d548f39a8ee2ae14d367b97dbdc5b356940c7d1","Pinned review scope");
 eq(Object.keys(inputs).sort(),Object.keys(doc.references).sort(),"Exact42 frozen review inputs");
 for(const[n,p]of Object.entries(doc.references)){u.checked(u.bytes(inputs[n]),p,2<<20);u.ok(git.gitBlob(inputs[n])===p.git_blob,"Pinned immutable input "+n);}
 const own=["__init__.py","domains.py","common.py","source.py","verify.py","driver.py","delivery.py"],roles=["narrow90","o30","o30_3100","o30_362","o30_184","o30_52"],names=[...own,...roles.map(r=>"dependencies/"+r+".json"),"preoutput/expected_geometry.json","preoutput/fixture_plan.json"].sort();
 eq(Object.keys(a.new_files).sort(),names.map(n=>P+"/"+n).sort(),"Exact15 own inputs");eq(Object.keys(a.code).sort(),own.map(n=>P+"/"+n).sort(),"Exact7 own executable inputs");
 const changed=names.filter(n=>inputs["before:"+n]!==inputs["after:"+n]);eq(changed,["common.py","delivery.py","verify.py"],"Actual three-file delta");
 for(const n of names)eq(meta(inputs["after:"+n]),{git_blob:a.new_files[P+"/"+n].git_blob,...part(a.new_files[P+"/"+n])},"Own raw content matches authority "+n);
 const commonOld='assert value<=245760,("RSS bound",value);return value',commonNew='assert value<=393216,("RSS bound",value);return value';
 const deliveryOld='0<performance["rss_kib"]<=245760',deliveryNew='0<performance["rss_kib"]<=393216';
 for(const[n,from,to]of[["common.py",commonOld,commonNew],["delivery.py",deliveryOld,deliveryNew]]){u.ok(inputs["before:"+n].split(from).length===2,"Single old cap "+n);eq(inputs["after:"+n],inputs["before:"+n].replace(from,to),"Sole cap replacement "+n);}
 const helper=String.raw`def rss_observe(stage):
    # Diagnostic only: the unchanged admission check remains in common.rss().
    import resource
    value=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    print(b.encoded({"format":"H5-PAIR40-80-RSS-OBSERVATION-V1","stage":stage,
        "process_peak_rss_kib":value,"admission_cap_kib":393216,
        "diagnostic_only":True}).decode(),end="",flush=True)
`;
 const verify=inputs["after:verify.py"];u.ok(verify.split("\n"+helper).length===2,"Only whitelisted read-only helper");
 const stripped=verify.replace("\n"+helper,""),calls=[...stripped.matchAll(/^([ \t]+)rss_observe\(([^\n]+)\)\n/gm)];
 eq(calls.map(v=>v[2]),['"aggregate/family_disposed"','"aggregate/phase_receipts_reduced"','"aggregate/explicit_constructor"','"aggregate/explicit_disposed"','"aggregate/default_constructor"','"aggregate/default_disposed"','"aggregate/before_admission"','args.phase+"/failed_constructor_probes_disposed"','args.phase+"/verifier_family_constructed"'],"Exact nine diagnostic observation sites");
 eq(stripped.replace(/^[ \t]+rss_observe\([^\n]+\)\n/gm,""),inputs["before:verify.py"],"All verifier branches/assertions/cleanup byte-preserved");
 const phases=u.parse("["+verify.match(/parser\.add_argument\("--phase",choices=\(([^)]*)\)/)[1]+"]");
 eq(phases,["geometry","runtime","fixtures000","fixtures001","fixtures002","fixtures003","guards","aggregate"],"Exact eight verifier phases");
 const deliveryPhases=u.parse("["+inputs["after:delivery.py"].match(/^PHASES=\(([^)]*)\)$/m)[1]+"]");eq(deliveryPhases,phases,"Driver and export phase contract");
 eq(a.resource_plan.phases,phases,"Authority phase contract");
 const expandedStages=phases.flatMap(phase=>[phase+"/failed_constructor_probes_disposed",phase+"/verifier_family_constructed",...(phase==="aggregate"?calls.slice(0,7).map(v=>u.parse(v[2])):[])]);
 u.ok(expandedStages.length===23&&new Set(expandedStages).size===23,"Exactly23 observations on successful full execution");
 const childUnion={},roleCounts={};
 for(const role of roles){
  const raw=inputs["after:dependencies/"+role+".json"],d=u.parse(raw);eq(raw,inputs["before:dependencies/"+role+".json"],"Exact unchanged child boundary "+role);
  u.ok(d.accepted_completed_source===true&&d.role===role,"Accepted child boundary identity");roleCounts[role]=Object.keys(d.proof_inputs).length;
  for(const group of [d.proof_inputs,a.providers[role].code])for(const[n,p]of Object.entries(group)){u.pinShape(p,16<<20);if(childUnion[n])eq(childUnion[n],part(p),"No conflicting inherited overlap");childUnion[n]=part(p);}
 }
 eq(roleCounts,{narrow90:37,o30:337,o30_3100:391,o30_362:402,o30_184:451,o30_52:475},"All six original child boundary counts");
 eq(childUnion,Object.fromEntries(Object.entries(a.existing_files).map(([n,p])=>[n,part(p)])),"Independently recomputed640 child union");
 eq(a.existing_files,old.existing_files,"All640 inherited pins unchanged");
 const staticNames=[...Object.keys(childUnion),...Object.keys(a.new_files)];u.ok(new Set(staticNames).size===655,"Disjoint640+15 static closure");eq(staticNames.sort(),Object.keys(a.files).sort(),"All static premises exactly present");
 for(const[n,p]of Object.entries(a.files))eq(p,(a.new_files[n]||a.existing_files[n]),"Exact union pin");
 const outputs=u.parse("["+inputs["after:common.py"].match(/^OUTPUTS=\(([^)]*)\)$/m)[1]+"]");eq(outputs,["geometry.json","runtime.json","fixtures000.json","fixtures001.json","fixtures002.json","fixtures003.json","guards.json"],"Exact seven fresh receipts");
 const counts={static:staticNames.length,initial:staticNames.length+1,receipt:staticNames.length+1+outputs.length,explicit:staticNames.length+2+outputs.length,default:staticNames.length+3+outputs.length};eq(counts,{static:655,initial:656,receipt:663,explicit:664,default:665},"Recomputed proof closure");eq(a.expected_input_counts,counts,"Declared proof closure");
 const derived=u.parse(inputs.before_authority.split(P0).join(P));
 for(const n of names){const key=P+"/"+n,p=meta(inputs["after:"+n]);for(const group of ["code","new_files","files"])if(derived[group][key])derived[group][key]=p;}
 derived.resource_plan.aggregate_RSS_admission_kib=393216;
 eq(u.encoded(derived),inputs.authority,"Entire authority only namespace, current pins and authorized cap");
 const oldHash=part(meta(inputs.before_authority)).sha256,newHash=part(meta(inputs.authority)).sha256;
 const transformations=[["h5_pair40_80_controller002","h5_pair40_80_controller003"],["h5-pair40-80-controller002","h5-pair40-80-controller003"],[oldHash,newHash],["name: Complete ordinary O5=91 continuations for H5 cells40 and80","name: Complete ordinary H5 cells40 and80 under explicit384MiB budget"]];let workflow=inputs.before_workflow;const workflowCounts=[];
 for(const[from,to]of transformations){const parts=workflow.split(from);workflowCounts.push(parts.length-1);u.ok(parts.length>1,"Expected workflow-only substitution");workflow=parts.join(to);}
 eq(workflow,inputs.workflow,"Entire workflow only namespace, authority and label");eq(workflowCounts,[14,1,1,1],"Exact17 workflow replacements");
 u.ok(inputs.workflow.includes("runs-on: ubuntu-latest")&&inputs.workflow.includes("contents: read")&&inputs.workflow.includes('assert not output.exists() and not (root/prefix/"complete.json").exists()'),"Fresh isolated Linux workflow");
 u.ok(producer.files.length===24&&producer.files.every(p=>p.path.startsWith(P+"/")||p.path===".github/workflows/h5_pair40_80_controller003.yml"),"Producer mutations confined to new003 namespace");
 const oldRecovery=u.parse(inputs.failed002_recovery),contract=u.parse(inputs.contract);
 u.ok(inputs.failure002.includes("assert value<=245760")&&inputs.failure002.includes("AssertionError: ('RSS bound', 299028)"),"Archived002 failed under its old cap");
 u.ok(oldRecovery.status==="RECOVERED_DIAGNOSTICS_ONLY"&&oldRecovery.sourceCompletionAccepted===false&&oldRecovery.complete_source===false&&oldRecovery.source_job_success===false,"Prior002 acceptance remains false");
 u.ok(contract.fresh_full_execution_required===true&&contract.prior_runs_not_reused_for_acceptance===true&&contract.failed_runs.every(r=>r.accepted===false)&&contract.seven_H5_budget_changed===false,"No retrospective acceptance or unrelated budget change");
 eq(contract.resource_budget,{previous_kib:245760,new_kib:393216,new_MiB:384,explicitly_authorized:true,measurement:"resource.getrusage(resource.RUSAGE_SELF).ru_maxrss",retrospective_process_peak:true,cgroup_or_aggregate_live_RSS_claim:false},"Honest process high-water budget contract");
 u.ok(inputs["after:common.py"].includes("value=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss")&&verify.includes('"rss_kib":b.rss()'),"Admission still measures process lifetime high-water RSS");
 for(const flag of ["whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"])u.ok(a[flag]===false,"Unchanged local-only scope");
 return{format:"H54080-CONTROLLER003-INDEPENDENT-DELTA-AUDIT-V1",status:"PASS_AUTHORIZED_BUDGET_AND_DIAGNOSTICS_ONLY",actual_changed_files:changed,unchanged_source_inputs:names.filter(n=>!changed.includes(n)),verified_input_pins:Object.keys(inputs).length,source_inputs:15,child_union:Object.keys(childUnion).length,child_boundary_counts:roleCounts,proof_closure:counts,phases,complete_exports:21,diagnostic_call_sites:9,successful_observation_count:expandedStages.length,successful_observation_stages:expandedStages,diagnostic_helper_only_reads_process_peak_and_prints:true,all_verifier_checks_and_disposal_byte_preserved:true,source_domains_driver_byte_identical:true,workflow_replacement_counts:workflowCounts,measurement:"resource.getrusage(resource.RUSAGE_SELF).ru_maxrss",previous_cap_kib:245760,authorized_cap_kib:393216,authorized_cap_MiB:384,cap_is_admission_check_not_OS_memory_limit:true,process_peak_is_not_current_live_RSS:true,process_peak_is_not_cgroup_or_summed_child_RSS:true,earlier002_peak_kib:299028,earlier002_cap_kib:245760,earlier002_accepted:false,fresh003_full_execution_required:true,child_payloads_reexecuted:false,Python_or_native_execution:false,source003_outputs_read:false,source003_accepted:false,original_job_log_endpoints_requested:0,refs_changed:false};
}