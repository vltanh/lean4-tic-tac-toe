function testPrimary010Audit(u,git,audit,refs,baseFiles,start,end,setupOnly){
"use strict";
const encode=eval("("+refs.serializer+")"),meta=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(u.bytes(raw))}),copy=x=>JSON.parse(JSON.stringify(x)),cases=[],prefix=u.parse(baseFiles["authority.json"]).prefix,oldAuthority=meta(baseFiles["authority.json"]);
function add(id,category,mutate){cases.push({id,category,mutate});}
function json(f,n,fn){const v=u.parse(f[n]);fn(v);f[n]=encode(v);}
function code(f,n,a,b,count){u.ok(f[n].split(a).length-1===(count===undefined?1:count),"Exact test anchor "+n);f[n]=f[n].split(a).join(b);}
function rebind(f){
 const a=u.parse(f["authority.json"]);for(const p of Object.keys(a.code)){const n=p.slice(prefix.length+1);a.code[p]=meta(f[n]);a.files[p]=meta(f[n]);a.new_files[p]=meta(f[n]);}
 for(const[field,n]of [["candidate_input","candidates.json"],["domain_input","selected_domain.json"],["residual_input","residual170.json"]])if(a[field]){Object.assign(a[field],meta(f[n]));a.files[a[field].path]=meta(f[n]);a.new_files[a[field].path]=meta(f[n]);}
 f["authority.json"]=encode(a);f["workflow.yml"]=f["workflow.yml"].split(oldAuthority.sha256).join(meta(f["authority.json"]).sha256);
 const z=u.parse(f["review/production_freeze.json"]);z.authority={path:prefix+"/authority.json",...meta(f["authority.json"])};z.workflow={path:".github/workflows/primary32_counter_h7_source010.yml",...meta(f["workflow.yml"])};for(const n of Object.keys(z.code))z.code[n]={path:prefix+"/"+n,...meta(f[n])};z.expected_data={path:prefix+"/preoutput/expected_data.json",...meta(f["preoutput/expected_data.json"])};f["review/production_freeze.json"]=encode(z);
}
add("positive_frozen010","positive",()=>{});
add("exclusion_removed","exclusion",f=>json(f,"authority.json",v=>{delete v.source009_exclusion;}));
add("source009_validity_imported","exclusion",f=>json(f,"authority.json",v=>v.source009_exclusion.source_validity_inherited=true));
add("wrong_excluded_domain_pin","exclusion",f=>json(f,"authority.json",v=>v.source009_exclusion.domain.git_blob="0".repeat(40)));
add("wrong_excluded_H7_roster","exclusion",f=>json(f,"authority.json",v=>v.source009_exclusion.H7_indices[0]=121632));
add("wrong_excluded_H8_roster","exclusion",f=>json(f,"authority.json",v=>v.source009_exclusion.H8_indices[0]=113711));
add("candidate_exclusion_diverges","exclusion",f=>json(f,"candidates.json",v=>v.disjoint_from_source009.H7_indices.pop()));
add("domain_exclusion_diverges","exclusion",f=>json(f,"selected_domain.json",v=>v.disjoint_from_source009.H8_indices.pop()));
add("runtime_H7_disjoint_guard_removed","exclusion_code",f=>code(f,"common.py",'assert not set(d.INDICES)&set(excluded["H7_indices"])',"assert True"));
add("runtime_H8_disjoint_guard_removed","exclusion_code",f=>code(f,"common.py",'assert not set(d.H8_INDICES)&set(excluded["H8_indices"])',"assert True"));
add("candidate_exclusion_guard_removed","exclusion_code",f=>code(f,"common.py",'assert value["disjoint_from_source009"]==spec["source009_exclusion"]',"assert True"));
add("sixth_root","scope",f=>json(f,"authority.json",v=>v.selected_positions=6));
add("wrong_callback_count","scope",f=>json(f,"authority.json",v=>v.statistics.callbacks=554));
add("wrong_counter_rank","scope",f=>json(f,"authority.json",v=>v.scope.max_reply_remaining=113));
add("RSS_cap_relaxed","resource",f=>json(f,"authority.json",v=>v.resource_plan.per_process_RSS_kib=245761));
add("default_closure44","closure",f=>json(f,"authority.json",v=>v.expected_closures.default=44));
add("full_residual_removed","closure",f=>json(f,"authority.json",v=>{delete v.residual_input;}));
add("new_third_root_tie_selects_second_row","selection",f=>json(f,"preoutput/candidate_bindings.json",v=>{v[2].token=2;v[2].reply=104;}));
add("wrong_H7_literal","selection",f=>json(f,"preoutput/candidate_bindings.json",v=>v[0].index=121637));
add("wrong_H8_literal","selection",f=>json(f,"preoutput/candidate_bindings.json",v=>v[4].H8_index=116984));
add("old009_row_imported","input_identity",f=>json(f,"candidates.json",v=>v.supports[0][2]=[482784,30169112,28410744,25196253,23572982]));
add("residual169","input_identity",f=>json(f,"residual170.json",v=>v.target_count=169));
add("source_X_terminal_guard_removed","conserved_code",f=>code(f,"source.py",'xx=state.x|{xp};assert not d.won(xx)','xx=state.x|{xp}'));
add("source_cleanup_removed","conserved_code",f=>code(f,"source.py",'if self._stream is not None:self._stream.close()','if self._stream is not None:pass'));
add("public_fixture_parity_changed","conserved_code",f=>code(f,"verify.py",'reverse=bool((token-1)%2)','reverse=bool(token%2)'));
add("native_callback_domain_shortened","conserved_code",f=>code(f,"source_check.cpp",'callbacks==555&&owins==550&&forced==5','callbacks==554&&owins==549&&forced==5'));
add("workflow009_namespace","workflow",f=>code(f,"workflow.yml",'group: primary32-counter-h7-source010-','group: primary32-counter-h7-source009-'));
add("prepared_mask_changed","prepared_data",f=>code(f,"preoutput/prepared/policies.jsonl","25778204","25778205",2));
add("expected_witness_wrong","prepared_data",f=>json(f,"preoutput/expected_data.json",v=>v.fixtures[1].source_index=123647));
add("freeze_unfrozen","freeze",f=>json(f,"review/production_freeze.json",v=>v.production_frozen_before_matched_tests=false));
const first=start===undefined?0:start,last=end===undefined?cases.length:Math.min(end,cases.length);u.ok(Number.isSafeInteger(first)&&first>=0&&first<=last,"Test shard bounds");const results=[];
for(let i=first;i<last;i++){
 const c=cases[i],f=copy(baseFiles);c.mutate(f);if(i)rebind(f);
 if(setupOnly){results.push({index:i,id:c.id,setup_passed:true});continue;}
 let error=null,result;try{result=audit(u,git,refs,f);}catch(e){error=String(e.message||e);}
 if(i===0){u.ok(error===null,"Frozen010 positive "+error);results.push({index:i,id:c.id,category:c.category,expected:"PASS",observed:"PASS",passed:true});}
 else{u.ok(error!==null,"Mutation accepted "+c.id);results.push({index:i,id:c.id,category:c.category,expected:"REJECT",observed:"REJECT",passed:true,reason:error,own_file_authority_and_freeze_metadata_rebound:true});}
}
return{format:"PRIMARY010-INPUT-PORT-MUTATION-SHARD-V1",first,last,total:cases.length,setup_only:!!setupOnly,results,all_passed:setupOnly?results.every(v=>v.setup_passed):results.every(v=>v.passed),production_Python_native_public_executed:false,actual_outputs_read:false};
}
