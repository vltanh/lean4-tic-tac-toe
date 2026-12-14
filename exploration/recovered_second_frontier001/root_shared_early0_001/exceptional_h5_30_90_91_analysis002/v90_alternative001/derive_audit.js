function auditV90Alternative(u,g,local,capacity,refs){
"use strict";
const table=u.parse(refs.table),old=u.parse(refs.interfaces),screen=u.parse(refs.initial_screen),pilot=u.parse(refs.pilot_search);
const X4=[0,1,60,120],O4=[4,31,33,62],X5=[0,1,60,90,120],O5=[4,30,31,33,62],X6=[0,1,60,90,91,120],O6=[4,30,31,32,33,62],X7=[0,1,34,60,90,91,120];
for(const[x,o]of [[X4,O4],[X5,O4],[X5,O5],[X6,O5],[X6,O6],[X7,O6]])u.ok(!x.some(p=>o.includes(p))&&!g.won(x)&&!g.won(o),"actual prefix timing");
const r=old.H5_91_candidate_counter.rows.find(r=>r.X6===90);u.ok(r&&u.same(r.x6,X6)&&u.same(r.after_O6,O6)&&u.same(r.forced_board,X7),"prior exact forced branch");
let forced=0,off=0;for(const p of g.B)if(!X6.includes(p)&&!O6.includes(p)){u.ok(!g.won([...X6,p]),"X7-before-O7");forced++;if(p!==34){u.ok(g.won([...O6,34]),"actual off-branch OWIN");off++;}}
u.ok(forced===113&&off===112,"forced interface");
const ranking=[];
for(const q of g.B)if(!X7.includes(q)&&!O6.includes(q)){
 const before=g.sort([...O6,q]);u.ok(!g.won(before),"no O7 shortcut");const c=capacity(table,X7,before,8),st=g.status(before,X7);
 ranking.push({O7:q,XY:g.xy(q),O7_live_max:st.live_max,O7_winning_holes:st.holes,allowed_O8_replies:c.allowed_reply_count,minimum:Math.min(...c.replies.map(z=>z.min_total)),top:c.ranking.slice(0,6)});
}
ranking.sort((a,b)=>a.minimum-b.minimum||b.allowed_O8_replies-a.allowed_O8_replies||a.O7-b.O7);u.ok(ranking.length===112,"112 legal O7");
const before=g.sort([...O6,24]),variables=g.B.filter(p=>!X7.includes(p)&&!before.includes(p)),histogram=[0,0,0,0,0,0];
const rows=variables.map((p,index)=>{const x=g.sort([...X7,p]),s=g.status(x,before);u.ok(!g.won(x)&&s.holes.length===0,"111 actual quiet X8");histogram[s.live_max]++;return{index,x,status:"UNKNOWN"};});
const bits=new Uint8Array(14);for(let i=0;i<111;i++)bits[i>>3]|=1<<(i&7);
const f={name:"forced90_O7_24",O7:24,base_x:X7,before_o:before,degree:1,variables,raw:111,targets:rows,histogram,capacity:capacity(table,X7,before,8),selected:{encoding:"LSB0-COLEX-BITSET-V1",universe:111,...u.rawMeta(bits),base64:u.b64encode(bits),set_bits:111}};
const targets={format:"EXCEPTIONAL-H5-90-O7-24-PILOT-TARGETS-V1",candidate_only:true,source_validity_inherited:false,frames:[f],books:[{X6:90,O7:24,children:rows.map(t=>({X8:variables[t.index],frame:f.name,index:t.index}))}],unique_boards:111,book_bindings:111};
u.ok(pilot.matching_calls===50000&&pilot.rows.length===0&&Object.keys(pilot.gains).length===0,"exact bounded negative pilot");
const before20=[4,20,30,31,33,62],pool=screen.rows.filter(r=>r.frame==="exceptional91"),selected=[],unknown=[],used=new Set();let matches=0;
for(const p of g.B)if(!X6.includes(p)&&!before20.includes(p)){
 const x=g.sort([...X6,p]);u.ok(!g.won(x)&&!g.won(before20),"alternate O6 actual timing");let tok=null;
 for(let i=0;i<pool.length;i++){const z=g.prepare(pool[i].row,[0,1,60,91,120],before20);u.ok(z,"original actual frame");matches++;if(g.match(z,x)){tok=i;break;}}
 if(tok===null)unknown.push(p);else{selected.push({X7:p,x,token:tok});used.add(tok);}
}
const localResults=[];let nodes=0;
for(const token of [...used].sort((a,b)=>a-b)){
 const[o,a,ms]=pool[token].row;u.ok(g.prepare(pool[token].row,X6,before20),"retargeted row actual fixed X6");
 const edges=Array.from({length:5},()=>[]),project=p=>{const c=g.C[p],v=c.filter((_,k)=>k!==a);return[c[a],1<<(5*v[0]+v[1])];};
 for(const line of g.L){if(line.some(p=>o.includes(p)))continue;const h=g.C[line[0]][a];if(!line.every(p=>g.C[p][a]===h))continue;let e=0;for(const p of line)e|=project(p)[1];edges[h].push(e&ms[h]);}
 for(let h=0;h<5;h++){const z=local([...new Set(edges[h])].sort((a,b)=>a-b),{nodes:249999,memo:250000,millis:1000000000});u.ok(z.result===true,"fresh retargeted local");nodes+=z.nodes;u.ok(nodes<=2000000,"local audit cap");localResults.push({token,plane:h,nodes:z.nodes,result:true});}
}
u.ok(selected.length===14&&unknown.length===99&&matches===1201,"alternate exact census");
return{ranking,targets,audit:{format:"EXCEPTIONAL-V90-ALTERNATIVE-AUDIT-V1",candidate_only:true,complete_source:false,source_validity_inherited:false,forced_callbacks:forced,forced_offbranch_OWIN:off,O7_choices:112,all_O7_nonwinning:true,O7_24_pilot:{candidate_rows:0,covered:0,unknown:111,matching_calls:pilot.matching_calls,tuple_attempts:pilot.tuple_attempts,configurations:pilot.configuration_results.map(r=>({config:r.config,delta:r.delta,budget_stopped:r.budget_stopped})),impossibility_claimed:false},alternate_O6_20:{x6:X6,after_O6:before20,selected,unknown,source_row_tokens:[...used].sort((a,b)=>a-b),fresh_matching_calls:matches,local_games:localResults.length,local_nodes:nodes,local_results:localResults},original_prior113_remain_explicit:true,ordinary_strategy_claimed:false,original_endpoint_reads:0,ref_changes:0}};
}