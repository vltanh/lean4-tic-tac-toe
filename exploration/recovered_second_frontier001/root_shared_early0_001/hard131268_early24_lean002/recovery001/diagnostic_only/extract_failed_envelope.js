function extractHard24LeanFailureDiagnostics(log,u,makeSHA,decode,bindingRaw){
"use strict";
const original=u.rawMeta(u.bytes(log)),binding=u.parse(bindingRaw),tag="HARD24_LEAN_EVIDENCE_",lines=u.logLines(log),selected=[],interleaved=[];let active=false,ended=false;
for(const line of lines){if(line.startsWith(tag)){u.ok(!ended,"No protocol after END");selected.push(line);if(line.startsWith(tag+"BEGIN "))active=true;if(line.startsWith(tag+"END ")){active=false;ended=true;}}else if(active&&line!=="")interleaved.push(line);}
u.ok(ended&&interleaved.length>0,"Failure-only interrupted original");const derivative=selected.join("\n")+"\n",d=decode(derivative,u,makeSHA);u.ok(d.complete===true,"Complete authenticated diagnostic envelope");const a=d.header,s=binding.source;
u.ok(a.concrete_Lean_instance===false&&a.complete_singleton_H6_nonloss===false&&a.generated_sources_are_complete===false,"No successful proof authority");
u.ok(a.source_run===String(s.run_id)&&a.source_attempt===String(s.run_attempt)&&a.source_head===s.head_sha&&a.output===binding.output&&u.same(a.authority,binding.authority),"Frozen diagnostic source identity");
return{format:"HARD24-LEAN-INTERRUPTED-FAILURE-DIAGNOSTIC-EXTRACTION-V1",original,derivative,decoded:d,interleaved,source_completion_accepted:false,concrete_Lean_instance:false,ordinary_opening_complete:false};
}
