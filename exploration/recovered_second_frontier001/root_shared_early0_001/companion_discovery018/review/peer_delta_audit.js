function reviewDiscovery018Delta(u,g,refs){
"use strict";
const check=(v,m)=>{if(!v)throw Error(m);};
const d=u.parse(refs.delivery), ed=u.parse(refs.ledger).edits;
check(ed.length===16,"16 edits");
let worker=refs.baseline_worker;
for(const [i,e] of ed.entries()){check(worker.split(e.from).length===2,"unique edit "+i);worker=worker.replace(e.from,e.to);}
check(worker===refs.worker,"worker exact replay");
check(refs.baseline_driver.replaceAll("companion_discovery017","companion_discovery018")===refs.driver,"driver identity");
check(refs.baseline_workflow.replaceAll("companion_discovery017","companion_discovery018").replaceAll("companion-discovery017","companion-discovery018").replace("name: Primary H8 residual discovery with mask hints","name: Primary H8 residual discovery prioritized by H6 closure")===refs.workflow,"workflow identities and label");
const t=u.parse(refs.targets), hint=u.parse(refs.hints), roster=u.parse(refs.roster);
check(Object.keys(roster.files).length===28,"28 files");
const mask=u.b64decode(t.target_mask.base64);
check(u.same(u.rawMeta(mask),{bytes:29267,sha256:"f0a76f46114122a7505fdc9fa902854d0594fa01970397404d6249a03694089c"}),"mask");
check(u.b64encode(mask)===t.target_mask.base64,"canonical base64");
const selected=i=>Boolean(mask[i>>3]&(1<<(i&7))), f=t.frame;
check(f.raw===234136&&f.degree===3&&f.variables.length===113,"frame");
check(u.same(f.base_x,[0,1,34,60,120])&&u.same(f.before_o,[4,30,31,32,33,62,91]),"frame board");
const counts={}, hard=[], seen=[], orbits=new Set(), positions=new Map(f.variables.map((p,i)=>[p,i]));
const choose=(n,k)=>k===1?n:k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
let index=0, forks=0;
for(let k=2;k<113;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++,index++){
 if(!selected(index))continue;
 const triple=[f.variables[i],f.variables[j],f.variables[k]], x=g.sort(f.base_x.concat(triple)), status=g.status(x,f.before_o);
 check(!g.won(x)&&status.live_max<=3,"quiet selected");
 if(status.fork)forks++;
 counts[status.live_max]=(counts[status.live_max]||0)+1;
 seen.push(index);if(x.includes(20)&&x.includes(100))hard.push(index);
 const sw=triple.map(g.xy).map(p=>positions.get(p)).sort((a,b)=>a-b);
 check(sw.every(Number.isInteger),"XY variables");
 const other=sw.reduce((a,v,k)=>a+choose(v,k+1),0);
 check(selected(other),"XY closed");orbits.add(Math.min(index,other));
}
check(index===234136&&seen.length===3337&&forks===0,"selected census");
check(u.same(counts,{"1":74,"2":2566,"3":697})&&orbits.size===1688,"quiet XY census");
check(u.same(t.scan_order.slice().sort((a,b)=>a-b),seen),"priority permutation");
check(u.sha(u.bytes(u.encoded(t.scan_order)))===t.scan_order_sha256,"priority hash");
check(t.scan_order_rule==="filtered_single_gap_H6_priority_with_hard_pair_last","priority rule");
check(hard.length===100&&u.same(t.scan_order.slice(-100).sort((a,b)=>a-b),hard),"hard last");
check(t.scan_order.slice(0,-100).every(i=>!hard.includes(i)),"hard absent earlier");
check(t.prior_candidate_covered===57058&&57058+3337===60395&&t.current_Coverage_prior_imports===0,"separate prior");
check(u.same([t.prior_base_candidate_covered,t.prior_union_additional_covered,t.prior_repair_additional_covered],[53262,3770,26]),"prior breakdown");
check(hint.hints_only===true&&hint.native_or_public_validity_inherited===false&&hint.current_Coverage_prior_imports===0,"hint boundary");
check(hint.mask_count===619&&hint.masks.length===619&&u.same(hint.masks,[...new Set(hint.masks)].sort((a,b)=>a-b))&&hint.masks.every(n=>Number.isInteger(n)&&n>=0&&n<(1<<25)),"hint masks");
check(u.same(hint.source_union,t.prior_candidate_pool)&&u.same(hint.source_compact,t.prior_compact_pool)&&u.same(hint.source_repair,t.prior_hall_repair_pool),"hint lineage");
for(const [key,suffix]of[["worker","/worker.py"],["driver","/driver.py"],["targets","/seeds/targets.json"],["hints","/seeds/mask_hints.json"],["roster","/pins.json"],["ledger","/review/worker_edits.json"],["workflow","/companion_discovery018.yml"]]){
const p=d.files.find(p=>p.path.endsWith(suffix));check(p&&u.same(u.rawMeta(u.bytes(refs[key])),{bytes:p.bytes,sha256:p.sha256}),"delivery pin "+key);
}
return {format:"COMPANION018-INDEPENDENT-DELTA-REVIEW-V1",worker_edits:16,driver_identity_only:true,workflow_identity_and_label_only:true,selected:3337,quiet_live_max:counts,XY_orbits:orbits.size,priority_sha256:t.scan_order_sha256,hard_pair_targets_last:100,hint_masks:619,current_import_rows:0,prior_candidate_covered:57058,current_row_bound:2052,original_outputs_read:false,Python_or_native_executed:false,candidate_only:true,complete_source:false};
}