function deriveDiscovery022Seeds(u,refs){
"use strict";const RP={"previous_targets":{"bytes":45736,"sha256":"f92255da919309c4996f59b522293d24140cd303c266ed4e1ad74b118221b20d","git_blob":"43079028f5ae2714b2b272bd2c73dfc1346d1418"},"previous_hints":{"bytes":6885,"sha256":"b5534379640d594d0513d09180b8646a819ba25c8ea3444d21ec0359cabf7240","git_blob":"291b223c11ff9b50d08d93eac7b9c8731af46750"},"union":{"bytes":476987,"sha256":"115fd6d62ce800540a7096c3b86ae2bd1cd92f79b3be75a81466940a3c22f43b","git_blob":"6c22e79c3671d1b46c909c9f474b0dc4707041bf"},"union_audit":{"bytes":479897,"sha256":"841c95d7cad49f409bdd6e4f0fa94749109cc14c9e7eda631074dc5b7b891fbd","git_blob":"e04c2f2c7dda11ca7cf12491b5f6e95630a05b5b"},"original021":{"bytes":43228,"sha256":"b471e5c92dc6aead0bfbbb69838e481940c82f098a319734a2f5cf816e76023a","git_blob":"0dc3fff8c609dcde1699e562c9e598ff5de7770f"},"priorities":{"bytes":20906,"sha256":"bec267b2ccbc995b4a1ee7ade3909015ea667abd266cc6842774e7d6eb0a1c61","git_blob":"55c73958826cb227289d7acf4d2cf0060d9684b0"},"schedule":{"bytes":84648,"sha256":"86b6fce1cbf42f46e67bbe73139b2a05e24e636aa27661bdf7935fa2d7519dca","git_blob":"77e07da7dff0855353c3f597af6d65ee5287e8c9"},"prior_journal":{"bytes":452968,"sha256":"325419577db928a57feca4dd5bdf25606e160feb258cb56afa48d0f538de04c4","git_blob":"5fb9e07f57fb384871379ce9b920b5cdf5710752"},"prior_worker":{"bytes":27393,"sha256":"331ba277a02fffd590b62350a405b1223615cea25458e0b056697a47d7d09d5e","git_blob":"b726b9b0b20c8bd08e8b8cc5aab232ddd8917010"},"reply_hints":{"bytes":40282,"sha256":"d26a8f8a8fe608ca890021a445276141e366c5a7470a5a89c43585264c68ecb8","git_blob":"5fbff5ca6e995a92dd7f5b87a4fd93d513c75db3"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>u.rawMeta(u.bytes(s));
eq(Object.keys(refs).sort(),Object.keys(RP).sort(),"Exact seed inputs");
for(const[k,p]of Object.entries(RP))u.checked(u.bytes(refs[k]),p);
const old=u.parse(refs.previous_targets),h=u.parse(refs.previous_hints),pool=u.parse(refs.union),audit=u.parse(refs.union_audit),source=u.parse(refs.original021),prior=u.parse(refs.priorities),schedule=u.parse(refs.schedule),capacity=u.parse(refs.reply_hints),f=old.frame;
eq(pool.frame,f,"Current frame");eq(source.frame,f,"Original021 frame");eq(schedule.frame,f,"Historical schedule frame");
ok(pool.format==="PRIMARY021-FRESH-UNION-PROPOSALS-V1"&&pool.candidate_covered_targets===6713&&pool.unknown_targets===420&&pool.full60395_candidate_covered===59975&&pool.accepted_primary_positions===59450,"Fresh union premise");
eq(pool.unknown_bitset,audit.unknown_bitset,"Exact audit residual");
ok(audit.old_unaccepted_candidates===469&&audit.new_gains.length===56&&audit.new_unaccepted_candidates===525&&audit.unknown===420,"Exact additive and unknown counts");
ok(prior.format==="PRIMARY021-H5-H6-PRIORITY-V1"&&prior.target_count===420&&prior.rows.length===420&&prior.scan_order.length===420&&prior.regular_count===320&&prior.hard_count===100,"Frozen H5/H6 priority");
ok(prior.candidate_only===true&&prior.complete_source===false,"Conditional priorities only");
const mask={...pool.unknown_bitset};delete mask.set_bits;
const bits=u.b64decode(mask.base64);u.checked(bits,mask);eq(u.b64encode(bits),mask.base64,"Canonical residual bits");
const indices=[];for(let i=0;i<234136;i++)if(bits[i>>3]&(1<<(i&7)))indices.push(i);
ok(indices.length===420,"Literal residual count");eq([...prior.scan_order].sort((a,b)=>a-b),indices,"Priority domain exactly residual");eq(prior.rows.map(r=>r[0]),prior.scan_order,"Priority rows/order agree");
const V=f.variables,decoded=new Map(),selected=new Set(indices);let colex=0;
for(let k=2;k<V.length;k++)for(let j=1;j<k;j++)for(let a=0;a<j;a++,colex++)decoded.set(colex,[...f.base_x,V[a],V[j],V[k]].sort((a,b)=>a-b));
ok(colex===234136,"Colex frame size");
const hard=indices.filter(i=>decoded.get(i).includes(20)&&decoded.get(i).includes(100)),hardSet=new Set(hard),regular=indices.filter(i=>!hardSet.has(i));
ok(hard.length===100&&regular.length===320,"Query partition");
eq(hard,old.hard_query_excluded_indices,"Hard domain unchanged");
ok(prior.scan_order.slice(0,320).every(i=>!hardSet.has(i))&&prior.scan_order.slice(320).every(i=>hardSet.has(i)),"Regular-first scheduling");
eq(prior.scan_order.slice(0,2),[4890,114887],"First H5 priorities");
const hb=new Uint8Array(29267),qb=new Uint8Array(29267);for(const i of indices)(hardSet.has(i)?hb:qb)[i>>3]|=1<<(i&7);
const bitpin=(b,n)=>({encoding:"LSB0-COLEX-BITSET-V1",universe:234136,...u.rawMeta(b),set_bits:n});
ok(schedule.format==="PRIMARY022-HISTORICAL-QUERY-SCHEDULE-PROPOSAL-V1"&&schedule.candidate_only===true&&schedule.complete_source===false&&schedule.prior_coverage_imported===false&&schedule.prior_validity_inherited===false,"Scheduling-only sidecar");
eq(schedule.selected_residual,pool.unknown_bitset,"Schedule exact residual");eq(schedule.prior_journal,pin(refs.prior_journal),"Historical journal pin");eq(schedule.prior_worker,pin(refs.prior_worker),"Historical worker pin");
ok(schedule.regular_targets===320&&schedule.hard_targets_excluded_from_queries===100&&schedule.entries.length===320&&pin(refs.schedule).bytes<=128*1024,"Schedule allocation bound");
const events=refs.prior_journal.trimEnd().split("\n").map(x=>u.parse(x)),past=new Map(),previousSelected=new Set(old.scan_order),rank=capacity.scopes[0].ranking,allowed=new Map(rank.map(r=>[r.reply,r])),fh=u.sha(u.bytes(u.encoded(f))),oldPos=new Map(old.scan_order.map((i,p)=>[i,p]));
ok(refs.prior_journal.endsWith("\n")&&events.length===1007,"Exact complete prior journal");
eq(capacity.scopes[0].frame,f,"Reply-hint frame");
const passCounts={1:0,2:0};let lastPass=1;
for(const e of events){
 ok(e.candidate_only===true&&e.frame_sha256===fh&&previousSelected.has(e.index)&&[1,2].includes(e.pass)&&e.pass>=lastPass,"Historical event identity/pass");
 lastPass=e.pass;passCounts[e.pass]++;
 const x=decoded.get(e.index);eq(e.x,x,"Historical actual X");ok(!(x.includes(20)&&x.includes(100)),"No historical hard query");
 let state=past.get(e.index);if(!state){state={count:0,tried:new Set(),lastGrowth:null};past.set(e.index,state);}
 const leading=e.pass===1?[20,100]:[100,20],preferred=[...leading,24,104,...rank.map(r=>r.reply).filter(q=>![20,100,24,104].includes(q))],choices=preferred.filter(q=>allowed.has(q)&&!x.includes(q)&&!f.before_o.includes(q)),fresh=choices.filter(q=>!state.tried.has(q)),q=fresh.length?fresh[0]:choices.length?choices[state.count%choices.length]:null;
 eq(e.reply,q,"Historical tried-reply scheduling");ok(["UNKNOWN","POSITIVE","NO_LEGAL_SINGLE_BLOCK"].includes(e.result),"Historical result remains a proposal");
 if(q!==null){
  const growth=state.count===0&&e.pass===1?0:Math.min(8,Math.max(2,2*state.count));eq(e.growth,growth,"Historical growth schedule");state.lastGrowth=growth;
  const row=allowed.get(q),axes=[...row.axes].sort((a,b)=>row.totals[a]-row.totals[b]+0||(((a-state.count-e.pass)%3+3)%3)-(((b-state.count-e.pass)%3+3)%3));
  eq(e.axes,axes,"Historical axis order");state.tried.add(q);
 }else ok(e.result==="NO_LEGAL_SINGLE_BLOCK","Missing reply is diagnostic");
 state.count++;
}
eq(passCounts,{1:512,2:495},"Historical completed query counts");
const expected=regular.map(index=>{const p=past.get(index);ok(p&&p.count>=2&&p.count<=4,"Every remaining regular target has bounded history");return{index,x:decoded.get(index),completed_attempts:p.count,tried_replies:[...p.tried].sort((a,b)=>a-b),last_growth:p.lastGrowth,prior_scan_position:oldPos.get(index)};});
eq(schedule.entries,expected,"Exact sidecar reconstructed from original journal");
const counts={};let historicalAttempts=0;for(const e of expected){counts[e.completed_attempts]=(counts[e.completed_attempts]||0)+1;historicalAttempts+=e.completed_attempts;ok(e.tried_replies.length===e.completed_attempts,"Prior replies are distinct");}
eq(counts,{2:161,3:39,4:120},"Historical count histogram");ok(historicalAttempts===919,"Historical scheduling counter total");
const targets={...old,format:"PRIMARY021-UNION-RESIDUAL-TARGETS-V1",target_count:420,target_mask:mask,selection:{mode:"only_pinned_bitset",...Object.fromEntries(["encoding","universe","bytes","sha256"].map(k=>[k,mask[k]]))},prior_candidate_covered:59975,prior_base_candidate_covered:53262,prior_residual_candidate_covered:6188,current020_additional_covered:469,current021_additional_covered:56,accepted_primary_positions:59450,unaccepted_prior_candidate_positions:525,prior_candidate_pool:pin(refs.union),prior_union_audit:pin(refs.union_audit),original021:pin(refs.original021),prior_finder_hints:pin(refs.previous_hints),priority_source:pin(refs.priorities),historical_query_schedule:pin(refs.schedule),previous_query_journal:pin(refs.prior_journal),previous_query_worker:pin(refs.prior_worker),historical_schedule_only:true,scan_order:prior.scan_order,scan_order_sha256:prior.scan_order_sha256,hard_query_excluded_indices:hard,hard_query_excluded_mask:bitpin(hb,100),regular_query_mask:bitpin(qb,320),regular_query_count:320};
delete targets.original020;delete targets.prior_compact_pool;
const masks=[...new Set([...h.masks,...source.supports.flatMap(r=>r[2])])].sort((a,b)=>a-b);
ok(h.masks.length===684&&masks.length===692&&masks.every(n=>Number.isInteger(n)&&n>=0&&n<2**25),"684 prior plus eight new native hints");
const hints={format:"PRIMARY021-FINDER-MASK-HINTS-V1",candidate_only:true,complete_source:false,frame:f,hints_only:true,native_or_public_validity_inherited:false,current_Coverage_prior_imports:0,source_previous_hints:pin(refs.previous_hints),source_original021:pin(refs.original021),mask_count:692,masks};
const result={format:"DISCOVERY022-SEED-DERIVATION-V1",candidate_only:true,complete_source:false,input_pins:RP,target_count:420,regular_query_count:320,hard_target_count:100,prior_candidate_covered:59975,accepted_primary_positions:59450,unaccepted_prior_candidate_positions:525,finder_mask_count:692,old_hint_count:684,new_hint_masks:8,prior_Coverage_rows_imported:0,historical_schedule_only:true,historical_completed_queries:1007,historical_current_target_attempts:919,historical_attempt_histogram:counts,historical_sidecar_pin:pin(refs.schedule),historical_sidecar_cap:131072,current_journal_records_maximum:1024,hard_query_cap_per_pass:0,all_targets_preserved:true,queries_per_pass:512,passes:2,conditional_H6_closed:prior.conditional_O30_H6_roots,conditional_complete_H5:prior.conditional_complete_H5,saved_query_UNKNOWN_is_permanent_exclusion:false,old_journal_records_copied_to_current:false,unexpected_hard_coverage_from_regular_admissions_preserved:true};
return{targets:u.encoded(targets),hints:u.encoded(hints),schedule:refs.schedule,audit:u.encoded(result)};
}
