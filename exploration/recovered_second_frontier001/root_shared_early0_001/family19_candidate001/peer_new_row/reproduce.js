function reproduceFamily19NewRow(u,raw,pins){
 const eq=(a,b,m)=>u.ok(u.same(a,b),m);
 eq(Object.keys(raw).sort(),Object.keys(pins).sort(),"Exact reproduction inputs");
 for(const[k,p]of Object.entries(pins)){const b=u.bytes(raw[k]);u.ok(b.length===p.bytes&&u.sha(b)===p.sha256,"Pinned bytes "+k);}
 const g=eval("("+raw.geometry+")")(),literal=eval("("+raw.literal_solver+")"),verify=eval("("+raw.verify+")");
 const c=u.parse(raw.candidates),search=u.parse(raw.search);eq(c.rows[0],search.found.row,"Exact root-found row");eq(c.rows[1],g.transform(c.rows[0]),"Exact XY image");
 const result=verify(u,g,literal,u.parse(raw.targets),u.parse(raw.historical_addresses),c.rows[0]);eq(result,u.parse(raw.expected),"Fresh independent result");
 return{format:"FAMILY19-NEW-ROW-REPRODUCTION-V1",passed:true,candidate_only:true,row_board_checks:result.row_board_checks,literal_slices:10,actual_X8_prefix_checks:result.actual_X8_prefix_checks,H7:result.covered.map(v=>v.H7_index),H8:result.covered.map(v=>v.H8_index),candidate_covered:result.distinct_candidate_covered,remaining_candidate_residual:result.candidate_residual_after,accepted_primary_positions:60225,source_admission:false,original_endpoint_reads:0,refs_changed:false};
}
