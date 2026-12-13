function auditCompanion013Inputs(u,refs){
"use strict";
const {ok,same,parse,bytes,rawMeta,encoded,sha}=u,eq=(a,b,m)=>ok(same(a,b),m);
const prefix="exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery013";
const roster=parse(refs.pins),files=refs.files;
ok(roster.format==="COMPANION-DISCOVERY-INPUTS-V1"&&roster.candidate_only===true&&roster.complete_source===false,"Roster boundary");
ok(roster.basis_head==="b403faca1de5fb0ae5f719c560c620ca82d9d4b4","Frozen147 basis");
eq(Object.keys(files).sort(),Object.keys(roster.files).sort(),"Exact executable/data closure");
for(const [path,pin]of Object.entries(roster.files)){ok(typeof files[path]==="string","Raw input");u.checked(bytes(files[path]),pin,2<<20);}
const S=parse(files[prefix+"/seeds/h8_candidates.json"]),H=parse(files[prefix+"/seeds/h9_candidates.json"]),T=parse(files[prefix+"/seeds/targets.json"]),M=parse(files[prefix+"/seeds/global_mask_hints.json"]);
const P=parse(refs.primary012),oldM=parse(refs.old_masks);
u.checked(bytes(refs.primary012),{bytes:301923,sha256:"5970afbaba218a598b0dfd7e4e560b8390b8d9137b1c2b24cf5303338cf8ddb8"},1<<20);
u.checked(bytes(refs.old_masks),{bytes:5605,sha256:"f4c8717ade0a89f4e1438a6cc7b151d2a721ab1db8f9c7ce49e5d8e9557dd648"},1<<16);
const active=[753,1444,38578,42546,103098,104248,106877,108032,123740,140876,171301,181797,197571,198061,203431,203833,246791,246904],B=Array.from({length:125},(_,i)=>i),BASE=[0,1,60,120],BEFORE=[4,30,31,33,62,91],sort=a=>a.slice().sort((a,b)=>a-b),lines=[],coords=B.map(p=>[p/25|0,(p/5|0)%5,p%5]);
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const x=coords[a],y=coords[b],v=y.map((p,i)=>(p-x[i])/4);if(v.some(p=>!Number.isInteger(p)||Math.abs(p)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(x[0]+k*v[0])+5*(x[1]+k*v[1])+x[2]+k*v[2]));}
ok(lines.length===109,"All geometry");
const won=x=>lines.some(l=>l.every(p=>x.includes(p))),status=(x,o)=>{const live=lines.filter(l=>!l.some(p=>o.includes(p))),holes=[...new Set(live.filter(l=>l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))))],tails=live.filter(l=>l.filter(p=>x.includes(p)).length===3).map(l=>l.filter(p=>!x.includes(p)));return {max:Math.max(...live.map(l=>l.filter(p=>x.includes(p)).length)),holes:sort(holes),fork:tails.some((t,i)=>tails.slice(0,i).some(v=>!same(t,v)&&t.some(p=>v.includes(p))))};};
function quiet(x,o){const z=status(x,o);return !won(x)&&!z.holes.length&&!z.fork;}
function frame(name,base,before){return{name,base_x:sort(base),before_o:sort(before),degree:1,variables:B.filter(p=>!base.includes(p)&&!before.includes(p)),raw:125-base.length-before.length};}
const broadVars=B.filter(p=>!BASE.includes(p)&&!BEFORE.includes(p));
const colex=x=>x.filter(p=>!BASE.includes(p)).map(p=>broadVars.indexOf(p)).sort((a,b)=>a-b).reduce((n,r,i)=>n+(i===0?r:i===1?r*(r-1)/2:r*(r-1)*(r-2)/6),0);
function pc(n){let k=0;for(;n;n&=n-1)k++;return k;}
function cmp(a,b){if(Array.isArray(a)){for(let i=0;i<Math.min(a.length,b.length);i++){const d=cmp(a[i],b[i]);if(d)return d;}return a.length-b.length;}return a-b;}
function imports(rows,f){const dedup=new Map();for(const row of rows){ok(Array.isArray(row)&&row.length===3,"Flat row");const [o,axis,masks]=row;eq(o,sort([...new Set(o)]),"Sorted O");ok(o.length===f.before_o.length+1&&f.before_o.every(p=>o.includes(p))&&!o.some(p=>f.base_x.includes(p)),"Current final O");ok([0,1,2].includes(axis)&&masks.length===5&&masks.every(h=>Number.isInteger(h)&&h>=0&&h<33554432),"Mask shape");for(const p of [...f.base_x,...o]){const ij=coords[p].filter((_,a)=>a!==axis);ok(!(masks[coords[p][axis]]&(1<<(5*ij[0]+ij[1]))),"Reserved cells disjoint from fixed occupied");}dedup.set(encoded(row),row);}
return [...dedup.values()].sort((a,b)=>a[2].reduce((n,h)=>n+pc(h),0)-b[2].reduce((n,h)=>n+pc(h),0)||cmp(a,b));}
let matchingQueries=0,witnesses=0;
function mark(rows,f){const values=Array(f.raw).fill(0),base=f.base_x;
for(let ri=0;ri<rows.length;ri++){const [o,axis,masks]=rows[ri],layer=coords.map(x=>x[axis]),excluded=B.map(p=>{const ij=coords[p].filter((_,a)=>a!==axis);return o.includes(p)||!!(masks[layer[p]]&(1<<(5*ij[0]+ij[1])));}),slots=lines.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>layer[p]===layer[l[0]])).map(l=>l.filter(p=>!base.includes(p)&&!excluded[p])).sort((a,b)=>a.length-b.length).flatMap(l=>[l,l]);
for(let i=0;i<f.raw;i++){if(values[i])continue;const xp=f.variables[i],x=[...base,xp];matchingQueries++;if(excluded[xp]||won(x)||slots.some(s=>s.filter(p=>p!==xp).length<2))continue;
const owner=new Int16Array(125);owner.fill(-1);const seen=new Int16Array(125);let stamp=0;function aug(s){for(const p of slots[s])if(p!==xp&&seen[p]!==stamp){seen[p]=stamp;if(owner[p]<0||aug(owner[p])){owner[p]=s;return true;}}return false;}let pass=true;for(let s=0;s<slots.length;s++){stamp++;if(!aug(s)){pass=false;break;}}if(!pass)continue;const counts=new Uint8Array(slots.length);for(let p=0;p<125;p++)if(owner[p]>=0){const si=owner[p];ok(!x.includes(p)&&!excluded[p]&&slots[si].includes(p),"Actual matching assignment");counts[si]++;}ok(counts.every(n=>n===1),"All crossing slots assigned");values[i]=ri+1;witnesses++;}
}return values;}
eq(S.entries.map(e=>e.H7_index),active,"H8 parents");eq(H.entries.map(e=>e.H7_index),active,"H9 parents");eq(T.active_parents,active,"Target parents");
ok(S.entries.reduce((n,e)=>n+e.supports.length,0)===494&&H.entries.reduce((n,e)=>n+e.supports.length,0)===74,"Seed sizes");
const unionMasks=sort([...new Set([...oldM.masks,...S.entries.flatMap(e=>e.supports.flatMap(r=>r[2])),...H.entries.flatMap(e=>e.supports.flatMap(r=>r[2])),...P.supports.flatMap(r=>r[2])])]);eq(M.masks,unionMasks,"Exact mask-hint derivation");ok(M.mask_count===810&&unionMasks.length===810,"810 mask hints");
const frames=[],counterTranscript=[];let h8Covered=0,h9Covered=0,h8Rows=0,h9Rows=0,owins=0;
for(let k=0;k<18;k++){const e=S.entries[k],he=H.entries[k],target=T.entries[k],i=active[k],f=frame("alternate30_forced_h8_"+i,e.frame.base_x,e.frame.before_o),cf=frame("retiming44_counter32_h9_"+i,[...f.base_x,34],[...f.before_o,32]);
eq(e.frame,f,"H8 frame");eq(target.frame,f,"Target H8");eq(he.frame,cf,"H9 frame");ok(f.raw===111&&cf.raw===109&&colex(f.base_x)===i,"Actual colex");
eq(f.before_o,sort([...BEFORE,e.forced_O7]),"Forced O7");eq(status(f.base_x,BEFORE).holes,[e.forced_O7],"Unique forced hole");ok(!won(f.base_x)&&!won(f.before_o),"Nonterminal parent");
eq(e.unknown_X8,target.unknown_X8,"Same original gap cells");eq(he.target_X8_cells,target.unknown_X8,"Same selected H9 cells");eq(he.target_indices,target.unknown_X8.map(p=>cf.variables.indexOf(p)),"Selected H9 indices");
ok(f.variables.every(p=>quiet([...f.base_x,p],f.before_o)),"All111 H8 quiet");ok(he.target_indices.every(j=>quiet([...cf.base_x,cf.variables[j]],cf.before_o)),"Selected H9 quiet");
const dr=imports(e.supports,f),cr=imports(he.supports,cf),dv=mark(dr,f),cv=mark(cr,cf);
ok(dr.length<=37&&cr.length<=10,"Per-frame input bounds");eq(f.variables.filter((p,j)=>!dv[j]),target.unknown_X8,"Fresh H8 gap census");
const covered=he.target_indices.filter(j=>cv[j]).length;eq(cf.variables.filter((p,j)=>he.target_indices.includes(j)&&!cv[j]),he.unknown_X8,"Fresh H9 gap census");
h8Covered+=dv.filter(Boolean).length;h9Covered+=covered;h8Rows+=dr.length;h9Rows+=cr.length;
for(const xp of target.unknown_X8){const x8=sort([...f.base_x,xp]),o8=cf.before_o;ok(![32,34].some(p=>x8.includes(p)||f.before_o.includes(p))&&!won(o8),"Legal counter32");
const callbacks=B.filter(p=>!x8.includes(p)&&!o8.includes(p));ok(callbacks.length===109&&callbacks.includes(34),"Exactly109 X9 moves");for(const p of callbacks){const x9=sort([...x8,p]);ok(!won(x9),"X-before-O nonwin");if(p===34){eq(x9,sort([...cf.base_x,xp]),"Historical X8 / forcedX9 mapping");counterTranscript.push([i,xp,p,"H9"]);}else{ok(!x9.includes(34)&&!o8.includes(34)&&won([...o8,34]),"Actual ordinary O9 win");counterTranscript.push([i,xp,p,34,"OWIN"]);owins++;}}}
frames.push({H7_index:i,H8:{frame:f,rows:dr.length,import_pool_sha256:sha(bytes(encoded(dr))),covered:dv.filter(Boolean).length,unknown:111-dv.filter(Boolean).length,selector_sha256:sha(bytes(encoded(dv)))},H9:{frame:cf,rows:cr.length,import_pool_sha256:sha(bytes(encoded(cr))),targets:he.target_indices.length,covered,unknown:he.target_indices.length-covered,selected_unknown_cells:cf.variables.filter((p,j)=>he.target_indices.includes(j)&&!cv[j]),selector_sha256:sha(bytes(encoded(cv)))}});
}
ok(h8Rows===494&&h9Rows===74&&h8Covered===1881&&h9Covered===83&&owins===12636,"Exact proposal census");
const oldTimer=refs.worker011.slice(refs.worker011.indexOf("@contextmanager\ndef public_check_budget"),refs.worker011.indexOf("\ndef frame_main")),newWorker=files[prefix+"/worker.py"],newTimer=newWorker.slice(newWorker.indexOf("@contextmanager\ndef public_check_budget"),newWorker.indexOf("\ndef frame_main"));
eq(oldTimer.replace("10-second allowance","per-frame allowance"),newTimer,"Unchanged nested timer");
const admission=w=>w.slice(w.indexOf("    def admit("),w.indexOf("    with ExitStack()"));
eq(admission(refs.worker011).replace(">= MAX_SUPPORTS",">= support_cap"),admission(newWorker),"Same fresh probe/check/fsync/nonce admission");
eq(files[prefix+"/driver.py"],refs.driver011.replaceAll("companion_discovery011","companion_discovery013"),"Driver identity-only delta");
const bound={H8_rows:494,H9_rows:18*109,total_rows:494+18*109,max_finder_masks:810+5*109,
 normal_members_upper:18*8+18*7+14,
 raw_export_upper:18*((2+2+4+16+16+128+256+32)<<10)+18*((2+2+4+16+128+256+32)<<10)+(1024+8+64+64+10*128)*1024,
 native_queries_upper:18*2*64,max_frame_snapshots:10,max_snapshots_per_shard:60,largest_nominal_shard_seconds:150,
 process_wall_seconds:210,prepare_rss_kib:393216,search_rss_kib:245760};
ok(bound.normal_members_upper<=512&&bound.raw_export_upper<(32<<20),"Unchanged export bounds");
return{format:"COMPANION-DISCOVERY013-INPUT-AUDIT-V1",candidate_only:true,complete_source:false,basis_head:roster.basis_head,
 runtime_inputs:Object.keys(roster.files).length,parents:18,frame_count:36,H8_targets:1998,H8_seed_rows:h8Rows,H8_candidate_covered:h8Covered,H8_unknown:117,
 H9_targets:117,H9_seed_rows:h9Rows,H9_candidate_covered:h9Covered,H9_unknown:34,H9_open_parents:frames.filter(r=>r.H9.unknown).map(r=>r.H7_index),initial_candidate_complete_parents:frames.filter(r=>!r.H9.unknown).map(r=>r.H7_index),
 matching_queries:matchingQueries,checked_actual_matching_witnesses:witnesses,local_games_replayed_here:false,native_public_admission_required:true,
 counter_callbacks:counterTranscript.length,actual_O9_wins:owins,counter_transcript:rawMeta(bytes(encoded(counterTranscript))),bounds:bound,frames,
 prior_selectors_used:false,source_validity_inherited:false,new_original_job_log_retrievals:0};
}
