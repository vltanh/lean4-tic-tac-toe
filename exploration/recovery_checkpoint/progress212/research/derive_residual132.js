function derivePrimaryResidual132(u,git,previousRaw,acceptedRaw){
"use strict";const ok=u.ok,old=u.parse(previousRaw),a=u.parse(acceptedRaw);
ok(git.gitBlob(previousRaw)==="1ade2ad81b6865bb99e905f557c346d0a2d09607","Exact preceding residual137");
ok(git.gitBlob(acceptedRaw)==="e66d7dcad138a10e5ed61ad6d715670063dd72b5","Exact archived accepted adaptive003");
ok(a.source_accepted===true&&a.original_log_retrievals===1&&a.status==="ACCEPTED_WITH_EXACT_ORIGINAL_ARCHIVE_READBACK","Accepted archived source");
ok(u.same(a.H7,[121673,122097,122933,124130,133878])&&u.same(a.H8,[113752,114109,114907,116066,125418]),"Exact five literal domains");
ok(old.accepted_primary_positions===60258&&old.target_count===137&&old.full_primary_positions===60395&&old.regular_query_count===64&&old.hard_pair_count===73,"Preceding accepted counts");
const frame=old.frame,vars=frame.variables,bytes=u.b64decode(old.target_mask.base64);
u.checked(bytes,old.target_mask,1<<20);ok(frame.raw===234136&&vars.length===113&&frame.degree===3&&old.target_mask.universe===frame.raw,"Exact counter32 frame");
const C=(n,k)=>k===1?n:k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
function triple(index){let v=index,c=2;while(c+1<vars.length&&C(c+1,3)<=v)c++;v-=C(c,3);let b=1;while(b+1<c&&C(b+1,2)<=v)b++;v-=C(b,2);ok(v>=0&&v<b,"Colex remainder");return[vars[v],vars[b],vars[c]];}
const before=[];for(let i=0;i<frame.raw;i++)if((bytes[i>>3]>>(i&7))&1)before.push(i);
ok(before.length===137,"Actual preceding mask population");
ok(u.same(a.H8.map(triple),[[20,22,100],[20,41,100],[20,61,100],[20,81,100],[20,100,102]]),"Literal accepted H8 board bindings");
ok(u.same(a.literal_X7,a.H8.map(i=>[0,1,60,120,...triple(i)].sort((x,y)=>x-y))),"Accepted physical boards match counter frame");
for(const i of a.H8){ok(before.includes(i)&&!old.removed_H8_indices.includes(i),"Fresh accepted residual member");bytes[i>>3]&=~(1<<(i&7));}
const after=[];for(let i=0;i<frame.raw;i++)if((bytes[i>>3]>>(i&7))&1)after.push(i);
const hard=after.filter(i=>old.hard_pair.every(p=>triple(i).includes(p))),regular=after.filter(i=>!old.hard_pair.every(p=>triple(i).includes(p)));
ok(after.length===132&&hard.length===68&&regular.length===64,"Exact remaining census");
const added={path:"exploration/recovery_checkpoint/progress212/review/adaptive_source003_accepted.json",...u.rawMeta(u.bytes(acceptedRaw)),git_blob:git.gitBlob(acceptedRaw)};
return{...old,format:"PRIMARY-H7-RESIDUAL132-V1",accepted_primary_positions:60263,target_count:132,regular_query_count:64,hard_pair_count:68,target_mask:{...old.target_mask,...u.rawMeta(bytes),base64:u.b64encode(bytes)},accepted_sources:old.accepted_sources.concat([added]),previous_residual:{path:"exploration/recovery_checkpoint/progress208/research/residual137.json",...u.rawMeta(u.bytes(previousRaw)),git_blob:git.gitBlob(previousRaw)},adaptive003_original_already_accepted:true,removed_adaptive003_H7:a.H7,removed_adaptive003_H8:a.H8,removed_H8_indices:old.removed_H8_indices.concat(a.H8).sort((x,y)=>x-y),accepted_positions_are_external_premises:true,accepted_sources_revalidated_here:false,whole_frame_complete:false,concrete_Lean_instance:false,ordinary_opening_complete:false};
}
