function aggregateFanoutResiduals(records,pilotProposals,retainedFinite,finiteScreen){
 const batches=records.map(r=>r.batch),lookup=new Map(records.map(r=>[r.batch,r]));
 const key=a=>a.slice().sort((a,b)=>a-b).join(","),pre=new Map(),post=new Map(),proposals=batches.flatMap(b=>lookup.get(b).proposals).concat(pilotProposals||[]);
 let bindings=0,batchLocal=0;
 for(const b of batches){const index=lookup.get(b);bindings+=index.missing.bindings;batchLocal+=index.missing.tasks.length;for(const t of index.missing.tasks){const rec=pre.get(t.key)||{key:t.key,x:t.x8,o:t.before_o7,tactics:t.tactics,arrivals:[],donors:[]};if(JSON.stringify(rec.x)!==JSON.stringify(t.x8)||JSON.stringify(rec.o)!==JSON.stringify(t.before_o7)||JSON.stringify(rec.tactics)!==JSON.stringify(t.tactics))throw Error("pre mismatch");rec.arrivals.push({batch:b,bindings:t.bindings});pre.set(t.key,rec);
 if(t.tactics.xwin||t.tactics.forced_replies.length!==1)throw Error("Residual is not single-four");
 const q=t.tactics.forced_replies[0],oo=[...t.before_o7,q].sort((a,b)=>a-b),pk=key(t.x8)+"|"+key(oo),p=post.get(pk)||{key:pk,x:t.x8,o:oo,arrivals:[],donors:[]};
 p.arrivals.push({batch:b,pre_key:t.key,bindings:t.bindings,reply:q});post.set(pk,p);}}
 const donorInfo=p=>({batch:p.batch,parent:p.parent,xp:p.xp,reply:p.reply,pre_key:p.key,post_key:p.post_key,finite:p.finite,source_status:p.source_status,candidate:p.candidate,receipt:p.receipt,payload:p.payload});
 for(const p of proposals){if(pre.has(p.key))pre.get(p.key).donors.push(donorInfo(p));if(post.has(p.post_key))post.get(p.post_key).donors.push(donorInfo(p));}
 const pres=[...pre.values()].sort((a,b)=>a.key<b.key?-1:1),posts=[...post.values()].sort((a,b)=>a.key<b.key?-1:1);
 const finite=finiteScreen(retainedFinite,posts.map(p=>({key:p.key,x:p.x,o:p.o})));
 return{format:"MAIN24-FANOUT002-GLOBAL-RESIDUAL-REUSE-INDEX-V1",source_run:49006650322,source_head:"5b03ac0a40b94fb4e6076db4bced7c2a2094015d",batches,remaining_bindings:bindings,batch_local_remaining_boards:batchLocal,distinct_pre_O8_boards:pre.size,distinct_forced_post_O8_boards:post.size,pre_O8_groups:pres,post_O8_groups:posts,finite_screen:finite,exact_pre_donor_groups:pres.filter(p=>p.donors.length).length,exact_post_donor_groups:posts.filter(p=>p.donors.length).length,donors_are_proposals_only:true,fresh_actual_or_cold_reuse_executed:false,policies_modified:false};
}
