function deriveH63100ReceiptDepths(u,refs){
"use strict";
const RP={"roots":{"bytes":91114,"sha256":"3008b460d3c6727128bcc4cbb71064fb5d5c24ddad861c4d4191663dd37cdd77"},"routing":{"bytes":330182,"sha256":"c46001634f77b9220fdb378da137a7099a73e0abae8c846d6560156206028845"},"interfaces":{"bytes":24306,"sha256":"d6dca4436fb9b470e60c36f49e300637557cdec5b0ce4d2606860523c1c98f0d"},"fixtures":{"bytes":19082,"sha256":"57dc321ccdf8acba405bbc975e5fa72a6ec330e74a48c0e160d8e6a06690806b"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m);
eq(Object.keys(refs).sort(),Object.keys(RP).sort(),"Exact depth references");
for(const[k,p]of Object.entries(RP))u.checked(u.bytes(refs[k]),p);
const roots=u.parse(refs.roots),routing=u.parse(refs.routing),expected=u.parse(refs.interfaces),fixtures=u.parse(refs.fixtures).fixtures;
const roles=["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002"];
eq(routing.role_names,roles,"Exact role codes");ok(roots.count===3100&&roots.roots.length===3100,"Exact roots");
const flags=u.b64decode(routing.base64);u.checked(flags,routing);ok(u.b64encode(flags)===routing.base64&&flags.length===246905,"Canonical routing");
const board=Array.from({length:125},(_,i)=>i),base=[0,1,60,120],before=[4,30,31,33,62,91],variables=board.filter(p=>!base.includes(p)&&!before.includes(p)),rank=new Map(variables.map((p,i)=>[p,i]));
const global=board.filter(p=>![0,1,120,4,31,33,62,91].includes(p)),grank=new Map(global.map((p,i)=>[p,i]));
const C2=n=>n*(n-1)/2,C3=n=>n*(n-1)*(n-2)/6,colex=v=>{const p=v.slice().sort((a,b)=>a-b);return p[0]+C2(p[1])+C3(p[2]);};
const finite=new Map(expected.reachable_finite_entries.map(v=>[v.role+":"+v.H7_index,v.expected_remaining]));
ok(finite.size===34,"All finite entries");
const batches=Array.from({length:20},(_,number)=>({number,depths:[0,0,0],role_handoffs:Object.fromEntries(roles.map(r=>[r,0])),roots:0,interfaces:0,first_root:null,last_root:null}));
let total=0;const finiteMultiplicity={};for(let ordinal=0;ordinal<roots.roots.length;ordinal++){
const [id,a,b]=roots.roots[ordinal],x=[...base,a,b],batch=batches[Math.floor(ordinal/160)];
ok(a<b&&rank.has(a)&&rank.has(b)&&colex([a,b,60].map(p=>grank.get(p)))===id,"Exact H6 index");
ok(!ordinal||roots.roots[ordinal-1][0]<id,"Ordered unique roots");
batch.roots++;if(batch.first_root===null)batch.first_root=id;batch.last_root=id;
for(const move of board)if(!x.includes(move)&&!before.includes(move)){
const index=colex([a,b,move].map(p=>rank.get(p))),role=roles[flags[index]-1];ok(role,"Every child assigned");
let depth;if(role==="direct")depth=0;else if(["primary","alternate","primary002"].includes(role))depth=1;else{ok(role!=="narrow","No narrow interface in additive scope");depth=finite.get(role+":"+index);ok(depth===1||depth===2,"Exact finite depth");finiteMultiplicity[role+":"+index]=(finiteMultiplicity[role+":"+index]||0)+1;}
batch.depths[depth]++;batch.role_handoffs[role]++;batch.interfaces++;total++;
}}
ok(total===350300,"All legal interfaces");
for(const [i,b]of batches.entries()){const e=expected.runtime_batches[i];eq([b.number,b.roots,b.interfaces,b.first_root,b.last_root],[e.number,e.H6_roots,e.interfaces,e.first_root,e.last_root],"Exact batch");eq(b.role_handoffs,e.role_handoffs,"Exact per-batch roles");}
const sums=batches.reduce((s,b)=>s.map((v,i)=>v+b.depths[i]),[0,0,0]);
eq(sums,[248981,101300,19],"Exact global depths");
eq(Object.fromEntries(sums.map((n,i)=>[String(i),n])),expected.reply_remaining_counts,"Published depth census");
const nested={};for(const f of fixtures)if(f.expected_remaining===2)(nested[f.role]??=[]).push(f.H7_index);
for(const role in nested)nested[role]=[...new Set(nested[role])].sort((a,b)=>a-b);
eq(Object.keys(nested).sort(),["finite22","finite26","finite4"],"All depth2 roles");
const table=batches.map(b=>b.depths);
return u.encoded({format:"O30-H63100-RECEIVER-DEPTH-DERIVATION-V1",raw_input_pins:RP,runtime_H6_starts:3100,runtime_X7_interfaces:350300,runtime_batch_size:160,runtime_batches:20,per_batch_depths:table,global_depths:sums,finite_interface_multiplicity:finiteMultiplicity,expected_nested_decrements:nested,depth_table_sha256:u.sha(u.bytes(u.encoded(table))),child_validity_assumed:false,Python_or_native_execution:false,complete_source:false});
}