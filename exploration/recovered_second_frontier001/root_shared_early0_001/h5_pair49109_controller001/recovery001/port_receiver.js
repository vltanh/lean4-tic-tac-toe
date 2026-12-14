function portH5Pair49109Receiver(u,git,baseline,authorityRaw,geometryRaw,fixtureRaw){
"use strict";
const BASE_PINS={"check_manifest.js":{"bytes":9121,"git_blob":"0255f8331f7ac7e34c4472b1a8e9490974ca4a30","path":"exploration/recovered_second_frontier001/root_shared_early0_001/h5_eight20_controller002/recovery001/check_manifest.js","sha256":"fc398f70e16ebf34516fc2e176ccd5f97b20ca5f7e366ceb5db596bea95655b1"},"check_receipts.js":{"bytes":49601,"git_blob":"86c48a538fc6055296383fddbea32d218aedf564","path":"exploration/recovered_second_frontier001/root_shared_early0_001/h5_eight20_controller002/recovery001/check_receipts.js","sha256":"d2584a122363c3b73b80d1f001c0866bcdb6953fd757a0bcf7a8d76e18753efb"},"decode_log.js":{"bytes":6334,"git_blob":"a5d7b58c81b8ddb29e7e218ae7ad83cf30693623","path":"exploration/recovered_second_frontier001/root_shared_early0_001/h5_eight20_controller002/recovery001/decode_log.js","sha256":"833ff50a9ceb07037dabe9f3a1e21ffffed1a009d7d7c6db7e92744e43337bc4"},"stream_files.js":{"bytes":3794,"git_blob":"8903aac17f05d1a5b24eb715c71a0fd328e6cc10","path":"exploration/recovered_second_frontier001/root_shared_early0_001/h5_eight20_controller002/recovery001/stream_files.js","sha256":"4c15806ba6fbe4d79c5c3571665163fe5eac66bbcc632023d982a760cd064741"}},ok=u.ok;
for(const[n,p]of Object.entries(BASE_PINS)){ok(typeof baseline[n]==="string"&&git.gitBlob(baseline[n])===p.git_blob,"Exact receiver baseline "+n);u.checked(u.bytes(baseline[n]),p);}
const a=u.parse(authorityRaw),g=u.parse(geometryRaw),f=u.parse(fixtureRaw),A=u.rawMeta(u.bytes(authorityRaw)),G=u.rawMeta(u.bytes(geometryRaw)),F=u.rawMeta(u.bytes(fixtureRaw));
const P="exploration/recovered_second_frontier001/root_shared_early0_001/h5_pair49109_controller001",roles=["o30","o30_3100","o30_184","o30_4","narrow90"],counts={o30:337,o30_3100:391,o30_184:451,o30_4:578,narrow90:37},fixedCounts={o30:[2552,288376],o30_3100:[3100,350300],o30_184:[184,20792],o30_4:[4,452]};
ok(a.prefix===P&&g.H5_starts===2&&g.X6_interfaces===230&&f.rows.length===282&&f.fixture_batches.length===16,"Exact pair draft binding");
ok(u.same(a.expected_input_counts,{static:727,initial:728,receipt:747,explicit:748,default:749})&&u.same(a.expected_child_boundary_counts,counts),"Exact pair dependency closure");
ok(u.same(Object.keys(a.providers).sort(),roles.slice().sort()),"Five providers");
const rows=Object.fromEntries(Object.entries(baseline).map(([k,v])=>[k,v])),operations={};for(const n of Object.keys(rows))operations[n]=[];
function edit(n,old,replacement,label,expected){ok(old!==replacement&&old.length>0,"Substantive edit "+label);const count=rows[n].split(old).length-1;ok(count>0&&(expected===undefined||count===expected),"Exact occurrence "+n+" "+label+" "+count);operations[n].push({label,old,replacement,count});rows[n]=rows[n].split(old).join(replacement);}
function block(n,start,end,replacement,label){const s=rows[n].indexOf(start);ok(s>=0&&rows[n].indexOf(start,s+start.length)<0,"Unique start "+label);const e=rows[n].indexOf(end,s+start.length);ok(e>=0,"End "+label);edit(n,rows[n].slice(s,e),replacement,label,1);}
for(const n of Object.keys(rows)){
 for(const [old,next]of [["H5Eight20Lazy","H5Pair49109"],["h5_eight20_controller002","h5_pair49109_controller001"],["H5-EIGHT20-LAZY","H5-PAIR49109"],["H5_EIGHT20_LAZY_DURABLE","H5_PAIR49109_DURABLE"]])if(rows[n].includes(old))edit(n,old,next,"namespace "+old);
}
const c="check_receipts.js",m="check_manifest.js";
const oldA={bytes:486915,sha256:"f2bf3544201ab03e1c1749fabb111936ba1801a8e0d720bea366b1065b9d7a8c"};
for(const n of [c,m])edit(n,JSON.stringify(oldA),JSON.stringify(A),"Final authority pin");
edit(c,'const G={"bytes":56200,"sha256":"82e25f5faa98883a15eb83e9434d747fa1862d74374a5cf6f2e85180f33eb9f7"},F={"bytes":168651,"sha256":"8e176059b1ff309faa5198704119d61569affce208d087f91b2c504e027f1ffc"};',
 'const G='+JSON.stringify(G)+',F='+JSON.stringify(F)+';',"Fresh geometry and grouped fixture pins",1);
block(c,"const ROLES=","const LIFETIME=","const ROLES="+JSON.stringify(roles)+",COUNTS="+JSON.stringify(counts)+";\nconst CHILD_RANKS="+JSON.stringify(g.child_rank_semantics)+",CHILD_MAX="+JSON.stringify(g.child_max_remaining)+";\n","Exact five provider rank domains");
edit(c,'"all_static_constructors_checked":9','"all_static_constructors_checked":5',"Five static constructor guards");
edit(c,'"H5_starts_checked":8,"role_handoffs_checked":54,"static_provider_constructors_checked":9,"callback_provider_constructions":9,"callback_provider_retirements":9','"H5_starts_checked":2,"role_handoffs_checked":10,"static_provider_constructors_checked":5,"callback_provider_constructions":5,"callback_provider_retirements":5',"Constructor units",1);
edit(c,"Frozen392-fixture plan","Frozen282-fixture plan","Plan diagnostic");
block(c,"const frame=",'ok(a.format===',"const frame="+JSON.stringify(g.frame)+";\n","Two literal actual starts");
edit(c,'a.basis==="927eb82b7641cad14d761673f009083263624771"','a.basis==='+JSON.stringify(a.basis),"Accepted immutable basis",1);
edit(c,'a.execution_status==="pending_fresh_original_lazy_H5_gate"','a.execution_status==='+JSON.stringify(a.execution_status),"Pending exact fresh gate",1);
edit(c,"Exact eight H5 roots and actual outer rank","Exact two H5 roots and actual outer rank","Frame diagnostic");
block(c,"const dependencies=","eq(Object.keys(a.providers)","const dependencies={},childReceipts={},boundaries={},childPrefixes="+JSON.stringify(Object.fromEntries(roles.map(r=>[r,a.providers[r].prefix])))+";\n","Exact accepted provider paths");
edit(c,"Nine exact providers","Five exact providers","Provider diagnostic");
const childStart=rows[c].indexOf(' if(role==="shared9"){'),childEnd=rows[c].indexOf(' if(role!=="narrow90"){\n  const p=dep.default_descriptor',childStart);
ok(childStart>=0&&childEnd>childStart,"Completed child validation span");
const child=rows[c].slice(childStart,childEnd),elseAt=child.indexOf(' }else{\n  ok(child.child_certificates_replayed===false');
ok(elseAt>0&&child.endsWith(" }\n"),"Exact Shared9 excluded branch");
edit(c,child,child.slice(elseAt+" }else{\n".length,-" }\n".length),"Remove unreachable Shared9 accepted premise branch",1);
const oldFixed='{"o30":[2552,288376],"o30_3100":[3100,350300],"o30_362":[362,40906],"o30_184":[184,20792],"o30_52":[52,5876],"o30_34":[34,3842],"o30_20":[20,2260]}';
edit(c,oldFixed,JSON.stringify(fixedCounts),"Four fixed provider accepted receipt counts",1);
edit(c,'role==="shared9"?"EARLY104-SHARED9-DEFAULT-V1":"O30-H6-"+({"o30":2552,"o30_3100":3100,"o30_362":362,"o30_184":184,"o30_52":52,"o30_34":34,"o30_20":20}[role])+"-DEFAULT-V1"',
 '"O30-H6-"+('+JSON.stringify(Object.fromEntries(Object.entries(fixedCounts).map(([k,v])=>[k,v[0]])))+'[role])+"-DEFAULT-V1"',"Four fixed default formats",1);
for(const [old,next]of [[833,727],[834,728],[859,747],[860,748],[861,749],[815,713],[392,282],[920,230],[103960,25990],[892,229]]){
 const re=new RegExp("\\b"+old+"\\b","g"),matches=[...rows[c].matchAll(re)];
 if(matches.length){const oldText=rows[c],newText=oldText.replace(re,String(next));for(const match of matches)ok(!/[a-f0-9]/i.test(oldText[match.index-1]||"")&&!/[a-f0-9]/i.test(oldText[match.index+String(old).length]||""),"Standalone numeric replacement");edit(c,oldText,newText,"Exact scalar count "+old+"→"+next,1);}
}
edit(c,"geo.H5_starts===8","geo.H5_starts===2","Two geometry starts",1);
block(c,"const ROLE_COUNTS=","eq(geo.child_roles","const ROLE_COUNTS="+JSON.stringify(g.child_roles)+",NEXT_ROLES="+JSON.stringify(g.next_roles)+";\n","Exact two-layer routing census");
const phases=a.resource_plan.phases,results=phases.filter(n=>n!=="aggregate").map(n=>n+".json"),batchMoves=f.fixture_batches.map(b=>b.H5_move);
block(c,"const SELECTED=","for(const selected of SELECTED)","const SELECTED=[49,109],BATCH_MOVES="+JSON.stringify(batchMoves)+",PHASES="+JSON.stringify(phases)+",RESULTS="+JSON.stringify(results)+";\nconst ROOT_ROLES="+JSON.stringify({49:roles.slice().sort(),109:roles.slice().sort()})+";\n","Grouped fixture phases and per-root role sets");
edit(c,"geo.H620_receipt_required","geo.H64_receipt_required","Explicit accepted four-H6 dependency");
edit(c,"Accepted H620 premise remains explicit","Accepted four-H6 premise remains explicit","Premise diagnostic");
const scenarios=Object.fromEntries(["ordinary","forced","OWIN"].map(s=>[s,f.rows.filter(r=>r.scenario===s).length]));
const batchSummary=f.fixture_batches.map(b=>[b.number,b.H5_move,b.phase,b.ordinary_fixture_count,b.row_ids]);
block(c,"ok(plan.ordinary_fixture_count===","eq(a.resource_plan,",
 'ok(plan.ordinary_fixture_count===282&&Array.isArray(plan.rows)&&plan.rows.length===282&&plan.all_first_X6_fullplay_count===230&&plan.fixed_role_representatives==='+f.fixed_role_representatives+',"All230 first callbacks and282 fullplay fixtures");\n'+
 'eq(plan.finite_entries,{},"No finite fixture entry");eq(plan.finite_route_instances,[],"No finite fixture routes");eq(plan.early_route_instances,[],"No early fixture routes");\n'+
 'const PLAN_SCENARIOS='+JSON.stringify(scenarios)+';\neq(Object.fromEntries(Object.keys(PLAN_SCENARIOS).map(s=>[s,plan.rows.filter(p=>p.scenario===s).length])),PLAN_SCENARIOS,"Exact fixture scenarios");\n'+
 'eq(plan.fixture_batches.map(b=>[b.number,b.H5_move,b.phase,b.ordinary_fixture_count,b.row_ids]),'+JSON.stringify(batchSummary)+',"Sixteen exact grouped batches no larger than20");\n'+
 'eq(plan.fixture_batches.flatMap(b=>b.row_ids),Array.from({length:282},(_,i)=>i),"Complete contiguous fixture partition");\n',
 "Exact full-coverage plan and grouped batch inventory");
block(c,"eq(a.resource_plan,","ok(typeof refs.source_binding", "eq(a.resource_plan,"+JSON.stringify(a.resource_plan)+',"Exact producer resource/cache contract");\n',"Frozen resource contract unchanged caps");
for(const[old,next,label]of [
 ["names.length===57","names.length===45","45 full exports"],
 ["Exactly57 complete outputs","Exactly45 complete outputs","Export diagnostic"],
 ["All57 original files","All45 original files","Output diagnostic"],
 ["All57 raw UTF8 captures","All45 raw UTF8 captures","Capture diagnostic"],
 ["{length:22}","{length:16}","16 fixture reports"],
 ["j<22","j<16","16 fixture loops"],
 ["runtime_H5_starts:8","runtime_H5_starts:2","Two runtime roots"],
 ["runtime_provider_constructions:9","runtime_provider_constructions:5","Five provider constructions"],
 ["runtime_provider_retirements:9","runtime_provider_retirements:5","Five provider retirements"],
 ["failed_explicit_provider_constructors_checked:9","failed_explicit_provider_constructors_checked:5","Five failed explicit constructors"],
 ["outside_start_rejections:109","outside_start_rejections:115","115 excluded starts"],
 ["mutations_rejected_before_public_access:102","mutations_rejected_before_public_access:41","41 state guards"],
 ["mutation_rejection_count:102","mutation_rejection_count:41","41 complete guards"],
 ["mutation_rejections:102","mutation_rejections:41","41 admitted guards"],
 ["early_state_projections_checked:2","early_state_projections_checked:0","No early projections"],
 ['premature_DRAW_child_roles:["narrow90","shared9"]','premature_DRAW_child_roles:["narrow90"]',"Narrow premature DRAW scope"],
 ["premature_DRAW_projections_checked:3","premature_DRAW_projections_checked:1","One premature DRAW probe"],
 ["fixture_batches:22","fixture_batches:16","16 complete batches"],
 ['"primary009","primary010","alternate"','"primary009","primary010","primary011","alternate"',"Accepted primary011 lower callbacks"],
 ["Twenty-six successful isolated phases","Twenty successful isolated phases","20 phase diagnostic"],
 ["Exact102 pre-public mutations,2 projections and ordinary guards","Exact41 pre-public mutations,zero early projections and ordinary guards","Guard diagnostic"],
 ["sharedProjections.size===2","sharedProjections.size===0","No shared projection records"],
 ["Both Shared9 family79 projections","No reached Shared9 projections","Shared absence diagnostic"],
 ["H5_roots:8","H5_roots:2","Two admitted roots"],
 ["forced_counter_fixture_count:164","forced_counter_fixture_count:26","26 forced fixture prefixes"],
 ["actual_OWIN_counter_fixture_count:164","actual_OWIN_counter_fixture_count:26","26 immediate fixture wins"],
 ["shared_family_fixture_count:12","shared_family_fixture_count:0","No shared fixtures"],
 ["shared_family_projections:2","shared_family_projections:0","No shared projections"],
 ["original_files:57","original_files:45","45 admitted output files"],
 ["raw_file_count,57","raw_file_count,45","45 manifest complete count"],
 ["managed_phases:26","managed_phases:20","20 managed phases"]
 ])if(rows[c].includes(old))edit(c,old,next,label);
const expectedFixtureRoles=Object.fromEntries(roles.map(role=>[role,f.rows.filter(r=>r.role===role).length]));
block(c,"eq(roles,{","ok(sharedProjections.size",
 'eq(roles,'+JSON.stringify(expectedFixtureRoles)+',"Both roots and every first accepted provider callback exercised");eq(scenarios,PLAN_SCENARIOS,"Every planned scenario accounted");\n'+
 'eq([...new Set(plays.filter(p=>p.scenario==="ordinary").map(p=>p.H5_move+":"+p.X6_move))].sort(),geo.first_interfaces.map(p=>p[0]+":"+p[1]).sort(),"All230 first callbacks have complete ordinary plays");\n',
 "Complete role/scenario accounting and first-callback coverage");
edit(c,"Exact920 actual runtime handoffs","Exact230 actual runtime handoffs","Scoped runtime diagnostic",1);
const allowed=[...results,"verified.json","performance.json","default_contract.json","driver_report.json","termination_preflight.json","failure.txt",...phases.map(n=>n+".log")];
block(m,"const allowed=new Set(","files={},references={},missingFiles=[];","const allowed=new Set("+JSON.stringify(allowed)+"),","45 complete outputs plus diagnostic failure path allowlist");
for(const [n,raw]of Object.entries(rows))ok(!raw.includes("h5_eight20_controller002")&&!raw.includes("H5-EIGHT20-LAZY")&&!raw.includes("H5Eight20Lazy"),"No old receiver namespace");
ok(rows[c].includes('dep.format==="H5-EIGHT20-COMPLETED-H6-PREMISE-V1"'),"Unchanged accepted dependency premise tag");
for(const raw of Object.values(rows))eval("("+raw+")");
return{files:rows,port:{format:"H5-PAIR49109-RECEIVER-PORT-V1",baseline:BASE_PINS,authority:A,geometry:G,fixture_plan:F,operations,
 groups:Object.values(operations).reduce((n,x)=>n+x.length,0),literal_replacements:Object.values(operations).flat().reduce((n,x)=>n+x.count,0),
 no_source_output_evidence_used:true,resource_caps_unchanged:true,retained_accepted_premise_format:"H5-EIGHT20-COMPLETED-H6-PREMISE-V1"}};
}