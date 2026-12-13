function deriveRetiming44Handoffs(u,g,geometry,mainRaw,finite26Raw,finite22Raw){
"use strict";const {ok,same,parse,encoded,bytes,rawMeta}=u,eq=(a,b,m)=>ok(same(a,b),m);
const pins={main60:{bytes:1196718,sha256:"d2a82d4b38de0ee29a9518c9c7a7e5ee62a4aec7648b02a6110a64d07424a068"},
 finite26:{bytes:14839,sha256:"c5c2e4a89628029f5d2413651eec66eed2afb096ed3c8bd4fd508b824814c4b8"},
 finite22:{bytes:12815,sha256:"c447b9530313f18f8c82e1a20bba865ef1e830d4ce0a9d486365b00ac469f1ab"}};
const raw={main60:mainRaw,finite26:finite26Raw,finite22:finite22Raw},rows={};
for(const role of Object.keys(raw)){eq(rawMeta(bytes(raw[role])),pins[role],role+" index bytes");const index=parse(raw[role]);ok(index.candidate_only===true&&index.complete_source===false,"Data validity not inherited");rows[role]=new Map();for(const e of index.entries){ok(!rows[role].has(e.index),"Unique child index");rows[role].set(e.index,e);}ok(rows[role].size==={main60:3125,finite26:26,finite22:22}[role],"Child index census");}
const choose=(n,k)=>{if(n<k)return 0;let r=1;for(let j=1;j<=k;j++)r=r*(n-j+1)/j;ok(Number.isSafeInteger(r),"Exact combinadic");return r;};
function index(x,b,o){const v=g.B.filter(p=>!b.includes(p)&&!o.includes(p));return x.filter(p=>!b.includes(p)).reduce((s,p,j)=>s+choose(v.indexOf(p),j+1),0);}
let transcript="",counts={},first={},nested={};for(const role of ["main60","direct","finite26","finite22"])counts[role]={};
for(const [i,x,q]of geometry.parents)for(const xp of g.B.filter(p=>!x.includes(p)&&!geometry.frame.before_o5.includes(p)&&p!==q)){
 const xx=g.sort([...x,xp]),special=xp===60,b=special?[0,1,60,120]:[0,1,120],o=special?[4,30,31,33,62,91]:[4,31,33,60,62,91],ci=index(xx,b,o);
 const role=special?Object.keys(geometry.frame.special_indices).find(r=>geometry.frame.special_indices[r].includes(ci)):"main60";ok(role,"Declared special role");
 const entry=rows[role]&&rows[role].get(ci),remaining=role==="direct"?0:entry?entry.remaining:0;
 if(role==="finite26"||role==="finite22")ok(entry,"Literal finite child present");
 if(entry)ok(entry.reply===q&&[1,2].includes(remaining),"Indexed forced reply");
 ok(!g.won([...o,q]),"No initial O7 terminal");counts[role][remaining]=(counts[role][remaining]||0)+1;
 transcript+=encoded([i,xp,role,ci,q,special?30:60,remaining,"CONTINUE"]);
 if(!first[role])first[role]={H6_index:i,xp,child_index:ci,remaining};
 if(remaining===2&&!nested[role])nested[role]={H6_index:i,xp,child_index:ci,remaining};
}
eq(counts,{main60:{"0":2036,"1":2823,"2":69},direct:{"0":2},finite26:{"1":18,"2":2},finite22:{"1":4,"2":18}},"Actual first-reply depth census");
return {format:"RETIMING44-EXPECTED-HANDOFFS-V2",role_remaining_counts:counts,handoff_transcript:rawMeta(bytes(transcript)),first_role_probes:first,nested_role_probes:nested,
 child_index_pins:pins,complete_source:false,finite22_accepted_default_still_required:true};
}
