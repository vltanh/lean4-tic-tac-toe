function testPrimary009Audit(u,git,audit,refs,baseFiles,start,end){
"use strict";
const encode=eval("("+refs.serializer+")"),meta=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(u.bytes(raw))}),copy=x=>JSON.parse(JSON.stringify(x)),cases=[],prefix=u.parse(baseFiles["authority.json"]).prefix,oldAuthority=meta(baseFiles["authority.json"]);
const add=(id,category,mutate)=>cases.push({id,category,mutate});
function j(f,name,fn){const value=u.parse(f[name]);fn(value);f[name]=encode(value);}
function text(f,name,from,to,count){const actual=f[name].split(from).length-1;u.ok(actual===(count===undefined?1:count),"Mutation anchor "+name+" "+from+" count="+actual);f[name]=f[name].split(from).join(to);}
function a(f,fn){j(f,"authority.json",fn);}
function rebind(f){
 const spec=u.parse(f["authority.json"]);
 for(const[path]of Object.entries(spec.code)){const name=path.slice(prefix.length+1);if(typeof f[name]!=="string")continue;const p=meta(f[name]);spec.code[path]=p;spec.files[path]=p;spec.new_files[path]=p;}
 for(const[field,name]of [["candidate_input","candidates.json"],["domain_input","selected_domain.json"],["residual_input","residual170.json"]]){if(!spec[field])continue;Object.assign(spec[field],meta(f[name]));spec.files[spec[field].path]=meta(f[name]);spec.new_files[spec[field].path]=meta(f[name]);}
 f["authority.json"]=encode(spec);
 f["workflow.yml"]=f["workflow.yml"].split(oldAuthority.sha256).join(meta(f["authority.json"]).sha256);
 const freeze=u.parse(f["review/production_freeze.json"]);freeze.authority={path:prefix+"/authority.json",...meta(f["authority.json"])};freeze.workflow={path:".github/workflows/primary32_counter_h7_source009.yml",...meta(f["workflow.yml"])};
 for(const name of Object.keys(freeze.code))freeze.code[name]={path:prefix+"/"+name,...meta(f[name])};
 freeze.expected_data={path:prefix+"/preoutput/expected_data.json",...meta(f["preoutput/expected_data.json"])};
 f["review/production_freeze.json"]=encode(freeze);
}
add("positive_frozen_production","positive",()=>{});
add("sixth_root","scope",f=>a(f,v=>v.selected_positions=6));
add("one_support","scope",f=>a(f,v=>v.expected_retained_supports=1));
add("historical_validity","scope",f=>a(f,v=>v.candidate_inputs_supply_no_validity=false));
add("whole_H6_claim","scope",f=>a(f,v=>v.whole_H6_router_complete=true));
add("wrong_O7","scope",f=>a(f,v=>v.scope.counter_O7=33));
add("wrong_forced_X8","scope",f=>a(f,v=>v.scope.forced_X8=35));
add("ordinary_rank_substitution","rank",f=>a(f,v=>v.scope.max_reply_remaining=111));
add("wrong_callback_count","scope",f=>a(f,v=>v.statistics.callbacks=554));
add("old_default44","closure",f=>a(f,v=>v.expected_closures.default=44));
add("missing_full_residual","closure",f=>a(f,v=>{delete v.residual_input;}));
add("RSS_cap_relaxed","resource",f=>a(f,v=>v.resource_plan.per_process_RSS_kib=245761));
add("phase_count_five","resource",f=>a(f,v=>v.resource_plan.managed_phases=5));
add("source_counter_rank_zero","port_rank",f=>text(f,"source.py",'d.H8_BEFORE,1,"counter",pending','d.H8_BEFORE,0,"counter",pending'));
add("source_pure_rank_one","port_rank",f=>text(f,"source.py",'_State(self._owner,x,o,0,kind,payload)','_State(self._owner,x,o,1,kind,payload)'));
add("source_fingerprint_bypass","issued_identity",f=>text(f,"source.py",'assert state.policy is policy and self._fingerprint(state)==digest,"Issued state was modified"','assert state.policy is policy,"Issued state was modified"'));
add("source_foreign_owner_bypass","issued_identity",f=>text(f,"source.py",'isinstance(state,_State) and state.owner is self._owner and state in self._issued','isinstance(state,_State) and state in self._issued'));
add("source_payload_copy","issued_identity",f=>text(f,"source.py",'return self._issue(_State(self._owner,x,o,0,kind,payload))','return self._issue(_State(self._owner,x,o,0,kind,dict(payload)))'));
add("source_X_before_O_removed","terminal_timing",f=>text(f,"source.py",'xx=state.x|{xp};assert not d.won(xx)','xx=state.x|{xp}'));
add("source_wrong_deviation_reply","terminal_timing",f=>text(f,"source.py",'q=d.FORCED_X8;assert p.legal_reply(xx,state.o,q)','q=35;assert p.legal_reply(xx,state.o,q)'));
add("source_terminal_step_allowed","terminal_timing",f=>text(f,"source.py",'assert state.kind in ("counter","pure")','assert state.kind in ("counter","pure","OWIN")'));
add("source_premature_DRAW","terminal_timing",f=>text(f,"source.py",'assert xx|state.o==d.BOARD and len(xx)==63 and len(state.o)==62 and not d.won(state.o)','assert not d.won(state.o)'));
add("source_close_leaks_stream","lifetime",f=>text(f,"source.py",'if self._stream is not None:self._stream.close()','if self._stream is not None:pass'));
add("source_close_retains_issued","lifetime",f=>text(f,"source.py",'            self._issued.clear()','            pass'));
add("source_missing_default_pin","closure",f=>text(f,"source.py",'self._pins[str((b.HERE/"complete.json").relative_to(b.ROOT))]=b.meta(b.HERE/"complete.json")','pass'));
add("common_residual_subset_removed","closure",f=>text(f,"common.py",'assert all(raw[i>>3]&(1<<(i&7)) for i in d.H8_INDICES)','assert True'));
add("common_cap_relaxed","resource",f=>text(f,"common.py",'size<=245760','size<=245761'));
add("public_fixture_parity_reversed","fixtures",f=>text(f,"verify.py",'reverse=bool((token-1)%2)','reverse=bool(token%2)'));
add("public_fixture_shortened","fixtures",f=>text(f,"verify.py",'assert steps==55 and current.kind in ("OWIN","DRAW")','assert steps==54 and current.kind in ("OWIN","DRAW")'));
add("runtime_sample_rule_changed","fixtures",f=>text(f,"verify.py",'xp=min(d.BOARD-state.x-state.o-{d.FORCED_X8})','xp=max(d.BOARD-state.x-state.o-{d.FORCED_X8})',2));
add("verify_missing_no_argument_constructor","closure",f=>text(f,"verify.py",'    completed=source.Family()\n','    completed=source.Family(out)\n'));
add("native_missing_X_terminal_gate","terminal_timing",f=>text(f,"source_check.cpp",'require(!won(xx,lines),"X wins before O8");callbacks++','callbacks++'));
add("native_incomplete_callback_count","native",f=>text(f,"source_check.cpp",'callbacks==555&&owins==550&&forced==5','callbacks==554&&owins==549&&forced==5'));
add("native_matching_bypass","native",f=>text(f,"source_check.cpp",'require(matching.check(rows[token-1],extra),"fresh selected matching");','require(true,"fresh selected matching");'));
add("assembly_uses_stale_selector","native",f=>text(f,"assemble.py",'original=selection["bindings"]','original=[]'));
add("driver_wrong_receipt_batches","process",f=>text(f,"driver.py",'assert receipt["public_batches"]==b.d.PUBLIC_BATCHES and receipt["runtime_batches"]==b.d.RUNTIME_BATCHES','assert receipt["public_batches"]==0 and receipt["runtime_batches"]==0'));
add("export_live_children_allowed","process",f=>text(f,"delivery.py",'stopped["all_managed_children_stopped_before_export"] is True','stopped["all_managed_children_stopped_before_export"] in (True,False)',2));
add("workflow_drops_residual_path_filter","workflow",f=>text(f,"workflow.yml","      - '"+prefix+"/residual170.json'\n",""));
add("workflow_old_namespace","workflow",f=>text(f,"workflow.yml",'group: primary32-counter-h7-source009-','group: primary32-counter-h7-source008-'));
add("workflow_wrong_authority","workflow",f=>text(f,"workflow.yml",'AUTHORITY_SHA256: '+oldAuthority.sha256,'AUTHORITY_SHA256: '+("0".repeat(64))));
add("proposal_mask_changed","input_identity",f=>j(f,"candidates.json",v=>v.supports[0][2][1]^=1));
add("proposal_XY_reply_changed","input_identity",f=>j(f,"candidates.json",v=>v.supports[1][0][7]=103));
add("residual_target_count169","input_identity",f=>j(f,"residual170.json",v=>v.target_count=169));
add("residual_mask_bit_cleared","input_identity",f=>j(f,"residual170.json",v=>{const raw=u.b64decode(v.target_mask.base64);raw[113716>>3]&=~(1<<(113716&7));v.target_mask.base64=u.b64encode(raw);v.target_mask.sha256=u.sha(raw);}));
add("binding_shared_row_priority_changed","selection",f=>j(f,"preoutput/candidate_bindings.json",v=>{v[4].token=2;v[4].reply=104;}));
add("binding_H8_index_changed","selection",f=>j(f,"preoutput/candidate_bindings.json",v=>v[0].H8_index++));
add("domain_candidate_complete","scope",f=>j(f,"selected_domain.json",v=>v.complete_source=true));
add("prepared_policy_bytes_changed","prepared_data",f=>text(f,"preoutput/prepared/policies.jsonl","30169112","30169113",2));
add("expected_public_witness_changed","prepared_data",f=>j(f,"preoutput/expected_data.json",v=>v.fixtures[0].source_index=123332));
add("phase_plan_omits_aggregate","process",f=>j(f,"review/phase_plan.json",v=>v.phase_names.pop()));
add("batch_receipt_accepts_extra","process",f=>j(f,"review/batch_contract.json",v=>v.public_batches=2));
add("freeze_unfrozen","freeze",f=>j(f,"review/production_freeze.json",v=>v.production_frozen_before_matched_tests=false));
const first=start===undefined?0:start,last=end===undefined?cases.length:Math.min(end,cases.length);u.ok(Number.isSafeInteger(first)&&first>=0&&first<=last,"Test shard");
const results=[];
for(let i=first;i<last;i++){
 const test=cases[i],files=copy(baseFiles);test.mutate(files);if(i!==0)rebind(files);
 let result,error=null;try{result=audit(u,git,refs,files);}catch(e){error=String(e.message||e);}
 if(i===0){u.ok(!error,"Frozen positive audit: "+error);results.push({index:i,id:test.id,category:test.category,passed:true,expected:"PASS",observed:"PASS",selected_positions:result.selected_positions});}
 else{u.ok(error!==null,"Mutation was accepted "+test.id);results.push({index:i,id:test.id,category:test.category,passed:true,expected:"REJECT",observed:"REJECT",reason:error,own_file_authority_and_freeze_metadata_rebound:true});}
}
return{format:"PRIMARY009-INPUT-PORT-MUTATION-SHARD-V1",first,last,total:cases.length,results,all_passed:results.every(v=>v.passed),source_Python_native_public_executed:false,actual_outputs_read:false};
}
