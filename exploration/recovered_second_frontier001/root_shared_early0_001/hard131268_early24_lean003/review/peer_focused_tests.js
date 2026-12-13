function runLean003PeerFocusedTests(u,raw){
"use strict";
const names=["complete_real_compression_pipeline","old_traceback_before_chunk0_remains_diagnostic","ordered_stdout_failure_after_END_is_diagnostic","missing_theorem_local_synthesis_budget","changed_theorem_local_synthesis_budget"];
const needle="function test(name,fn,want){let value,error;";
u.ok(raw.tests.split(needle).length===2,"Unique review-only subset insertion");
const code=raw.tests.replace(needle,"function test(name,fn,want){if(!"+JSON.stringify(names)+".includes(name))return;let value,error;");
const fn=s=>eval("("+s+")");
const result=fn(code)(u,fn(raw.make_sha),fn(raw.decoder),fn(raw.consumer),fn(raw.fixture),fn(raw.packet),fn(raw.gzip),raw.refs,raw.audit);
u.ok(result.passed===5&&result.total===5&&u.same(result.tests.map(x=>x.name),names),"Five intended cases");
return result;
}
