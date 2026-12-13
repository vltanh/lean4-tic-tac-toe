function planPrimary017HallRepairs(u,refs){
"use strict";const ok=u.ok,pins={
pool:{bytes:262108,sha256:"c856d301531deef1cb6fe94a20938942bab7855300d825b21c3faa4181a8db40"},
priorities:{bytes:205417,sha256:"9eb1bc44cb18c29de1e30b3a43cbb77b399dd22ce951bedc4038d34ccd0b6031"}};
for(const[n,p]of Object.entries(pins))u.checked(u.bytes(refs[n]),p,1<<20);
const pool=u.parse(refs.pool),priority=u.parse(refs.priorities);
ok(pool.supports.length===1752&&pool.unknown_targets===3363&&priority.rows.length===3363,"Exact donor and residual domain");
const coords=Array.from({length:125},(_,p)=>[p/25|0,(p/5|0)%5,p%5]),rows=pool.supports.map((row,i)=>{
const[o,a,m]=row,holes=new Uint8Array(125);for(let p=0;p<125;p++){const c=coords[p],ij=c.filter((_,j)=>j!==a);holes[p]=!!(m[c[a]]&(1<<(5*ij[0]+ij[1])));}
const q=o.filter(p=>!pool.frame.before_o.includes(p));ok(q.length===1,"one donor reply");return{index:i,q:q[0],holes};});
const groups=new Map();let pairs=0,eligible=0;
for(const target of priority.rows){
const[index,,a,b,c,closing,counts]=target,variables=[a,b,c];
if(variables.includes(20)&&variables.includes(100))continue;
const weight=1+32*closing.length+Math.max(0,12-Math.min(...counts));eligible++;
for(const row of rows){pairs++;if(variables.includes(row.q))continue;const blocked=variables.filter(p=>row.holes[p]);if(blocked.length!==1)continue;
const removed=blocked[0],key=row.index+":"+removed;let plan=groups.get(key);
if(!plan){plan={original_row:row.index,removed_cell:removed,witness_indices:[],priority_weight:0,closing_weight:0};groups.set(key,plan);}
plan.priority_weight+=weight;plan.closing_weight+=closing.length;
if(plan.witness_indices.length<64)plan.witness_indices.push(index);
}}
ok(groups.size<100000,"Bounded proposal groups");
const all=[...groups.values()].sort((a,b)=>b.closing_weight-a.closing_weight||b.priority_weight-a.priority_weight||b.witness_indices.length-a.witness_indices.length||a.original_row-b.original_row||a.removed_cell-b.removed_cell);
const plans=all.slice(0,1024).map(({original_row,removed_cell,witness_indices})=>({original_row,removed_cell,witness_indices}));
return{format:"PRIMARY017-HALL-REPAIR004-SEARCH-PLAN-V1",candidate_only:true,complete_source:false,input_pins:pins,donor_rows:1752,residual_targets:3363,eligible_targets:eligible,donor_target_pairs:pairs,group_count:groups.size,plans,ranking:"Descending accumulated H6 closure weight, then total target priority, then witness count, then donor ordinal and removed cell.",excluded_hard_pair:[20,100],source_completion_claimed:false};
}
