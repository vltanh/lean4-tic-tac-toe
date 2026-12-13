function deriveHardEarly24Inputs(u,g,makeLocal,refs){
 "use strict";
 const pins={direct:{bytes:159627,sha256:"9ecff9d8f7311ec52dac5910df7f498908a298b64d511414ab961e771f0b9644"},
  narrow30:{bytes:50177,sha256:"027a65450a0fe493bd1a97cd68461633263f5be5c70067d5283a598c9775e024"},
  narrow90:{bytes:56213,sha256:"eddc0afc4020ac16223d7679a8b74ef1cab0807bd42761d70340f8a52f095a2c"},
  finite004:{bytes:9302,sha256:"62d24584212dc5353195eed8eeb6967643992b14707b3e9c63c1536da9a23e44"}};
 for(const k of Object.keys(pins))u.checked(u.bytes(refs[k]),pins[k],1<<20);
 const values=Object.fromEntries(Object.entries(refs).map(([k,v])=>[k,u.parse(v)]));
 u.ok(values.direct.supports.length===1651&&values.narrow30.supports.length===693&&values.narrow90.supports.length===788,"donor counts");
 const x6=[0,1,20,60,100,120],o5=[4,31,33,62,91],o6=g.sort([...o5,24]),x7=g.sort([...x6,90]),o7=g.sort([...o6,30]);
 u.ok(g.status(x6,o6).live_max===3&&!g.won(x6)&&!g.won(o6),"early actual board");
 const old=values.finite004.entries.find(e=>e.index===4022);
 u.ok(old&&old.reply===32&&u.same(old.node.x,x7),"literal004 parent");
 const child=old.node.book["34"][1];
 u.ok(u.same(child.x,g.sort([...x7,34]))&&u.same(child.o,[4,30,31,32,33,40,62,91])&&Object.keys(child.book).length===109,"literal004 child");
 const local=makeLocal(g,{maxStates:4000000,maxMillis:30000}),masks=new Set(),frames=[],matchingCounters={};
 function frame(name,base,before){
  const variables=g.B.filter(p=>!base.includes(p)&&!before.includes(p));
  return {name,base_x:base,before_o:before,degree:1,variables,raw:variables.length};
 }
 function crop(row,base,o){
  const axis=row[1],ms=row[2].slice();for(const p of [...base,...o]){const ij=g.C[p].filter((_,k)=>k!==axis);ms[g.C[p][axis]]&=~(1<<(5*ij[0]+ij[1]));}
  return [o,axis,ms];
 }
 function screen(name,f,catalog,selected){
  const positives=[],failed=[],coverage=new Map();let queryCount=0;
  for(const item of catalog.values()){
   const prepared=g.prepare(item.row,f.base_x,f.before_o);if(!prepared)continue;
   const actual=[];for(const i of selected){queryCount++;const xp=f.variables[i];if(g.match(prepared,g.sort([...f.base_x,xp])))actual.push(i);}
   if(!actual.length)continue;
   const result=local.check(item.row);u.ok(result.result!=="UNKNOWN","bounded local screen UNKNOWN");
   if(result.result!=="TRUE"){failed.push(item.row);continue;}
   const token=positives.length+1;positives.push({...item,covered_indices:actual});
   for(const i of actual)if(!coverage.has(i))coverage.set(i,token);
  }
  for(const p of positives)for(const mask of p.row[2])masks.add(mask);
  const unknown=selected.filter(i=>!coverage.has(i));
  const output={name,frame:f,selected_indices:selected,required:selected.length,supports:positives.map(p=>p.row),
   origins:positives.map(p=>p.origins),candidate_covered:selected.length-unknown.length,unknown_indices:unknown,
   unknown_cells:unknown.map(i=>f.variables[i]),candidate_only:true,complete_source:false};
  matchingCounters[name]={unique_proposals:catalog.size,matching_queries:queryCount,local_positive_rows:positives.length,
   matching_positive_but_local_false:failed.length,covered:selected.length-unknown.length,unknown:unknown.length};
  frames.push(output);
 }
 const f7=frame("hard131268_early24_h7",x6,o6),catalog7=new Map();
 for(const name of ["direct","narrow30","narrow90"])for(let i=0;i<values[name].supports.length;i++)for(let xy=0;xy<2;xy++){
  const raw=xy?g.transform(values[name].supports[i]):values[name].supports[i];for(const mask of raw[2])masks.add(mask);
  if(!o6.every(p=>raw[0].includes(p))||raw[0].some(p=>x6.includes(p)))continue;
  const row=crop(raw,x6,raw[0]),key=JSON.stringify(row);
  if(!catalog7.has(key))catalog7.set(key,{row,origins:[]});catalog7.get(key).origins.push([name,i,xy]);
 }
 const special=f7.variables.indexOf(90);u.ok(f7.raw===113&&special>=0,"H7 degree-one frame");
 screen("h7",f7,catalog7,Array.from({length:113},(_,i)=>i).filter(i=>i!==special));
 const donors=[];
 for(const cell of Object.keys(child.book).map(Number).sort((a,b)=>a-b)){
  const [q,cert]=child.book[String(cell)];u.ok(Array.isArray(cert)&&cert.length===2&&Number.isInteger(q),"004 flat leaf");
  const raw=[g.sort([...child.o,q]),cert[0],cert[1]];
  for(let xy=0;xy<2;xy++){const row=xy?g.transform(raw):raw;donors.push({row,origin:[cell,xy]});for(const mask of row[2])masks.add(mask);}
 }
 for(const endpoint of [32,34]){
  const opposite=endpoint===32?34:32,base=g.sort([...x7,endpoint]),before=g.sort([...o7,opposite]),f=frame("hard131268_virtual_x"+endpoint+"_h9",base,before),catalog=new Map();
  u.ok(f.raw===109&&base.length===8&&before.length===8&&!g.won(base)&&!g.won(before),"virtual endpoint frame");
  for(const donor of donors)for(const reply of [40,80,104,23,103,124]){
   if([...base,...before].includes(reply))continue;const row=crop(donor.row,base,g.sort([...before,reply])),key=JSON.stringify(row);
   if(!catalog.has(key))catalog.set(key,{row,origins:[]});catalog.get(key).origins.push([...donor.origin,reply]);
  }
  screen("virtual_x"+endpoint,f,catalog,Array.from({length:109},(_,i)=>i));
 }
 const selected7=frames[0],left=frames[1],right=frames[2];
 u.ok(selected7.supports.length===3&&selected7.candidate_covered===9&&selected7.required===112,"direct seed census");
 u.ok(left.supports.length===13&&left.candidate_covered===63&&right.supports.length===40&&right.candidate_covered===108,"virtual seed census");
 const forced=[];
 for(let i=0;i<113;i++){
  const xp=f7.variables[i],x=g.sort([...x6,xp]),s=g.status(x,o6);
  u.ok(!g.won(x)&&s.holes.length<=1,"all actual X7 safe");
  if(s.holes.length)forced.push([i,xp,s.holes[0]]);
 }
 u.ok(u.same(forced.map(v=>v.slice(1)),[[30,90],[40,80],[80,40],[90,30]]),"exact four forced replies");
 for(const f of [left.frame,right.frame])for(const xp of f.variables){
  const x=g.sort([...f.base_x,xp]);u.ok(!g.won(x)&&g.status(x,f.before_o).holes.length<=1,"all virtual X9 nonwinning/no fork");
 }
 const seeds={format:"HARD131268-EARLY24-PROPOSAL-SEEDS-V1",candidate_only:true,complete_source:false,input_pins:pins,frames};
 const targets={format:"HARD131268-EARLY24-TARGETS-V1",candidate_only:true,complete_source:false,H6_index:131268,
  before_O5:o5,X6:x6,O6:24,H7_frame:f7,all_X7_interfaces:113,direct_selected_indices:selected7.selected_indices,
  special_X7:90,special_H7_index:special,mandatory_O7:30,post_O7_x:x7,post_O7_o:o7,counter_endpoints:[32,34],
  pure_virtual_frames:[left.frame,right.frame],all_virtual_X9_interfaces:218,
  expected_current_seed_coverage:{direct:9,virtual_x32:63,virtual_x34:108},current_unknowns:{direct:103,virtual_x32:46,virtual_x34:1},
  source_strategy_claimed:false,conditional_composition:"After special X7=90 and mandatory O7=30, use CounterDefenseGeneral.two_endpoint_nonloss_of_books with the two complete pure virtual finite books. Their completion is required; no safeTwo assumption or bounded handoff depth is claimed."};
 const hints={format:"HARD131268-EARLY24-MASK-HINTS-V1",candidate_only:true,complete_source:false,mask_count:masks.size,masks:[...masks].sort((a,b)=>a-b)};
 const ls=local.stats(),audit={format:"HARD131268-EARLY24-INPUT-AUDIT-V1",candidate_only:true,complete_source:false,input_pins:pins,
  H6_index:131268,H7_interfaces:113,direct_targets:112,virtual_targets:218,total_discovery_targets:330,
  forced_X7_replies:forced,frame_screens:matchingCounters,global_mask_count:masks.size,
  local:{states:ls.states,memo_entries:ls.memo_entries,hits:ls.hits,games:ls.games,maxStates:ls.maxStates,maxMillis:ls.maxMillis,UNKNOWN:false},
  pure_virtual_complete_books_claimed:false,new_native_or_public_execution:false,new_original_log_retrievals:0,
  complete_ordinary_H6:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
 return {seeds,targets,hints,audit,seeds_utf8:u.encoded(seeds),targets_utf8:u.encoded(targets),hints_utf8:u.encoded(hints),audit_utf8:u.encoded(audit)};
}
