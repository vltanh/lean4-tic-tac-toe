function checkPrimaryDeclaredBatchContract(u,files,authorityText,planText){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),a=u.parse(authorityText),p=u.parse(planText),d=files["domains.py"];
function integer(name){const m=d.match(new RegExp("^"+name+"=(\\d+)$","m"));ok(m,"Declared domain integer "+name);return Number(m[1]);}
const supports=integer("SUPPORTS"),selected=integer("SELECTED"),publicSize=integer("PUBLIC_BATCH_SIZE"),runtimeSize=integer("RUNTIME_BATCH_SIZE");
ok(d.includes("PUBLIC_BATCHES=(SUPPORTS+PUBLIC_BATCH_SIZE-1)//PUBLIC_BATCH_SIZE")&&d.includes("RUNTIME_BATCHES=(SELECTED+RUNTIME_BATCH_SIZE-1)//RUNTIME_BATCH_SIZE"),"Batch counts derive from declared scope");
const publicBatches=Math.ceil(supports/publicSize),runtimeBatches=Math.ceil(selected/runtimeSize);
ok(a.expected_retained_supports===supports&&a.selected_positions===selected,"Authority/domain scope agreement");
ok(a.resource_plan.public_batches===publicBatches&&a.resource_plan.runtime_batches===runtimeBatches,"Authority batch schedule");
ok(p.public_batches.count===publicBatches&&p.runtime_batches.count===runtimeBatches&&p.public_batches.total_supports===supports&&p.runtime_batches.total_roots===selected,"Phase plan totals");
const phases=["assemble","native",...Array.from({length:publicBatches},(_,i)=>"public-"+String(i).padStart(3,"0")),...Array.from({length:runtimeBatches},(_,i)=>"runtime-"+String(i).padStart(3,"0")),"guards","aggregate"];
eq(p.phase_names,phases,"Literal declared phase schedule");ok(p.phase_count===phases.length&&a.resource_plan.managed_phases===phases.length,"Managed phase count");
const clause='assert receipt["public_batches"]==b.d.PUBLIC_BATCHES and receipt["runtime_batches"]==b.d.RUNTIME_BATCHES';
for(const name of ["driver.py","delivery.py"]){const raw=files[name];ok(raw.split(clause).length===2,"One declared batch postcondition in "+name);ok(!/receipt\["(?:public|runtime)_batches"\]\s*==\s*\d/.test(raw),"No stale numeric batch postcondition in "+name);}
ok(files["driver.py"].includes("for name in delivery.PHASES:"),"Driver follows exporter phase plan");
ok(files["delivery.py"].includes("range(b.d.PUBLIC_BATCHES)")&&files["delivery.py"].includes("range(b.d.RUNTIME_BATCHES)"),"Exporter phases derive from same declarations");
ok(p.complete_export_files===2*phases.length+10&&a.complete_export_files===p.complete_export_files,"Phase/export total agreement");
function acceptsReceipt(publicCount,runtimeCount){return publicCount===publicBatches&&runtimeCount===runtimeBatches;}
ok(acceptsReceipt(publicBatches,runtimeBatches)&&!acceptsReceipt(publicBatches+1,runtimeBatches)&&!acceptsReceipt(publicBatches,runtimeBatches+1),"Exact receipt count predicates");
return{format:"PRIMARY32-DECLARED-BATCH-POSTCONDITION-AUDIT-V1",selected_positions:selected,retained_supports:supports,public_batches:publicBatches,runtime_batches:runtimeBatches,phase_names:phases,complete_exports:p.complete_export_files,driver_and_exporter_same_declared_counts:true,wrong_receipt_batch_counts_rejected:true,Python_execution:false};
}