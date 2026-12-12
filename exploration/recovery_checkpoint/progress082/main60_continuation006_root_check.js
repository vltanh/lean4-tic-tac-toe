function checkMain60Continuation006Root(bundle, authority, authorityRaw, codec) {
 const normalize=v=>v&&typeof v==="object"?(Array.isArray(v)?v.map(normalize):Object.fromEntries(Object.entries(v).sort(([a],[b])=>a < b ? -1 : a > b ? 1 : 0).map(([k,x])=>[k,normalize(x)]))):v;
 const eq=(a,b)=>JSON.stringify(normalize(a))===JSON.stringify(normalize(b)),pin=v=>({bytes:v.bytes,sha256:v.sha256});
 const need=(ok,m)=>{if(!ok)throw Error(m);},read=n=>JSON.parse(bundle.files[n].raw);
 const v=bundle.value,pre="exploration/recovered_second_frontier001/adversarial/main60_continuation006",out=pre+"/runs/actions-48997856076-1";
 need(v.source_run==="48997856076"&&v.source_head==="16b5c9a82541c7310fcc44d7f90e6461433bb8dc"&&v.candidate_only===true&&v.complete_source===false&&v.source_or_opening_completion_claim===false,"run scope");
 const expected=Object.fromEntries(Object.entries(authority.files).map(([n,p])=>[n,pin(p)]));
 expected[pre+"/authority.json"]={bytes:codec.utf8Bytes(authorityRaw).length,sha256:codec.sha256Bytes(codec.utf8Bytes(authorityRaw))};
 need(Object.keys(expected).length===53&&eq(v.inputs,expected),"fixed53");
 const preparation=read("preparation.json"),seed=read("seed.json"),union=read("union/report.json"),zero=read("zero_query.json"),result=read("run_result.json"),latest=read("latest/report.json"),lease=read("work/inputs.json"),manifest=read("latest/manifest.json"),pointer=read("work/latest.json");
 need(eq(preparation.inputs,expected),"preparation inputs");
 const copies=Object.fromEntries(Object.entries(authority.runtime_copies).map(([name,source])=>[out+"/runtime/"+name,pin(authority.files[source])]));
 const copied={format:"MAIN60-CONTINUATION006-PRIVATE-COPIES-V1",candidate_only:true,complete_source:false,mapping:authority.runtime_copies,source_inputs:expected,old_runtime_or_lease_reused:false};
 const encoded=JSON.stringify(normalize(copied))+"\n";
 copies[out+"/runtime/copied_inputs.json"]={bytes:codec.utf8Bytes(encoded).length,sha256:codec.sha256Bytes(codec.utf8Bytes(encoded))};
 need(eq(copies,preparation.copies)&&Object.keys(copies).length===12,"private exact copies");
 const prepared={...expected,...copies,[out+"/preparation.json"]:pin(bundle.files["preparation.json"])};
 need(Object.keys(prepared).length===66,"prepared66");
 for(const r of [seed,union,zero,read("run_plan.json")])need(eq(r.inputs,prepared),"prepared closure");
 for(const[n,p]of Object.entries(lease.inputs))need(eq(prepared[n],p),"lease subset");
 for(const n of union.loaded_repository_files)need(!!prepared[n],"loaded input");
 need(seed.original_records===31921&&seed.duplicate_originals===0&&seed.attempt_records===29051&&seed.attempts_are_scheduling_only===true&&seed.compact_hints_preserve_all_occurrences===true&&!seed.union_coverage_claim&&!seed.worker_lease_or_selector_seeded,"seed scope");
 need(eq(seed.positive_prefix,{bytes:10214894,sha256:"911f49751d6ba78fa2552c8f6901436627ce0b5716b64da231c879c0e642b1ef"})&&eq(seed.attempt_prefix,{bytes:4595323,sha256:"61a6b19e26a333ae3a058614f10aa2c1aba36ec56bba384e1d03940bad2b2b8f"}),"seed pins");
 need(union.input_originals===31921&&union.covered===7086478&&union.retained_originals===31726&&eq(union.smoke_prefix,authority.expected_smoke_prefix)&&union.runtime_restored&&union.no_old_selector_or_source_validity_premise,"union");
 need(eq(union.seed,pin(bundle.files["seed.json"]))&&eq(zero.union_report,pin(bundle.files["union/report.json"]))&&eq(zero.worker_lease,pin(bundle.files["work/inputs.json"])),"report bindings");
 need(zero.all_selector_flags_and_rows_equal&&zero.original_seed_unchanged&&zero.covered===union.covered&&zero.retained_originals===union.retained_originals&&!zero.complete_source,"zero");
 need(result.error===null&&result.rounds_passed===3&&result.rounds_requested===3&&!result.complete_source&&result.candidate_only,"round result");
 need(eq(result.rounds,read("progress.json").rounds)&&eq(result.profile,authority.profile),"round plan");
 need(pointer.snapshot===out+"/work/snapshots/pass004"&&eq(pointer.manifest,pin(bundle.files["latest/manifest.json"]))&&eq(manifest.files["report.json"],pin(bundle.files["latest/report.json"])),"last snapshot");
 const base=[0,1,120],before=[4,31,33,60,62,91],variables=Array.from({length:125},(_,i)=>i).filter(i=>!base.includes(i)&&!before.includes(i));
 const choose=(n,k)=>{let v=1;for(let i=1;i<=k;i++)v=v*(n-i+1)/i;return n<k?0:v;};
 const lines=[];for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){if([a,b,c].find(x=>x!==0)!==1)continue;for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)if([x+4*a,y+4*b,z+4*c].every(i=>i>=0&&i<5))lines.push(Array.from({length:5},(_,t)=>25*(x+t*a)+5*(y+t*b)+z+t*c));}
 need(lines.length===109,"geometry");
 function board(x,index,q){need(x.length===7&&eq([...new Set(x)].sort((a,b)=>a-b),x)&&base.every(i=>x.includes(i))&&x.every(i=>Number.isInteger(i)&&i>=0&&i<125&&!before.includes(i)),"board");const parts=x.filter(i=>!base.includes(i)).map(i=>variables.indexOf(i));need(parts.length===4&&parts.reduce((s,i,k)=>s+choose(i,k+1),0)===index,"colex");need(Number.isInteger(q)&&q>=0&&q<125&&!x.includes(q)&&!before.includes(q),"reply");const holes=new Set();for(const line of lines){if(line.some(i=>before.includes(i)))continue;const free=line.filter(i=>!x.includes(i));need(free.length>0,"actual X win");if(free.length===1)holes.add(free[0]);}need(holes.size===0||(holes.size===1&&holes.has(q)),"forced reply");}
 const parseJournal=n=>{const raw=bundle.files[n].raw;need(raw.endsWith("\n"),"complete journal");return raw.trimEnd().split("\n").map(JSON.parse);};
 const positives=parseJournal("new_positive.jsonl"),attempts=parseJournal("new_attempts.jsonl"),seen=new Set(),bindings=new Set();
 let gains=0;for(const r of positives){need(r.candidate_only&&r.public_checked&&r.frame_sha256==="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31","positive");const row=r.row;need(row.length===3&&row[0].length===7&&eq([...new Set(row[0])].sort((a,b)=>a-b),row[0])&&before.every(i=>row[0].includes(i))&&[0,1,2].includes(row[1])&&row[2].length===5&&row[2].every(i=>Number.isInteger(i)&&i>=0&&i<2**25),"allocation");const q=row[0].find(i=>!before.includes(i));board(r.witness_x,r.witness,q);const key=JSON.stringify(row);need(!seen.has(key),"duplicate new original");seen.add(key);need(Number.isInteger(r.origin.index)&&r.origin.index>=0&&r.origin.index<7160245&&r.origin.kind==="native"&&Number.isInteger(r.candidate_gain)&&r.candidate_gain>0,"origin");gains+=r.candidate_gain;bindings.add(r.origin.index+":"+q);}
 let pos=0,unknown=0;for(const r of attempts){need(r.frame_sha256==="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31","attempt frame");board(r.x,r.index,r.reply);if(r.result==="POSITIVE"){pos++;need(bindings.has(r.index+":"+r.reply),"attempt binding");}else{need(r.result==="UNKNOWN","attempt result");unknown++;}}
 need(positives.length===361&&attempts.length===384&&pos===361&&unknown===23&&bindings.size===361&&gains===3783,"journal totals");
 let previous=union.covered,queries=0,natives=0,maxRss=0;
 for(let i=0;i<3;i++){const r=result.rounds[i];need(r.round===i+1&&r.covered>=previous&&r.queries<=128&&r.rss<=245760&&r.parameters.seed===authority.profile.seeds[i]&&eq(r.parameters.axes,[1,2,0])&&r.parameters.search_budget_seconds===170&&r.parameters.reconstruction_budget_seconds===600,"bounded round");previous=r.covered;queries+=r.queries;natives+=r.positive_queries;maxRss=Math.max(maxRss,r.rss);}
 need(previous===7090261&&queries===384&&natives===361&&maxRss===211316&&latest.covered===previous&&latest.retained_originals===32087&&eq(latest.remaining_by_flag,{"0":66665,"1":11,"2":3299,"3":9}),"latest totals");
 need(eq(result.rounds[2].manifest,pin(bundle.files["latest/manifest.json"]))&&eq(result.rounds[2].remaining_by_flag,latest.remaining_by_flag),"latest binding");
 need(latest.covered+66665+3299+9===7160234&&union.covered+70448+3299+9===7160234,"exhaustive counts");
 return {format:"MAIN60-CONTINUATION006-ROOT-RECOVERY-CHECK-V1",source_run:48997856076,source_head:v.source_head,identical_authenticated_envelopes:2,all18_member_hashes_and_git_blobs:true,fixed_inputs:53,prepared_inputs:66,exact_private_copy_pins:true,originals:31921,fresh_union_covered:7086478,zero_query_full_equality_report_bound:true,native_queries:384,new_originals:361,unknown_attempts:23,new_actual_boards_and_colex_checked:361,new_candidate_positions:3783,final_covered:7090261,final_retained_originals:32087,remaining_quiet:66665,remaining_four:3299,remaining_fork:9,max_reported_round_rss_kib:maxRss,all_source_completion_claims_false:true,certificate_replay_performed_by_root:false};
}
