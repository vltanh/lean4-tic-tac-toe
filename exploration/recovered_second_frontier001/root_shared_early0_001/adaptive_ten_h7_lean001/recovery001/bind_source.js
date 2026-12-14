function bindAdaptiveTenLeanSource(u,source){
"use strict";
u.ok(u.object(source)&&u.same(Object.keys(source).sort(),["run_id","job_id","run_attempt","head_sha","workflow_path"].sort()),"Exact external source identity");
for(const k of ["run_id","job_id","run_attempt"])u.ok(Number.isSafeInteger(source[k])&&source[k]>0,"Positive safe source "+k);
u.ok(typeof source.head_sha==="string"&&/^[0-9a-f]{40}$/.test(source.head_sha),"Exact head SHA");
u.ok(source.workflow_path===".github/workflows/adaptive_ten_h7_lean001.yml","Exact Lean workflow");
const sourceCopy=Object.fromEntries(Object.entries(source));
return u.encoded({format:"ADAPTIVE-TEN-H7-LEAN-SOURCE-BINDING-V1",source:sourceCopy,authority:{bytes:32597,sha256:"c812d88e8fbc6429de597407969143ee0bd0da3dd48513c4d98dae2d963b09f3"},output:"exploration/recovered_second_frontier001/root_shared_early0_001/adaptive_ten_h7_lean001/runs/actions-"+source.run_id+"-"+source.run_attempt,source_outputs_read:false});
}
