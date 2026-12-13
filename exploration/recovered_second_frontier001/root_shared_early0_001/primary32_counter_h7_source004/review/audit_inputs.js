function auditPrimary004Inputs(u,git,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),meta=s=>u.rawMeta(u.bytes(s)),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...meta(s)});
const P="exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source004";
const C="exploration/recovered_second_frontier001/root_shared_early0_001/primary021_fresh_union001/candidates.json";
const FIXED={
 base_producer:"4d27dabffbe84a900b0c24eb44695d6340eab4c0",
 base_authority:"dd3ae8583140b73f03f3cd420fed35ce3fb7754e",
 authority:"84e553848f4f8e257d30302b742f3b95fb0411bf",
 candidates:"86af451160a73be27532afe64027027c2162d60c",
 domain:"d9d0bacc6759356dd166eeafe3698f4fc3b2d528",
 union_audit:"e04c2f2c7dda11ca7cf12491b5f6e95630a05b5b",
 bindings:"569d8e22ee097f294d2cb1f1a934b793ba984239",
 port:"a3cfd6da0e5e5e08724d3c83ba17fc26cbcff0d9",
 geometry:"20def01e310a5aff3fe19f0a6732c07dcebe3518",
 accepted_domain001:"f373699c68ff2fcad97b2907d5cfdc5d5ad67304",
 accepted_domain003:"59e0288aaf7b1469274b48c58f37b47e9f97b93b",
 expected_data:"de8f17b1a2c46aa2c266627ce902e3858753496c",
 phase_plan:"cf51603febaa11ff1e99e37ead9c7093edda4902"};
