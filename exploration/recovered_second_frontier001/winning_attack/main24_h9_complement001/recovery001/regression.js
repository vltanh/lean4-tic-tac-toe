async function regressionMain24H9Recovery(input){
 "use strict";
 const {codec,helpers}=input,u=eval("("+input.commonText+")")(codec,helpers);
 const check=eval("("+input.checkerText+")"),decode=eval("("+input.decoderText+")"),make=eval("("+input.fixtureText+")");
 const f=make({authorityText:input.authorityText,seedText:input.seedText,workflowText:input.workflowText},u),results=[];
 const base=f.bundle,opt=f.options;
 const clone=v=>u.parse(JSON.stringify(v)),enc=f.enc;
 function copied(){return{...base,header:{...base.header},value:{...base.value,files:{...base.value.files}}};}
 function api(b){
  const read=n=>u.parse(u.plain(b.value.files[n]));
  const raw=(n,s)=>{const bytes=u.bytes(s);b.value.files[n]={encoding:"base64",content:u.b64encode(bytes),...u.rawMeta(bytes)};};
  const write=(n,v)=>raw(n,enc(v));
  const change=(n,fn)=>{const v=read(n);fn(v);write(n,v);};
  const journal=(n,fn,rechain=true)=>{const rows=u.plain(b.value.files[n]).trimEnd().split("\n").filter(Boolean).map(x=>u.parse(x));fn(rows);
   let previous="0".repeat(64),text="";for(const row of rows){if(rechain)row.previous_sha256=previous;const line=enc(row);text+=line;previous=u.sha(u.bytes(line));}raw(n,text);};
  return{read,raw,write,change,journal};
 }
 const mutations=[
  ["wrong observed head",(b,o)=>{o.job={...o.job,head_sha:"0".repeat(40)};}],
  ["wrong workflow pin",(b,o)=>{o.launch={...o.launch,workflow:{...o.launch.workflow,sha256:"0".repeat(64)}};}],
  ["wrong output path",b=>{b.value.output+="-other";}],
  ["static input removed",b=>{b.value.inputs={...b.value.inputs};delete b.value.inputs[Object.keys(b.value.inputs)[0]];}],
  ["exported seed changed",(b,o,a)=>{a.raw("seed.json",o.seedText+" ");}],
  ["obligation alias removed",(b,o,a)=>a.change("obligations.json",v=>{v.posts[Object.keys(v.posts)[0]].bindings.pop();})],
  ["preflight terminal digest",(b,o,a)=>a.change("preflight.json",v=>{v.terminal_signature_sha256="0".repeat(64);})],
  ["prepared closure removed",(b,o,a)=>a.change("preparation_manifest.json",v=>{delete v.inputs[Object.keys(v.inputs)[0]];})],
  ["lease closure removed",(b,o,a)=>a.change("inputs.json",v=>{delete v.inputs[Object.keys(v.inputs)[0]];})],
  ["active journal torn",(b,o,a)=>{const v=u.plain(b.value.files["positive.jsonl"]);a.raw("positive.jsonl",v.slice(0,-1));}],
  ["positive chain sequence",(b,o,a)=>a.journal("positive.jsonl",v=>{v.at(-1).sequence=0;})],
  ["positive aliases removed",(b,o,a)=>a.journal("positive.jsonl",v=>{v.at(-1).aliases.pop();})],
  ["positive actual board",(b,o,a)=>a.journal("positive.jsonl",v=>{v.at(-1).actual_o[0]=2;})],
  ["unchanged donor certificate",(b,o,a)=>a.journal("positive.jsonl",v=>{v[0].certificate[1][0]^=1;})],
  ["shadow exact final O set",(b,o,a)=>a.journal("positive.jsonl",v=>{v.at(-1).origin.final_virtual_o[0]=2;})],
  ["shadow token identity",(b,o,a)=>a.journal("positive.jsonl",v=>{v.at(-1).origin.shadow_token=0;})],
  ["old payload changed",(b,o,a)=>a.change("candidate.json",v=>{const n=v.entries[v.target_indices[0]].node;const p=Object.keys(n.book).find(k=>Array.isArray(n.book[k][1]));n.book[p][1][1][0]^=1;})],
  ["H9 child silently removed",(b,o,a)=>a.change("candidate.json",v=>{for(const e of Object.values(v.entries)){const z=Object.values(e.node.book).find(z=>!Array.isArray(z[1]));if(z){delete z[1].book[Object.keys(z[1].book)[0]];break;}}})],
  ["finite board rebound",(b,o,a)=>a.change("candidate.json",v=>{for(const e of Object.values(v.entries)){const z=Object.values(e.node.book).find(z=>!Array.isArray(z[1]));if(z){z[1].x[0]=2;break;}}})],
  ["false missing list",(b,o,a)=>a.change("missing.json",v=>{v.remaining_H8_bindings=1;})],
  ["cold subset changed",(b,o,a)=>a.change("verified.json",v=>{v.complete_indices.pop();})],
  ["cold terminal digest",(b,o,a)=>a.change("verified.json",v=>{v.terminal_signature_sha256="0".repeat(64);})],
  ["all-known digest",(b,o,a)=>a.change("verified.json",v=>{v.all_known_terminal_signature_sha256="0".repeat(64);})],
  ["finite callback omitted",(b,o,a)=>a.change("verified.json",v=>{v.actual_callbacks--;} )],
  ["cold closure removed",(b,o,a)=>a.change("verified.json",v=>{delete v.proof_inputs[Object.keys(v.proof_inputs)[0]];})],
  ["unbound loaded module",(b,o,a)=>a.change("verified.json",v=>{v.loaded_repository_python.push("unbound.py");v.loaded_repository_python.sort();})],
  ["H10 allowance",(b,o,a)=>a.change("verified.json",v=>{v.new_H10_expansion=true;})],
  ["whole source overclaim",(b,o,a)=>a.change("verified.json",v=>{v.whole_main24_complete=true;})],
  ["pure fixture count",(b,o,a)=>a.change("verified.json",v=>{v.pure_continuation_fixtures[0].continued_pure_checks++;})],
  ["actual terminal mismatch",(b,o,a)=>a.change("verified.json",v=>{const z=v.pure_continuation_fixtures[0];z.actual_outcome=z.actual_outcome==="DRAW"?"OWIN":"DRAW";})],
  ["unknown proof accepted as success",(b,o)=>{delete b.value.files["verified.json"];b.value.cold_checked_indices=[];b.header.cold_checked_roots=0;o.requireCold=false;o.job={...o.job,conclusion:"success"};}],
 ];
 const baseline=check(base,opt,codec,helpers,u);
 u.ok(baseline.all_33_parents_cold_complete&&baseline.cold_terminal_occurrences===8847&&baseline.cold_callbacks===8895,"Synthetic recursive baseline");
 results.push({name:"synthetic complete structure",accepted:true,synthetic_only:true});
 for(const[name,mutate]of mutations){
  const b=copied(),o={...opt,job:{...opt.job},run:{...opt.run},launch:{...opt.launch}},a=api(b);mutate(b,o,a);
  let reason=null;try{check(b,o,codec,helpers,u);}catch(error){reason=String(error.message||error);}
  u.ok(reason,"Mutation accepted: "+name);results.push({name,rejected:true,reason});
  if(input.checkpoint)await input.checkpoint(results);
 }
 {
  const b=copied();delete b.value.files["verified.json"];b.value.cold_checked_indices=[];b.header.cold_checked_roots=0;
  const r=check(b,{...opt,requireCold:false},codec,helpers,u);u.ok(r.coherent_candidate&&!r.cold_receipt_structurally_valid&&r.completed_subset.length===0,"No receipt means no cold claim");
  results.push({name:"complete candidate without cold receipt",accepted:true,cold:false});
 }
 {
  const b=copied();delete b.value.files["verified.json"];delete b.value.files["report.json"];b.value.cold_checked_indices=[];b.header.cold_checked_roots=0;
  const r=check(b,{...opt,requireCold:false,allowIncoherentPartial:true},codec,helpers,u);u.ok(!r.coherent_candidate&&!r.cold_receipt_structurally_valid&&r.unvalidated_outputs_preserved,"Interrupted snapshot preserved");
  results.push({name:"incoherent interrupted snapshot retained",accepted:true,cold:false});
 }
 {
  const b=copied();b.value.files={"failure.txt":{encoding:"base64",content:u.b64encode(u.bytes("Synthetic failure\n")),...u.rawMeta(u.bytes("Synthetic failure\n"))}};
  b.value.candidate_subset_complete=false;b.value.cold_checked_indices=[];b.header.cold_checked_roots=0;
  const r=check(b,{...opt,requireCold:false},codec,helpers,u);u.ok(!r.coherent_candidate&&!r.cold_receipt_structurally_valid,"Early failure preserved");
  results.push({name:"pre-candidate failure retained",accepted:true,cold:false});
 }
 return{format:"MAIN24-H9-RECOVERY-STRUCTURAL-REGRESSION-V1",synthetic_only:true,zero_masks_never_checked_or_claimed_valid:true,
  native_or_certificate_replay:false,baseline:{parents:33,terminals:8847,callbacks:8895,finite_nodes:81},
  negative_cases:mutations.length,positive_cases:4,results};
}