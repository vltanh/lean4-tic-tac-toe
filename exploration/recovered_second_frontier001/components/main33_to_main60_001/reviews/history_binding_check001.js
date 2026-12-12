(function(codec,git){
"use strict";
const P="exploration/recovered_second_frontier001/components/main33_to_main60_001";
const check=(v,m)=>{if(!v)throw Error(m);};
const norm=v=>Array.isArray(v)?v.map(norm):v&&typeof v==="object"?Object.fromEntries(Object.keys(v).sort().map(k=>[k,norm(v[k])])):v;
const equal=(a,b)=>JSON.stringify(norm(a))===JSON.stringify(norm(b));
const part=p=>({bytes:p.bytes,sha256:p.sha256});
const pin=s=>({bytes:codec.utf8Bytes(s).length,sha256:codec.sha256Bytes(codec.utf8Bytes(s)),git_blob:git.gitBlob(s)});
const parse=JSON.parse;
return function(t){
 const a=parse(t.authority),old=parse(t.old_authority),d=parse(t.delta),proposal=parse(t.proposal);
 check(a.source_checkpoint==="12a41752e3cb5d1d96acf943a3686fe8bae5d62b","basis");
 check(a.prefix===P && a.bound===true && a.candidate_only===true && a.complete_source===false,"scope");
 const current={...Object.fromEntries(Object.entries(a.files).map(([n,p])=>[n,part(p)])),[P+"/authority.json"]:part(pin(t.authority))};
 const prior={...Object.fromEntries(Object.entries(old.files).map(([n,p])=>[n,part(p)])),[a.pool.authority]:part(pin(t.old_authority))};
 check(Object.keys(prior).length===130 && Object.keys(current).length===173,"static counts");
 for(const [n,p]of Object.entries(prior))check(equal(p,current[n]),"prior pin:"+n);
 check(a.existing_files.length===164 && a.new_files.length===8,"partition counts");
 check(equal(a.existing_files.slice().sort(),Object.keys(a.files).filter(n=>!a.new_files.includes(n)).sort()),"partition");
 for(const [name,text]of Object.entries(t.code))check(equal(pin(text),a.files[P+"/"+name]),"own:"+name);
 check(equal(pin(t.authority),proposal.authority)&&equal(pin(t.workflow),(({path,...p})=>p)(proposal.workflow)),"external pins");
 check(equal(proposal.code,Object.fromEntries(a.new_files.map(n=>[n,a.files[n]]))),"proposal code");
 check(equal(pin(t.old_driver),d.donor),"donor pin");
 let generated=t.old_driver;
 check(d.edits.length===17,"17 edits");
 for(const [i,e]of d.edits.entries()){
  check(typeof e.before==="string"&&e.before.length>0&&Number.isInteger(e.occurrences),"edit shape");
  check(generated.split(e.before).length-1===e.occurrences,"edit occurrences:"+i);
  generated=generated.split(e.before).join(e.after);
 }
 check(generated===t.code["driver.py"]&&equal(pin(generated),d.result),"full delta");
 const members=t.members;
 check(Object.keys(members).length===21,"accepted members");
 for(const [n,text]of Object.entries(members))check(equal(pin(text),a.files[a.pool.run_root+"/"+n]),"member:"+n);
 const r=parse(members["check001/report.json"]),seed=parse(members["seed.json"]),lease=parse(members["work/inputs.json"]),prep=parse(members["preparation.json"]);
 check(Object.keys(r.inputs).length===175&&equal(r.inputs,seed.inputs)&&equal(r.inputs,lease.inputs),"175 history");
 check(equal(prep.inputs,prior),"old preparation static");
 check(equal(a.positive_pieces.slice(0,14),old.positive_pieces)&&equal(seed.pieces.map(z=>z.path),old.positive_pieces),"ordered 14 prefix");
 check(a.positive_pieces[14]===a.pool.positive,"last piece");
 check(seed.original_records===43826&&r.new_originals===1859&&a.expected_rows===45685,"row counts");
 check(a.expected_positive_bytes===seed.positive_seed.bytes+pin(members["work/positive.jsonl"]).bytes&&a.expected_positive_bytes===18242818,"byte concat");
 check(equal(a.positive_checkpoints,old.positive_checkpoints),"old checkpoints");
 check(equal(a.expected_rebuild,{records:r.input_originals,covered:r.covered,retained_originals:r.retained_originals}),"measured baseline");
 for(const [k,name]of [["expected_selector","selector.bin"],["expected_retained","retained.json"],["expected_classification","classification.bin"]])check(equal(a[k],r.files[name]),"full array:"+name);
 check(equal(a.expected_remaining_by_flag,r.remaining_by_flag),"exact flags");
 const merged={...current};
 let overlap=0;
 for(const[n,p]of Object.entries(r.inputs)){if(merged[n]){check(equal(merged[n],p),"collision:"+n);overlap++;}merged[n]=p;}
 check(Object.keys(merged).length===216&&overlap===132,"base union");
 check(Object.keys(a.runtime_copies).length===5,"five runtime copies");
 const finalCount=Object.keys(merged).length+1+6+1;
 check(finalCount===224&&a.scope.prepared_inputs===224,"new bootstrap/copies/preparation");
 const cr=parse(t.catalog_report),ca=parse(t.catalog_authority),ci=parse(t.support_inputs),rr=parse(t.catalog_root_recovery);
 check(Object.keys(cr.inputs).length===5&&equal(cr.source_counts,[23586,2434]),"catalog source counts");
 for(const[n,p]of Object.entries(cr.inputs))check(equal(p,a.files[n]),"catalog input:"+n);
 for(const[n,p]of Object.entries(ca.files))check(equal(p,a.files[n]),"extractor authority:"+n);
 check(equal(cr.catalog,a.files[a.donor_catalog])&&equal(rr.files["catalog.json"],cr.catalog),"catalog identity");
 check(equal(ci.record,a.files[a.proposal_screen])&&equal(ci.inputs.catalog,cr.catalog),"screen identity");
 check(cr.ordered_rows_sha256===rr.ordered_rows_sha256&&cr.ordered_rows_sha256==="4039006263ed518b366c92e057832431ea3e2d926c43f72332d0d34016cf37f7","row hash");
 check(a.pool.run===49024954626&&a.pool.job===150795200511&&a.pool.head==="66acf82e78fc5e21da665c7fed861545e12162fb","accepted context");
 check(t.code["driver.py"].includes('"main33_to_main60_frozen008_bridge"')&&!t.code["driver.py"].includes('"main60_xy002_frozen008_bridge"'),"unique bridge");
 check(t.code["history.py"].includes('"main33_to_main60_accepted_xy002"')&&t.code["history.py"].includes('"main33_to_main60_history100"'),"unique history aliases");
 check(t.workflow.includes('fe5fad94d965f7b64f72f4726eb9fc629c7ba14ca2edba54f7bad8806c80bb71')&&t.workflow.includes(a.source_checkpoint),"workflow context");
 return {format:"MAIN33-TO-MAIN60-HISTORY-BINDING-CHECK-V1",verdict:"PASS",source_checkpoint:a.source_checkpoint,
  old_static:130,static:173,existing_basis:164,own_files:8,accepted_members:21,history:175,overlap:132,union:216,
  private_bootstrap:1,private_copies:6,preparation:1,prepared:224,driver_edits:17,original_pieces:15,
  baseline:{input_originals:45685,retained_originals:45490,covered:7153147,remaining:7087,quiet:3962,fours:3121,forks:4},
  catalog_rows:26020,catalog_inputs:5,all_new_own_pins:true,accepted_member_pins:true,
  native_execution:false,certificate_replay:false,bulk_catalog_or_journal_reexecution:false,refs_changed:false};
};
})
