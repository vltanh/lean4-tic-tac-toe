function derivePrimaryResidual141(u,git,previousRaw,acceptedRaw){
"use strict";const ok=u.ok,old=u.parse(previousRaw),a=u.parse(acceptedRaw);
ok(git.gitBlob(previousRaw)==="83cceddbc196fb2011e089e7805337f0cb4b7068","exact preceding residual143");
ok(git.gitBlob(acceptedRaw)==="207774e67401cb2236bafe62881b9fb57cc9b794","exact accepted regular001");
ok(a.source_accepted===true&&a.original_log_retrievals===1&&a.status==="ACCEPTED_WITH_EXACT_ORIGINAL_ARCHIVE_READBACK","accepted archived source");
ok(u.same(a.H7,[2251,142514])&&u.same(a.H8,[2251,133686]),"exact two domains");
ok(old.accepted_primary_positions===60252&&old.target_count===143&&old.full_primary_positions===60395&&old.regular_query_count===70&&old.hard_pair_count===73,"preceding counts");
const frame=old.frame,vars=frame.variables,bytes=u.b64decode(old.target_mask.base64);
u.checked(bytes,old.target_mask,1<<20);ok(frame.raw===234136&&vars.length===113&&frame.degree===3&&old.target_mask.universe===frame.raw,"exact counter32 frame");
const C=(n,k)=>k===1?n:k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
function triple(index){let v=index,c=2;while(c+1<vars.length&&C(c+1,3)<=v)c++;v-=C(c,3);let b=1;while(b+1<c&&C(b+1,2)<=v)b++;v-=C(b,2);ok(v>=0&&v<b,"colex remainder");return[vars[v],vars[b],vars[c]];}
const before=[];for(let i=0;i<frame.raw;i++)if((bytes[i>>3]>>(i&7))&1)before.push(i);
ok(before.length===143,"actual original mask population");ok(u.same(triple(2251),[20,24,27])&&u.same(triple(133686),[7,100,104]),"literal native H8 board binding");
for(const i of a.H8){ok(before.includes(i)&&!old.removed_H8_indices.includes(i),"fresh accepted residual member");bytes[i>>3]&=~(1<<(i&7));}
const after=[];for(let i=0;i<frame.raw;i++)if((bytes[i>>3]>>(i&7))&1)after.push(i);
const hard=after.filter(i=>old.hard_pair.every(p=>triple(i).includes(p))),regular=after.filter(i=>!old.hard_pair.every(p=>triple(i).includes(p)));
ok(after.length===141&&hard.length===73&&regular.length===68,"exact remaining census");
const added={path:"exploration/recovery_checkpoint/progress204/review/regular_source001_accepted.json",...u.rawMeta(u.bytes(acceptedRaw)),git_blob:git.gitBlob(acceptedRaw)};
return{...old,format:"PRIMARY-H7-RESIDUAL141-V1",accepted_primary_positions:60254,target_count:141,regular_query_count:68,hard_pair_count:73,target_mask:{...old.target_mask,...u.rawMeta(bytes),base64:u.b64encode(bytes)},accepted_sources:old.accepted_sources.concat([added]),previous_residual:{path:"exploration/recovery_checkpoint/progress198/research/residual143.json",...u.rawMeta(u.bytes(previousRaw)),git_blob:git.gitBlob(previousRaw)},regular001_original_already_accepted:true,removed_regular001_H7:a.H7,removed_regular001_H8:a.H8,removed_H8_indices:old.removed_H8_indices.concat(a.H8).sort((x,y)=>x-y),accepted_positions_are_external_premises:true,accepted_sources_revalidated_here:false,whole_frame_complete:false,concrete_Lean_instance:false,ordinary_opening_complete:false};
}