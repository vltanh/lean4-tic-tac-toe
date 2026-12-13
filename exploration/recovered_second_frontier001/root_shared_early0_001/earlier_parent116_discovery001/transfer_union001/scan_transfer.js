function scanParent106116Transfer(u,refs,preparedRaw,start,count){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=s=>u.rawMeta(u.bytes(s));
u.ok(typeof preparedRaw==="string"&&u.bytes(preparedRaw).length<=1048576,"Prepared data cap");
const p=u.parse(preparedRaw),T=u.parse(refs.targets);
u.ok(p.format==="EARLIER-PARENT106116-TRANSFER-PREPARED-V1"&&p.candidate_only===true&&p.complete_source===false,"Prepared proposal artifact");
for(const k of["targets","geometry","matching"])eq(pin(refs[k]),p.input_pins[k],"Exact scan input "+k);
u.ok(Number.isInteger(start)&&Number.isInteger(count)&&start>=0&&count>=1&&count<=12&&start+count<=198,"Bounded disjoint case range");
u.ok(T.format==="EARLIER-PARENT116-TRANSFER-TARGETS-V1"&&T.cases.length===198&&p.pool.length<=662&&p.local_games.length<=3310,"Fixed bounded domains");
const g=eval("("+refs.geometry+")")({}),M=eval("("+refs.matching+")")(g.lines),sort=a=>a.slice().sort((a,b)=>a-b),rows=p.pool.map(e=>{
 u.ok(["PASS","FAIL","UNKNOWN"].includes(e.local_result)&&Array.isArray(e.local_games)&&e.local_games.length===5,"Five checked local games");
 const passed=e.local_games.every(j=>Number.isInteger(j)&&j>=0&&j<p.local_games.length&&p.local_games[j].result===true);
 u.ok(passed===(e.local_result==="PASS"),"Local status consistency");
 return e.local_result==="PASS"?M.prepare(e.row):null;
});
const names=["h7","virtual_x32","virtual_x34"],caseRows=[];
for(let index=start;index<start+count;index++){
 const target=T.cases[index];u.ok(target.index===index,"Stable case ordinal");
 const x6=target.H6_X,early=target.early_O6,o6=sort([...T.before_O5,early]),cx=sort([...x6,90]),co=sort([...o6,30]);
 u.ok(new Set(x6).size===6&&new Set(o6).size===6&&!x6.some(v=>o6.includes(v)),"Legal earlier parent");
 const selector=new Uint8Array(660),frames=[];let offset=0,covered=0;
 for(let k=0;k<3;k++){
  const name=names[k],x=k?sort([...cx,k===1?32:34]):x6,o=k?sort([...co,k===1?34:32]):o6;
  const variables=g.B.filter(v=>!x.includes(v)&&!o.includes(v)&&(k!==0||v!==90));u.ok(variables.length===(k?109:112),"Exact finite book domain");
  const candidates=[];for(let i=0;i<p.pool.length;i++){const e=p.pool[i];if(e.scope_name===name&&e.early_O6===early&&rows[i]){u.ok(o.every(v=>e.row[0].includes(v))&&e.row[0].length===o.length+1,"Unchanged final O set");candidates.push(i);}}
  u.ok(candidates.length<=(k?109:113),"Per-frame retained source row cap");
  const unknown=[],forced=[],initialWins=[];let frameCovered=0;
  for(const cell of variables){
   const actualX=sort([...x,cell]),st=g.status(actualX,o);if(st.max===5)initialWins.push(cell);if(st.holes.length)forced.push([cell,st.holes]);
   let token=0;
   for(const i of candidates)if(M.match(rows[i],actualX)){const row=p.pool[i].row,reply=row[0].find(v=>!o.includes(v));u.ok(!actualX.includes(reply)&&!o.includes(reply),"Legal actual reply");u.ok(st.max<5&&st.holes.every(h=>h===reply),"X-before-O and all unique threats blocked");token=i+1;break;}
   selector[2*offset]=token&255;selector[2*offset+1]=token>>>8;offset++;
   if(token){covered++;frameCovered++;}else unknown.push(cell);
  }
  frames.push({name,base_x:x,before_o:o,selected_targets:variables.length,passing_source_rows:candidates.length,covered:frameCovered,unknown_cells:unknown,initial_X_wins:initialWins,initial_four_records:forced});
 }
 u.ok(offset===330,"Exact compact selector length");
 const counterStatus=g.status(cx,co),initialStatus=g.status(x6,T.before_O5),afterO6=g.status(x6,o6);
 caseRows.push({...target,required:330,covered,unknown:330-covered,all330_have_candidates:covered===330,selector:{encoding:"UINT16LE-SOURCE-ROW-PLUS1-V1",entries:330,...u.rawMeta(selector),base64:u.b64encode(selector)},frames,
  prefix_geometry:{initial_X_winning:initialStatus.max===5,after_O6_live_X_max:afterO6.max,counter_X7:cx,counter_O7:co,counter_live_X_max:counterStatus.max,
   counter_has_two_legal_endpoints:![...cx,...co].includes(32)&&![...cx,...co].includes(34),
   endpoints_complete_actual_O_line:g.lines.some(l=>l.every(v=>[...co,32,34].includes(v))),
   initial_safeTwo_sufficient_bound:counterStatus.max<=2},
  ordinary_controller_validated:false});
}
const queries=M.attempts();u.ok(queries<=count*330*113,"Exact worst matching budget");
return {format:"EARLIER-PARENT106116-TRANSFER-BATCH-V1",candidate_only:true,complete_source:false,prepared:pin(preparedRaw),targets:pin(refs.targets),start,count,
 matching_queries:queries,matching_query_cap:count*330*113,required:count*330,covered:caseRows.reduce((n,c)=>n+c.covered,0),cases:caseRows,
 crossing_witnesses_fresh:true,source_selectors_used:false,public_or_native_admission:false,ordinary_controller_validated:false};
}
