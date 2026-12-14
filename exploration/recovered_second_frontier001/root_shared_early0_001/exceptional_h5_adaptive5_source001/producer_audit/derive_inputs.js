function deriveExceptional5Inputs(u,git,refs){
"use strict";
const PINS={"authority":{"bytes":24332,"sha256":"c9aaaa2b4e9e9db80f2da1cc9ba772968ce61fc4e103d4f695117355dd480c8b","git_blob":"7d1f83ed208965913728f80fa7c7b4727e7321b3"},"candidates":{"bytes":23393,"sha256":"6fbd465d9f323dac792ae3a825dd7ac4d0c0244ce60871b5f284561cd1b391ad","git_blob":"99cf7be705807001a1150580ebd57633baf4e0f1"},"direct9":{"bytes":57139,"sha256":"9a1dbd44177008db3f5b59742aa0c7bd818e1dc006e6bc168910e679e13d917d","git_blob":"2df0c1d794f5dfee7acd33a095cf6f56b0679777"},"direct40":{"bytes":10481,"sha256":"521da422d5dd53ecd809f0e9a280e1abd54baea2aae670c8eadd2b9861013439","git_blob":"43caf38c67d795c896e451c4a980d7609260b48a"},"pure57":{"bytes":9991,"sha256":"f7d952a89794a2376f3ba43a403a1ed0f28654be9e528bbfdc9d5e62eb6d4049","git_blob":"31b44557c180fdd26a532899561d9b1a1fe59b44"},"counter40":{"bytes":4116,"sha256":"541a7923a64849aaea80bb71c20ae18d7d2d5556021a7020f9bec6b578da2823","git_blob":"5e9ac4d46d3eea770aba9d97ac4d7958dcd24bc5"},"geometry":{"bytes":2873,"sha256":"860bf98147905a132dfac6be2535e83ade18b94f824f20bbdd16da0222107614","git_blob":"20def01e310a5aff3fe19f0a6732c07dcebe3518"},"local":{"bytes":1912,"sha256":"05cd0abd7a2850aabd190dce17c5fdc08bb67e7cfed5f91732577bd03464bf5d","git_blob":"34d8b8c2ff7754c601af9318363f8c454bf60b9f"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>u.rawMeta(u.bytes(s));
eq(Object.keys(refs).sort(),Object.keys(PINS).sort(),"Exact immutable input roster");
for(const[k,p]of Object.entries(PINS)){u.checked(u.bytes(refs[k]),p,1<<20);ok(git.gitBlob(u.bytes(refs[k]))===p.git_blob,"Git raw "+k);}
const encoded=function encodePythonAsciiJson(value){
"use strict";
function enc(v){
 if(v===null)return"null";
 if(typeof v==="boolean")return v?"true":"false";
 if(typeof v==="number"){if(!Number.isSafeInteger(v)||Object.is(v,-0))throw Error("Only exact integer JSON is admitted");return String(v);}
 if(typeof v==="string"){if([...v].some(c=>c.charCodeAt(0)>127))throw Error("Only ASCII strings are admitted");return JSON.stringify(v);}
 if(Array.isArray(v))return"["+v.map(enc).join(",")+"]";
 if(v&&typeof v==="object"&&(Object.getPrototypeOf(v)===null||Object.getPrototypeOf(v)===Object.prototype))return"{"+Object.keys(v).sort().map(k=>enc(k)+":"+enc(v[k])).join(",")+"}";
 throw Error("Unsupported JSON value");
}
return enc(value)+"\n";
};
const spec=u.parse(refs.authority),c=u.parse(refs.candidates),direct9=u.parse(refs.direct9),direct40=u.parse(refs.direct40),pure57=u.parse(refs.pure57),counter40=u.parse(refs.counter40);
const G=eval("("+refs.geometry+")")(),local=eval("("+refs.local+")"),B=G.B,C=G.C,sort=G.sort;
const prefix="exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive5_source001";
eq(spec.prefix,prefix,"Source5 namespace");eq(spec.format,"EXCEPTIONAL-H5-ADAPTIVE5-AUTHORITY-V1","Authority format");
eq(spec.basis,"b64277d5e208276647fc5931e83baa5a2076c3c9","Frozen basis");
ok(spec.candidate_inputs_supply_no_validity===true&&spec.whole_H6_router_complete===false&&spec.ordinary_opening_complete===false&&spec.concrete_Lean_instance===false,"Limited unexecuted authority");
eq(Object.keys(spec.files).length,32,"Static32");eq(Object.keys(spec.code).length,10,"Own10");eq(Object.keys(spec.runtime_inputs).length,18,"Runtime18");eq(Object.keys(spec.native_inputs).length,2,"Native2");
eq(spec.expected_closures,{static:32,initial:33,prepared:37,receipt:41,explicit:42,default:43},"Exact closures");
eq(spec.candidate_input.path,prefix+"/seeds/candidates.json","Local candidate path");eq({bytes:spec.candidate_input.bytes,sha256:spec.candidate_input.sha256},pin(refs.candidates),"Candidate bytes");
eq(c.format,"EXCEPTIONAL-H5-ADAPTIVE5-CONTINUATION-SEEDS-V1","Seed shape");
for(const v of [c,direct9,direct40,pure57,counter40])ok(v.candidate_only===true&&v.complete_source===false,"No inherited source validity");
ok(c.all_old_rows_are_proposals_only===true&&c.no_original_validity_inherited===true,"Untrusted rows");
eq(c.candidate_prefix,{O5:20,O6:30},"Candidate retimed provenance");
eq(c.source_prefix,{H5:91,O5:30,O6:20},"Canonical source prefix");
ok(c.post_O6_board_normalization_only===true,"Equal postboard is not an inherited source");
const rootX6=[9,40,57],x5=[0,1,60,91,120],o5=[4,30,31,33,62],counters=[[0,37,3],[0,118,4],[1,93,5]];
const bases=rootX6.map(x=>sort([...x5,x]));
for(const[r,x]of counters)bases.push(sort([...bases[r],x]));
const before=bases.map((_,f)=>f<3?[4,20,30,31,33,62]:[4,20,30,31,32,33,62]);
const names=["h5_91_x6_9_direct","h5_91_x6_40_direct","h5_91_x6_57_direct","h5_91_x6_9_x7_37_forced","h5_91_x6_9_x7_118_forced","h5_91_x6_40_x7_93_forced"];
const ids=rootX6.map(x=>"H5_91_X6_"+x),rowCounts=[38,41,37,1,1,1],vars=bases.map((x,f)=>B.filter(p=>![...x,...before[f]].includes(p)));
const selected=vars.map((v,f)=>v.map((_,i)=>i).filter(i=>f<3?!counters.some(([r,x])=>r===f&&x===v[i]):v[i]===34));
eq(vars.map(v=>v.length),[113,113,113,111,111,111],"Actual callback counts");eq(selected.map(v=>v.length),[111,112,113,1,1,1],"Selected domains");
const frameSpecs=bases.map((x,f)=>({name:"exceptional_adaptive5_"+names[f]+(f<3?"_h7":"_h8"),base_x:x,before_o:before[f],degree:1,variables:vars[f],raw:vars[f].length}));
const scope={book_ids:ids,roots:rootX6.map((x6,f)=>({id:ids[f],H5:91,O5:30,X6:x6,x6:bases[f],before_o5:o5,reply_O6:20,after_o6:before[f]})),frames:frameSpecs,selected_indices:selected,rank_semantics:"actual_free_cells",max_start_remaining:113,pure_children_only:false,counters:counters.map(([root,x7,f])=>({root,book_id:ids[root],frame:f,initial_X7:x7,reply_O7:32,forced_X8:34,forced_reply_O8:41,other_legal_X8:110,other_reply_O8:34,forced_handoff_remaining:109,terminal_remaining:0,winning_line:[30,31,32,33,34]}))};
const statistics={H6_roots:3,H7_interfaces:339,counter_H8_interfaces:333,direct_pure_callbacks:336,counter_callbacks:3,pure_bindings:339,candidate_rows:119,frame_rows:rowCounts,row_fixtures:119,pure_fixture_steps:6661,ordinary_root_fixtures:669,counter_immediate_OWIN:330,forced_pure_handoffs:3,max_start_remaining:113,rank_semantics:"actual_free_cells"};
eq(spec.scope,scope,"Exact three-book ordinary scope");eq(spec.statistics,statistics,"Exact statistics");eq(spec.expected_candidate_rows,119,"Authority rows119");
ok(!G.won(x5)&&!G.won(o5)&&!x5.some(p=>o5.includes(p))&&!G.won(o5.filter(p=>p!==30)),"Canonical X5 and O5 timing");
for(let root=0;root<3;root++){
 ok(bases[root].length===6&&!G.won(bases[root])&&!G.won(before[root])&&!bases[root].some(p=>o5.includes(p)),"Canonical X6 nonterminal");
 ok(![...bases[root],...o5].includes(20)&&G.status(bases[root],o5).holes.length===0,"Canonical O6=20 free and no missed X four");
 eq(before[root],sort([...o5,20]),"Canonical post O6");
 for(const xp of vars[root]){const xx=sort([...bases[root],xp]);ok(!G.won(xx)&&G.status(xx,before[root]).holes.length===0,"Every X7 nonwinning before O7");}
}
eq([direct9.X6,direct9.actual_O5,direct9.O6],[9,20,30],"Book9 candidate provenance");eq(direct9.actual_x6,bases[0],"Book9 post X6");eq(direct9.actual_o6,before[0],"Book9 equal post O6");
eq([direct9.direct_callbacks,direct9.counter_callbacks,direct9.total_X7_callbacks],[111,2,113],"Book9 domain");
for(const[d,x,f]of [[direct40,40,1],[pure57,57,2]]){
 eq([d.X6,d.canonical_O5,d.canonical_O6,d.retimed_O5,d.retimed_O6],[x,30,20,20,30],"Candidate canonical/retimed tags");
 eq(d.after_o6,before[f],"Candidate equal post O6");
}
eq([counter40.actual_O5,counter40.actual_O6,counter40.O7,counter40.forced_X8,counter40.forced_O8],[20,30,32,34,41],"Book40 counter provenance");
eq(counter40.actual_x7,bases[5],"Book40 pending X");eq(counter40.actual_o7,before[5],"Book40 pending O");
eq(direct9.counters.map(v=>v.X7),[37,118],"Book9 counter order");
for(const v of direct9.counters)eq([v.O7,v.forced_X8,v.forced_O8,v.raw_X8_callbacks,v.immediate_OWIN,v.forced_pure,v.remaining],[32,34,41,111,110,1,109],"Book9 counter timings");
const counterRecords=[];
for(const[root,first,f]of counters){
 eq(G.status(before[f],bases[f]).holes,[34],"Unique actual O winning hole");
 for(const xp of vars[f]){
  const xx=sort([...bases[f],xp]);ok(!G.won(xx),"Every X8 nonwinning before O8");
  if(xp===34){ok(!xx.includes(41)&&!before[f].includes(41)&&!G.won([...before[f],41]),"Legal nonterminal forced O8");counterRecords.push([root,first,xp,41,"single",109,117+f-3]);}
  else{ok(!xx.includes(34)&&!before[f].includes(34)&&G.won([...before[f],34]),"Actual off-hole O8 win");counterRecords.push([root,first,xp,34,"OWIN",0,0]);}
 }
}
eq(counterRecords.filter(v=>v[4]==="OWIN").length,330,"330 actual terminal interfaces");
const directRows=[direct9.direct_rows.map(v=>({row:v.row,union_token:v.union_token})),direct40.used_rows.map(v=>({row:v.row,union_token:v.token})),pure57.used_rows.map(v=>({row:v.row,union_token:v.token}))];
for(let f=0;f<3;f++){eq(directRows[f].length,rowCounts[f],"Direct rows");const ts=directRows[f].map(v=>v.union_token);eq(ts,sort([...new Set(ts)]),"Original ascending union token order");}
const proposals=[...directRows.map(v=>v.map(x=>x.row)),[direct9.counters[0].row],[direct9.counters[1].row],[counter40.row]];
const originPins=[PINS.direct9.git_blob,PINS.direct40.git_blob,PINS.pure57.git_blob];
const rows=[],preps=[],rowFrames=[],gameMap=new Map();let slices=0;
eq(c.frames.length,6,"Six framed pure domains");
for(let f=0;f<6;f++){
 const frame=c.frames[f];eq(frame.name,names[f],"Frame name");eq(frame.book_id,ids[f<3?f:counters[f-3][0]],"Exact local book id");
 eq(frame.frame,frameSpecs[f],"Literal frame");eq(frame.selected_indices,selected[f],"Exact selected callback domain");
 eq(frame.supports.length,rowCounts[f],"Per-frame row count");eq(frame.supports,proposals[f],"Exact unchanged proposal projection");
 eq(new Set(frame.supports.map(r=>JSON.stringify(r))).size,rowCounts[f],"Unique rows per frame");
 eq(frame.origins,f<3?directRows[f].map(v=>({candidate_git_blob:originPins[f],union_token:v.union_token})):
 [{candidate_git_blob:f<5?PINS.direct9.git_blob:PINS.counter40.git_blob,initial_X7:counters[f-3][1],selected_X8:34}],"Exact proposal provenance only");
 for(const row of frame.supports){
  ok(Array.isArray(row)&&row.length===3&&[0,1,2].includes(row[1]),"Flat row shape");const[o,a,ms]=row;
  eq(o,sort([...new Set(o)]),"Sorted unique O cells");ok(o.length===(f<3?7:8)&&o.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&ms.length===5&&ms.every(h=>Number.isInteger(h)&&h>=0&&h<(1<<25)),"Cells and masks");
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
eq(rows.length,119,"119 support records");eq(slices,595,"595 fresh planar slices");eq(gameMap.size,212,"212 distinct local games");
const localResults=[];let nodes=0;
for(const[key,g]of [...gameMap.entries()].sort(([a],[b])=>a<b?-1:a>b?1:0)){
 const q=local(g.edges.slice(),{nodes:1000000,memo:250000,millis:15000});
 ok(q.result===true,"Fresh local failed or UNKNOWN");nodes+=q.nodes;ok(nodes<=20000000,"Global local cap");
 localResults.push({edges:g.edges,origins:g.origins,result:true,nodes:q.nodes,memo:q.memo,pairing:q.pairing});
}
const bindings=[],witnesses=Array(rows.length).fill(null),used=new Set();let examined=0,forced=0;
for(let f=0;f<6;f++)for(const i of selected[f]){
 const cell=vars[f][i],x=sort([...bases[f],cell]);ok(!G.won(x),"Selected X before O nonwin");let winner=0,reply=-1;
 for(let r=0;r<rows.length;r++)if(rowFrames[r]===f){
  examined++;if(!G.match(preps[r],x))continue;
  // Each row witness is its FIRST COMPATIBLE selected-domain board, even
  // when a smaller token already provides that board's first-fit binding.
  if(witnesses[r]===null)witnesses[r]={token:r+1,frame:f,index:i,cell};
  if(!winner){winner=r+1;reply=rows[r][1][0].find(p=>!before[f].includes(p));}
 }
 ok(winner>0,"Every selected actual board has a pure reply");ok(![...x,...before[f]].includes(reply),"Legal actual reply");
 const holes=G.status(x,before[f]).holes;ok(!holes.length||holes.length===1&&holes[0]===reply,"Forced reply timing");if(holes.length)forced++;
 bindings.push({frame:f,index:i,cell,token:winner,reply});used.add(winner);
}
eq(examined,12994,"All selected row-board combinations");eq(used.size,119,"Every support used");eq(forced,0,"No selected X four");ok(witnesses.every(Boolean),"Every row has actual witness");
for(const w of witnesses)ok(G.match(preps[w.token-1],sort([...bases[w.frame],w.cell])),"Independent actual row witness");
for(const v of bindings)ok(G.match(preps[v.token-1],sort([...bases[v.frame],v.cell])),"Independent selected matching");
for(const[_,__,f]of counters)eq(bindings.find(v=>v.frame===f),{frame:f,index:vars[f].indexOf(34),cell:34,token:117+f-3,reply:41},"Exact forced selected handoff");
const initial=Object.fromEntries(Object.entries(spec.files).map(([p,v])=>[p,{bytes:v.bytes,sha256:v.sha256}]));
initial[prefix+"/authority.json"]=pin(refs.authority);eq(Object.keys(initial).length,33,"Initial33");
let policies="";const records=[];
for(let i=0;i<rows.length;i++){const raw=encoded(rows[i]);records.push({token:i+1,frame:rows[i][0],offset:u.bytes(policies).length,...pin(raw)});policies+=raw;}
const native={format:"EXCEPTIONAL-H5-ADAPTIVE5-NATIVE-V1",candidate_selection_only:true,complete_matching_binding_gate:false,support_rows:119,selected_bindings:339,frame_rows:rowCounts,frame_bindings:[111,112,113,1,1,1],row_board_pairs_examined:12994,unresolved:0,used_supports:119,forced_leaf_bindings:0,actual_H7_interfaces:339,actual_H6_roots:3,actual_counter_H8_interfaces:333,counter_immediate_OWIN:330,forced_handoffs:3,all_initial_X7_nonwinning:true,all_counter_X8_nonwinning:true,all_selected_X_nonwinning:true,saved_candidate_selector_used:false,bindings,row_witnesses:witnesses};
const lines=[String(rows.length)];
for(const[f,row]of rows){const q=row[0].find(p=>!before[f].includes(p));lines.push([f,q,row[1],...row[2]].join(" "));}
lines.push(String(bindings.length));for(const v of bindings)lines.push([v.frame,v.index,v.cell,v.token,v.reply].join(" "));
lines.push(String(witnesses.length));for(const v of witnesses)lines.push([v.token,v.frame,v.index,v.cell].join(" "));
const data={"policies.jsonl":policies,"source.txt":lines.join("\n")+"\n",
 "index.json":encoded({format:"EXCEPTIONAL-H5-ADAPTIVE5-INDEX-V1",candidate_only:true,complete_source:false,scope,policies:pin(policies),rows:records,bindings,row_witnesses:witnesses}),
 "source.json":encoded({format:"EXCEPTIONAL-H5-ADAPTIVE5-DATA-V1",candidate_only:true,complete_source:false,scope,proof_inputs:initial,statistics})};
const directBindings=new Map(bindings.filter(v=>v.frame<3).map(v=>[v.frame+","+v.cell,v]));
const initialRecords=[];for(let root=0;root<3;root++)for(const xp of vars[root]){
 const v=directBindings.get(root+","+xp);
 initialRecords.push(counters.some(([r,x])=>r===root&&x===xp)?[root,xp,32,"pending",111,0]:[root,xp,v.reply,"single",111,v.token]);
}
const shaRows=rs=>u.sha(u.bytes(rs.map(v=>encoded(v)).join("")));
const audit={format:"EXCEPTIONAL5-FRESH-SOURCE-INPUT-AUDIT-V1",candidate_only:true,complete_source:false,concrete_Lean_instance:false,ordinary_opening_complete:false,canonical_H5:91,canonical_O5:30,canonical_O6:20,candidate_O5:20,candidate_O6:30,all_actual_prefixes_checked:true,all_X7_before_O7_checked:true,all_X8_before_O8_checked:true,actual_counter_OWIN_checked:true,all_row_masks_disjoint_from_actual_frames:true,all_local_games_fresh:true,local_slices:slices,distinct_local_games:localResults.length,local_states:nodes,selection_matching_queries:examined,row_matching_rechecks:119,binding_matching_rechecks:339,total_matching_queries:examined+119+339,retained_rows:119,used_rows:119,row_counts:rowCounts,roots:3,pure_bindings:339,ordinary_cold_execution_claimed:false,native_public_runtime_admission_required:true,original_endpoint_reads:0,scope,statistics,data_pins:Object.fromEntries(Object.entries(data).map(([n,s])=>[n,pin(s)])),binding_sha256:shaRows(bindings.map(v=>[v.frame,v.index,v.cell,v.token,v.reply])),row_witness_sha256:shaRows(witnesses.map(v=>[v.token,v.frame,v.index,v.cell,rows[v.token-1][1][0].find(p=>!before[v.frame].includes(p))])),initial_H7_sha256:shaRows(initialRecords),counter_H8_sha256:shaRows(counterRecords),initial_H7_records:initialRecords,counter_H8_records:counterRecords,witness_policy:"first_compatible_selected_domain_board"};
return{data,native_selection:native,audit,local_games:localResults};
}