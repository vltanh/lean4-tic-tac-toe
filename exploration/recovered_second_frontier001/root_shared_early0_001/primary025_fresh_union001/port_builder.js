function portPrimary025Union(u,baseline,newPins){
"use strict";let s=baseline;const edits=[];
function change(before,after,label){const n=s.split(before).length-1;u.ok(n>0,"Port marker "+label);edits.push({before,after,occurrences:n,label});s=s.split(before).join(after);}
const a=s.indexOf("const PINS=")+11,b=s.indexOf(",ok=u.ok",a);u.ok(a>10&&b>a,"PINS span");change(s.slice(a,b),"__NEW_IMMUTABLE_PINS__","pin roster placeholder");
change("PRIMARY025-HISTORICAL-QUERY-SCHEDULE-PROPOSAL-V1","PRIMARY026-HISTORICAL-QUERY-SCHEDULE-PROPOSAL-V1","next schedule identity");
for(const before of ["derivePrimary024Union","PRIMARY024","candidate024","report024","receipt024","archive024","binding024","attempts024","positive024","state024","driver024","target024","hints024","schedule024","worker024","replyHints024","original024","Original024","current024","fresh024","remaining104","before024","pre024"]){
 if(s.includes(before))change(before,before.replace("024","025").replace("104","70"),"current identity "+before);
}
change("current023","current024","prior current-H6 audit identity");
for(const before of ["PRIMARY023-FRESH-UNION-PROPOSALS-V1","prior023","original023"])if(s.includes(before))change(before,before.replace("023","024"),"prior identity "+before);
change('["006",150,44,"006"]','["006",150,44,"006"],["007",36,44,"007"]',"sixth accepted source");
change('key==="005"||key==="006"','key==="005"||key==="006"||key==="007"',"accepted007 exact bare default");
change("old.supports.length===3456","old.supports.length===3484","prior row census");
change("prior3456_rows_reexecuted","prior3484_rows_reexecuted","honest prior-row scope");
const num=(old,newv,label)=>{const rx=new RegExp("\\b"+old+"\\b","g"),matches=[...s.matchAll(rx)];u.ok(matches.length>0,"Numeric marker "+label);for(let i=matches.length-1;i>=0;i--){const at=matches[i].index;s=s.slice(0,at)+newv+s.slice(at+String(old).length);}edits.push({regex:"\\b"+old+"\\b",after:String(newv),occurrences:matches.length,label});};
num(60191,60225,"new combined total");num(60155,60191,"separately accepted total");
num(204,170,"new residual");num(240,204,"prior queried residual");num(6198,6250,"prior accepted-components H6 census");
num(28,34,"original retained row count");num(36,34,"new selected domain size before correcting accepted007");
change('["007",34,44,"007"]','["007",36,44,"007"]',"accepted007 preserves36");
num(3996,3774,"34x111 actual callbacks");num(3960,3740,"34x110 OWIN deviations");num(6929,6963,"7133 old residual covered");
u.ok(s.includes("PRIMARY32-34-COUNTER-DOMAIN-V1"),"New additive domain identity");
change('tc.accepted_primary_positions===59975&&tc.pending_source005_positions===30&&tc.pending_source006_positions===150','tc.accepted_primary_positions===60191&&tc.pending_source005_positions===0&&tc.pending_source006_positions===0&&tc.unaccepted_prior_candidate_positions===0',"record original025 accepted temporal premise");
change('binding.source.run_id===49183480327&&binding.source.job_id===151301611980&&binding.source.run_attempt===1&&binding.source.head_sha==="778d7e38999185ef60e3af8cd541f9db84bc1020"','binding.source.run_id===49205149620&&binding.source.job_id===151371584253&&binding.source.run_attempt===1&&binding.source.head_sha==="bee456226944ccfe2b39057863aa108c1a04ff0b"',"actual archived source identity");
change("localCache.size<140","localCache.size<rows.length*5","finite new34 slice bound");
change("regular.length===104","regular.length===70","regular residual census");change("regular_count:104","regular_count:70","priority regular count");change("regular_targets:104","regular_targets:70","next schedule regular count");change("regular_unknown:104","regular_unknown:70","audit regular count");change("query_target_count:104","query_target_count:70","next query scope");
change("oldSchedule.entries.length===140","oldSchedule.entries.length===104","current inherited record count");
change("r.completed_attempts>=5&&r.completed_attempts<=11","r.completed_attempts>=11&&r.completed_attempts<=18","current inherited attempt range");
change("r.growth8_endpoint_replies_in023","r.growth8_endpoint_replies_cumulative","cumulative authenticated endpoint history");
change("inheritedAttempts===1164&&history.length===733","inheritedAttempts===1478&&history.length===594","actual current journal counts");
change("[357,376,9,5,127,110]","[241,353,15,2,93,72]","actual per-pass event accounting");
change("passes[1].selected_candidate_coverage===26","passes[1].selected_candidate_coverage===30","actual first-pass coverage");
change("4519","7549","explicit current native seed base");change("Recorded5330/6141","Recorded8360/9171","current seed label");
change("hints.mask_count===741","hints.mask_count===1934","actual untrusted hint corpus");change("newMasks.length>=741","newMasks.length>=1934","updated untrusted hint lower bound");change("prior_masks:741","prior_masks:1934","hint audit prior count");
change("positives.slice(0,18)","positives.slice(0,30)","fifteen first-pass native/XY pairs");
change("accepted_source_scopes:[53262,6188,525,30,150]","accepted_source_scopes:[53262,6188,525,30,150,36]","union accepted scopes");
change("accepted_scopes:[53262,6188,525,30,150]","accepted_scopes:[53262,6188,525,30,150,36]","audit accepted scopes");
change("original025_prelaunch_accepted_positions:59975","original025_prelaunch_accepted_positions:60191","audit temporal accepted count");
change("original025_prelaunch_pending005006_positions:180","original025_prelaunch_pending005006_positions:0","audit temporal pending count");
change("accepted005006_bound_to_actual_receipts:true","accepted005006007_bound_to_actual_receipts:true","three small accepted source evidence scopes");
change("new240_residual_crossings_reexecuted","new204_residual_crossings_reexecuted","fresh residual scope label");
for(const[before,after]of[
["Five separately accepted scopes total60155","Six separately accepted scopes total60191"],
["Newly accepted005/006 exactly close prior024 candidate domains","Accepted007 exactly closes the prior024 candidate domain"],
["Exact prior6198 H6 roster","Exact prior6250 H6 roster"],
["60155 accepted plus36 new plus204 unknown","60191 accepted plus34 new plus170 unknown"],
["Original025 exact204 residual freshly reproduced","Original025 exact170 residual freshly reproduced"],
["Exact disjoint36 candidate gain","Exact disjoint34 candidate gain"],
["All28 proposals already XY closed","All34 proposals already XY closed"],
["All28 current positive rows consumed exactly once","All34 current positive rows consumed exactly once"],
["Original025 exact240 target mask","Original025 exact204 target mask"]
])if(s.includes(before))change(before,after,"readable current census");
change("growth8_endpoint_debt records legal endpoints not completed in023 or024","growth8_endpoint_debt records legal endpoints not completed in the authenticated cumulative history","cumulative endpoint debt description");
const start=s.indexOf(' proposal:"Preserve all204'),end=s.indexOf('",\n completed_attempts_counts_repeated_replies',start);u.ok(start>=0&&end>start,"Next plan replacement marker");
change(s.slice(start,end+1),' proposal:"Preserve all170 output targets, query only70 regulars and keep100 hard-pair targets explicit and separate. Rank remaining H6 closures using the derived H5/H6 order. The cumulative sidecar counts repeated attempts separately from distinct replies; zero legal endpoint debt must not be described as unfinished work. All17 successful025 queries used20/100; other replies produced no new retained row. A successor should explicitly change the Finder seed and adopt the newly derived untrusted hint corpus before retrying20/100, with at most one legal endpoint query per target per pass under the existing170-second worker/210-second watchdog,512-query/pass,1024-current-event and2052-row bounds. Record any stronger endpoint setting as a separate reviewed change. Preserve zero imported Coverage and current-only admission; this is an unlaunched scheduling proposal."',"bounded next research plan");
change("growth8_endpoint_replies_in024","growth8_endpoint_replies_in025","current025 evidence label");
change("new024_candidate_positions","new025_candidate_positions","current025 evidence label");
change("additional_masks_since024_second_pass_start","additional_masks_since025_second_pass_start","current025 evidence label");
change("Dynamic journal propagation matches static final36 domain","Dynamic journal propagation matches static final34 domain","current025 evidence label");
change("60191 accepted plus36 new plus204 unknown","60191 accepted plus34 new plus170 unknown","current025 evidence label");
change("__NEW_IMMUTABLE_PINS__",JSON.stringify(newPins),"all41 exact immutable inputs");
eval("("+s+")");return{code:s,edits};
}

