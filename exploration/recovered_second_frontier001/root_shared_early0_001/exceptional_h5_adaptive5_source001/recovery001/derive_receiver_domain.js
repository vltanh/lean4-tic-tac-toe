function deriveExceptional5ReceiverDomain(u,git,refs){
"use strict";
const P={"candidate9":{"bytes":57139,"sha256":"9a1dbd44177008db3f5b59742aa0c7bd818e1dc006e6bc168910e679e13d917d","git_blob":"2df0c1d794f5dfee7acd33a095cf6f56b0679777"},"direct40":{"bytes":10481,"sha256":"521da422d5dd53ecd809f0e9a280e1abd54baea2aae670c8eadd2b9861013439","git_blob":"43caf38c67d795c896e451c4a980d7609260b48a"},"pure57":{"bytes":9991,"sha256":"f7d952a89794a2376f3ba43a403a1ed0f28654be9e528bbfdc9d5e62eb6d4049","git_blob":"31b44557c180fdd26a532899561d9b1a1fe59b44"},"counter40":{"bytes":4116,"sha256":"541a7923a64849aaea80bb71c20ae18d7d2d5556021a7020f9bec6b578da2823","git_blob":"5e9ac4d46d3eea770aba9d97ac4d7958dcd24bc5"}};
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=x=>[...new Set(x)].sort((a,b)=>a-b),B=Array.from({length:125},(_,i)=>i),X5=[0,1,60,91,120],O5=[4,30,31,33,62],O6=[4,20,30,31,33,62],ROOTS=[9,40,57],COUNTERS=[[0,37],[0,118],[1,93]];
eq(Object.keys(refs).sort(),Object.keys(P).sort(),"Exact candidate premises");
for(const[k,p]of Object.entries(P)){ok(typeof refs[k]==="string","Raw candidate input");u.checked(u.bytes(refs[k]),p,1<<20);eq(git.gitBlob(u.bytes(refs[k])),p.git_blob,"Exact immutable candidate "+k);}
const n=u.parse(refs.candidate9),d=u.parse(refs.direct40),p=u.parse(refs.pure57),c=u.parse(refs.counter40);
ok(n.candidate_only===true&&n.complete_source===false&&n.ordinary_source_accepted===false,"Nine is unaccepted candidate");
for(const x of [d,p,c])ok(x.candidate_only===true&&x.complete_source===false,"Candidate supplies no source validity");
eq([n.X6,d.X6,p.X6],[9,40,57],"Literal roots");
eq([n.actual_O5,n.O6,d.retimed_O5,d.retimed_O6,p.retimed_O5,p.retimed_O6],[20,30,20,30,20,30],"Upstream proposal timing is preserved as provenance");
eq([d.canonical_O5,d.canonical_O6,p.canonical_O5,p.canonical_O6],[30,20,30,20],"Canonical source timing");
eq(n.actual_o6,O6,"Nine postboard O set");eq(d.after_o6,O6,"Forty postboard O set");eq(p.after_o6,O6,"Fifty-seven postboard O set");
eq(n.counters.map(v=>[v.X7,v.O7,v.forced_X8,v.forced_O8]),[[37,32,34,41],[118,32,34,41]],"Two nine counters");
eq([c.pair,c.O7,c.forced_X8,c.forced_O8],[[40,93],32,34,41],"Forty counter");
const lines=[];
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const A=[a/25|0,(a/5|0)%5,a%5],C=[b/25|0,(b/5|0)%5,b%5],v=C.map((x,i)=>(x-A[i])/4);if(v.every(x=>Number.isInteger(x)&&Math.abs(x)<=1))lines.push(Array.from({length:5},(_,i)=>25*(A[0]+i*v[0])+5*(A[1]+i*v[1])+A[2]+i*v[2]));}
eq(lines.length,109,"Independent cube line enumeration");
const won=x=>lines.some(l=>l.every(y=>x.includes(y))),frames=[],initial=[],counter=[],supportRows=[n.direct_rows.map(v=>v.row),d.used_rows.map(v=>v.row),p.used_rows.map(v=>v.row),[n.counters[0].row],[n.counters[1].row],[c.row]];
eq(supportRows.map(x=>x.length),[38,41,37,1,1,1],"Exact framed support rosters");
for(let f=0;f<6;f++){const root=f<3?f:COUNTERS[f-3][0],first=f<3?null:COUNTERS[f-3][1],base=sort([...X5,ROOTS[root],...(first===null?[]:[first])]),before=sort([...O6,...(first===null?[]:[32])]),variables=B.filter(x=>!base.includes(x)&&!before.includes(x)),selected=variables.flatMap((x,i)=>(f<3?!COUNTERS.some(([r,q])=>r===root&&q===x):x===34)?[i]:[]);
ok(!base.some(x=>before.includes(x))&&!won(base)&&!won(before),"Disjoint nonterminal literal frame");
eq(variables.length,f<3?113:111,"Actual free-cell rank");
eq(new Set(supportRows[f].map(u.encoded)).size,supportRows[f].length,"No duplicate framed supports");
for(const row of supportRows[f]){ok(Array.isArray(row)&&row.length===3,"Three-field candidate row");const[o,axis,masks]=row;eq(o,sort(o),"Sorted unique O support");ok(o.length===before.length+1&&before.every(x=>o.includes(x))&&o.every(x=>Number.isInteger(x)&&x>=0&&x<125&&!base.includes(x))&&!won(o),"Legal preterminal pure handoff");ok(Number.isInteger(axis)&&axis>=0&&axis<=2&&Array.isArray(masks)&&masks.length===5&&masks.every(x=>Number.isInteger(x)&&x>=0&&x<33554432),"Exact planar support shape");}
frames.push({frame:f,root,initial_X7:first,base_x:base,before_o:before,variables,selected_indices:selected,support_rows:supportRows[f]});
for(const x of variables){ok(!won([...base,x]),"Actual X move checked before O");if(f<3)initial.push([root,x,COUNTERS.some(([r,q])=>r===root&&q===x)?"pending":"pure",111]);else{const reply=x===34?41:34,oo=sort([...before,reply]);ok(!base.includes(reply)&&x!==reply&&!before.includes(reply),"Legal actual counter reply");eq(won(oo),x!==34,"Exact actual counter OWIN timing");counter.push([root,first,x,reply,x===34?"pure":"OWIN",x===34?109:0]);}}
}
eq(frames.map(f=>f.selected_indices.length),[111,112,113,1,1,1],"Every selected pure callback");
eq([initial.length,counter.length,counter.filter(x=>x[4]==="OWIN").length],[339,333,330],"Full initial and counter census");
return{format:"EXCEPTIONAL5-INDEPENDENT-RECEIVER-DOMAIN-V1",candidate_only:true,source_completion_claimed:false,source_or_native_execution:false,original_endpoint_reads:0,refs_changed:false,
canonical_H5:91,canonical_O5:30,canonical_O6:20,canonical_x5:X5,canonical_o5:O5,book_X6:ROOTS,counter_pairs:COUNTERS.map(([r,x])=>[ROOTS[r],x]),frame_rows:supportRows.map(x=>x.length),frames,initial_domain:initial,counter_domain:counter,
statistics:{H6_roots:3,H7_interfaces:339,counter_H8_interfaces:333,direct_pure_callbacks:336,counter_callbacks:3,pure_bindings:339,candidate_rows:119,pure_fixture_steps:6661,ordinary_root_fixtures:669,counter_immediate_OWIN:330,forced_pure_handoffs:3},
pure_virtual_steps_by_frame:[56,56,56,55,55,55],ordinary_fixtures_by_book:[333,223,113],initial_domain_sha256:u.sha(u.bytes(initial.map(u.encoded).join(""))),counter_domain_sha256:u.sha(u.bytes(counter.map(u.encoded).join(""))),source_gate_required:true};
}