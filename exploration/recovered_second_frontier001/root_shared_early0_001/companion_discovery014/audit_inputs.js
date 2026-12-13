function auditCompanion014Inputs(u,refs){
"use strict";
const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),M=1048576;
const needed=["worker","driver","workflow","inputs","compact","original_pool","targets","hints","previous_worker","previous_driver","previous_workflow","previous_inputs","edits","compaction_audit"];
eq(Object.keys(refs).sort(),needed.sort(),"Exact audit references");
const fixed={
 compact:{bytes:345948,sha256:"f1f83d27c764b31b6985b106d2dbb83acf41f0cc2a5ef3d0fd33b9f8f37b5370"},
 original_pool:{bytes:301923,sha256:"5970afbaba218a598b0dfd7e4e560b8390b8d9137b1c2b24cf5303338cf8ddb8"},
 targets:{bytes:81393,sha256:"d4a9a83e53ca81d75deeb2288d0e398bc355ec216af1f2d3e507009906cb45e6"},
 hints:{bytes:40282,sha256:"d26a8f8a8fe608ca890021a445276141e366c5a7470a5a89c43585264c68ecb8"},
 previous_worker:{bytes:26286,sha256:"65c6dee24bf6f03b66d18babd1e34e570859a687a37e74983a57bd61bc3b1286"},
 previous_driver:{bytes:7894,sha256:"a0f45fbc346d3f5c30ae690b35bde07ecf3f306befb316bd7d9d98d185dac491"},
 previous_workflow:{bytes:2148,sha256:"e730eb75420af18a933f62d91627b3007a045b2ecb4ba1d5e2d2c8e4d23d5030"},
 previous_inputs:{bytes:7521,sha256:"9ce349b836bf9663529717aa96f4371be277ae4822027e48f27c074da12e3e32"},
 compaction_audit:{bytes:1750,sha256:"fcbd7c6f0e0dc6d1df77ae42a304557bc31c9d071a41de0bbcf0b8efd25b518f"}
};
for(const[k,p]of Object.entries(fixed))u.checked(u.bytes(refs[k]),p,M);
const C=u.parse(refs.compact),P=u.parse(refs.original_pool),T=u.parse(refs.targets),H=u.parse(refs.hints),N=u.parse(refs.inputs),OLD=u.parse(refs.previous_inputs),A=u.parse(refs.compaction_audit),edits=u.parse(refs.edits);
const B=Array.from({length:125},(_,i)=>i),base=[0,1,34,60,120],before=[4,30,31,32,33,62,91],vars=B.filter(p=>!base.includes(p)&&!before.includes(p)),C2=n=>n*(n-1)/2,C3=n=>n*(n-1)*(n-2)/6,xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5,sort=a=>a.slice().sort((a,b)=>a-b),xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],pop=n=>{let x=n,s=0;while(x){x&=x-1;s++;}return s;};
const frame={name:"alternate30_counter32_h8",base_x:base,before_o:before,degree:3,raw:234136,variables:vars};
eq(C.frame,frame,"Exact compact frame");eq(P.frame,frame,"Exact original frame");eq(T.frame,frame,"Exact target frame");
ok(C.format==="PRIMARY012-COMPACT-PROPOSALS-V1"&&C.candidate_only===true&&C.complete_source===false&&C.XY_closed===true&&C.supports.length===2924&&C.origins.length===2924,"Compact schema");
ok(P.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&P.candidate_only===true&&P.complete_source===false&&P.supports.length===3540,"Original012 schema");
eq(C.source_pool,fixed.original_pool,"Original pool binding");eq(C.target_file,fixed.targets,"Target binding");ok(C.target_count===P.target_count&&P.target_count===T.target_count&&T.target_count===60395,"Same selected domain");
for(const k of ["saved_selectors_used","fresh_local_games","fresh_public_runtime","ordinary_opening_complete","concrete_Lean_instance"])ok(C[k]===false,"No compact validity adoption");
ok(C.source_row_indices_zero_based===true,"Origin convention");eq(P.target_selection,T.selection,"Original selection");
const selected=u.b64decode(T.target_mask.base64),oldUnknown=u.b64decode(P.unknown_bitset.base64),compactUnknown=u.b64decode(C.unknown_bitset.base64);
u.checked(selected,{bytes:29267,sha256:"474acb343879fb95b700883328a5263c6fc3f1c1b9ac088fdfeca8ceeb5aa829"},29267);
u.checked(oldUnknown,{bytes:29267,sha256:"f32ba3160615e498cb669eda1a6971fc801de70c1dc096711e121569c88ba751"},29267);
eq(u.rawMeta(compactUnknown),u.rawMeta(oldUnknown),"Preserved diagnostic unknown bits");ok(u.b64encode(selected)===T.target_mask.base64&&u.b64encode(oldUnknown)===P.unknown_bitset.base64,"Canonical bitsets");
eq(T.selection,{mode:"only_pinned_bitset",encoding:"LSB0-COLEX-BITSET-V1",universe:234136,bytes:29267,sha256:u.sha(selected)},"Pinned literal selection");
eq(T.parent_selection.exclude_owned_cells,[90],"Omitted owned90");ok(T.parent_selection.mode==="all_except_and_without_owned_cells"&&T.parent_selection.excluded_indices.length===64,"Parent filter");
const excluded=new Set(T.parent_selection.excluded_indices),owned=new Uint8Array(29267),bit=(raw,i)=>!!(raw[i>>>3]&(1<<(i&7))),set=(raw,i)=>raw[i>>>3]|=1<<(i&7),perm=vars.map(p=>vars.indexOf(xy(p)));
ok(excluded.size===64&&[...excluded].every(i=>Number.isInteger(i)&&i>=0&&i<234136),"64 unique exclusions");eq(sort(base.map(xy)),base,"XY fixed X");eq(sort(before.map(xy)),before,"XY fixed O");
let count=0,missing=0,parent=0;
for(let c=2;c<113;c++)for(let b=1;b<c;b++)for(let a=0;a<b;a++){
 const i=a+C2(b)+C3(c),has90=[vars[a],vars[b],vars[c]].includes(90),v=sort([perm[a],perm[b],perm[c]]),j=v[0]+C2(v[1])+C3(v[2]);
 if(has90)set(owned,i);if(!has90&&!excluded.has(i))parent++;
 if(bit(selected,i)){ok(!has90&&!excluded.has(i),"Selected subset");count++;}
 if(bit(oldUnknown,i)){ok(bit(selected,i),"Unknown selected only");missing++;}
 ok(bit(selected,i)===bit(selected,j)&&bit(oldUnknown,i)===bit(oldUnknown,j),"XY closed target and residual sets");
}
ok(count===60395&&missing===10793&&parent===227856,"Target census");u.checked(owned,T.owned90_mask,29267);ok(owned.reduce((s,n)=>s+pop(n),0)===6216,"Owned90 census");
const lines=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const x=xyz(a),y=xyz(z),d=y.map((v,j)=>v-x[j]);if(d.some(v=>v%4))continue;const s=d.map(v=>v/4);if(s.some(v=>Math.abs(v)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(x[0]+k*s[0])+5*(x[1]+k*s[1])+x[2]+k*s[2]));}
ok(lines.length===109,"109 geometric lines");const lineSet=new Set(lines.map(l=>l.join(",")));for(const l of lines)ok(lineSet.has(sort(l.map(xy)).join(",")),"XY line isometry");
const live=lines.filter(l=>!l.some(p=>before.includes(p))),baseMax=Math.max(...live.map(l=>l.filter(p=>base.includes(p)).length));ok(baseMax===1,"No raw X8 win with three variables");
function moved(row){const axis=[1,0,2][row[1]],masks=[0,0,0,0,0];for(const p of B){const v=xyz(p),r=v.filter((_,a)=>a!==row[1]);if(row[2][v[row[1]]]&(1<<(5*r[0]+r[1]))){const q=xy(p),w=xyz(q),rr=w.filter((_,a)=>a!==axis);masks[w[axis]]|=1<<(5*rr[0]+rr[1]);}}return[sort(row[0].map(xy)),axis,masks];}
function valid(row){ok(Array.isArray(row)&&row.length===3&&Array.isArray(row[0])&&row[0].length===8&&row[0].every(p=>Number.isInteger(p)&&p>=0&&p<125),"Eight actual O cells");eq(row[0],sort([...new Set(row[0])]),"O order");ok(before.every(p=>row[0].includes(p))&&!base.some(p=>row[0].includes(p))&&Number.isInteger(row[1])&&row[1]>=0&&row[1]<=2&&Array.isArray(row[2])&&row[2].length===5&&row[2].every(n=>Number.isInteger(n)&&n>=0&&n<2**25),"Flat shape");for(const p of [...base,...row[0]]){const v=xyz(p),r=v.filter((_,a)=>a!==row[1]);ok(!(row[2][v[row[1]]]&(1<<(5*r[0]+r[1]))),"Occupied cells outside support");}}
function cmp(a,b){if(typeof a==="number")return a-b;for(let i=0;i<Math.min(a.length,b.length);i++){const c=cmp(a[i],b[i]);if(c)return c;}return a.length-b.length;}
const keys=new Set(),rows=new Map();let mapped=0;
for(let i=0;i<C.supports.length;i++){const row=C.supports[i],origin=C.origins[i];valid(row);ok(Number.isInteger(origin.source_row)&&origin.source_row>=0&&origin.source_row<3540&&typeof origin.XY==="boolean","Exact origin");const expected=origin.XY?moved(P.supports[origin.source_row]):P.supports[origin.source_row];eq(row,expected,"Actual original or XY row");if(origin.XY)mapped++;const key=u.encoded(row);ok(!keys.has(key),"Unique compact row");keys.add(key);for(const r of[row,moved(row)]){valid(r);rows.set(u.encoded(r),r);}}
const imports=[...rows.values()].sort((a,b)=>a[2].reduce((s,n)=>s+pop(n),0)-b[2].reduce((s,n)=>s+pop(n),0)||cmp(a,b));
ok(imports.length===2924&&imports.every(r=>keys.has(u.encoded(r))),"Actual exact XY closure");const masks=new Set(imports.flatMap(r=>r[2])),importPin=u.rawMeta(u.bytes(u.encoded(imports)));
ok(masks.size===377&&importPin.bytes===215964&&importPin.sha256==="89971c908b4d800ea8342ef083db10e1faceee5ff7f9a912090bed37ef53fa2c","Worker import ordering identity");
ok(H.format==="ALTERNATE-O6-30-H8-CAPACITY-HINTS-V1"&&H.scopes.length===2&&H.scopes[0].ranking.length===78,"Same capacity proposals");eq(H.scopes[0].frame,frame,"Capacity frame");
ok(A.candidate_only===true&&A.complete_source===false&&A.fresh_local_games===false&&A.fresh_public_runtime===false&&A.XY_closed_rows===2924&&A.candidate_covered_H8===49602&&A.unknown_H8===10793,"Prior compaction audit scope");eq(A.candidate,fixed.compact,"Prior compaction candidate pin");
eq(A.target_mask,u.rawMeta(selected),"Prior matching target");eq(A.unknown_bitset,u.rawMeta(oldUnknown),"Prior matching unknown bits");eq(C.unknown_bitset,P.unknown_bitset,"Raw candidate residual metadata");ok(C.candidate_covered_targets===P.candidate_covered_targets&&C.candidate_covered_targets===49602&&C.unknown_targets===10793,"Preserved prior candidate census");
const prefix="exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery014";
ok(N.format==="COMPANION-DISCOVERY-INPUTS-V1"&&N.basis_head==="b403faca1de5fb0ae5f719c560c620ca82d9d4b4"&&N.candidate_only===true&&N.complete_source===false&&Object.keys(N.files).length===28,"014 roster");
const inherited=Object.keys(OLD.files).filter(p=>!p.includes("/root_shared_early0_001/"));ok(inherited.length===23,"Inherited runtime");for(const p of inherited)eq(N.files[p],OLD.files[p],"Exact inherited input");
const own=[["worker.py","worker"],["driver.py","driver"],["seeds/compact_candidates.json","compact"],["seeds/targets.json","targets"],["seeds/reply_hints.json","hints"]];for(const[p,k]of own)u.checked(u.bytes(refs[k]),N.files[prefix+"/"+p],M);
eq(Object.keys(N.files).sort(),inherited.concat(own.map(([p])=>prefix+"/"+p)).sort(),"Exact runtime input union");eq(N.frames,[{frame,selection:T.selection,target_count:60395}],"Roster frame");
ok(N.saved_selectors_used===false&&N.finite_books_materialized===false&&edits.length===6,"Scope and six worker edits");let rebuilt=refs.previous_worker;
for(const e of edits){ok(typeof e.old==="string"&&e.old.length>0&&typeof e.new==="string"&&rebuilt.split(e.old).length===2,"Unique exact edit");rebuilt=rebuilt.replace(e.old,e.new);}ok(rebuilt===refs.worker,"Exact complete worker reconstruction");
ok(refs.driver===refs.previous_driver.replace("companion_discovery012.yml","companion_discovery014.yml"),"Only driver workflow identity");ok(refs.workflow===refs.previous_workflow.replaceAll("discovery012","discovery014").replace("after discovery009","from compact discovery012"),"Only workflow identities");
function block(s,a,b){const i=s.indexOf(a),j=s.indexOf(b,i+a.length);ok(i>=0&&j>i,"Bounded block");return s.slice(i,j);}
ok(block(refs.worker,"@contextmanager\ndef public_check_budget","def main(a):")===block(refs.previous_worker,"@contextmanager\ndef public_check_budget","def main(a):"),"Nested timers unchanged");
ok(block(refs.worker,"    def admit(","    with ExitStack() as stack:")===block(refs.previous_worker,"    def admit(","    with ExitStack() as stack:"),"Fresh public/nonce admission unchanged");
ok(refs.worker.slice(refs.worker.indexOf("    with ExitStack() as stack:"))===refs.previous_worker.slice(refs.previous_worker.indexOf("    with ExitStack() as stack:")),"Complete execution loop and process finalization unchanged");
const bounds={import_rows:2924,query_passes:2,queries_per_pass:288,history_events:576,extra_interrupted_query_allowance_per_pass:1,at_most_two_admissions_per_query:true,maximum_rows:2924+2*(288+1)*2,support_cap:4096};
ok(bounds.maximum_rows===4080&&bounds.maximum_rows<4096,"Conservative interrupted-query bound");eq(N.query_bounds,bounds,"Runtime/query derivation contract");
const worst={candidate_only:true,public_checked:true,frame_sha256:"f".repeat(64),row:[[4,30,31,32,33,62,91,124],2,[33554431,33554431,33554431,33554431,33554431]],witness:234135,witness_x:[117,118,119,120,121,122,123,124],candidate_gain:234136,origin:{kind:"XY_of_native_search",index:234135,reply:124}},eventBytes=u.bytes(u.encoded(worst)).length;ok(eventBytes<=512&&4080*eventBytes<2*M,"Worst positive event/journal bound");
return{format:"COMPANION-DISCOVERY014-INPUT-AUDIT-V1",candidate_only:true,complete_source:false,input_pins:Object.fromEntries(Object.entries(refs).map(([k,v])=>[k,u.rawMeta(u.bytes(v))])),frame,raw_H8:234136,selected_H8:60395,parent_H8:227856,owned90:6216,initial_X8_live_max_fixed:baseMax,actual_X8_wins:0,XY_invariant:true,target_mask:u.rawMeta(selected),prior_candidate_covered_targets:49602,prior_unknown_targets:10793,prior_unknown_bitset:u.rawMeta(oldUnknown),compact_original_rows:2924-mapped,compact_XY_rows:mapped,imports:2924,import_pool:importPin,masks:377,capacity_allowed_replies:78,priorities:[[20,100,24,104],[100,20,24,104]],query_bounds:bounds,runtime_bounds:{outer_worker_seconds:170,public_check_seconds:3,import_slice_seconds:30,query_seconds:1.5,query_nodes:200000,local_calls:200000,options:128,prepare_wall_seconds:120,worker_process_wall_seconds:210,prepare_rss_kib:393216,worker_rss_kib:245760,process_log_bytes:256*1024,maximum_positive_event_bytes:eventBytes,maximum_positive_journal_bytes:4080*eventBytes,positive_journal_cap:2*M,attempt_journal_cap:2*M,unknown_journal_cap:256*1024,export_file_cap:2*M,export_files_cap:64,export_member_bytes_cap:8*M,export_json_bytes_cap:12*M,export_gzip_bytes_cap:4*M},six_worker_edits_exact:true,timers_and_admission_unchanged:true,driver_except_workflow_path_unchanged:true,fresh_crossing_matching_in_this_audit:false,prior_compaction_matching_evidence:fixed.compaction_audit,native_or_public_certificate_replay:false,local_recurrence_reexecuted:false,saved_selectors_used_for_coverage:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}