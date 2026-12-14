function deriveExceptional4Inputs(u,git,refs){
"use strict";
const PINS={"authority":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_source001/authority.json","bytes":20655,"sha256":"aa85b972013f4e9ac989db45bd6ca691c2122becd34dd8e5e9760819a227ca52","git_blob":"6b24006ffc7102a44fa89bf9bb2383de2dab928f"},"candidates":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_source001/seeds/candidates.json","bytes":8707,"sha256":"9d474ea08ae818131e8df6b7319eb20c6845280a6acfa37834c602d4a9c980b1","git_blob":"f89fb25f430b7e1bb52f35e33c9be6235d705dd1"},"direct112":{"bytes":14927,"sha256":"130555a6384ac72bb8602d999dda17b476eb2ea6e6811616fb0ce13334173a28","git_blob":"bd1fc9aa17dc0b07d6f346e9c13917b03da14440"},"counter":{"bytes":1438,"sha256":"71773049b1552aa79590569f6bb094428ae2becc64725131617dbc174e4cd615","git_blob":"eee2dc00ba106cd14659d70762ca3d87b8f4336d"},"geometry":{"bytes":2873,"sha256":"860bf98147905a132dfac6be2535e83ade18b94f824f20bbdd16da0222107614","git_blob":"20def01e310a5aff3fe19f0a6732c07dcebe3518"},"local":{"bytes":1912,"sha256":"05cd0abd7a2850aabd190dce17c5fdc08bb67e7cfed5f91732577bd03464bf5d","git_blob":"34d8b8c2ff7754c601af9318363f8c454bf60b9f"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>u.rawMeta(u.bytes(s));
eq(Object.keys(refs).sort(),Object.keys(PINS).sort(),"Exact immutable input roster");
for(const[k,p]of Object.entries(PINS)){u.checked(u.bytes(refs[k]),p,1<<20);ok(git.gitBlob(u.bytes(refs[k]))===p.git_blob,"Git raw "+k);}
const spec=u.parse(refs.authority),c=u.parse(refs.candidates),direct=u.parse(refs.direct112),counter=u.parse(refs.counter);
const G=eval("("+refs.geometry+")")(),local=eval("("+refs.local+")"),B=G.B,C=G.C,sort=G.sort;
const prefix="exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_source001";
eq(spec.prefix,prefix,"Fourth source namespace");eq(spec.format,"EXCEPTIONAL-H5-ADAPTIVE4-AUTHORITY-V1","Authority format");
eq(spec.basis,"363cc6a9198959bb6265cfc8717fd6b0d1bc0f58","Frozen basis");
ok(spec.candidate_inputs_supply_no_validity===true&&spec.whole_H6_router_complete===false&&spec.ordinary_opening_complete===false&&spec.concrete_Lean_instance===false,"Limited unexecuted authority");
eq(Object.keys(spec.files).length,32,"Static32");eq(Object.keys(spec.code).length,10,"Own10");eq(Object.keys(spec.runtime_inputs).length,18,"Runtime18");eq(Object.keys(spec.native_inputs).length,2,"Native2");
eq(spec.expected_closures,{static:32,initial:33,prepared:37,receipt:41,explicit:42,default:43},"Exact closures");
eq(spec.candidate_input.path,prefix+"/seeds/candidates.json","Local candidate path");eq({bytes:spec.candidate_input.bytes,sha256:spec.candidate_input.sha256},pin(refs.candidates),"Candidate bytes");
eq(c.format,"EXCEPTIONAL-H5-ADAPTIVE4-CONTINUATION-SEEDS-V1","Seed shape");
for(const v of [c,direct,counter])ok(v.candidate_only===true&&v.complete_source===false,"No inherited source validity");
ok(c.all_old_rows_are_proposals_only===true&&c.no_original_validity_inherited===true,"Untrusted rows");
eq(direct.format,"EXCEPTIONAL90-FOURTH-DIRECT112-FROM-UNION138-V1","Direct candidate format");
eq(counter.format,"EXCEPTIONAL90-LAST93-COUNTER-CANDIDATE-V1","Counter candidate format");
eq([direct.book_id,counter.book_id],["H5_90_X6_91","H5_90_X6_91"],"Sole literal book");
eq([direct.callback_count,direct.row_count,direct.excluded_counter_callback],[112,40,93],"Direct selected scope");
const bases=[[0,1,60,90,91,120],[0,1,60,90,91,93,120]],before=[[4,20,30,31,33,62],[4,20,30,31,32,33,62]],o5=[4,30,31,33,62];
const names=["h5_90_x6_91_direct","h5_90_x6_91_forced"],rowCounts=[40,1],vars=bases.map((x,f)=>B.filter(p=>![...x,...before[f]].includes(p)));
const selected=[vars[0].map((p,i)=>i).filter(i=>vars[0][i]!==93),[vars[1].indexOf(34)]];
eq(vars.map(v=>v.length),[113,111],"Actual callback counts");eq([vars[0].indexOf(93),vars[1].indexOf(34)],[82,26],"Selected raw indices");
const frameSpecs=bases.map((x,f)=>({name:"exceptional_adaptive4_"+names[f]+(f===0?"_h7":"_h8"),base_x:x,before_o:before[f],degree:1,variables:vars[f],raw:vars[f].length}));
const scope={book_ids:["H5_90_X6_91"],roots:[{id:"H5_90_X6_91",H5:90,O5:30,X6:91,x6:bases[0],before_o5:o5,reply_O6:20,after_o6:before[0]}],frames:frameSpecs,selected_indices:selected,rank_semantics:"actual_free_cells",max_start_remaining:113,pure_children_only:false,counter:{initial_X7:93,reply_O7:32,forced_X8:34,forced_reply_O8:41,other_legal_X8:110,other_reply_O8:34,forced_handoff_remaining:109,terminal_remaining:0,winning_line:[30,31,32,33,34]}};
const statistics={H6_roots:1,H7_interfaces:113,counter_H8_interfaces:111,direct_pure_callbacks:112,counter_callbacks:1,pure_bindings:113,candidate_rows:41,frame_rows:rowCounts,row_fixtures:41,pure_fixture_steps:2295,ordinary_root_fixtures:223,counter_immediate_OWIN:110,forced_pure_handoffs:1,max_start_remaining:113,rank_semantics:"actual_free_cells"};
eq(spec.scope,scope,"Exact mixed ordinary scope");eq(spec.statistics,statistics,"Exact declared statistics");eq(spec.expected_candidate_rows,41,"Authority rows41");
ok(!G.won(bases[0])&&!G.won(o5)&&!G.won(before[0])&&G.status(bases[0],o5).holes.length===0,"Legal actual H6 prefix");
eq(counter.actual_x6,bases[0],"Counter X6");eq(counter.actual_o6,before[0],"Counter O6");eq(counter.actual_x7,bases[1],"Counter X7");eq(counter.actual_o7,before[1],"Counter O7");
eq([counter.X7,counter.O7,counter.continuation_response.when_X8,counter.continuation_response.O8],[93,32,34,41],"Actual counter timing");
eq(counter.legal_X8,vars[1],"Complete counter legal domain");
eq(counter.terminal_response,{O8:34,terminal:"OWIN",when:"legal_X8_other_than34",winning_line:[30,31,32,33,34]},"Exact actual terminal response");
eq(counter.continuation_response.after_X8,sort([...bases[1],34]),"Forced actual X8");eq(counter.continuation_response.after_O8,sort([...before[1],41]),"Forced actual O8");
eq(counter.continuation_response.row,[[4,20,30,31,32,33,41,62],0,[473568,5773333,28410744,12206070,23549419]],"Frozen forced row");
eq(G.status(before[1],bases[1]).holes,[34],"Unique actual O winning hole");
const counterRecords=[];
for(const xp of vars[0]){const xx=sort([...bases[0],xp]);ok(!G.won(xx)&&G.status(xx,before[0]).holes.length===0,"Every X7 is nonwinning before O7");}
for(const xp of vars[1]){
 const xx=sort([...bases[1],xp]);ok(!G.won(xx),"Every X8 is nonwinning before O8");
 if(xp===34){ok(!xx.includes(41)&&!before[1].includes(41)&&!G.won([...before[1],41]),"Legal nonterminal forced O8");counterRecords.push([xp,41,"single",109,41]);}
 else{ok(!xx.includes(34)&&!before[1].includes(34)&&G.won([...before[1],34]),"Actual off-hole O8 win");counterRecords.push([xp,34,"OWIN",0,0]);}
}
eq(counterRecords.filter(v=>v[2]==="OWIN").length,110,"110 actual terminal interfaces");
const directRows=direct.rows.slice().sort((a,b)=>a.union_token-b.union_token);
eq(directRows.map(v=>v.union_token),[3,12,13,19,26,35,48,53,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,101,103],"Original union first-match order");
const rows=[],preps=[],rowFrames=[],gameMap=new Map();let slices=0;
eq(c.frames.length,2,"Two selected pure frames");
for(let f=0;f<2;f++){
 const frame=c.frames[f];eq(frame.name,names[f],"Frame name");eq(frame.book_id,"H5_90_X6_91","Local book id");
 eq(frame.frame,frameSpecs[f],"Literal frame");eq(frame.selected_indices,selected[f],"Exact selected callback domain");
 eq(frame.supports.length,rowCounts[f],"Per-frame row count");
 const proposed=f===0?directRows.map(v=>v.row):[counter.continuation_response.row];
 eq(frame.supports,proposed,"Exact sorted proposal projection");eq(new Set(frame.supports.map(r=>JSON.stringify(r))).size,rowCounts[f],"Unique rows per frame");
 eq(frame.origins,f===0?directRows.map(v=>({candidate_git_blob:PINS.direct112.git_blob,union_frame:v.union_frame,union_token:v.union_token})):
 [{candidate_git_blob:PINS.counter.git_blob,selected_X8:34}],"Exact proposal provenance only");
 for(const row of frame.supports){
  ok(Array.isArray(row)&&row.length===3&&[0,1,2].includes(row[1]),"Flat row shape");const[o,a,ms]=row;
  eq(o,sort([...new Set(o)]),"Sorted unique O cells");ok(o.length===7+f&&o.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&ms.length===5&&ms.every(h=>Number.isInteger(h)&&h>=0&&h<(1<<25)),"Cells and masks");
  ok(before[f].every(p=>o.includes(p))&&!bases[f].some(p=>o.includes(p))&&!G.won(o),"Actual nonterminal leaf O");
  const prep=G.prepare(row,bases[f],before[f]);ok(prep!==null,"Actual disjoint support");
  rows.push([f,row]);preps.push(prep);rowFrames.push(f);
  for(let z=0;z<5;z++){
   const es=[];for(const line of G.L)if(line.every(p=>C[p][a]===z)&&!line.some(p=>o.includes(p))){
    let e=0;for(const p of line){const ij=C[p].filter((_,k)=>k!==a);e|=ms[z]&(1<<(5*ij[0]+ij[1]));}es.push(e);}
   const edges=[...new Set(es)].sort((a,b)=>a-b),key=edges.join(",");
   if(!gameMap.has(key))gameMap.set(key,{edges,origins:[]});gameMap.get(key).origins.push([rows.length,f,z]);slices++;
  }
 }
}
eq(rows.length,41,"41 source support records");eq(slices,205,"205 fresh planar slices");
const localResults=[];let nodes=0;
for(const[key,g]of [...gameMap.entries()].sort(([a],[b])=>a<b?-1:a>b?1:0)){
 const q=local(g.edges.slice(),{nodes:1000000,memo:250000,millis:15000});
 ok(q.result===true,"Fresh local failed or UNKNOWN");nodes+=q.nodes;ok(nodes<=20000000,"Global local cap");
 localResults.push({edges:g.edges,origins:g.origins,result:true,nodes:q.nodes,memo:q.memo,pairing:q.pairing});
}
const bindings=[],witnesses=Array(rows.length).fill(null),used=new Set();let examined=0,forced=0;
for(let f=0;f<2;f++)for(const i of selected[f]){
 const cell=vars[f][i],x=sort([...bases[f],cell]);ok(!G.won(x),"Selected X before O nonwin");let winner=0,reply=-1;
 for(let r=0;r<rows.length;r++)if(rowFrames[r]===f){
  examined++;if(!G.match(preps[r],x))continue;
  if(witnesses[r]===null)witnesses[r]={token:r+1,frame:f,index:i,cell};
  if(!winner){winner=r+1;reply=rows[r][1][0].find(p=>!before[f].includes(p));}
 }
 ok(winner>0,"Every selected actual board has a pure reply");ok(![...x,...before[f]].includes(reply),"Legal actual reply");
 const holes=G.status(x,before[f]).holes;ok(!holes.length||holes.length===1&&holes[0]===reply,"Forced reply timing");if(holes.length)forced++;
 bindings.push({frame:f,index:i,cell,token:winner,reply});used.add(winner);
}
eq(examined,4481,"All selected row-board combinations");eq(used.size,41,"Every support used");eq(forced,0,"No selected X four");ok(witnesses.every(Boolean),"Every row has actual witness");
for(const w of witnesses)ok(G.match(preps[w.token-1],sort([...bases[w.frame],w.cell])),"Independent actual row witness");
for(const v of bindings)ok(G.match(preps[v.token-1],sort([...bases[v.frame],v.cell])),"Independent selected matching");
eq(bindings.find(v=>v.frame===1),{frame:1,index:26,cell:34,token:41,reply:41},"Sole forced selected handoff");
const initial=Object.fromEntries(Object.entries(spec.files).map(([p,v])=>[p,{bytes:v.bytes,sha256:v.sha256}]));
initial[prefix+"/authority.json"]=pin(refs.authority);eq(Object.keys(initial).length,33,"Initial33");
let policies="";const records=[];
for(let i=0;i<rows.length;i++){const raw=u.encoded(rows[i]);records.push({token:i+1,frame:rows[i][0],offset:u.bytes(policies).length,...pin(raw)});policies+=raw;}
const native={format:"EXCEPTIONAL-H5-ADAPTIVE4-NATIVE-V1",candidate_selection_only:true,complete_matching_binding_gate:false,support_rows:41,selected_bindings:113,frame_rows:rowCounts,frame_bindings:[112,1],row_board_pairs_examined:4481,unresolved:0,used_supports:41,forced_leaf_bindings:0,actual_H7_interfaces:113,actual_H6_roots:1,actual_counter_H8_interfaces:111,counter_immediate_OWIN:110,forced_handoffs:1,all_initial_X7_nonwinning:true,all_counter_X8_nonwinning:true,all_selected_X_nonwinning:true,saved_candidate_selector_used:false,bindings,row_witnesses:witnesses};
const lines=[String(rows.length)];
for(const[f,row]of rows){const q=row[0].find(p=>!before[f].includes(p));lines.push([f,q,row[1],...row[2]].join(" "));}
lines.push(String(bindings.length));for(const v of bindings)lines.push([v.frame,v.index,v.cell,v.token,v.reply].join(" "));
lines.push(String(witnesses.length));for(const v of witnesses)lines.push([v.token,v.frame,v.index,v.cell].join(" "));
const data={"policies.jsonl":policies,"source.txt":lines.join("\n")+"\n",
 "index.json":u.encoded({format:"EXCEPTIONAL-H5-ADAPTIVE4-INDEX-V1",candidate_only:true,complete_source:false,scope,policies:pin(policies),rows:records,bindings,row_witnesses:witnesses}),
 "source.json":u.encoded({format:"EXCEPTIONAL-H5-ADAPTIVE4-DATA-V1",candidate_only:true,complete_source:false,scope,proof_inputs:initial,statistics})};
const directBindings=new Map(bindings.filter(v=>v.frame===0).map(v=>[v.cell,v]));
const initialRecords=vars[0].map(xp=>xp===93?[0,93,32,"pending",111,0]:[0,xp,directBindings.get(xp).reply,"single",111,directBindings.get(xp).token]);
const shaRows=rows=>u.sha(u.bytes(rows.map(v=>u.encoded(v)).join("")));
const audit={format:"EXCEPTIONAL4-FRESH-SOURCE-INPUT-AUDIT-V1",candidate_only:true,complete_source:false,concrete_Lean_instance:false,ordinary_opening_complete:false,all_actual_prefixes_checked:true,all_X7_before_O7_checked:true,all_X8_before_O8_checked:true,actual_counter_OWIN_checked:true,all_row_masks_disjoint_from_actual_frames:true,all_local_games_fresh:true,local_slices:slices,distinct_local_games:localResults.length,local_states:nodes,selection_matching_queries:examined,row_matching_rechecks:41,binding_matching_rechecks:113,total_matching_queries:examined+41+113,retained_rows:41,used_rows:41,row_counts:rowCounts,roots:1,pure_bindings:113,ordinary_cold_execution_claimed:false,native_public_runtime_admission_required:true,original_endpoint_reads:0,scope,statistics,data_pins:Object.fromEntries(Object.entries(data).map(([n,s])=>[n,pin(s)])),binding_sha256:shaRows(bindings.map(v=>[v.frame,v.index,v.cell,v.token,v.reply])),row_witness_sha256:shaRows(witnesses.map(v=>[v.token,v.frame,v.index,v.cell,rows[v.token-1][1][0].find(p=>!before[v.frame].includes(p))])),initial_H7_sha256:shaRows(initialRecords),counter_H8_sha256:shaRows(counterRecords),initial_H7_records:initialRecords,counter_H8_records:counterRecords};
return{data,native_selection:native,audit,local_games:localResults};
}
