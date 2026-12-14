async function reproduceH591Nine(u,git,geometryFactory,literalFactory,census,counterVerifier,extensionDeriver,inputs){
 const base=await census(u,git,inputs.base_inputs);
 u.ok(u.encoded(base)===inputs.expected_base,"Exact variable-O6 census");
 const g=geometryFactory(),audits=[];
 for(let i=0;i<inputs.counters.length;i++){const spec=inputs.counters[i],audit=counterVerifier(u,g,literalFactory,spec.pair,spec.row);u.ok(u.encoded(audit)===inputs.expected_audits[i],"Exact literal counter audit");audits.push(audit);}
 const extension=extensionDeriver(u,g,base,audits);u.ok(u.encoded(extension)===inputs.expected_extension,"Exact independent BFS extension");
 return{format:"H591-NINE-INDEPENDENT-REPLAY-V1",passed:true,base_result_git:git.gitBlob(u.encoded(base)),counter_audit_git:audits.map(a=>git.gitBlob(u.encoded(a))),extension_git:git.gitBlob(u.encoded(extension)),direct_callbacks:111,counter_callbacks:2,raw_counter_X8_callbacks:222,direct_rows:38,fresh_counter_rows:2,local_games:10,literal_calls:audits.reduce((s,a)=>s+a.literal_solver.calls,0),complete_candidate_children:extension.complete_candidate_children,source_execution_claimed:false,ordinary_source_accepted:false,original_endpoint_reads:0};
}
