function checkOrdinary633Recovery(bundle,manifest,early,mid,legacy,codec) {
 const prefix="exploration/recovered_second_frontier001/components/";
 const fourthPath=prefix+"remaining_fourth124_001/controller_proof/verified.json",thirdPath=prefix+"third_1_33_63_001/verified.json";
 const run=prefix+"third_1_33_63_001/launch001/runs/actions-48993644807-1/";
 const expectedPaths=[fourthPath,thirdPath,fourthPath.replace("verified.json","metrics.json"),thirdPath.replace("verified.json","metrics.json"),...["authority.json","fourth_default.json","third_default.json","status.json"].map(n=>run+n)].sort();
 const normal=v=>v&&typeof v==="object"?Array.isArray(v)?v.map(normal):Object.fromEntries(Object.entries(v).sort(([a],[b])=>a.localeCompare(b)).map(([k,x])=>[k,normal(x)])):v;
 const eq=(a,b)=>JSON.stringify(normal(a))===JSON.stringify(normal(b));
 const pin=p=>({bytes:p.bytes,sha256:p.sha256});
 const read=p=>JSON.parse(bundle.value.files[p].content);
 function merge(...maps){const result={};for(const m of maps)for(const[k,v]of Object.entries(m)){if(result[k]&&!eq(result[k],pin(v)))throw Error("Pin conflict "+k);result[k]=pin(v);}return result;}
 if(bundle.value.head!=="27b2c55011e3d48eb068f68ffb324b15ceb2776c"||bundle.value.source_base_commit!=="8e9073672524de89a4c22fb476fe735c5d991940"||!eq(Object.keys(bundle.value.files).sort(),expectedPaths))throw Error("Envelope source/output set");
 if(!eq(bundle.value.manifest,{bytes:6582,sha256:"6dce68b314c22ede755dd40ef69d06b5a27d98e27495df5107a816dfdf864544"}))throw Error("Manifest authority");
 for(const k of ["complete_second_claimed","concrete_Lean_instance_claimed","empty_board_claimed","first_class_claimed","source_archives_replayed"])if(bundle.value[k]!==false)throw Error("Scope "+k);
 const status=read(run+"status.json");if(status.failed||!status.ordinary_fourth_complete||!status.ordinary_third_complete||!eq(status.phases,["fourth_full","fourth_default","third_full","third_default"])||!eq(status,bundle.value.status))throw Error("All phases");
 const fourth=read(fourthPath),third=read(thirdPath),authority=read(run+"authority.json");
 const oldpins=Object.fromEntries(Object.entries(legacy.proof_inputs).map(([n,p])=>["ordinary-5x5x5/"+n,p]));
 const initial=merge(oldpins,early.proof_inputs,mid.proof_inputs,Object.fromEntries(Object.entries(manifest.premise_receipts).map(([k,p])=>[p.path,pin(p)])));
 if(Object.keys(initial).length!==976||!eq(authority.initial_inputs,initial)||!eq(authority.files,manifest.files)||authority.head!==bundle.value.head)throw Error("Initial authority");
 const own=stage=>Object.fromEntries(manifest.core_files[stage].map(n=>[n,pin(manifest.files[n])]));
 const fourthPins=merge(own("fourth"),oldpins,early.proof_inputs,{[manifest.premise_receipts.early120.path]:pin(manifest.premise_receipts.early120)});
 const thirdPins=merge(own("third"),fourthPins,{[fourthPath]:pin(bundle.value.files[fourthPath])},mid.proof_inputs,{[manifest.premise_receipts.midpoint117.path]:pin(manifest.premise_receipts.midpoint117)});
 if(Object.keys(fourthPins).length!==936||!eq(fourth.proof_inputs,fourthPins)||Object.keys(thirdPins).length!==988||!eq(third.proof_inputs,thirdPins))throw Error("Full proof input closures");
 for(const[stage,path,report,pins,count]of [["fourth",fourthPath,fourth,fourthPins,117],["third",thirdPath,third,thirdPins,119]]){
  if(!report["complete_ordinary_"+stage]||!report.runtime_restored||!report.all_ordered_interfaces_bound||report.complete_second_claimed!==false||report.first_class_claimed!==false||report.empty_board_claimed!==false||report.concrete_Lean_instance_claimed!==false||report.source_archives_replayed_here!==false)throw Error("Ordinary scope");
  if(report.loaded_repository_python_modules.some(n=>!pins[n]))throw Error("Loaded proof inputs");
  const def=read(run+stage+"_default.json"),expected=merge(pins,{[path]:pin(bundle.value.files[path])}),validation=merge(expected,{[manifest.package+"/default_check.py"]:pin(manifest.files[manifest.package+"/default_check.py"])});
  if(!def.complete_default_contract||!def.runtime_restored||def.first_callbacks!==count||!eq(def.proof_inputs,expected)||!eq(def.validation_inputs,validation)||!eq(def.receipt,pin(bundle.value.files[path]))||def.loaded_repository_python_modules.some(n=>!validation[n]))throw Error("Fresh default closure");
  const completion={receipt:pin(bundle.value.files[path]),default:pin(bundle.value.files[run+stage+"_default.json"]),proof_input_count:Object.keys(pins).length,default_input_count:Object.keys(expected).length};
  if(!eq(bundle.value.complete[stage],completion)||!eq(status[stage],completion))throw Error("Completion pins");
 }
 const board=Array.from({length:125},(_,i)=>i),base=[1,33,63],before=[0,31,62];
 const legal=(x,o)=>board.filter(i=>!x.includes(i)&&!o.includes(i));
 let roots=0,fifths=0,wins=0,mids=0,remaining=0;const multiplicities=new Map();
 for(const x4 of legal(base,before)){
  roots++;const x=[...base,x4],o=[...before,x4===124?93:124];
  for(const x5 of legal(x,o)){
   fifths++;
   if(x4===124){remaining++;continue;}
   if(!x.includes(93)&&x5!==93){if(![...o,93].every(i=>[0,31,62,93,124].includes(i)))throw Error("Actual O win line");wins++;}
   else {mids++;const extra=x4===93?x5:x4;if(!eq([...x,x5].sort((a,b)=>a-b),[...base,93,extra].sort((a,b)=>a-b)))throw Error("Exact midpoint board");multiplicities.set(extra,(multiplicities.get(extra)||0)+1);}
  }
 }
 if(roots!==119||fifths!==13923||wins!==13572||mids!==234||remaining!==117||multiplicities.size!==117||[...multiplicities.values()].some(n=>n!==2))throw Error("Independent third census");
 for(const[k,v]of Object.entries({fourth_roots:roots,fifth_histories:fifths,actual_O5_wins:wins,midpoint_fifth_bindings:mids,remaining_fifth_bindings:remaining}))if(third[k]!==v)throw Error("Third count "+k);
 if(fourth.fifth_roots!==117||fourth.sixth_histories!==13455||fourth.seventh_histories!==1520415||fourth.actual_setup_H7_callbacks!==753710||fourth.actual_legacy_H7_callbacks!==25990||fourth.ordinary_fullplays.length!==11||third.ordinary_fullplays.length!==9)throw Error("Fourth/fullplay census");
 return {complete_ordinary_fourth:true,complete_ordinary_third:true,fourth_proof_inputs:936,fourth_default_inputs:937,third_proof_inputs:988,third_default_inputs:989,initial_pins:976,independent_third_census:{roots,fifths,wins,midpoint:mids,remaining,midpoint_multiplicity:2},fourth_runtime_binding:fourth.runtime_binding_sha256,third_runtime_binding:third.runtime_binding_sha256,fullplays:{fourth:11,third:9},new_concrete_lean_theorem:false,whole_game_solved:false};
}