for(const[k,id]of Object.entries(FIXED))ok(pin(refs[k]).git_blob===id,"Frozen "+k);
const a=u.parse(refs.authority),base=u.parse(refs.base_authority),oldMap=u.parse(refs.base_producer),c=u.parse(refs.candidates),d=u.parse(refs.domain),audit=u.parse(refs.union_audit),port=u.parse(refs.port),plan=u.parse(refs.phase_plan);
const g=eval("("+refs.geometry+")")(),fields=["encoding","universe","bytes","sha256"];
const names=["__init__.py","domains.py","common.py","policy.py","source.py","assemble.py","source_check.cpp","selected_mask.hpp","verify.py","driver.py","delivery.py"],keys=v=>Object.keys(v).sort(),part=v=>({bytes:v.bytes,sha256:v.sha256});
eq(keys(a.code),names.map(n=>P+"/"+n).sort(),"Eleven code inputs");
eq(keys(a.runtime_inputs),keys(base.runtime_inputs),"Same eighteen public runtime inputs");
eq(keys(a.native_inputs),keys(base.native_inputs),"Same two native inputs");
eq(a.runtime_inputs,base.runtime_inputs,"Runtime values unchanged");
eq(a.native_inputs,base.native_inputs,"Native values unchanged");
ok(a.basis==="699c77506d2437713c6b3a61291c99ccec4dee97"&&a.basis_tree==="644c75f7ed269172588a7a9fbf327e851fc06e51","Archive basis");
ok(a.prefix===P&&a.candidate_input.path===C&&a.domain_input.path===P+"/selected_domain.json","Source004 paths");
eq(a.candidate_input,{path:C,...pin(refs.candidates)},"Candidate pin");
eq(a.domain_input,{path:P+"/selected_domain.json",...pin(refs.domain)},"Domain pin");
const existing={...a.runtime_inputs,...a.native_inputs},added={...a.code,[C]:pin(refs.candidates),[P+"/selected_domain.json"]:pin(refs.domain)};
eq(a.existing_files,existing,"Twenty existing inputs");eq(a.new_files,added,"Thirteen staged inputs");eq(a.files,{...existing,...added},"Thirty-three exact files");
eq(keys(refs.existing),keys(existing),"Actual existing raw roster");
for(const[p,v]of Object.entries(existing))eq(pin(refs.existing[p]),v,"Existing bytes "+p);
for(const n of names)eq(pin(refs.files[n]),a.code[P+"/"+n],"Current code "+n);
eq(a.expected_closures,{static:33,initial:34,prepared:38,receipt:45,explicit:46,default:47},"Exact closure");
ok(a.selected_positions===525&&a.expected_candidate_rows===424&&a.expected_retained_supports===418&&a.complete_export_files===28,"Scope totals");
for(const f of ["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[f]===false,"No global claim "+f);
ok(a.candidate_inputs_supply_no_validity===true,"Proposal boundary");
eq(a.absent_initializers,base.absent_initializers,"Absent-package guards unchanged");
eq(a.resource_plan,{...base.resource_plan,managed_phases:9,public_batches:4,runtime_batches:1},"Unchanged resource plan");
ok(a.candidate_origin.already_accepted_positions_excluded===59450&&a.candidate_origin.new020_positions===469&&a.candidate_origin.new021_positions===56,"Additive origin");
const previous={...refs.old_files,"workflow.yml":refs.old_workflow,"preoutput/derive_data.js":refs.old_derive},current={...refs.files,"workflow.yml":refs.workflow,"preoutput/derive_data.js":refs.derive_data};
const groupNames=[...names.filter(n=>n!=="selected_mask.hpp"),"workflow.yml","preoutput/derive_data.js"].sort();
eq(keys(port.files),groupNames,"Complete executable port roster");
let groups=0,replacements=0;
for(const[n,entry]of Object.entries(port.files)){
 const oldPath=n==="workflow.yml"?".github/workflows/primary32_counter_h7_source003.yml":oldMap.prefix+"/"+n;
 eq(pin(previous[n]),oldMap.files[oldPath],"Baseline raw "+n);eq(pin(previous[n]),entry.baseline,"Port old "+n);
 let raw=previous[n];
 for(const e of entry.edits){ok(typeof e.old==="string"&&e.old&&typeof e.new==="string"&&Number.isSafeInteger(e.count)&&e.count>0,"Edit shape");const count=raw.split(e.old).length-1;ok(count===e.count,"Exact occurrence "+n);raw=raw.split(e.old).join(e.new);groups++;replacements+=count;}
 ok(raw===current[n],"Entire port replay "+n);eq(pin(current[n]),entry.target,"Port target "+n);
}
ok(groups===74&&replacements===120&&port.total_groups===groups&&port.total_replacements===replacements,"74/120 edit totals");
eq(port.authority,pin(refs.authority),"Port authority");eq(port.candidate_input,pin(refs.candidates),"Port candidate");
for(const n of ["__init__.py","assemble.py","policy.py"])ok(refs.old_files[n]===refs.files[n],"Unchanged runtime "+n);
function section(s,a,b){const i=s.indexOf(a),j=s.indexOf(b,i+a.length);ok(i>=0&&j>i,"Section anchors");return s.slice(i,j);}
for(const[a0,b0]of [["def public_batch(","def runtime_batch("],["def runtime_batch(","def guards("],["def guards(","def check_loaded("],["def authenticated_public_phase(","def digest_rows("]])eq(section(refs.files["verify.py"],a0,b0),section(refs.old_files["verify.py"],a0,b0),"Unchanged gate "+a0);
eq(section(refs.files["source.py"],"    def _open(","    def completed_receipt("),section(refs.old_files["source.py"],"    def _open(","    def completed_receipt("),"Ordinary source methods unchanged");
eq(section(refs.files["driver.py"],"class Termination","def run("),section(refs.old_files["driver.py"],"class Termination","def run("),"Managed lifecycle unchanged");
const B=[0,1,60,120],O=[4,30,31,33,62,91],HB=[0,1,34,60,120],HO=[4,30,31,32,33,62,91];
const vars=g.B.filter(p=>!B.includes(p)&&!O.includes(p)),hvars=g.B.filter(p=>!HB.includes(p)&&!HO.includes(p));
const frame={name:"alternate30_h7",base_x:B,before_o:O,degree:3,variables:vars,raw:246905},child={name:"alternate30_counter32_h8",base_x:HB,before_o:HO,degree:3,variables:hvars,raw:234136};
eq(d.frame,frame,"Actual H7 frame");eq(d.child_frame,child,"Actual H8 frame");eq(c.frame,child,"Proposal frame");
ok(d.format==="PRIMARY32-525-COUNTER-DOMAIN-V1"&&d.candidate_domain_only===true&&d.complete_source===false,"Exact domain contract");
ok(c.format==="PRIMARY021-ADDITIVE-COLD-PROPOSALS-V1"&&c.candidate_only===true&&c.complete_source===false&&c.candidate_validity_inherited===false,"Cold proposal contract");
function mask(owner,key,n,count){const v=owner[key],raw=u.b64decode(v.base64);eq(keys(v),["base64","bytes","encoding",...(owner===d?["set_bits"]:[]),"sha256","universe"],"Mask keys");if(owner===d)ok(v.set_bits===count,"Declared bit count");ok(v.encoding==="LSB0-COLEX-BITSET-V1"&&v.universe===n&&v.bytes===Math.ceil(n/8),"Mask shape");u.checked(raw,v,Math.ceil(n/8));ok(u.b64encode(raw)===v.base64,"Canonical bitset");if(n%8)ok(raw.at(-1)>>(n%8)===0,"Zero padding");let bits=0;for(const b of raw)for(let k=0;k<8;k++)bits+=(b>>k)&1;ok(bits===count,"Mask count");return raw;}
const hm=mask(d,"H7_mask",246905,525),cm=mask(d,"H8_mask",234136,525),prior1=u.parse(refs.accepted_domain001),prior3=u.parse(refs.accepted_domain003);
const oldMasks=[[mask(prior1,"H7_mask",246905,53262),mask(prior1,"H8_mask",234136,53262)],[mask(prior3,"H7_mask",246905,6188),mask(prior3,"H8_mask",234136,6188)]];
for(let f=0;f<2;f++){const raw=f?cm:hm;for(let i=0;i<raw.length;i++){ok(!(raw[i]&oldMasks[0][f][i])&&!(raw[i]&oldMasks[1][f][i]),"No accepted-domain overlap");ok(!(oldMasks[0][f][i]&oldMasks[1][f][i]),"Accepted premises disjoint");}}
const hLines=[];for(let i=0;i<cm.length;i+=32)hLines.push(Array.from(cm.slice(i,i+32),v=>"0x"+v.toString(16).padStart(2,"0")).join(",")+(i+32<cm.length?",":""));
const header="// Exact selected H8 LSB0 colex mask. SHA256 "+d.H8_mask.sha256+"\n#pragma once\nstatic constexpr unsigned char selected_h8_mask["+cm.length+"]={\n"+hLines.join("\n")+"\n};\n";
ok(header===refs.files["selected_mask.hpp"],"Native literal regenerated");eq(pin(header),port.derived_header.target,"Header target pin");
const scope={frame,raw_positions:246905,selected_positions:525,selected_H7_mask:Object.fromEntries(fields.map(k=>[k,d.H7_mask[k]])),child_frame:child,selected_H8_mask:Object.fromEntries(fields.map(k=>[k,d.H8_mask[k]])),counter_O7:32,forced_X8:34,max_reply_remaining:1};
const stats={roots:525,callbacks:58275,counter_nodes:525,actual_OWIN_deviations:57750,pure_handoffs:525,max_remaining:1};
eq(a.scope,scope,"Full authority scope");eq(a.statistics,stats,"Full statistics");
ok(c.supports.length===424&&new Set(c.supports.map(u.encoded)).size===424,"424 distinct proposals");
const prep=c.supports.map(row=>{ok(Array.isArray(row)&&row.length===3,"Row");const[o,axis,m]=row;ok(Array.isArray(o)&&o.length===8&&o.every(p=>Number.isSafeInteger(p)&&p>=0&&p<125)&&u.same(o,g.sort([...new Set(o)])),"O cells");ok(Number.isSafeInteger(axis)&&axis>=0&&axis<3&&Array.isArray(m)&&m.length===5&&m.every(v=>Number.isSafeInteger(v)&&v>=0&&v<2**25),"Masks");const p=g.prepare(row,HB,HO);ok(p&&!g.won(o),"Current fixed support");return p;});
const rank=new Map(hvars.map((p,i)=>[p,i])),c2=n=>n*(n-1)/2,c3=n=>n*(n-1)*(n-2)/6;
const found=[],H7=[0,0,0,0,0],H8=[0,0,0,0,0];let queries=0,callbacks=0,owin=0,forced=0;
ok(!g.won(HO)&&g.won([...HO,34]),"Actual counter O line");
for(let k=2;k<115;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){
 const index=i+c2(j)+c3(k);if(!(hm[index>>3]&(1<<(index&7))))continue;
 const extra=[vars[i],vars[j],vars[k]],x=g.sort([...B,...extra]),xx=g.sort([...x,34]),r=extra.map(p=>rank.get(p)),hidx=r[0]+c2(r[1])+c3(r[2]);
 ok(r.every(Number.isSafeInteger)&&!!(cm[hidx>>3]&(1<<(hidx&7)))&&!x.some(p=>[32,34,90,...O].includes(p)),"Actual selected geometry");
 const h=g.status(x,O).live_max,z=g.status(xx,HO).live_max;ok(h<4&&z<4&&!g.won(x)&&!g.won(xx),"No prior X win");H7[h]++;H8[z]++;
 let token=0;for(let t=0;t<prep.length;t++){queries++;if(g.match(prep[t],xx)){token=t+1;break;}}ok(token>0,"First fitting proposal");
 const q=c.supports[token-1][0].filter(p=>!HO.includes(p));ok(q.length===1&&!xx.includes(q[0]),"Actual O8 reply");
 found.push({index,H8_index:hidx,token,reply:q[0]});
 for(const xp of g.B){if(x.includes(xp)||HO.includes(xp))continue;const after=[...x,xp];ok(!g.won(after),"X-before-O timing");callbacks++;if(xp===34){forced++;eq(g.sort(after),xx,"Forced child");}else{ok(!after.includes(34)&&g.won([...HO,34]),"Actual off-endpoint OWIN");owin++;}}
}
eq(found,u.parse(refs.bindings),"Exact independent first-fit selection");eq(found,audit.bindings,"Original matching audit selection");
const origins=g.sort([...new Set(found.map(v=>v.token))]);eq(origins,audit.candidate_tokens,"Retained origin tokens");
ok(origins.length===418&&found.length===525&&queries===116341&&callbacks===58275&&owin===57750&&forced===525,"Fresh census");
eq(H7,[0,8,427,90,0],"Fresh H7 histogram");eq(H8,[0,8,427,90,0],"Fresh H8 histogram");
eq(audit.H7_live_max,H7,"Audit H7");eq(audit.H8_live_max,H8,"Audit H8");
const phases=["assemble","native","public-000","public-001","public-002","public-003","runtime-000","guards","aggregate"],results=["native.json","public-000.json","public-001.json","public-002.json","public-003.json","runtime-000.json","guards.json"];
const outputs=[...new Set(["source.json","index.json","policies.jsonl","source.txt",...results,...phases.map(n=>n+".log"),"verified.json","performance.json","driver_report.json","termination_preflight.json","selection.json","assembly.json","default_contract.json"])].sort();
eq(plan.phase_names,phases,"Nine exact phases");eq(plan.required_results,results,"Seven result files");eq(plan.run_outputs,outputs,"27 run outputs");eq(plan.global_outputs,[P+"/complete.json"],"Default export");ok(plan.complete_export_files===28&&plan.phase_count===9,"Output count");
eq(plan.proof_input_counts,a.expected_closures,"Plan closure");eq(plan.scope,scope,"Plan scope");eq(plan.statistics,stats,"Plan statistics");
eq(plan.export_limits,{max_files:160,max_file_bytes:16777216,max_raw_bytes:33554432,max_objects:192,max_gzip_bytes:8388608,max_stdout_bytes:12582912},"Inherited transport caps");
const data=eval("("+refs.derive_data+")")(u,g,{authority:refs.authority,candidates:refs.candidates,domain:refs.domain,candidate_bindings:refs.bindings}),expected={...data};delete expected.files;delete expected.bindings;
ok(u.encoded(expected)===refs.expected_data,"Exact regenerated pre-output data");
return{format:"PRIMARY32-SOURCE004-INDEPENDENT-INPUT-AUDIT-V1",candidate_only:true,source_completion_accepted:false,Python_or_native_execution:false,public_local_games_checked:false,ordinary_opening_complete:false,concrete_Lean_instance:false,basis:a.basis,existing_basis_raw_files:20,static_inputs:33,code_inputs:11,exact_edit_groups:groups,exact_replacements:replacements,unchanged_code:["__init__.py","assemble.py","policy.py"],runtime_and_process_semantics_unchanged:true,mask_literal_rebuilt:true,selected_positions:525,raw_proposals:424,retained_supports:418,unused_rows:6,prior_accepted_positions_disjoint:59450,new020_positions:469,new021_positions:56,first_fit_matching_queries:queries,actual_selected_matchings_rechecked:525,H7_live_max:H7,H8_live_max:H8,ordinary_counter_callbacks:callbacks,actual_OWIN_deviations:owin,pure_handoffs:forced,phase_names:phases,complete_exports:28,closures:a.expected_closures,data:expected.data,fixture_count:expected.fixtures.length,public_batches:expected.public_batches.map(v=>v.tokens.length),runtime_batches:expected.runtime_batches.map(v=>v.source_replies),binding_sha256:expected.binding_sha256,authority:pin(refs.authority),candidate_domain:pin(refs.domain),candidate_input:pin(refs.candidates),port:pin(refs.port)};
}