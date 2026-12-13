function auditPrimary006Inputs(u,git,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),meta=s=>u.rawMeta(u.bytes(s)),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...meta(s)});
const P="exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source006";
const C="exploration/recovered_second_frontier001/root_shared_early0_001/primary023_fresh_union001/candidates.json";
const FIXED={"base_producer":{"git_blob":"6f48745b2e540c20409c0f8d81dddbbb3793b640","bytes":8287,"sha256":"78c2078e4f9da21fedb729e9cfa5a9de39be8f5924f5e890ba325ffe58ce2b3c"},"base_authority":{"git_blob":"b6a70ca6eb951d5559751f38239ca401f98142d2","bytes":26419,"sha256":"fe6ebcf29e82ee90764987d070e525fb60355921b95c9cef828d23ae55ab0158"},"authority":{"git_blob":"6c78f9aba4b37a6461a112e8a37eb69280025fd2","bytes":27084,"sha256":"8749eda3730737c0c5b5f2f08e5dd899ced3a0b91281e90e625098a3eeb19ff7"},"candidates":{"git_blob":"a8aa912f1d4ab69b8a61bf9e6f6a1ed8c388b6c5","bytes":15675,"sha256":"31040c143023864fd01b981daf6bafd0200ecdbca0a4069721ee875acca8ec86"},"domain":{"git_blob":"7a1a6a84f3347f1aabd65aaa6bc0332873cce258","bytes":81983,"sha256":"501fe980b4f31f010055ba4aa031e91667e6f18627ba7e448a1b9cfea2a91906"},"union_audit":{"git_blob":"dbbc7263f1155e2232f495ce089ffa01d7e8844a","bytes":62234,"sha256":"5cdc8be717d3bb93609422b289f2bc50a442ef28fbfcedf73287957b1efbd2a7"},"bindings":{"git_blob":"0984898e696ece3d81e67998db19c276aa87f109","bytes":8457,"sha256":"b2b2c012b6993a59a31caf9049f184e548d12bcd297fa15c82b42ee332cbc6e8"},"port":{"git_blob":"fc355dd09c34f7e70c454159323bb2ad9d75b4d2","bytes":12090,"sha256":"723ea898fe035e7c8ecb9e6bc591eef516ce0667dddaa0a819274edb54c33968"},"geometry":{"git_blob":"20def01e310a5aff3fe19f0a6732c07dcebe3518","bytes":2873,"sha256":"860bf98147905a132dfac6be2535e83ade18b94f824f20bbdd16da0222107614"},"accepted_domain001":{"git_blob":"f373699c68ff2fcad97b2907d5cfdc5d5ad67304","bytes":81979,"sha256":"5379081c45b52439060ec5d4a74ad4a5d1b0eca5ba96065f5d2428827247de52"},"accepted_domain003":{"git_blob":"59e0288aaf7b1469274b48c58f37b47e9f97b93b","bytes":81968,"sha256":"cdf05075949a9a7382ad1827a9e05ac06de7ba162d264a6b87744e9523aebaee"},"accepted_domain004":{"git_blob":"d9d0bacc6759356dd166eeafe3698f4fc3b2d528","bytes":81985,"sha256":"d29e3c51760e72aba2a33b2c3a9779418a5340338ec63a592e9d8d3b9ac4e789"},"pending_domain005":{"git_blob":"dd133401b7b7a498439f41b0e9a19db90a491a61","bytes":81976,"sha256":"26dae3b4427f782782c0df2c65efd1e34cec11e371260ec66eb40ae574dc0512"},"original023":{"git_blob":"da2a4a8589bde4fd19be607fe0ac4830daa03c71","bytes":48952,"sha256":"89763b6e1fb801939bdae9ec97c4b703ee673c05c16a6edb43d48bb7183aee21"},"recovery023":{"git_blob":"4f894ab786a05a15a3a48c59c02539fa3b08774b","bytes":6073,"sha256":"38cd4f01e71d80cd32195f59f333757b7a048304d2843108abc2e95c5ca9dac7"},"binding023":{"git_blob":"b7f27eb6d6e3aca03085e108b15254865eaf6e8b","bytes":475,"sha256":"4980399db7e5031d517b592dda1f9e5a8e1fbdb7ba2f73e377e2ec264aacc3a3"},"local":{"git_blob":"34d8b8c2ff7754c601af9318363f8c454bf60b9f","bytes":1912,"sha256":"05cd0abd7a2850aabd190dce17c5fdc08bb67e7cfed5f91732577bd03464bf5d"},"expected_data":{"git_blob":"88d8b4599f27ffdfcf9c600500b682677eefa9d1","bytes":18692,"sha256":"5103b07b57067cddcfadda60d88367f9a072c5ef4c71909cb0384568604fe960"},"phase_plan":{"git_blob":"8c26a6d36eae1bedab051e1a586ce5c0bb01ffe7","bytes":3633,"sha256":"2a20175a8eb56545a29649950097157d71dd442b5ca013d2e27d68d4dbbeb40e"},"derive_data":{"git_blob":"c9bc11aef8d7225350a1c61fbc436c42252d020b","bytes":7943,"sha256":"b2063f729381dc95e324053c95714591c64dc190badf26bd054aaec3b38f2fcb"},"old_derive":{"git_blob":"ad77bace1e6f654e59d0f6e856d7b5c80e3c3c61","bytes":7923,"sha256":"8dfb41c0c40db1126a3044bd5a0bb7c9b70b6b0a0c6e0a1b2cd819a841c5dfab"},"workflow":{"git_blob":"d10e9dfe51e24c5a8b17f557c036fef975b4e272","bytes":8801,"sha256":"5e33d9198d511200f40c13a4a0741d363ba61e2f49defcb7674976199977ec88"},"old_workflow":{"git_blob":"1fd91040cca5d296e5c475aa9656dc675b2a39fb","bytes":8786,"sha256":"facfd629ea4cef72610bcce0becc4a2dc1b835e5cc5dd4c233cd0dbc1b089280"},"batch_contract":{"git_blob":"2e6192bb3eff50dac126d4d10cc363486d2b9a27","bytes":3054,"sha256":"c3941089b2f800cb7715dd3e4e23b6fecf4548b3b138222870f1b6649bd3eb5d"}};
for(const[k,p]of Object.entries(FIXED))eq(pin(refs[k]),p,"Frozen "+k);
const a=u.parse(refs.authority),base=u.parse(refs.base_authority),oldMap=u.parse(refs.base_producer),c=u.parse(refs.candidates),d=u.parse(refs.domain),audit=u.parse(refs.union_audit),port=u.parse(refs.port),plan=u.parse(refs.phase_plan);
const oldMapFiles=Object.fromEntries(oldMap.files.map(v=>[v.path,{git_blob:v.git_blob,bytes:v.bytes,sha256:v.sha256}]));
const g=eval("("+refs.geometry+")")(),fields=["encoding","universe","bytes","sha256"];
const names=["__init__.py","domains.py","common.py","policy.py","source.py","assemble.py","source_check.cpp","selected_mask.hpp","verify.py","driver.py","delivery.py"],keys=v=>Object.keys(v).sort(),part=v=>({bytes:v.bytes,sha256:v.sha256});
eq(keys(a.code),names.map(n=>P+"/"+n).sort(),"Eleven code inputs");
eq(keys(a.runtime_inputs),keys(base.runtime_inputs),"Same eighteen public runtime inputs");
eq(keys(a.native_inputs),keys(base.native_inputs),"Same two native inputs");
eq(a.runtime_inputs,base.runtime_inputs,"Runtime values unchanged");
eq(a.native_inputs,base.native_inputs,"Native values unchanged");
ok(a.basis==="ebfca803faef973ffa1a30e4273dc48b1295e8e4"&&a.basis_tree==="b9226580312785af0bd73d99224c0531b2cf6e41","Archive basis");
ok(a.prefix===P&&a.candidate_input.path===C&&a.domain_input.path===P+"/selected_domain.json","Source006 paths");
eq(a.candidate_input,{path:C,...pin(refs.candidates)},"Candidate pin");
eq(a.domain_input,{path:P+"/selected_domain.json",...pin(refs.domain)},"Domain pin");
const existing={...a.runtime_inputs,...a.native_inputs},added={...a.code,[C]:pin(refs.candidates),[P+"/selected_domain.json"]:pin(refs.domain)};
eq(a.existing_files,existing,"Twenty existing inputs");eq(a.new_files,added,"Thirteen staged inputs");eq(a.files,{...existing,...added},"Thirty-three exact files");
eq(keys(refs.existing),keys(existing),"Actual existing raw roster");
for(const[p,v]of Object.entries(existing))eq(pin(refs.existing[p]),v,"Existing bytes "+p);
for(const n of names)eq(pin(refs.files[n]),a.code[P+"/"+n],"Current code "+n);
eq(a.expected_closures,{static:33,initial:34,prepared:38,receipt:42,explicit:43,default:44},"Exact closure");
ok(a.selected_positions===150&&a.expected_candidate_rows===116&&a.expected_retained_supports===116&&a.complete_export_files===22,"Scope totals");
for(const f of ["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[f]===false,"No global claim "+f);
ok(a.candidate_inputs_supply_no_validity===true,"Proposal boundary");
eq(a.absent_initializers,base.absent_initializers,"Absent-package guards unchanged");
ok(refs.workflow.includes('spec["selected_positions"]==150 and spec["expected_candidate_rows"]==116')&&refs.workflow.includes('spec["expected_retained_supports"]==116'),"Workflow scope agrees with authority");
ok(refs.workflow.includes('{"static":33,"initial":34,"prepared":38,"receipt":42,"explicit":43,"default":44}')&&refs.workflow.includes('AUTHORITY_SHA256: '+meta(refs.authority).sha256)&&refs.workflow.includes(a.basis),"Workflow authority and closure");

eq(a.resource_plan,{...base.resource_plan,managed_phases:6,public_batches:1,runtime_batches:1},"Unchanged resource plan");
ok(a.candidate_origin.already_accepted_positions_excluded===59975&&a.candidate_origin.new023_positions===150,"Additive origin");
const previous={...refs.old_files,"workflow.yml":refs.old_workflow,"preoutput/derive_data.js":refs.old_derive},current={...refs.files,"workflow.yml":refs.workflow,"preoutput/derive_data.js":refs.derive_data};
const groupNames=[...names.filter(n=>n!=="selected_mask.hpp"),"workflow.yml","preoutput/derive_data.js"].sort();
eq(keys(port.files),groupNames,"Complete executable port roster");
let groups=0,replacements=0;
for(const[n,entry]of Object.entries(port.files)){
 const oldPath=n==="workflow.yml"?".github/workflows/primary32_counter_h7_source005.yml":oldMap.prefix+"/"+n;
 eq(pin(previous[n]),oldMapFiles[oldPath],"Baseline raw "+n);eq(pin(previous[n]),entry.baseline,"Port old "+n);
 let raw=previous[n];
 for(const e of entry.edits){ok(typeof e.old==="string"&&e.old&&typeof e.new==="string"&&Number.isSafeInteger(e.count)&&e.count>0,"Edit shape");const count=raw.split(e.old).length-1;ok(count===e.count,"Exact occurrence "+n);raw=raw.split(e.old).join(e.new);groups++;replacements+=count;}
 ok(raw===current[n],"Entire port replay "+n);eq(pin(current[n]),entry.target,"Port target "+n);
}
ok(groups===60&&replacements===89&&port.total_groups===groups&&port.total_replacements===replacements,"60/89 edit totals");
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
ok(d.format==="PRIMARY32-150-COUNTER-DOMAIN-V1"&&d.candidate_domain_only===true&&d.complete_source===false,"Exact domain contract");
ok(c.format==="PRIMARY023-ADDITIVE-COLD-PROPOSALS-V1"&&c.candidate_only===true&&c.complete_source===false&&c.candidate_validity_inherited===false,"Cold proposal contract");
function mask(owner,key,n,count){const v=owner[key],raw=u.b64decode(v.base64);eq(keys(v),["base64","bytes","encoding",...(Object.hasOwn(v,"set_bits")?["set_bits"]:[]),"sha256","universe"],"Mask keys");if(Object.hasOwn(v,"set_bits"))ok(v.set_bits===count,"Declared bit count");ok(v.encoding==="LSB0-COLEX-BITSET-V1"&&v.universe===n&&v.bytes===Math.ceil(n/8),"Mask shape");u.checked(raw,v,Math.ceil(n/8));ok(u.b64encode(raw)===v.base64,"Canonical bitset");if(n%8)ok(raw.at(-1)>>(n%8)===0,"Zero padding");let bits=0;for(const b of raw)for(let k=0;k<8;k++)bits+=(b>>k)&1;ok(bits===count,"Mask count");return raw;}
const hm=mask(d,"H7_mask",246905,150),cm=mask(d,"H8_mask",234136,150);
const oldMasks=[["accepted_domain001",53262],["accepted_domain003",6188],["accepted_domain004",525]].map(([k,n])=>{const v=u.parse(refs[k]);return[mask(v,"H7_mask",246905,n),mask(v,"H8_mask",234136,n)];});
const pending=u.parse(refs.pending_domain005),pendingMasks=[mask(pending,"H7_mask",246905,30),mask(pending,"H8_mask",234136,30)];
ok(a.candidate_origin.separate_source005_positions_excluded===30&&a.candidate_origin.source005_acceptance_assumed===false&&c.separate_pending_source005_positions===30,"Separate Source005 exclusion without acceptance");
eq(a.candidate_origin.source005_domain,pin(refs.pending_domain005),"Exact pending domain");
for(let f=0;f<2;f++){const raw=f?cm:hm;
 for(let i=0;i<raw.length;i++)ok(!(raw[i]&pendingMasks[f][i]),"No pending Source005 overlap");for(let i=0;i<raw.length;i++){let seen=0;for(const old of oldMasks){ok(!(raw[i]&old[f][i]),"No accepted-domain overlap");ok(!(seen&old[f][i]),"Accepted premises disjoint");seen|=old[f][i];}}}
const hLines=[];for(let i=0;i<cm.length;i+=32)hLines.push(Array.from(cm.slice(i,i+32),v=>"0x"+v.toString(16).padStart(2,"0")).join(",")+(i+32<cm.length?",":""));
const header="// Exact selected H8 LSB0 colex mask. SHA256 "+d.H8_mask.sha256+"\n#pragma once\nstatic constexpr unsigned char selected_h8_mask["+cm.length+"]={\n"+hLines.join("\n")+"\n};\n";
ok(header===refs.files["selected_mask.hpp"],"Native literal regenerated");eq(pin(header),port.derived_header.target,"Header target pin");
const scope={frame,raw_positions:246905,selected_positions:150,selected_H7_mask:Object.fromEntries(fields.map(k=>[k,d.H7_mask[k]])),child_frame:child,selected_H8_mask:Object.fromEntries(fields.map(k=>[k,d.H8_mask[k]])),counter_O7:32,forced_X8:34,max_reply_remaining:1};
const stats={roots:150,callbacks:16650,counter_nodes:150,actual_OWIN_deviations:16500,pure_handoffs:150,max_remaining:1};
eq(a.scope,scope,"Full authority scope");eq(a.statistics,stats,"Full statistics");
ok(c.supports.length===116&&new Set(c.supports.map(u.encoded)).size===116,"116 distinct proposals");
const original=u.parse(refs.original023),recovery=u.parse(refs.recovery023);
ok(original.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&original.candidate_only===true&&original.complete_source===false&&original.saved_selectors_used===false&&original.finite_books_materialized===false,"Original candidate boundary");
eq(original.frame,child,"Original actual frame");eq(c.supports,original.supports,"All 116 original row values unchanged");
eq(c.origins,Array.from({length:116},(_,i)=>({source:"original023",source_row:i,XY:false})),"Exact original row provenance");
eq(c.source_inputs,{original023:meta(refs.original023),original_recovery:meta(refs.recovery023),original_binding:meta(refs.binding023)},"Candidate source pins");
ok(original.target_count===390&&original.candidate_covered_targets===150&&original.unknown_bitset.set_bits===240,"Original selected report");
ok(recovery.classification==="partial_candidate_pools"&&recovery.source_job_success===true&&recovery.clean_original_execution===true&&recovery.source_completion_accepted===false&&recovery.native_or_public_certificate_replay===false,"Recovered candidates supply no validity");
eq(recovery.member_pins["counter32/candidates.json"],meta(refs.original023),"Recovered exact original member");
const originalBinding=u.parse(refs.binding023);eq(originalBinding.source,recovery.source,"Actual original source identity");eq(recovery.source_binding,meta(refs.binding023),"Exact frozen original binding");
eq(a.candidate_origin.original023_binding,pin(refs.binding023),"Authority original binding");
eq(a.candidate_origin.original023_recovery,pin(refs.recovery023),"Authority provenance receipt");
const originalPath="exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery023/runs/actions-"+recovery.source.run_id+"-"+recovery.source.run_attempt+"/counter32/candidates.json";
eq(a.candidate_origin.original023,{path:originalPath,...pin(refs.original023)},"Authority original source path and bytes");
eq(a.candidate_origin.accepted_domains_not_validity_premises,[53262,6188,525],"Exact prior-domain exclusions");
eq(c.already_accepted_positions,59975,"Accepted exclusion count");eq(c.new_unaccepted_positions,150,"Additive scope");
const prep=c.supports.map(row=>{ok(Array.isArray(row)&&row.length===3,"Row");const[o,axis,m]=row;ok(Array.isArray(o)&&o.length===8&&o.every(p=>Number.isSafeInteger(p)&&p>=0&&p<125)&&u.same(o,g.sort([...new Set(o)])),"O cells");ok(Number.isSafeInteger(axis)&&axis>=0&&axis<3&&Array.isArray(m)&&m.length===5&&m.every(v=>Number.isSafeInteger(v)&&v>=0&&v<2**25),"Masks");const p=g.prepare(row,HB,HO);ok(p&&!g.won(o),"Current fixed support");return p;});
const solve=eval("("+refs.local+")"),localCache=new Map();let localSlices=0,localNodes=0;
for(const[o,axis,masks]of c.supports){
 const other=[0,1,2].filter(k=>k!==axis),edges=Array.from({length:5},()=>[]);
 for(const line of g.L){if(line.some(p=>o.includes(p)))continue;const co=line.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]);if(co.some(v=>v[axis]!==co[0][axis]))continue;let edge=0;for(const v of co)edge|=1<<(5*v[other[0]]+v[other[1]]);edges[co[0][axis]].push(edge&masks[co[0][axis]]);}
 for(const es of edges){localSlices++;const key=es.slice().sort((a,b)=>a-b).join(",");if(!localCache.has(key)){ok(localNodes<20000000&&localCache.size<600,"Local recurrence bound");const answer=solve(es,{nodes:1000000,memo:500000,millis:10000});localNodes+=answer.nodes;ok(answer.result===true,"Fresh V8 local recurrence");localCache.set(key,true);}}
}
ok(localSlices===580&&localCache.size===139&&localNodes===195417,"Exact local recurrence census");
eq(audit.fresh_local_recurrence,{rows:116,slices:580,distinct_games:139,nodes:195417,failures:0,unknowns:0,per_game_nodes_cap:1000000,total_nodes_cap:20000000},"Original independent local audit");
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
eq(found,u.parse(refs.bindings),"Exact independent first-fit selection");eq(found,audit.bindings,"Original matching audit selection");eq(found.map(v=>v.H8_index),audit.new_gains,"Exact 150 fresh additions");
const origins=g.sort([...new Set(found.map(v=>v.token))]);eq(origins,Array.from({length:116},(_,i)=>i+1),"All 116 retained origin tokens");ok(audit.used_tokens===116,"Original audit retained count");
ok(origins.length===116&&found.length===150&&queries===9017&&callbacks===16650&&owin===16500&&forced===150,"Fresh census");
eq(H7,[0,0,74,76,0],"Fresh H7 histogram");eq(H8,[0,0,74,76,0],"Fresh H8 histogram");
eq(audit.H7_live_max,H7,"Audit H7");eq(audit.H8_live_max,H8,"Audit H8");
const phases=["assemble","native","public-000","runtime-000","guards","aggregate"],results=["native.json","public-000.json","runtime-000.json","guards.json"];
const outputs=[...new Set(["source.json","index.json","policies.jsonl","source.txt",...results,...phases.map(n=>n+".log"),"verified.json","performance.json","driver_report.json","termination_preflight.json","selection.json","assembly.json","default_contract.json"])].sort();
eq(plan.phase_names,phases,"Six exact phases");eq(plan.required_results,results,"Four result files");eq(plan.run_outputs,outputs,"21 run outputs");eq(plan.global_outputs,[P+"/complete.json"],"Default export");ok(plan.complete_export_files===22&&plan.phase_count===6,"Output count");
eq(plan.proof_input_counts,a.expected_closures,"Plan closure");
const orderedCommands=["timeout --signal=TERM --kill-after=30s 7440s python3 -B -u \"$TASK_PREFIX/driver.py\" run --authority-sha256 \"$AUTHORITY_SHA256\" --output \"$SOURCE_OUTPUT\"","timeout --signal=TERM --kill-after=15s 270s python3 -B -u \"$TASK_PREFIX/driver.py\" export --authority-sha256 \"$AUTHORITY_SHA256\" --output \"$SOURCE_OUTPUT\""];for(const cmd of orderedCommands)ok(refs.workflow.split(cmd+" 2>&1\n").length===2,"Ordered run/export stream without exit masking");eq(plan.scope,scope,"Plan scope");eq(plan.statistics,stats,"Plan statistics");
const declaredBatches=eval("("+refs.batch_contract+")")(u,refs.files,refs.authority,refs.phase_plan);
ok(declaredBatches.public_batches===1&&declaredBatches.runtime_batches===1&&declaredBatches.complete_exports===22,"Both driver/exporter postconditions match actual phase schedule");
eq(plan.export_limits,{max_files:160,max_file_bytes:16777216,max_raw_bytes:33554432,max_objects:192,max_gzip_bytes:8388608,max_stdout_bytes:12582912},"Inherited transport caps");
const data=eval("("+refs.derive_data+")")(u,g,{authority:refs.authority,candidates:refs.candidates,domain:refs.domain,candidate_bindings:refs.bindings}),expected={...data};delete expected.files;delete expected.bindings;
ok(u.encoded(expected)===refs.expected_data,"Exact regenerated pre-output data");
return{ordered_run_export_streams_checked:true,format:"PRIMARY32-SOURCE006-INDEPENDENT-INPUT-AUDIT-V1",candidate_only:true,source_completion_accepted:false,Python_or_native_execution:false,public_local_games_checked:false,V8_local_recurrence:{rows:116,slices:localSlices,games:localCache.size,nodes:localNodes,failures:0,unknowns:0},original_row_provenance_preserved:true,ordinary_opening_complete:false,concrete_Lean_instance:false,basis:a.basis,existing_basis_raw_files:20,static_inputs:33,code_inputs:11,exact_edit_groups:groups,exact_replacements:replacements,unchanged_code:["__init__.py","assemble.py","policy.py"],runtime_and_process_semantics_unchanged:true,mask_literal_rebuilt:true,selected_positions:150,raw_proposals:116,retained_supports:116,unused_rows:0,prior_accepted_positions_disjoint:59975,separate_source005_positions_excluded:30,source005_acceptance_assumed:false,declared_batch_contract:declaredBatches,new023_positions:150,first_fit_matching_queries:queries,actual_selected_matchings_rechecked:150,H7_live_max:H7,H8_live_max:H8,ordinary_counter_callbacks:callbacks,actual_OWIN_deviations:owin,pure_handoffs:forced,phase_names:phases,complete_exports:22,closures:a.expected_closures,data:expected.data,fixture_count:expected.fixtures.length,public_batches:expected.public_batches.map(v=>v.tokens.length),runtime_batches:expected.runtime_batches.map(v=>v.source_replies),binding_sha256:expected.binding_sha256,authority:pin(refs.authority),candidate_domain:pin(refs.domain),candidate_input:pin(refs.candidates),port:pin(refs.port)};
}