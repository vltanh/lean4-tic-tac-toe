function buildH634Recovery(u,git,baseline,data){
"use strict";
const files={},ledger={format:"O30-H634-EXACT-RECOVERY-PORT-V1",baseline:"92c4ea5543d7471025d94bd135cd6339ea5a59c8",files:{}};
const pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
const Aold='{"bytes":233947,"sha256":"83f5205fc30d1f1d7f894fd23aedcdbe43015fd3d22a665bb99a004a9cea1f1d"}',Anew=JSON.stringify(u.rawMeta(u.bytes(data.authority)));
const refOld='{"expected_geometry":{"bytes":5875,"sha256":"09f159b589beb063011b46b096f71326963cb6ba8c6d758f7ca6e648e9e1da68"},"expected_interfaces":{"bytes":5265,"sha256":"d6073669721e91fe6703c1a77a6af8522f78229bd5c66b9b7faa014fc0ff04ac"},"expected_fixture_plan":{"bytes":7106,"sha256":"336d85a9799626e24aa925ef49c4cd71f76ac8d82037d2e2cc4a36c6218f4789"}}';
const refNew=JSON.stringify(Object.fromEntries(["expected_geometry","expected_interfaces","expected_fixture_plan"].map(k=>[k,u.rawMeta(u.bytes(data[k]))])));
const oldRoles='["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004","primary005","primary006","primary007"]',newRoles='["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004","primary005","primary006","primary007","primary008"]';
const oldRC='{direct:3276,primary:2006,alternate:16,finite26:4,finite22:0,finite4:2,narrow:0,primary002:460,primary004:48,primary005:0,primary006:6,primary007:58}',newRC='{direct:1754,primary:1554,alternate:2,finite26:4,finite22:0,finite4:0,narrow:0,primary002:428,primary004:60,primary005:0,primary006:6,primary007:0,primary008:34}';
for(const name of ["decode_log.js","check_manifest.js","stream_files.js","check_receipts.js","fixture_tools.js","actual_binding_tests.js"]){
 let s=baseline[name];u.ok(typeof s==="string","Baseline "+name);const edits=[];
 function edit(from,to,optional=false){const count=s.split(from).length-1;if(optional&&!count)return;u.ok(count>0,"Missing edit "+name+" "+from);s=s.split(from).join(to);edits.push({from,to,count});}
 for(const[from,to]of [["H652","H634"],["h652","h634"],["H6-52","H6-34"],["additional52","additional34"]])edit(from,to,true);
 edit(Aold,Anew,true);edit("6af29d302fb40f67370ad1f0604b65dd223b4096",u.parse(data.authority).basis,true);
 if(["check_receipts.js","fixture_tools.js"].includes(name)){
  edit(oldRoles,newRoles);edit(oldRC,newRC);
  edit("primary006:44,primary007:44}","primary006:44,primary007:44,primary008:44}",true);
  edit("primary006:150,primary007:36}","primary006:150,primary007:36,primary008:34}");
  edit("[[3276,2598,2]]","[[1754,2088]]");
  edit("6503","6521");
  for(const[a,b]of [
   ["runtime_H6_starts:52","runtime_H6_starts:34"],["runtime_X7_interfaces:5876","runtime_X7_interfaces:3842"],
   ["forced_counter_handoffs:2594","forced_counter_handoffs:2084"],["actual_counter_OWIN_samples:2594","actual_counter_OWIN_samples:2084"],
   ["reachable_finite_entries:6","reachable_finite_entries:4"],["ordinary_fixture_count:30","ordinary_fixture_count:24"],
   ["mutation_rejection_count:45","mutation_rejection_count:40"],["initial_handoffs_checked:30","initial_handoffs_checked:24"]])edit(a,b);
 }
 if(name==="check_receipts.js"){
  edit(refOld,refNew);
  edit("Completed twelve-child authority","Completed thirteen-child authority");edit("Twelve exact raw dependency records","Thirteen exact raw dependency records");edit("Twelve authority providers","Thirteen authority providers");
  edit("selected_H6_roots:52","selected_H6_roots:34");edit("Exact52 frame","Exact34 frame");
  edit("expected.runtime_H6_starts===52","expected.runtime_H6_starts===34");edit("expected.runtime_X7_interfaces===5876","expected.runtime_X7_interfaces===3842");
  edit('{"0":3276,"1":2598,"2":2}','{"0":1754,"1":2088}');
  edit("expected.runtime_batches.length===1&&expected.reachable_finite_entries.length===6&&plan.length===30","expected.runtime_batches.length===1&&expected.reachable_finite_entries.length===4&&plan.length===24");
  edit("Object.keys(childUnion).length===444","Object.keys(childUnion).length===468");
  edit("Object.keys(statics).length===468","Object.keys(statics).length===493");
  edit("Object.keys(initial).length===469","Object.keys(initial).length===494");
  edit("76da632dc6a4771819418242e26bcba9a0d862d5","7a708c8690bd02692afdc9919d5fb3e1862f0388");
  edit("e2576b21df77dacca21b363fd99b6974e1129b4960f36f035d4410d6ae36612d",u.sha(u.bytes(u.encoded([[1754,2088]]))));
  edit('depthTotals={"0":0,"1":0,"2":0}','depthTotals={"0":0,"1":0}');
  edit("plays.ordinary_fixture_count===30","plays.ordinary_fixture_count===24");edit("All6 exact reachable","All4 exact reachable");
  edit("fixtures.length===30","fixtures.length===24");edit("All30 ordinary","All24 ordinary");
  edit('{"finite4":[122063,124058]}',"{}");edit("Every reachable depth2 finite fixture","No reachable depth2 finite fixture");
  edit("guard.mutation_rejection_count===45","guard.mutation_rejection_count===40");
  edit("All nine actually reached guard roles","All eight actually reached guard roles");edit("All45 pre-public","All40 pre-public");
  for(const[a,b]of [
   ["Object.keys(receiptInputs).length===473","Object.keys(receiptInputs).length===498"],["Exact473 receipt","Exact498 receipt"],
   ["Object.keys(explicit).length===474","Object.keys(explicit).length===499"],["Exact474 explicit","Exact499 explicit"],
   ["Object.keys(defaults).length===475","Object.keys(defaults).length===500"],["Exact475 default","Exact500 default"],
   ["[469,473,474,475]","[494,498,499,500]"],["roots:52,interfaces:5876","roots:34,interfaces:3842"],
   ["finite_nodes:14,finite_callbacks:1538,finite_terminals:1530,finite_pure_terminals:666,finite_OWIN_terminals:864","finite_nodes:4,finite_callbacks:444,finite_terminals:444,finite_pure_terminals:444,finite_OWIN_terminals:0"],
   ["child_union_count:444,static_input_count:468,initial_input_count:469,receipt_input_count:473,explicit_input_count:474,default_input_count:475","child_union_count:468,static_input_count:493,initial_input_count:494,receipt_input_count:498,explicit_input_count:499,default_input_count:500"]])edit(a,b);
 }
 if(name==="fixture_tools.js")edit("initial_proof_inputs:469,receipt_proof_inputs:473,explicit_proof_inputs:474,default_proof_inputs:475","initial_proof_inputs:494,receipt_proof_inputs:498,explicit_proof_inputs:499,default_proof_inputs:500");
 if(name==="actual_binding_tests.js")edit("r.roots===52&&r.interfaces===5876&&r.default_input_count===475&&r.original_files===15","r.roots===34&&r.interfaces===3842&&r.default_input_count===500&&r.original_files===15");
 files[name]=s;ledger.files[name]={baseline:pin(baseline[name]),current:pin(s),edits,groups:edits.length,replacements:edits.reduce((n,e)=>n+e.count,0)};
}
ledger.groups=Object.values(ledger.files).reduce((n,f)=>n+f.groups,0);ledger.replacements=Object.values(ledger.files).reduce((n,f)=>n+f.replacements,0);
return{files,ledger};
}