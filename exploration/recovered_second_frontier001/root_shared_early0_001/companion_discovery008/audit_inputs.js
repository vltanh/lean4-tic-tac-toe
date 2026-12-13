function auditCompanion008Inputs(targetRaw,hintRaw,seedRaw,u){
"use strict";
const {ok,same}=u,T=u.parse(targetRaw),H=u.parse(hintRaw),S=u.parse(seedRaw),B=Array.from({length:125},(_,i)=>i),f=T.frame,sel=T.selection;
const xy=p=>Math.floor(p/5)%5*25+Math.floor(p/25)*5+p%5,choose=(n,k)=>k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
ok(T.format==="ALTERNATE-O6-30-QUIET-ENDPOINT-TARGETS-V1"&&T.candidate_only===true&&T.complete_source===false,"Target scope");
ok(f.name==="alternate30_quiet_endpoint_h7"&&same(f.base_x,[0,1,60,120])&&same(f.before_o,[4,30,31,33,62,91]),"Exact H7 frame");
ok(f.degree===3&&f.raw===246905&&same(f.variables,B.filter(p=>!f.base_x.includes(p)&&!f.before_o.includes(p)))&&f.variables.length===115,"Exact colex universe");
ok(same(sel,{mode:"owns_any_without_owned_cells",owns_any:[32,34],exclude_owned_cells:[90]}),"Exact compact selection");
ok(same(u.rawMeta(u.bytes(seedRaw)),{bytes:T.prior_pool.bytes,sha256:T.prior_pool.sha256}),"Pinned prior table");
ok(S.format==="COMPANION-PURE-CANDIDATES-V1"&&S.candidate_only===true&&S.complete_source===false&&S.fixed_reply===null&&S.saved_selectors_used===false&&S.ordinary_opening_complete===false&&S.supports.length===693,"Prior proposal scope");
ok(S.frame.name==="force30_free_o7"&&S.frame.degree===2&&S.frame.raw===6441&&same(S.frame.base_x,f.base_x.concat(90).sort((a,b)=>a-b))&&same(S.frame.before_o,f.before_o),"Only old fixedX90 removed");
ok([32,34,90].every(p=>xy(p)===p)&&same(f.base_x.map(xy).sort((a,b)=>a-b),f.base_x)&&same(f.before_o.map(xy).sort((a,b)=>a-b),f.before_o),"Frame/filter XY invariance");
const lines=[];for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){const d=[dx,dy,dz];if(d.every(v=>v===0)||d.find(v=>v!==0)!==1)continue;for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){const s=[x,y,z];if(d.some((a,j)=>(a===1&&s[j]!==0)||(a===-1&&s[j]!==4)))continue;lines.push(Array.from({length:5},(_,k)=>(x+k*dx)*25+(y+k*dy)*5+z+k*dz));}}
ok(lines.length===109,"Ordinary winning lines");
const mask=new Uint8Array(30864),indices=[],hist={};
for(let c=2;c<115;c++)for(let b=1;b<c;b++)for(let a=0;a<b;a++){const cells=[f.variables[a],f.variables[b],f.variables[c]];if(cells.includes(90)||!cells.some(p=>p===32||p===34))continue;const i=a+choose(b,2)+choose(c,3),x=new Set(f.base_x.concat(cells));mask[i>>3]|=1<<(i&7);indices.push(i);let high=0;for(const l of lines){if(l.some(p=>f.before_o.includes(p)))continue;let n=0;for(const p of l)if(x.has(p))n++;high=Math.max(high,n);}hist[high]=(hist[high]||0)+1;}
ok(indices.length===12544&&T.target_count===12544&&same(hist,{"1":3161,"2":9191,"3":192}),"Exact quiet selection");
ok(same(T.selected_mask,u.rawMeta(mask))&&(mask[mask.length-1]&254)===0,"Selected-mask pin and unused bits");
function pop(n){let k=0;while(n){n&=n-1;k++;}return k;}
function moved(r){const ax=[1,0,2][r[1]],m=[0,0,0,0,0];for(const p of B){const z=[Math.floor(p/25),Math.floor(p/5)%5,p%5],a=[0,1,2].filter(v=>v!==r[1]);if(r[2][z[r[1]]]&(1<<(5*z[a[0]]+z[a[1]]))){const q=xy(p),w=[Math.floor(q/25),Math.floor(q/5)%5,q%5],b=[0,1,2].filter(v=>v!==ax);m[w[ax]]|=1<<(5*w[b[0]]+w[b[1]]);}}return[r[0].map(xy).sort((a,b)=>a-b),ax,m];}
function cmp(a,b){if(typeof a==="number")return a-b;for(let i=0;i<Math.min(a.length,b.length);i++){const n=cmp(a[i],b[i]);if(n)return n;}return a.length-b.length;}
const rows=new Map();for(const r of S.supports)for(const v of[r,moved(r)]){ok(v[0].length===7&&f.before_o.every(p=>v[0].includes(p))&&!v[0].some(p=>f.base_x.includes(p))&&[0,1,2].includes(v[1])&&v[2].length===5&&v[2].every(n=>Number.isInteger(n)&&n>=0&&n<2**25),"Current O7 proposal shape");rows.set(u.encoded(v),v);}
const imports=[...rows.values()].sort((a,b)=>a[2].reduce((s,v)=>s+pop(v),0)-b[2].reduce((s,v)=>s+pop(v),0)||cmp(a,b));
ok(imports.length===694&&u.sha(u.bytes(u.encoded(imports)))==="e640a30af2bd8480d457b0d409c4c44a28018ad34aa28d4ab2b026e36241a5d3","Exact normalized imports");
ok(H.format==="ALTERNATE-O6-30-QUIET-ENDPOINT-H7-HINTS-V1"&&H.candidate_only===true&&H.complete_source===false&&same(H.frame,f)&&H.global_reply_count===115&&H.available_free_cells_after_reply===111&&H.allowed_global_replies===H.ranking.length,"Hint scope");
ok([20,100,24,104].every(q=>H.ranking.some(r=>r.reply===q))&&!H.ranking.some(r=>r.reply===90),"Preferred replies and checked q90 exclusion");
for(const k of["coverage_validity_inherited","finite_books_materialized","ordinary_opening_complete","concrete_Lean_instance"])ok(T[k]===false,"No source promotion");
let a=7919,b=246905;while(b)[a,b]=[b,a%b];ok(a===1,"Full-cycle scan");
const ceilingRow=[[4,30,31,33,62,91,124],2,[33554431,33554431,33554431,33554431,33554431]],ceilingEvent={candidate_only:true,public_checked:true,frame_sha256:"f".repeat(64),row:ceilingRow,witness:246904,witness_x:[0,1,60,120,122,123,124],candidate_gain:246905},origins=[{kind:"same_O7_seed_or_XY",index:693},{kind:"native_search",index:246904,reply:124},{kind:"XY_of_native_search",index:246904,reply:124}];
const eventBytes=origins.map(origin=>({kind:origin.kind,bytes:u.bytes(u.encoded({...ceilingEvent,origin})).length})),maxEvent=Math.max(...eventBytes.map(r=>r.bytes)),maxRows=imports.length+2048;
ok(maxRows===2742&&maxRows<4096&&maxEvent<=512&&4096*maxEvent<2097152,"Support/journal bounds");
return{format:"COMPANION-DISCOVERY008-INPUT-AUDIT-V1",candidate_only:true,complete_source:false,input_pins:{targets:u.rawMeta(u.bytes(targetRaw)),hints:u.rawMeta(u.bytes(hintRaw)),seed:u.rawMeta(u.bytes(seedRaw))},frame:f.name,raw:246905,target_count:12544,selection:sel,winning_lines:109,selected_live_max_histogram:hist,selected_wins:0,selected_fours:0,selected_mask:u.rawMeta(mask),selected_index_array_bytes:50176,unused_mask_bits:7,original_rows:693,imports:imports.length,import_pool_sha256:u.sha(u.bytes(u.encoded(imports))),masks:new Set(imports.flatMap(r=>r[2])).size,capacity_allowed_replies:H.ranking.length,pass_priorities:[[20,100,24,104],[100,20,24,104]],modular_scan:{step:7919,universe:246905,gcd:1},resource_bounds:{query_passes:2,queries_per_pass:512,sparse_history_events:1024,max_total_rows:maxRows,support_cap:4096,positive_event_ceiling_bytes:maxEvent,positive_event_origin_sizes:eventBytes,positive_journal_bytes_at_support_cap:4096*maxEvent},native_or_public_certificate_replay:false,saved_selectors_used:false,finite_books_materialized:false};
}