function checkMain60ForcingPilot(bundle, references, u) {
"use strict";
const {ok,same,pin,parse,bytes,sha,object,rawMeta}=u;
const PREFIX="exploration/recovered_second_frontier001/components/main60_forcing_pilot001";
const AUTH={bytes:60198,sha256:"f0dd6aa7d17f4537eb3384ab7ec3d4cbe30e41cc5d12e9d43dcdc26598ad39c0"};
const RUN=49024954612,JOB=150795200510,HEAD="66acf82e78fc5e21da665c7fed861545e12162fb";
const OUT=PREFIX+"/runs/actions-"+RUN+"-1";
const B=[0,1,120],D=[4,31,33,60,62,91],ALL=Array.from({length:125},(_,i)=>i);
const sort=a=>a.slice().sort((a,b)=>a-b),lex=(a,b)=>a<b?-1:a>b?1:0;
function eq(a,b,label){ok(same(a,b),label);}
function canon(v){if(Array.isArray(v))return "["+v.map(canon).join(",")+"]";if(object(v))return "{"+Object.keys(v).sort(lex).map(k=>JSON.stringify(k)+":"+canon(v[k])).join(",")+"}";return JSON.stringify(v);}
const encoded=v=>canon(v)+"\n",metaText=t=>rawMeta(bytes(t));
const integer=n=>Number.isSafeInteger(n);
function cells(a,n){ok(Array.isArray(a)&&a.every(p=>integer(p)&&p>=0&&p<125),"cells");eq(a,sort([...new Set(a)]),"sorted unique cells");if(n!==undefined)ok(a.length===n,"cell count");return a;}
const has=(a,p)=>a.includes(p),subset=(a,b)=>a.every(p=>has(b,p)),disjoint=(a,b)=>a.every(p=>!has(b,p));
const union=(a,b)=>sort([...new Set([...a,...b])]),diff=(a,b)=>a.filter(p=>!has(b,p));
const key=(x,o)=>x.join(",")+"|"+o.join(",");
const flat=c=>Array.isArray(c)&&c.length===2&&integer(c[0])&&c[0]>=0&&c[0]<3&&Array.isArray(c[1])&&c[1].length===5&&c[1].every(m=>integer(m)&&m>=0&&m<33554432);
function choose(n,k){if(k<0||n<k)return 0;let x=1;for(let i=1;i<=k;i++)x=x*(n-i+1)/i;return Math.round(x);}
const vars=diff(ALL,union(B,D)),order=new Map(vars.map((p,i)=>[p,i]));
function rank(x){cells(x,7);ok(subset(B,x)&&disjoint(x,D),"frame");return diff(x,B).reduce((s,p,j)=>s+choose(order.get(p),j+1),0);}
function decode(i){ok(integer(i)&&i>=0&&i<7160245,"rank");let rem=i,m=115,e=[];for(let k=4;k>=1;k--){while(choose(m,k)>rem)m--;ok(m>=k-1,"unrank");e.push(vars[m]);rem-=choose(m,k);m--;}const x=union(B,e);ok(rem===0&&rank(x)===i,"rank roundtrip");return x;}
const lines=[];
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const p=[Math.floor(a/25),Math.floor(a/5)%5,a%5],q=[Math.floor(b/25),Math.floor(b/5)%5,b%5],d=q.map((v,j)=>v-p[j]);
 if(d.some(v=>v%4!==0))continue;const s=d.map(v=>v/4);if(s.some(v=>v< -1||v>1))continue;
 lines.push(ALL.slice(0,5).map(i=>25*(p[0]+i*s[0])+5*(p[1]+i*s[1])+p[2]+i*s[2]));
}
ok(lines.length===109&&new Set(lines.map(a=>a.join(","))).size===109,"109 independent lines");
const won=x=>lines.some(l=>subset(l,x));
function holes(x,o){return sort([...new Set(lines.filter(l=>disjoint(l,o)&&l.filter(p=>has(x,p)).length===4).map(l=>l.find(p=>!has(x,p))))]);}
function forks(x,o){const tails=lines.filter(l=>disjoint(l,o)&&l.filter(p=>has(x,p)).length===3).map(l=>diff(l,x));for(let i=0;i<tails.length;i++)for(let j=i+1;j<tails.length;j++)if(!same(tails[i],tails[j])&&!disjoint(tails[i],tails[j]))return true;return false;}
function state(x,o,n){cells(x,n);cells(o,n);ok(disjoint(x,o)&&!won(x),"actual post-state");}
function actualReply(x,before,q){cells(x);cells(before);ok(x.length===before.length+1&&disjoint(x,before)&&!won(x),"actual pre-state");ok(integer(q)&&has(ALL,q)&&!has(x,q)&&!has(before,q),"legal actual reply");const hs=holes(x,before);ok(hs.length<=1&&(!hs.length||hs[0]===q),"forced actual reply");}
function combinations(a,k,cb,at=0,v=[]){if(k===0){cb(v);return;}for(let i=at;i<=a.length-k;i++)combinations(a,k-1,cb,i+1,[...v,a[i]]);}
const fours=new Map(),wins=new Set();
for(const line of lines.filter(l=>disjoint(l,D))){
 let fixed=union(B,line),n=7-fixed.length;if(n>=0)combinations(diff(ALL,union(D,fixed)),n,e=>wins.add(rank(union(fixed,e))));
 for(const h of diff(line,B)){fixed=union(B,line.filter(p=>p!==h));n=7-fixed.length;if(n<0)continue;
 combinations(diff(ALL,union(union(D,fixed),[h])),n,e=>{const x=union(fixed,e);if(won(x))return;eq(holes(x,D),[h],"unique parent hole");const i=rank(x),r={index:i,x7:x,reply:h,before_o6:D};if(fours.has(i))eq(fours.get(i),r,"duplicate parent");fours.set(i,r);});
 }
}
ok(wins.size===11&&fours.size===5223,"full four/win census");
const tactical=new Map(),tacticalParents=new Set();
for(const t of fours.values()){const o=union(D,[t.reply]);for(const line of lines){if(!disjoint(line,o)||line.filter(p=>has(t.x7,p)).length!==3)continue;
 for(const xp of diff(line,t.x7)){const x=union(t.x7,[xp]),hs=holes(x,o);ok(!won(x)&&hs.length===1,"tactical child");const k=key(x,o),r=tactical.get(k)||{x8:x,before_o7:o,forced_reply:hs[0],bindings:[]};ok(r.forced_reply===hs[0],"tactical hole");if(!r.bindings.some(a=>a[0]===t.index&&a[1]===xp))r.bindings.push([t.index,xp]);tactical.set(k,r);tacticalParents.add(t.index);}
}}
for(const r of tactical.values())r.bindings.sort((a,b)=>a[0]-b[0]||a[1]-b[1]);
ok(tactical.size===108&&tacticalParents.size===108&&[...tactical.values()].every(r=>r.bindings.length===2),"global tactical census");
const globalPosts=new Map();for(const r of tactical.values()){const o=union(r.before_o7,[r.forced_reply]),k=key(r.x8,o);globalPosts.set(k,{x:r.x8,o});}
ok(globalPosts.size===54,"global posts");for(const p of globalPosts.values())for(const xp of diff(ALL,union(p.x,p.o))){const x=union(p.x,[xp]);ok(!won(x)&&holes(x,p.o).length===0&&!forks(x,p.o),"all global H9 quiet");}
const authRaw=references.authority_text;eq(metaText(authRaw),AUTH,"immutable authority");const spec=parse(authRaw);
ok(spec.format==="MAIN60-FORCING-SEED-PILOT-AUTHORITY-V1"&&spec.bound===true&&spec.candidate_only===true&&spec.complete_source===false&&spec.prefix===PREFIX,"authority scope");
eq(spec.base_x,B,"authority B");eq(spec.before_o6,D,"authority D");ok(Object.keys(spec.files).length===172,"authority172");
const fixed={};for(const [n,p]of Object.entries(spec.files)){ok(n&&!n.startsWith("/")&&!n.split("/").includes(".."),"safe fixed path");u.pinShape(p,128*1024*1024);fixed[n]=pin(p);}fixed[PREFIX+"/authority.json"]=AUTH;
const run=parse(references.run_text),jobs=parse(references.jobs_text);
ok(run.id===RUN&&run.run_attempt===1&&run.head_sha===HEAD&&run.status==="completed"&&run.conclusion==="success"&&run.path===".github/workflows/main60_forcing_pilot001.yml","observed successful run");
ok(jobs.total_count===1&&Array.isArray(jobs.jobs)&&jobs.jobs.length===1,"complete observed jobs");const job=jobs.jobs[0];
ok(job.id===JOB&&job.run_id===RUN&&job.name==="forcing"&&job.head_sha===HEAD&&job.status==="completed"&&job.conclusion==="success","observed exact job");
ok(bundle.authenticated_bundle===true&&bundle.complete_envelopes>=1&&bundle.all_complete_envelopes_identical===true,"authenticated decoder contract");
const v=bundle.value,f=v.files;ok(v.format==="MAIN60-FORCING-PILOT-EXPORT-V1"&&v.output===OUT&&String(v.source_run)===String(RUN)&&String(v.source_attempt)==="1"&&v.source_head===HEAD,"export identity");
ok(v.candidate_only===true&&v.complete_source===false&&v.whole_main60_complete===false&&v.native_game_queries===0&&v.old45_payloads_unchanged===true&&v.new_candidate_files_all_included===true&&v.partial_or_torn_files_retained_without_validity_inference===true,"export scope");
eq(v.inputs,fixed,"export173");eq(v.authority,AUTH,"export authority");
const cached=new Map(),memberPins={};let expanded=0;
for(const [n,file]of Object.entries(f)){ok(n&&!n.startsWith("/")&&!n.split("/").some(p=>p==="."||p===".."||p===""),"safe member");memberPins[n]=pin(file);expanded+=file.bytes;}
ok(expanded===bundle.expandedBytes&&expanded<=96*1024*1024,"expanded byte sum");
function textFile(n){ok(Object.hasOwn(f,n),"required member "+n);return u.plain(f[n]);}
function get(n){if(!cached.has(n))cached.set(n,parse(textFile(n)));return cached.get(n);}
const mp=n=>{ok(Object.hasOwn(f,n),"member pin "+n);return memberPins[n];};
function merge(...maps){const out={};for(const m of maps)for(const[n,p]of Object.entries(m)){if(Object.hasOwn(out,n))eq(out[n],p,"pin collision "+n);out[n]=pin(p);}return out;}
function pinsLoaded(report,pins){ok(Array.isArray(report.loaded_repository_python),"loaded list");eq(report.loaded_repository_python,[...new Set(report.loaded_repository_python)].sort(lex),"loaded sorted");for(const n of report.loaded_repository_python)ok(n.endsWith(".py")&&Object.hasOwn(pins,n),"loaded code bound");}
function mem(m){ok(object(m)&&integer(m.current_rss_kib)&&m.current_rss_kib>=0&&m.current_rss_kib<=245760&&integer(m.cyclic_objects_collected)&&m.cyclic_objects_collected>=0,"RSS bound");}
const old=get("preserved45/source.json"),oldProof=get("preserved45/verified.json"),known=oldProof.root_indices;
eq(mp("preserved45/source.json"),fixed[spec.legacy45.source],"preserved source bytes");eq(mp("preserved45/verified.json"),fixed[spec.legacy45.receipt],"preserved receipt bytes");
ok(old.format==="MAIN60-FOUR45-CANDIDATE-V1"&&old.candidate_only===true&&old.complete_source===false,"legacy source shape");eq(old.base_x,B,"legacy B");eq(old.before_o6,D,"legacy D");
ok(oldProof.format==="MAIN60-FOUR45-COLD-SUBSET-V1"&&oldProof.complete_exact_subset===true&&oldProof.root_count===45&&oldProof.root_child_bindings===4995&&oldProof.max_reply_remaining===1,"legacy receipt");eq(oldProof.unknown,[],"legacy no unknown");
eq(known,sort([...new Set(known)]),"45 sorted");ok(known.length===45,"45 roots");eq(Object.keys(old.entries).map(Number).sort((a,b)=>a-b),known,"45 exact entries");ok(Object.keys(oldProof.proof_inputs).length===21,"legacy21");for(const[n,p]of Object.entries(oldProof.proof_inputs))eq(p,fixed[n],"legacy fixed input");
for(const i of known){ok(fours.has(i)&&!tacticalParents.has(i),"known four quiet descendants");const e=old.entries[String(i)],t=fours.get(i);eq(e.reply,t.reply,"legacy hole");}
const provenance={format:"MAIN60-FORCING-PILOT-PRIVATE-COPIES-V1",candidate_only:true,complete_source:false,mapping:spec.runtime_copies,source_inputs:fixed,old_runtime_or_lease_reused:false,native_game_queries:0};
const copies={};for(const[n,p]of Object.entries(spec.runtime_copies))copies[OUT+"/runtime/"+n]=fixed[p];copies[OUT+"/runtime/copied_inputs.json"]=metaText(encoded(provenance));ok(Object.keys(copies).length===6,"runtime copies6");
const boot=get("bootstrap.json");ok(boot.format==="MAIN60-FORCING-PILOT-BOOTSTRAP-V1"&&boot.candidate_only===true&&boot.complete_source===false&&boot.native_game_queries===0,"bootstrap");eq(boot.inputs,fixed,"bootstrap173");eq(boot.copies,copies,"exact private copies");
const expected=spec.pool.expected;eq(boot.pool.expected,expected,"pool expectation");ok(boot.pool.fresh_check_inputs===151&&boot.pool.old_inputs===105&&boot.pool.original_failed_status_preserved===true&&boot.pool.old_selector_or_lease_reused===false,"accepted fresh-only premise");
eq(boot.pool.fresh_check_receipt,fixed[spec.pool.report],"accepted receipt pin");ok(expected.original_records===43826&&expected.retained_originals===43631&&expected.covered===7151149,"fixed pool counts");eq(expected.remaining_by_flag,{"0":5915,"1":11,"2":3165,"3":5},"fixed pool gaps");
const prepared=merge(fixed,copies,{[OUT+"/bootstrap.json"]:mp("bootstrap.json"),[OUT+"/preserved45/source.json"]:mp("preserved45/source.json"),[OUT+"/preserved45/verified.json"]:mp("preserved45/verified.json")});ok(Object.keys(prepared).length===182,"prepared182");
const pre=get("preflight.json");ok(pre.format==="MAIN60-FORCING-PILOT-PREFLIGHT-V1"&&pre.complete_preflight===true&&pre.candidate_only===true&&pre.complete_source===false&&pre.native_python_full_flags_match===true&&pre.native_game_queries===0&&pre.runtime_restored===true,"preflight");eq(pre.inputs,prepared,"preflight closure");eq(pre.base_x,B,"preflight B");eq(pre.before_o6,D,"preflight D");eq(pre.counts,[7154957,11,5223,54],"preflight counts");ok(pre.raw_positions===7160245,"raw count");
eq(pre.geometry,{four_parents:5223,forced_H8_bindings:216,distinct_forced_H8:108,tactical_parents:108,post_O8_states:54,distinct_quiet_H9:5886,matches_independent_frozen_census:true},"independent global geometry");
pinsLoaded(pre,prepared);mem(pre.performance);ok(pre.negative_cases.length===9&&pre.native_public_smoke.length===3&&pre.actual_H9_exchange_smoke.length===2,"preflight fixtures");eq(pre.partial_H9_fixture,{complete:false,depth:2,unknown_bindings:219},"partial fixture");
const reconPins=merge(prepared,{[OUT+"/preflight.json"]:mp("preflight.json")});ok(Object.keys(reconPins).length===183,"reconstruction183");
const recon=get("reconstruction.json");ok(recon.format==="MAIN60-FORCING-PILOT-RECONSTRUCTION-V1"&&recon.candidate_only===true&&recon.complete_source===false&&recon.fresh_original_only_native_reconstruction===true&&recon.all_selector_flags_and_retained_rows_equal_XY_report===true&&recon.saved_selectors_used===false&&recon.native_game_queries===0&&recon.runtime_restored===true,"reconstruction");
eq(recon.inputs,reconPins,"reconstruction pins");eq(recon.remaining_by_flag,expected.remaining_by_flag,"reconstruction gaps");ok(recon.covered===expected.covered&&recon.retained_originals===expected.retained_originals&&recon.originals.records===expected.original_records&&recon.originals.distinct_rows===expected.original_records,"reconstruction counts");
eq(recon.originals.pieces.map(p=>p.path),spec.positive_pieces,"original pieces order");let originals=0,originalBytes=0;for(const p of recon.originals.pieces){eq(p.pin,fixed[p.path],"piece pin");ok(integer(p.records)&&p.records>=0,"piece records");originals+=p.records;originalBytes+=p.pin.bytes;}ok(originals===43826&&recon.originals.concatenation.bytes===originalBytes,"original count/sum");u.pinShape(recon.originals.concatenation,64*1024*1024);pinsLoaded(recon,reconPins);mem(recon.before_clear);mem(recon.after_clear);mem(recon.performance);
const manifest=get("preparation_manifest.json");ok(manifest.format==="MAIN60-FORCING-PILOT-PREPARATION-V1"&&manifest.candidate_only===true&&manifest.complete_source===false,"preparation manifest");eq(manifest.inputs,reconPins,"manifest inputs");eq(Object.keys(manifest.files).sort(),["all_zero_fours.json","classification.bin","fresh.coverage","obligations.json","reconstruction.json","retained.json","shadow_hints.json","targets.json"],"eight preparation outputs");eq(manifest.binary_layout,{"fresh.coverage":"little-endian uint32","classification.bin":"uint8"},"binary layout");
for(const n of ["all_zero_fours.json","reconstruction.json","targets.json"])eq(manifest.files[n],mp(n),"present preparation hash");
eq(manifest.files["fresh.coverage"],expected.selector,"selector pin");eq(manifest.files["classification.bin"],expected.classification,"flags pin");eq(manifest.files["retained.json"],expected.retained_rows,"retained pin");
const omitted={};for(const[n,p]of Object.entries(manifest.files))if(!Object.hasOwn(f,n))omitted[n]=p;eq(v.artifact_only_reproducible_preparation_files,omitted,"artifact-only preparation exact");
const target=get("targets.json"),zero=get("all_zero_fours.json");ok(target.format==="MAIN60-FORCING-PILOT-TARGETS-V1"&&zero.format==="MAIN60-FORCING-PILOT-ZEROS-V1","targets formats");
for(const z of [target,zero])ok(z.candidate_only===true&&z.complete_source===false,"targets scope");
const zeroIds=zero.targets.map(t=>t.index);eq(zeroIds,sort([...new Set(zeroIds)]),"sorted zero indices");ok(zeroIds.length===3165,"3165 zeros");for(const t of zero.targets)eq(t,fours.get(t.index),"zero exact actual board");
const oldSet=new Set(known),intersection=zeroIds.filter(i=>oldSet.has(i)),eligible=zero.targets.filter(t=>!oldSet.has(t.index)),tact=eligible.filter(t=>tacticalParents.has(t.index)),others=eligible.filter(t=>!tacticalParents.has(t.index));
const take=Math.min(128-tact.length,others.length);ok(tact.length<=128,"tactical cap");const priority=[...tact,...Array.from({length:take},(_,k)=>others[Math.floor(k*others.length/take)])],selected=priority.slice().sort((a,b)=>a.index-b.index),indices=selected.map(t=>t.index);
eq(target.targets,selected,"independent128 selection");eq(target.priority_order,priority.map(t=>t.index),"priority");eq(target.tactical_zero_indices,tact.map(t=>t.index),"tactical selected");eq(target.known45_zero_intersection,intersection,"45 intersection");eq(zero.known45_zero_intersection,intersection,"zero intersection");
ok(indices.length===128&&zero.eligible_parent_count===3134&&intersection.length===31&&zero.required_zero_count===9085&&zero.fresh_candidate_covered===7151149&&zero.full_four_count===5223&&zero.all_required_zeros_equal_XY_report===true&&target.maximum_parents===128,"target counts");eq(target.base_x,B,"target B");eq(target.before_o6,D,"target D");
const h8={},posts={},h9={};
for(const t of selected){const o=union(D,[t.reply]);for(const xp of diff(ALL,union(t.x7,o))){const x=union(t.x7,[xp]),k=key(x,o);if(!h8[k])h8[k]={x8:x,before_o7:o,bindings:[]};h8[k].bindings.push([t.index,xp]);}}
let quiet8=0,forced8=0;
for(const[k,r]of Object.entries(h8)){r.bindings.sort((a,b)=>a[0]-b[0]||a[1]-b[1]);ok(!won(r.x8),"H8 no win");const hs=holes(r.x8,r.before_o7);ok(hs.length<=1,"H8 at most one four");if(!hs.length){ok(!forks(r.x8,r.before_o7),"quiet H8");quiet8+=r.bindings.length;continue;}forced8+=r.bindings.length;const o=union(r.before_o7,hs),pk=key(r.x8,o);if(!posts[pk])posts[pk]={x8:r.x8,o8:o,origins:[]};posts[pk].origins.push({group_key:k,reply:hs[0],bindings:r.bindings});}
for(const[pk,p]of Object.entries(posts)){p.origins.sort((a,b)=>lex(a.group_key,b.group_key));for(const xp of diff(ALL,union(p.x8,p.o8))){const x=union(p.x8,[xp]),k=key(x,p.o8);ok(!won(x)&&!holes(x,p.o8).length&&!forks(x,p.o8),"quiet potential H9");ok(!Object.hasOwn(h9,k),"unique potential H9");h9[k]={x9:x,before_o8:p.o8,post_key:pk,arrival:xp,bindings:p.origins.flatMap(o=>o.bindings.map(([i,a])=>[i,a,xp])).sort((a,b)=>a[0]-b[0]||a[1]-b[1]||a[2]-b[2])};}}
const summary={parents:128,H8_bindings:14208,distinct_H8:Object.keys(h8).length,quiet_H8_bindings:quiet8,forced_H8_bindings:forced8,distinct_forced_H8:Object.values(posts).reduce((s,p)=>s+p.origins.length,0),post_O8_states:Object.keys(posts).length,potential_H9_bindings:Object.values(h9).reduce((s,r)=>s+r.bindings.length,0),distinct_potential_H9:Object.keys(h9).length,all_H9_quiet:true};
const structure={h8,posts,h9,summary},structurePin=metaText(encoded(structure));eq(structurePin,manifest.files["obligations.json"],"independent full obligations bytes");eq(target.geometry,summary,"target geometry");eq(recon.selected_geometry,summary,"reconstructed geometry");ok(recon.selected_parents===128,"selected128");
const materialPins=merge(reconPins,Object.fromEntries(Object.entries(manifest.files).map(([n,p])=>[OUT+"/"+n,p])),{[OUT+"/preparation_manifest.json"]:mp("preparation_manifest.json")});ok(Object.keys(materialPins).length===192,"materializer192");
const lease=get("materialized/inputs.json");eq(lease,{format:"MAIN60-FORCING-PILOT-MATERIALIZER-LEASE-V1",candidate_only:true,complete_source:false,inputs:materialPins,target_indices:indices,priority_order:target.priority_order,obligations_sha256:structurePin.sha256,mandatory_parent_O7:true,mandatory_forced_O8:true,maximum_root_remaining:2,native_game_queries:0},"exact fresh lease");eq(metaText(encoded(lease)),mp("materialized/inputs.json"),"canonical lease bytes");
const expectedEntries={},postNodes={},groupPost={},installed8=new Set(),installed9=new Set();
for(const[pk,p]of Object.entries(posts))postNodes[pk]={x:p.x8,o:p.o8,book:{},unknown:diff(ALL,union(p.x8,p.o8))};
for(const t of selected)expectedEntries[String(t.index)]={reply:t.reply,node:{x:t.x7,o:union(D,[t.reply]),book:{},unknown:diff(ALL,union(union(t.x7,D),[t.reply]))}};
for(const[pk,p]of Object.entries(posts))for(const o of p.origins){groupPost[o.group_key]=pk;for(const[i,xp]of o.bindings){const n=expectedEntries[String(i)].node;n.book[String(xp)]=[o.reply,postNodes[pk]];n.unknown=n.unknown.filter(p=>p!==xp);}}
function active(pk){return posts[pk].origins.some(o=>!installed8.has(o.group_key));}
function originCheck(origin,level,x,before,q){
 ok(object(origin)&&origin.kind==="checked_pure_shadow_exact_O_exchange"&&origin.actual_final_certificate_checked_by_caller===true,"checked origin");const sx=cells(origin.shadow_x),so=cells(origin.shadow_o,sx.length);ok([7,8].includes(sx.length)&&subset(B,sx)&&subset(D,so)&&subset(sx,x)&&disjoint(x,so)&&!won(sx),"shadow exact board");
 const ins=origin.inserted_X_order,rs=origin.virtual_replies;ok(Array.isArray(ins)&&ins.length>=1&&ins.length<=2&&Array.isArray(rs)&&rs.length===ins.length,"insertion lengths");eq(sort(ins),diff(x,sx),"exact erased marks");
 let xx=sx,oo=so;for(let j=0;j<ins.length;j++){ok(!has(xx,ins[j])&&!has(oo,ins[j]),"legal virtual X");xx=union(xx,[ins[j]]);actualReply(xx,oo,rs[j]);ok(!has(x,rs[j]),"virtual O avoids actual X");oo=union(oo,[rs[j]]);}
 eq(xx,x,"virtual actual X");eq(oo,union(before,[q]),"exact O exchange");eq(origin.final_virtual_o,oo,"origin finalO");eq(origin.actual_before_o,before,"origin beforeO");ok(/^[0-9a-f]{64}$/.test(origin.shadow_certificate_sha256),"shadow cert hash");
 if(origin.donor_kind==="preserved45_H8_leaf"){ok(level===9&&sx.length===8&&oldSet.has(origin.legacy_root)&&integer(origin.legacy_X8),"legacy origin");const e=old.entries[String(origin.legacy_root)],leaf=e.node.book[String(origin.legacy_X8)];ok(leaf&&flat(leaf[1]),"legacy leaf");eq(sx,union(e.node.x,[origin.legacy_X8]),"legacy shadow X");eq(so,union(e.node.o,[leaf[0]]),"legacy shadow O");eq(origin.shadow_certificate_sha256,sha(bytes(encoded(leaf[1]))),"legacy certificate hash");}
 else {ok(origin.donor_kind===(level===8?"fresh_H7_selector_hint":"fresh_H7_two_deletion_hint")&&sx.length===7,"H7 origin kind");eq(decode(origin.shadow_index),sx,"shadow rank");ok(integer(origin.shadow_token)&&origin.shadow_token>=1&&origin.shadow_token<=recon.shadow_hint_originals,"shadow token proposal");}
}
let sequence=0,previous="0".repeat(64),journalBytes=0,originKinds={};
{
 const text=textFile("materialized/positive.jsonl");let at=0;
 while(at<text.length){const end=text.indexOf("\n",at);ok(end>=0,"complete journal line");const line=text.slice(at,end+1);ok(bytes(line).length<=65536,"journal line bound");const r=parse(line);eq(encoded(r),line,"canonical journal line");
 ok(r.format==="MAIN60-FORCING-PILOT-ACTUAL-TERMINAL-V1"&&r.candidate_only===true&&r.public_checked===true&&r.remaining===0,"admission flags");
 ok(r.sequence===sequence&&integer(r.sequence)&&r.previous_sha256===previous&&r.lease_sha256===mp("materialized/inputs.json").sha256,"journal chain/lease");ok(r.level===8||r.level===9,"journal level");
 const rec=(r.level===8?h8:h9)[r.group_key],set=r.level===8?installed8:installed9;ok(rec&&!set.has(r.group_key),"exact fresh actual group");
 const x=rec[r.level===8?"x8":"x9"],before=rec[r.level===8?"before_o7":"before_o8"];eq(r.actual_x,x,"journal actual X");eq(r.actual_before_o,before,"journal actual O");eq(r.bindings,rec.bindings,"all aliases");actualReply(x,before,r.reply);ok(flat(r.certificate),"flat admission");originCheck(r.origin,r.level,x,before,r.reply);originKinds[r.origin.donor_kind]=(originKinds[r.origin.donor_kind]||0)+1;
 if(r.level===8){const pk=groupPost[r.group_key];if(pk)ok(Object.keys(postNodes[pk].book).length===0,"retain every known H9 leaf");
  for(const[i,xp]of rec.bindings){const n=expectedEntries[String(i)].node;if(Object.hasOwn(n.book,String(xp))){ok(pk&&n.book[String(xp)][0]===r.reply&&n.book[String(xp)][1]===postNodes[pk],"forced H8 replacement");}else{ok(n.unknown.includes(xp),"unknown H8");n.unknown=n.unknown.filter(p=>p!==xp);}n.book[String(xp)]=[r.reply,r.certificate];}installed8.add(r.group_key);
 }else{const p=postNodes[rec.post_key];ok(active(rec.post_key)&&p.unknown.includes(rec.arrival)&&!Object.hasOwn(p.book,String(rec.arrival)),"active H9");p.book[String(rec.arrival)]=[r.reply,r.certificate];p.unknown=p.unknown.filter(p=>p!==rec.arrival);installed9.add(r.group_key);}
 previous=sha(bytes(line));sequence++;journalBytes+=bytes(line).length;at=end+1;
 }
 ok(journalBytes===mp("materialized/positive.jsonl").bytes,"journal bytes complete");
}
const cat=get("materialized/candidate.json");ok(cat.format==="MAIN60-FORCING-PILOT-CANDIDATES-V1"&&cat.candidate_only===true&&cat.complete_source===false,"candidate scope");eq(cat.base_x,B,"candidate B");eq(cat.before_o6,D,"candidate D");eq(cat.target_indices,indices,"candidate target set");eq(cat.entries,expectedEntries,"exact journal-derived policies");
let terminalLines=[],stats={finite_nodes:0,actual_callbacks:0,actual_terminal_occurrences:0,forced_child_replies:0};
function inspect(node,x,o,budget,emit){
 state(x,o);if(flat(node)){if(emit){stats.actual_terminal_occurrences++;terminalLines.push(encoded([x,o,node]));}return{ready:true,depth:0,terminals:1,missing:0};}
 ok(budget>0&&object(node),"finite depth");eq(Object.keys(node).sort(),["book","o","unknown","x"],"finite schema");eq(node.x,x,"finite X");eq(node.o,o,"finite O");const legal=diff(ALL,union(x,o));ok(object(node.book)&&Array.isArray(node.unknown),"finite types");eq(node.unknown,sort([...new Set(node.unknown)]),"unknown sorted");
 for(const p of node.unknown)ok(integer(p)&&legal.includes(p),"unknown legal");const keys=Object.keys(node.book);for(const k of keys)ok(String(Number(k))===k&&integer(Number(k))&&legal.includes(Number(k))&&!node.unknown.includes(Number(k)),"book key");eq(sort([...keys.map(Number),...node.unknown]),legal,"all legal children exactly");
 if(emit){ok(node.unknown.length===0,"cold root complete");stats.finite_nodes++;}
 let ready=node.unknown.length===0,depth=1,terminals=0,missing=node.unknown.length;
 for(const xp of legal){if(!Object.hasOwn(node.book,String(xp)))continue;const e=node.book[String(xp)];ok(Array.isArray(e)&&e.length===2,"child tuple");const xx=union(x,[xp]);actualReply(xx,o,e[0]);if(emit){stats.actual_callbacks++;stats.forced_child_replies+=holes(xx,o).length?1:0;}const r=inspect(e[1],xx,union(o,[e[0]]),budget-1,emit);ready=ready&&r.ready;depth=Math.max(depth,1+r.depth);terminals+=r.terminals;missing+=r.missing;}
 ok(depth<=budget,"remaining decreases");return{ready,depth,terminals,missing};
}
for(const i of known){const e=old.entries[String(i)],t=fours.get(i),r=inspect(e.node,t.x7,union(D,[t.reply]),1,false);ok(r.ready&&r.depth===1&&r.terminals===111,"legacy complete retained");}
const complete=[],unknown=[],depths={};let allTerminals=0,allMissing=0;
for(const t of selected){const e=cat.entries[String(t.index)];eq(Object.keys(e).sort(),["node","reply"],"entry schema");ok(e.reply===t.reply,"forced O7");const r=inspect(e.node,t.x7,union(D,[t.reply]),2,false);(r.ready?complete:unknown).push(t.index);if(r.ready)depths[String(t.index)]=r.depth;allTerminals+=r.terminals;allMissing+=r.missing;}
const unresolved8=Object.keys(h8).sort(lex).filter(k=>!installed8.has(k)&&(!groupPost[k]||postNodes[groupPost[k]].unknown.length)),pending9=Object.keys(h9).sort(lex).filter(k=>active(h9[k].post_key)&&!installed9.has(k)),missing8=unresolved8.reduce((s,k)=>s+h8[k].bindings.length,0);
const report=get("materialized/report.json");ok(report.format==="MAIN60-FORCING-PILOT-MATERIALIZER-REPORT-V1"&&report.candidate_only===true&&report.complete_source===false&&report.whole_main60_complete===false&&report.native_game_queries===0&&report.maximum_root_remaining_bound===2&&report.legacy45_payloads_unchanged===true&&report.independent_cold_subset_and_full_source_required===true,"report scope");
eq(report.inputs,materialPins,"report192");eq(report.complete_indices,complete,"complete subset");eq(report.remaining_by_complete_root,depths,"exact depths");
for(const[k,n]of Object.entries({selected_parents:128,complete_roots:complete.length,expected_H8_bindings:14208,complete_H8_bindings:14208-missing8,unresolved_H8_bindings:missing8,distinct_unresolved_H8:unresolved8.length,distinct_active_unknown_H9:pending9.length,known_terminal_occurrences:allTerminals,recursive_unknown_occurrences:allMissing,flat_H8_groups:installed8.size,flat_H9_groups:installed9.size,potential_H9_groups:Object.keys(h9).length,journal_installed_records:sequence}))ok(report[k]===n,"report "+k);
eq(report.journal,mp("materialized/positive.jsonl"),"journal pin");ok(report.lease_sha256===mp("materialized/inputs.json").sha256&&report.journal_replay_complete===true&&report.runtime_restored===true&&report.error===null,"completed writer state");ok(report.journal_original_complete_bytes===0&&report.journal_replayed_bytes===0,"fresh pilot journal");ok(report.statistics.new_H8_groups===installed8.size&&report.statistics.new_H9_groups===installed9.size&&report.statistics.actual_terminal_checks===sequence&&report.statistics.fresh_resumed_terminals===0&&report.statistics.native_game_queries===0,"materializer statistics");
eq(get("materialized/missing.json"),{format:"MAIN60-FORCING-PILOT-UNKNOWN-V1",candidate_only:true,complete_source:false,unresolved_H8_groups:unresolved8,unknown_H9_groups:pending9,unresolved_H8_bindings:missing8,all_partial_nodes_retained:true},"exact residuals");
ok(cat.complete_candidate===(unknown.length===0),"candidate readiness");
ok(v.preparation_valid===true&&v.preparation_error===null&&v.candidate_validation_error===null,"valid export snapshots");
eq(v.candidate_status,{present:true,selected_roots:128,complete_indices:complete,unknown_indices:unknown,remaining_by_complete_root:depths,candidate_complete:unknown.length===0,journal_matches_saved_report:true,ready_for_cold:complete.length>0},"export status");
const codePins={};for(const[n,p]of Object.entries(fixed))if(n.endsWith(".py")||n.startsWith("ordinary-5x5x5/"))codePins[n]=p;
const coldPins=merge({[PREFIX+"/authority.json"]:AUTH},codePins,Object.fromEntries(Object.entries(manifest.files).map(([n,p])=>[OUT+"/"+n,p])),{[OUT+"/preparation_manifest.json"]:mp("preparation_manifest.json")},oldProof.proof_inputs,{[spec.legacy45.receipt]:fixed[spec.legacy45.receipt],[OUT+"/materialized/candidate.json"]:mp("materialized/candidate.json"),[OUT+"/materialized/report.json"]:mp("materialized/report.json"),[OUT+"/materialized/positive.jsonl"]:mp("materialized/positive.jsonl")});
ok(Object.keys(coldPins).length===65,"cold65");
const receipt=get("materialized/verified.json");ok(receipt.format==="MAIN60-FORCING-PILOT-COLD-SUBSET-V1"&&receipt.complete_exact_subset===true,"cold receipt");eq(receipt.proof_inputs,coldPins,"exact cold closure");eq(receipt.complete_indices,complete,"cold subset");eq(receipt.unknown_indices,unknown,"cold unknown");eq(receipt.remaining_by_root,depths,"cold depths");eq(receipt.base_x,B,"cold B");eq(receipt.before_o6,D,"cold D");
for(const flag of ["fresh_every_actual_terminal","all_legal_X_children_checked","all_required_109_child_H9_nodes_checked","partial_nodes_not_promoted","no_virtual_OWIN_shortcut","runtime_restored_after_normal_and_nested_exception","loaded_repository_python_inputs_bound","full_main60_source_gate_still_required"])ok(receipt[flag]===true,"cold "+flag);
for(const flag of ["old45_receipt_expanded","new_opening_claimed","whole_main60_complete"])ok(receipt[flag]===false,"cold scope "+flag);
pinsLoaded(receipt,coldPins);
for(const i of complete){const e=cat.entries[String(i)];inspect(e.node,e.node.x,e.node.o,2,true);}
for(const[k,n]of Object.entries(stats))ok(receipt[k]===n,"cold "+k);
ok(receipt.selected_parent_count===128&&receipt.root_count===complete.length&&receipt.root_child_bindings===111*complete.length&&receipt.forced_initial_replies_checked===complete.length&&receipt.max_reply_remaining===Math.max(...Object.values(depths)),"cold counts/depth");
const digest=sha(bytes(terminalLines.join("")));terminalLines=[];eq(receipt.terminal_signature_sha256,digest,"terminal transcript digest");
const fixtureIds=[complete[0],complete[complete.length-1]],deep=complete.find(i=>depths[String(i)]===2);if(deep!==undefined&&!fixtureIds.includes(deep))fixtureIds.push(deep);
eq(receipt.pure_continuation_fixtures.map(x=>x.index),fixtureIds,"deterministic pure fixtures");receipt.pure_continuation_fixtures.forEach((r,i)=>ok(r.reverse===Boolean(i%2)&&r.result==="DRAW"&&r.steps===56&&integer(r.continued_checks)&&r.continued_checks>0&&r.continued_checks<=55&&integer(r.continued_after_O_wins)&&r.continued_after_O_wins>=0&&r.continued_after_O_wins<=55,"bound pure fixture"));
mem(get("materialized/verification_performance.json").performance);
eq(v.cold_checked_indices,complete,"export cold indices");ok(v.complete_exact_subset===true&&bundle.header.complete_exact_subset===true&&bundle.header.cold_checked_roots===complete.length,"envelope subset");
for(const[name,diag]of Object.entries(v.diagnostics)){ok(/^logs\/[^/]+\.log$/.test(name),"log diagnostic");const member="diagnostics/"+name.slice(5)+".tail";eq(diag.tail,mp(member),"tail pin");ok(diag.full_in_artifact===true&&diag.full.bytes>=diag.tail.bytes&&diag.truncated===(diag.full.bytes>diag.tail.bytes),"tail scope");}
return {format:"MAIN60-FORCING-PILOT-STRUCTURAL-RECOVERY-V1",source:{run:RUN,job:JOB,head:HEAD,attempt:1},status:"PASS",candidate_only:true,complete_source:false,whole_main60_complete:false,new_opening_claimed:false,native_or_certificate_replay_performed:false,original_log:bundle.original_log,source_gzip:bundle.header.gzip,source_json:bundle.header.json,member_count:Object.keys(f).length,expanded_member_bytes:expanded,authority:AUTH,closure_counts:{fixed:Object.keys(fixed).length,prepared:Object.keys(prepared).length,reconstruction:Object.keys(reconPins).length,materializer:Object.keys(materialPins).length,cold:Object.keys(coldPins).length},independent_geometry:{lines:109,four_parents:5223,win_roots:11,tactical_parents:108,...summary},selected_indices:indices,complete_indices:complete,unknown_indices:unknown,journal:{pin:mp("materialized/positive.jsonl"),records:sequence,last_record_sha256:previous,flat_H8_groups:installed8.size,flat_H9_groups:installed9.size,origin_kinds:originKinds},candidate:mp("materialized/candidate.json"),cold_receipt:mp("materialized/verified.json"),cold_counts:{roots:complete.length,H8_bindings:111*complete.length,...stats,max_reply_remaining:receipt.max_reply_remaining},terminal_signature_sha256:digest,remaining_H8_bindings:missing8,remaining_H9_groups:pending9.length,old45_payloads_exact:true,pure_fixture_records_bound_without_replay:true,all_journal_aliases_and_final_policies_exact:true,all_current_input_maps_derived:true,scope:"Structural recovery authenticates the producer's fresh cold-subset receipt; it does not rerun local-game or native certificate checks, or close any other main60 roots."};
}