function derivePrimaryResidual137(u,git,previousRaw,acceptedRaw){
"use strict";const ok=u.ok,old=u.parse(previousRaw),a=u.parse(acceptedRaw);
ok(git.gitBlob(previousRaw)==="534cb5c84491fab91f176bb1ab8e18446362d28c","Exact preceding residual141");
ok(git.gitBlob(acceptedRaw)==="42a4cd1e7b2fba7753326bfc3fad243eec6c0be3","Exact archived accepted regular002");
ok(a.source_accepted===true&&a.original_log_retrievals===1&&a.status==="ACCEPTED_WITH_EXACT_ORIGINAL_ARCHIVE_READBACK","Accepted archived source");
ok(u.same(a.H7,[52621,142524,240757,244563])&&u.same(a.H8,[48132,133696,228213,231840]),"Exact four literal domains");
ok(old.accepted_primary_positions===60254&&old.target_count===141&&old.full_primary_positions===60395&&old.regular_query_count===68&&old.hard_pair_count===73,"Preceding accepted counts");
const frame=old.frame,vars=frame.variables,bytes=u.b64decode(old.target_mask.base64);
u.checked(bytes,old.target_mask,1<<20);ok(frame.raw===234136&&vars.length===113&&frame.degree===3&&old.target_mask.universe===frame.raw,"Exact counter32 frame");
const C=(n,k)=>k===1?n:k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
function triple(index){let v=index,c=2;while(c+1<vars.length&&C(c+1,3)<=v)c++;v-=C(c,3);let b=1;while(b+1<c&&C(b+1,2)<=v)b++;v-=C(b,2);ok(v>=0&&v<b,"Colex remainder");return[vars[v],vars[b],vars[c]];}
const before=[];for(let i=0;i<frame.raw;i++)if((bytes[i>>3]>>(i&7))&1)before.push(i);
ok(before.length===141,"Actual preceding mask population");
ok(u.same(a.H8.map(triple),[[20,24,77],[17,100,104],[20,27,124],[7,100,124]]),"Literal accepted H8 board bindings");
ok(u.same(a.literal_X7,a.H8.map(i=>[0,1,60,120,...triple(i)].sort((x,y)=>x-y))),"Accepted physical boards match counter frame");
for(const i of a.H8){ok(before.includes(i)&&!old.removed_H8_indices.includes(i),"Fresh accepted residual member");bytes[i>>3]&=~(1<<(i&7));}
const after=[];for(let i=0;i<frame.raw;i++)if((bytes[i>>3]>>(i&7))&1)after.push(i);
const hard=after.filter(i=>old.hard_pair.every(p=>triple(i).includes(p))),regular=after.filter(i=>!old.hard_pair.every(p=>triple(i).includes(p)));
ok(after.length===137&&hard.length===73&&regular.length===64,"Exact remaining census");
const added={path:"exploration/recovery_checkpoint/progress208/review/regular_source002_accepted.json",...u.rawMeta(u.bytes(acceptedRaw)),git_blob:git.gitBlob(acceptedRaw)};
return{...old,format:"PRIMARY-H7-RESIDUAL137-V1",accepted_primary_positions:60258,target_count:137,regular_query_count:64,hard_pair_count:73,target_mask:{...old.target_mask,...u.rawMeta(bytes),base64:u.b64encode(bytes)},accepted_sources:old.accepted_sources.concat([added]),previous_residual:{path:"exploration/recovery_checkpoint/progress204/research/residual141.json",...u.rawMeta(u.bytes(previousRaw)),git_blob:git.gitBlob(previousRaw)},regular002_original_already_accepted:true,removed_regular002_H7:a.H7,removed_regular002_H8:a.H8,removed_H8_indices:old.removed_H8_indices.concat(a.H8).sort((x,y)=>x-y),accepted_positions_are_external_premises:true,accepted_sources_revalidated_here:false,whole_frame_complete:false,concrete_Lean_instance:false,ordinary_opening_complete:false};
}
