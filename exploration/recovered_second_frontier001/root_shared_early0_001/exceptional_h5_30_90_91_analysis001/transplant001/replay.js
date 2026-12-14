function replayExceptional91Experiment(u,g,local,prepare,screen,crossing,repair,summarize,raw,expected){
"use strict";const prepared=prepare(u,g,raw.donors,raw.interfaces);let state=null,cross=null,out;
do{out=screen(u,g,local,prepared,state,512);state=out.state;}while(!out.done);
u.ok(state.cursor===prepared.rows.length&&!state.budget_stopped,"Complete local scan");
do{out=crossing(u,g,prepared,cross,512);cross=out.state;}while(!out.done);
const fixed=repair(u,g,local,prepared,cross),summary=summarize(u,g,prepared,state,cross,fixed),files={"local_screen_state.json":u.encoded(state),"crossing_screen.json":u.encoded(cross),"additions_only_repair.json":u.encoded(fixed),"summary.json":u.encoded(summary)};
if(expected)for(const path of Object.keys(files))u.ok(files[path]===expected[path],"Exact replay "+path);
return{files,metadata:Object.fromEntries(Object.entries(files).map(([p,s])=>[p,u.rawMeta(u.bytes(s))])),local_nodes:state.statistics.local_nodes+fixed.statistics.local_nodes,matching_queries:cross.queries+fixed.statistics.variant_queries,selected_children:113,covered:0,residual:113,source_completion_claimed:false};
}
