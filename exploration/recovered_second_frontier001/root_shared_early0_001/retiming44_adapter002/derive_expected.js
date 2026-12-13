function deriveRetiming44Expected(u,g,peer){
"use strict";
const {ok,same,encoded,bytes,rawMeta}=u,eq=(a,b,m)=>ok(same(a,b),m);
ok(peer.format==="RETIMING44-ROLE-INTERFACE-GEOMETRY-V1"&&peer.roots===44&&peer.interfaces===4972,"Peer geometry contract");
const base=[0,1,120],before=[4,31,33,62,91],mainBefore=g.sort([...before,60]),broadBase=g.sort([...base,60]),broadBefore=g.sort([...before,30]);
const roles={main60:4928,direct:2,finite26:20,finite22:22};
const special={direct:[243,48873],finite26:[317,494,703,847,897,902,51129,55798,104270,108053,122453,123718,126593,127881,127903,139473,140853,198066,203837,240463],finite22:[748,753,1369,1438,1444,38578,42546,103098,104248,106877,108032,123740,140876,171301,181797,197571,198061,203431,203833,246791,246903,246904]};
const frame={base_x6:base,before_o5:before,reply_o6:"unique_winning_hole",admitted_H6:44,legal_X7_interfaces:4972,main60_handoffs:4928,special_handoffs:44,role_handoffs:roles,special_indices:special,local_H6_only:true,whole_H6_router_complete:false};
const choose=(n,k)=>{if(n<k)return 0;let r=1;for(let j=1;j<=k;j++)r=r*(n-j+1)/j;ok(Number.isSafeInteger(r),"Exact colex");return r;};
function index(x,b,o,k){const v=g.B.filter(p=>!b.includes(p)&&!o.includes(p)),a=x.filter(p=>!b.includes(p));ok(a.length===k&&b.every(p=>x.includes(p))&&!x.some(p=>o.includes(p)),"Frame");return a.reduce((s,p,j)=>s+choose(v.indexOf(p),j+1),0);}
const parents=[],exceptional=[],regular=[],roleRows=[],mainIndices=[],fixtures=[];
const counts={main60:0,direct:0,finite26:0,finite22:0};let previous=-1;
for(const parent of peer.parents){
 const i=parent.H6_index,x=parent.x6,q=parent.reply_O6;
 ok(i>previous&&index(x,base,before,3)===i,"Ordered literal parent");previous=i;
 eq(g.status(x,before).holes,[q],"Forced actual O6");ok(!g.won(x)&&!g.won([...before,q]),"Earlier actual terminals");
 parents.push([i,x,q]);const moves=g.B.filter(p=>!x.includes(p)&&!before.includes(p)&&p!==q);
 ok(moves.length===113,"113 children");let first=null;
 for(const xp of moves){
  const xx=g.sort([...x,xp]),isSpecial=xp===60,v=isSpecial?broadBefore:mainBefore,b=isSpecial?broadBase:base;
  const ci=index(xx,b,v,isSpecial?3:4),answer=isSpecial?30:60;
  const role=isSpecial?Object.keys(special).find(r=>special[r].includes(ci)):"main60";
  ok(role&&!g.won(xx)&&!g.won(v),"Safe child frame");eq(g.status(xx,v).holes,[q],"Unique virtual reply");
  eq(g.status(v,xx).holes,[],"No prior O win on next move");eq(g.sort([...v,q]),g.sort([...before,q,answer]),"Exact actual/virtual board equality");
  counts[role]++;roleRows.push([i,xp,role,ci,q,answer]);
  const row=[i,xp,ci,q,answer];if(isSpecial)exceptional.push(row);else{regular.push(row);mainIndices.push(ci);if(first===null)first=xp;}
 }
 fixtures.push({H6_index:i,first_X7:first,reverse:false,role:"main60"},{H6_index:i,first_X7:60,reverse:true,role:parent.special.role});
}
eq(counts,roles,"Exact role counts");ok(new Set(mainIndices).size===4928,"Unique main60 indices");mainIndices.sort((a,b)=>a-b);
const regularPin=rawMeta(bytes(encoded(regular))),rolePin=rawMeta(bytes(encoded(roleRows)));
eq(regularPin,peer.original_regular_transcript,"Prior exact regular transcript");eq(rolePin,peer.role_transcript,"Independent exact four-role transcript");
const geometry={format:"RETIMING44-GEOMETRY-V2",frame,parents,exceptional,main60_indices:mainIndices,
 regular_transcript:regularPin,role_transcript:rolePin,role_handoffs:roles,all_special_indices_bound:true,
 all_actual_and_virtual_X7_nonwinning:true,all_earlier_O_boards_nonwinning:true,all_forced_replies_unique:true,all_handoff_boards_identical:true};
return {geometry,fixture_plan:fixtures,geometry_bytes:rawMeta(bytes(encoded(geometry))),source_execution_claimed:false,accepted_finite22_required:true};
}
