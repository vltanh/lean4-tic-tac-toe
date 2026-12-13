function auditCompanion006Inputs(targetRaw,hintRaw,seedRaw,u){
"use strict";
const {ok,same}=u,T=u.parse(targetRaw),H=u.parse(hintRaw),S=u.parse(seedRaw),B=Array.from({length:125},(_,i)=>i);
const xy=p=>Math.floor(p/5)%5*25+Math.floor(p/25)*5+p%5,choose=(n,k)=>k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
const f=T.frame,sel=T.selection,excluded=sel.excluded_indices;
ok(T.format==="ALTERNATE-O6-30-COUNTER-CONTINUATION-TARGETS-V1"&&T.candidate_only===true&&T.complete_source===false,"Target scope");
ok(f.name==="alternate30_counter32_h8"&&same(f.base_x,[0,1,34,60,120])&&same(f.before_o,[4,30,31,32,33,62,91]),"Exact primary frame");
ok(f.degree===3&&f.raw===234136&&same(f.variables,B.filter(p=>!f.base_x.includes(p)&&!f.before_o.includes(p)))&&f.variables.length===113,"Exact colex universe");
ok(sel.mode==="all_except_and_without_owned_cells"&&same(sel.exclude_owned_cells,[90])&&excluded.length===64&&same(excluded,[...new Set(excluded)].sort((a,b)=>a-b)),"Compact target filter");
ok(S.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&S.candidate_only===true&&S.complete_source===false&&same(S.frame,f)&&S.fixed_reply===null&&S.supports.length===732,"Exact prior candidate frame");
ok(S.saved_selectors_used===false&&S.finite_books_materialized===false&&same(S.target_selection,{mode:"all_except",excluded_indices:excluded})&&S.target_count===234072,"Prior source filter");
ok(same(u.rawMeta(u.bytes(seedRaw)),{bytes:T.prior_pool.bytes,sha256:T.prior_pool.sha256}),"Pinned prior raw table");
function pop(n){let k=0;while(n){n&=n-1;k++;}return k;}
function encode(indices){return indices[0]+choose(indices[1],2)+choose(indices[2],3);}
function decode(index){let c=2;while(choose(c+1,3)<=index)c++;index-=choose(c,3);let b=1;while(choose(b+1,2)<=index)b++;return[index-choose(b,2),b,c];}
ok(xy(90)===90&&same(f.base_x.map(xy).sort((a,b)=>a-b),f.base_x)&&same(f.before_o.map(xy).sort((a,b)=>a-b),f.before_o),"XY frame/owned90 invariance");
ok(same(excluded.map(i=>encode(decode(i).map(j=>f.variables.indexOf(xy(f.variables[j]))).sort((a,b)=>a-b))).sort((a,b)=>a-b),excluded),"Excluded64 XY invariance");
const owned=new Uint8Array(29267),selected=new Uint8Array(29267),rank=f.variables.indexOf(90);
let owns=0;
for(let a=0;a<113;a++)for(let b=a+1;b<113;b++){if(a===rank||b===rank)continue;const i=encode([a,b,rank].sort((a,b)=>a-b));ok(!excluded.includes(i)&&!(owned[i>>3]&(1<<(i&7))),"Disjoint inactive indices");owned[i>>3]|=1<<(i&7);owns++;}
ok(owns===6216&&T.owned90_count===6216&&same(T.owned90_mask,u.rawMeta(owned)),"Owned90 mask pin");
const prior=u.b64decode(S.unknown_bitset.base64);ok(prior.length===29267&&same(u.rawMeta(prior),{bytes:S.unknown_bitset.bytes,sha256:S.unknown_bitset.sha256}),"Prior diagnostic bitset bytes");
let targetCount=0,priorUnknown=0,unknown=0;
for(let i=0;i<234136;i++){const had=!!(prior[i>>3]&(1<<(i&7)));if(had){ok(!excluded.includes(i),"Prior unknown selection");priorUnknown++;}if(!excluded.includes(i)&&!(owned[i>>3]&(1<<(i&7)))){selected[i>>3]|=1<<(i&7);targetCount++;if(had)unknown++;}}
ok(targetCount===227856&&targetCount===T.target_count&&unknown===98905&&priorUnknown===99376,"Diagnostic domain counts");
ok(same(T.prior_diagnostic_counts,{candidate_covered_without90:128951,unknown_without90:98905}),"Diagnostic count metadata");
function moved(r){const ax=[1,0,2][r[1]],m=[0,0,0,0,0];for(const p of B){const z=[Math.floor(p/25),Math.floor(p/5)%5,p%5],a=[0,1,2].filter(v=>v!==r[1]);if(r[2][z[r[1]]]&(1<<(5*z[a[0]]+z[a[1]]))){const q=xy(p),w=[Math.floor(q/25),Math.floor(q/5)%5,q%5],b=[0,1,2].filter(v=>v!==ax);m[w[ax]]|=1<<(5*w[b[0]]+w[b[1]]);}}return[r[0].map(xy).sort((a,b)=>a-b),ax,m];}
function cmp(a,b){if(typeof a==="number")return a-b;for(let i=0;i<Math.min(a.length,b.length);i++){const n=cmp(a[i],b[i]);if(n)return n;}return a.length-b.length;}
const rows=new Map();
for(const r of S.supports)for(const v of[r,moved(r)]){ok(v[0].length===8&&f.before_o.every(p=>v[0].includes(p))&&!v[0].some(p=>f.base_x.includes(p))&&[0,1,2].includes(v[1])&&v[2].length===5&&v[2].every(n=>Number.isInteger(n)&&n>=0&&n<2**25),"Proposal shape/current O8");rows.set(u.encoded(v),v);}
const imports=[...rows.values()].sort((a,b)=>a[2].reduce((s,v)=>s+pop(v),0)-b[2].reduce((s,v)=>s+pop(v),0)||cmp(a,b));
ok(H.format==="ALTERNATE-O6-30-H8-CAPACITY-HINTS-V1"&&same(H.scopes[0].frame,f)&&H.scopes[0].ranking.length===78,"Same primary hint scope");
ok([24,104,20,100].every(q=>H.scopes[0].ranking.some(r=>r.reply===q)),"New query priorities retain allowed replies");
for(const k of["coverage_validity_inherited","finite_books_materialized","ordinary_opening_complete","concrete_Lean_instance"])ok(T[k]===false,"No source promotion");
let a=7919,b=234136;while(b)[a,b]=[b,a%b];ok(a===1,"Full-cycle scan");
const ceilingRow=[[4,30,31,32,33,62,91,124],2,[33554431,33554431,33554431,33554431,33554431]],ceilingEvent={candidate_only:true,public_checked:true,frame_sha256:"f".repeat(64),row:ceilingRow,witness:234135,witness_x:[0,1,34,60,120,122,123,124],candidate_gain:234136};
const eventOrigins=[{kind:"unchanged_O7_seed_or_XY",index:1463},{kind:"native_search",index:234135,reply:124},{kind:"XY_of_native_search",index:234135,reply:124}];
const eventBytes=eventOrigins.map(origin=>({kind:origin.kind,bytes:u.bytes(u.encoded({...ceilingEvent,origin})).length}));
const maxEvent=Math.max(...eventBytes.map(r=>r.bytes)),maxRows=imports.length+2*2*512;
ok(imports.length===732&&maxRows===2780&&maxRows<4096&&maxEvent===359&&maxEvent<=512&&4096*maxEvent<2**21,"Support/journal bounds");
return{format:"COMPANION-DISCOVERY006-INPUT-AUDIT-V1",candidate_only:true,complete_source:false,input_pins:{targets:u.rawMeta(u.bytes(targetRaw)),hints:u.rawMeta(u.bytes(hintRaw)),seed:u.rawMeta(u.bytes(seedRaw))},frame:f.name,raw:234136,excluded_prior:64,owned90:6216,inactive:6280,owned90_mask:u.rawMeta(owned),target_count:targetCount,initial_unknown_bitset:u.rawMeta(selected),prior_diagnostic:{covered_without90:targetCount-unknown,unknown_without90:unknown,unknown_owning90:priorUnknown-unknown},original_rows:732,imports:imports.length,import_pool_sha256:u.sha(u.bytes(u.encoded(imports))),masks:new Set(imports.flatMap(r=>r[2])).size,capacity_allowed_replies:78,pass_priorities:[[24,104,20,100],[104,24,20,100]],modular_scan:{step:7919,universe:234136,gcd:1},resource_bounds:{query_passes:2,queries_per_pass:512,sparse_history_events:1024,unique_proposals:imports.length,max_new_query_and_XY_rows:2048,max_total_rows:maxRows,support_cap:4096,positive_event_ceiling_bytes:maxEvent,positive_event_origin_sizes:eventBytes,positive_journal_cap_bytes:2097152,positive_journal_bytes_at_support_cap:4096*maxEvent,owned90_mask_bytes:29267,inactive_u32_bytes:25120},native_or_public_certificate_replay:false,saved_selectors_used:false,finite_books_materialized:false};
}