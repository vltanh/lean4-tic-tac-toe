function deriveExceptional6Inputs(u,git,refs){
"use strict";
const PINS={"authority":{"bytes":26915,"sha256":"87c9c1cfaec0e9357e1933987e8684772944f53c7ae8242e7db9873a2a21a266","git_blob":"98f0e08245e6e779400d4d1c2741f15f5f7da3ba"},"candidates":{"bytes":10846,"sha256":"b8b15076248729f70c77ad4a238d8e5868c346121d9d67faa1af646c0a02ca4b","git_blob":"54b2d31231ea6ea291f23902b8460296733e2827"},"book109":{"bytes":64407,"sha256":"2fd6133e8e619803d551ff5484411e72588f1e06256f2d1ad0d36648644456b8","git_blob":"c94f7c07139b5019e12b81e389aa4db0e85115a8"},"geometry":{"bytes":2873,"sha256":"860bf98147905a132dfac6be2535e83ade18b94f824f20bbdd16da0222107614","git_blob":"20def01e310a5aff3fe19f0a6732c07dcebe3518"},"local":{"bytes":1912,"sha256":"05cd0abd7a2850aabd190dce17c5fdc08bb67e7cfed5f91732577bd03464bf5d","git_blob":"34d8b8c2ff7754c601af9318363f8c454bf60b9f"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>u.rawMeta(u.bytes(s));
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
const spec=u.parse(refs.authority),c=u.parse(refs.candidates),book=u.parse(refs.book109);
const G=eval("("+refs.geometry+")")(),local=eval("("+refs.local+")"),B=G.B,C=G.C,sort=G.sort;
const prefix="exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive6_source001";
eq(spec.prefix,prefix,"Source6 namespace");eq(spec.format,"EXCEPTIONAL-H5-ADAPTIVE6-AUTHORITY-V1","Authority format");
eq(spec.basis,"350a476e3e320cc03d145aa3d508c72d2126b059","Frozen basis");
ok(spec.candidate_inputs_supply_no_validity===true&&spec.whole_H6_router_complete===false&&spec.ordinary_opening_complete===false&&spec.concrete_Lean_instance===false,"Limited unexecuted authority");
eq(Object.keys(spec.files).length,32,"Static32");eq(Object.keys(spec.code).length,10,"Own10");eq(Object.keys(spec.runtime_inputs).length,18,"Runtime18");eq(Object.keys(spec.native_inputs).length,2,"Native2");
eq(spec.expected_closures,{static:32,initial:33,prepared:37,receipt:41,explicit:42,default:43},"Exact closures");
eq(spec.candidate_input.path,prefix+"/seeds/candidates.json","Local candidate path");eq({bytes:spec.candidate_input.bytes,sha256:spec.candidate_input.sha256},pin(refs.candidates),"Candidate bytes");
eq(c.format,"EXCEPTIONAL-H5-ADAPTIVE6-CONTINUATION-SEEDS-V1","Seed shape");
for(const v of [c,book])ok(v.candidate_only===true&&v.complete_source===false,"No inherited source validity");
ok(c.all_old_rows_are_proposals_only===true&&c.no_original_validity_inherited===true,"Untrusted rows");
eq(c.candidate_prefix,{O5:20,O6:30},"Candidate retimed provenance");
eq(c.source_prefix,{H5:91,O5:30,O6:20},"Canonical source prefix");
ok(c.post_O6_board_normalization_only===true,"Equal postboard is not an inherited source");
const rootX6=[109],x5=[0,1,60,91,120],o5=[4,30,31,33,62],counters=[[0,27,1],[0,53,2],[0,93,3],[0,105,4],[0,106,5],[0,108,6]],forcedReplies={"1":41,"2":43,"3":41,"4":41,"5":41,"6":41};
const bases=rootX6.map(x=>sort([...x5,x]));
for(const[r,x]of counters)bases.push(sort([...bases[r],x]));
const before=bases.map((_,f)=>f<1?[4,20,30,31,33,62]:[4,20,30,31,32,33,62]);
const names=["h5_91_x6_109_direct","h5_91_x6_109_x7_27_forced","h5_91_x6_109_x7_53_forced","h5_91_x6_109_x7_93_forced","h5_91_x6_109_x7_105_forced","h5_91_x6_109_x7_106_forced","h5_91_x6_109_x7_108_forced"];
const ids=rootX6.map(x=>"H5_91_X6_"+x),rowCounts=[31,1,1,1,1,1,1],vars=bases.map((x,f)=>B.filter(p=>![...x,...before[f]].includes(p)));
const selected=vars.map((v,f)=>v.map((_,i)=>i).filter(i=>f<1?!counters.some(([r,x])=>r===f&&x===v[i]):v[i]===34));
eq(vars.map(v=>v.length),[113,111,111,111,111,111,111],"Actual callback counts");eq(selected.map(v=>v.length),[107,1,1,1,1,1,1],"Selected domains");
const frameSpecs=bases.map((x,f)=>({name:"exceptional_adaptive6_"+names[f]+(f<1?"_h7":"_h8"),base_x:x,before_o:before[f],degree:1,variables:vars[f],raw:vars[f].length}));
const scope={book_ids:ids,roots:rootX6.map((x6,f)=>({id:ids[f],H5:91,O5:30,X6:x6,x6:bases[f],before_o5:o5,reply_O6:20,after_o6:before[f]})),frames:frameSpecs,selected_indices:selected,rank_semantics:"actual_free_cells",max_start_remaining:113,pure_children_only:false,counters:counters.map(([root,x7,f])=>({root,book_id:ids[root],frame:f,initial_X7:x7,reply_O7:32,forced_X8:34,forced_reply_O8:forcedReplies[f],other_legal_X8:110,other_reply_O8:34,forced_handoff_remaining:109,terminal_remaining:0,winning_line:[30,31,32,33,34]}))};
const statistics={"H6_roots":1,"H7_interfaces":113,"counter_H8_interfaces":666,"direct_pure_callbacks":107,"counter_callbacks":6,"pure_bindings":113,"candidate_rows":37,"frame_rows":[31,1,1,1,1,1,1],"row_fixtures":37,"pure_fixture_steps":2066,"ordinary_root_fixtures":773,"counter_immediate_OWIN":660,"forced_pure_handoffs":6,"max_start_remaining":113,"rank_semantics":"actual_free_cells"};
eq(spec.scope,scope,"Exact single-book ordinary scope");eq(spec.statistics,statistics,"Exact statistics");eq(spec.expected_candidate_rows,37,"Authority rows37");
ok(!G.won(x5)&&!G.won(o5)&&!x5.some(p=>o5.includes(p))&&!G.won(o5.filter(p=>p!==30)),"Canonical X5 and O5 timing");
for(let root=0;root<1;root++){
 ok(bases[root].length===6&&!G.won(bases[root])&&!G.won(before[root])&&!bases[root].some(p=>o5.includes(p)),"Canonical X6 nonterminal");
 ok(![...bases[root],...o5].includes(20)&&G.status(bases[root],o5).holes.length===0,"Canonical O6=20 free and no missed X four");
 eq(before[root],sort([...o5,20]),"Canonical post O6");
 for(const xp of vars[root]){const xx=sort([...bases[root],xp]);ok(!G.won(xx)&&G.status(xx,before[root]).holes.length===0,"Every X7 nonwinning before O7");}
}
eq([book.X6,book.actual_O5,book.O6],[109,20,30],"Book109 candidate provenance");eq(book.actual_x6,bases[0],"Book109 post X6");eq(book.actual_o6,before[0],"Book109 equal post O6");
eq([book.direct_callbacks,book.counter_callbacks,book.total_X7_callbacks],[107,6,113],"Book109 domain");
eq(book.counters.map(v=>v.X7),[27,53,93,105,106,108],"Six counter order");
for(let k=0;k<book.counters.length;k++){const v=book.counters[k],f=k+1;
 eq([v.O7,v.forced_X8,v.forced_O8,v.raw_X8_callbacks,v.immediate_OWIN,v.forced_pure,v.remaining],[32,34,forcedReplies[f],111,110,1,109],"Counter timing and exact reply");
 eq(v.row[0],sort([...before[f],forcedReplies[f]]),"Counter row exact actual O board");
}
const counterRecords=[];
for(const[root,first,f]of counters){
 eq(G.status(before[f],bases[f]).holes,[34],"Unique actual O winning hole");
 for(const xp of vars[f]){
  const xx=sort([...bases[f],xp]);ok(!G.won(xx),"Every X8 nonwinning before O8");
  if(xp===34){const q=forcedReplies[f];ok(!xx.includes(q)&&!before[f].includes(q)&&!G.won([...before[f],q]),"Legal nonterminal forced O8");counterRecords.push([root,first,xp,q,"single",109,31+f]);}
  else{ok(!xx.includes(34)&&!before[f].includes(34)&&G.won([...before[f],34]),"Actual off-hole O8 win");counterRecords.push([root,first,xp,34,"OWIN",0,0]);}
 }
}
eq(counterRecords.filter(v=>v[4]==="OWIN").length,660,"660 actual terminal interfaces");
const directRows=[book.direct_rows.map(v=>({row:v.row,union_token:v.union_token}))];
for(let f=0;f<1;f++){eq(directRows[f].length,rowCounts[f],"Direct rows");const ts=directRows[f].map(v=>v.union_token);eq(ts,sort([...new Set(ts)]),"Original ascending union token order");}
const proposals=[directRows[0].map(x=>x.row),...book.counters.map(v=>[v.row])];
const rows=[],preps=[],rowFrames=[],gameMap=new Map();let slices=0;
eq(c.frames.length,7,"Seven framed pure domains");
for(let f=0;f<7;f++){
 const frame=c.frames[f];eq(frame.name,names[f],"Frame name");eq(frame.book_id,ids[0],"Exact local book id");
 eq(frame.frame,frameSpecs[f],"Literal frame");eq(frame.selected_indices,selected[f],"Exact selected callback domain");
 eq(frame.supports.length,rowCounts[f],"Per-frame row count");eq(frame.supports,proposals[f],"Exact unchanged proposal projection");
 eq(new Set(frame.supports.map(r=>JSON.stringify(r))).size,rowCounts[f],"Unique rows per frame");
 eq(frame.origins,f<1?directRows[f].map(v=>({candidate_git_blob:PINS.book109.git_blob,union_token:v.union_token})):
 [{candidate_git_blob:PINS.book109.git_blob,initial_X7:counters[f-1][1],selected_X8:34}],"Exact proposal provenance only");
 for(const row of frame.supports){
  ok(Array.isArray(row)&&row.length===3&&[0,1,2].includes(row[1]),"Flat row shape");const[o,a,ms]=row;
  eq(o,sort([...new Set(o)]),"Sorted unique O cells");ok(o.length===(f<1?7:8)&&o.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&ms.length===5&&ms.every(h=>Number.isInteger(h)&&h>=0&&h<(1<<25)),"Cells and masks");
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
eq(rows.length,37,"37 support records");eq(slices,185,"185 fresh planar slices");eq(gameMap.size,110,"110 distinct local games");
const localResults=[];let nodes=0;
for(const[key,g]of [...gameMap.entries()].sort(([a],[b])=>a<b?-1:a>b?1:0)){
 const q=local(g.edges.slice(),{nodes:1000000,memo:250000,millis:15000});
 ok(q.result===true,"Fresh local failed or UNKNOWN");nodes+=q.nodes;ok(nodes<=20000000,"Global local cap");
 localResults.push({edges:g.edges,origins:g.origins,result:true,nodes:q.nodes,memo:q.memo,pairing:q.pairing});
}
const bindings=[],witnesses=Array(rows.length).fill(null),used=new Set();let examined=0,forced=0;
for(let f=0;f<7;f++)for(const i of selected[f]){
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
eq(examined,3323,"All selected row-board combinations");eq(used.size,37,"Every support used");eq(forced,0,"No selected X four");ok(witnesses.every(Boolean),"Every row has actual witness");
for(const w of witnesses)ok(G.match(preps[w.token-1],sort([...bases[w.frame],w.cell])),"Independent actual row witness");
for(const v of bindings)ok(G.match(preps[v.token-1],sort([...bases[v.frame],v.cell])),"Independent selected matching");
for(const[_,__,f]of counters)eq(bindings.find(v=>v.frame===f),{frame:f,index:vars[f].indexOf(34),cell:34,token:31+f,reply:forcedReplies[f]},"Exact forced selected handoff");
const initial=Object.fromEntries(Object.entries(spec.files).map(([p,v])=>[p,{bytes:v.bytes,sha256:v.sha256}]));
initial[prefix+"/authority.json"]=pin(refs.authority);eq(Object.keys(initial).length,33,"Initial33");
let policies="";const records=[];
for(let i=0;i<rows.length;i++){const raw=encoded(rows[i]);records.push({token:i+1,frame:rows[i][0],offset:u.bytes(policies).length,...pin(raw)});policies+=raw;}
const native={format:"EXCEPTIONAL-H5-ADAPTIVE6-NATIVE-V1",candidate_selection_only:true,complete_matching_binding_gate:false,support_rows:37,selected_bindings:113,frame_rows:rowCounts,frame_bindings:[107,1,1,1,1,1,1],row_board_pairs_examined:3323,unresolved:0,used_supports:37,forced_leaf_bindings:0,actual_H7_interfaces:113,actual_H6_roots:1,actual_counter_H8_interfaces:666,counter_immediate_OWIN:660,forced_handoffs:6,all_initial_X7_nonwinning:true,all_counter_X8_nonwinning:true,all_selected_X_nonwinning:true,saved_candidate_selector_used:false,bindings,row_witnesses:witnesses};
const lines=[String(rows.length)];
for(const[f,row]of rows){const q=row[0].find(p=>!before[f].includes(p));lines.push([f,q,row[1],...row[2]].join(" "));}
lines.push(String(bindings.length));for(const v of bindings)lines.push([v.frame,v.index,v.cell,v.token,v.reply].join(" "));
lines.push(String(witnesses.length));for(const v of witnesses)lines.push([v.token,v.frame,v.index,v.cell].join(" "));
const data={"policies.jsonl":policies,"source.txt":lines.join("\n")+"\n",
 "index.json":encoded({format:"EXCEPTIONAL-H5-ADAPTIVE6-INDEX-V1",candidate_only:true,complete_source:false,scope,policies:pin(policies),rows:records,bindings,row_witnesses:witnesses}),
 "source.json":encoded({format:"EXCEPTIONAL-H5-ADAPTIVE6-DATA-V1",candidate_only:true,complete_source:false,scope,proof_inputs:initial,statistics})};
const directBindings=new Map(bindings.filter(v=>v.frame<1).map(v=>[v.frame+","+v.cell,v]));
const initialRecords=[];for(let root=0;root<1;root++)for(const xp of vars[root]){
 const v=directBindings.get(root+","+xp);
 initialRecords.push(counters.some(([r,x])=>r===root&&x===xp)?[root,xp,32,"pending",111,0]:[root,xp,v.reply,"single",111,v.token]);
}
const shaRows=rs=>u.sha(u.bytes(rs.map(v=>encoded(v)).join("")));
const audit={format:"EXCEPTIONAL6-FRESH-SOURCE-INPUT-AUDIT-V1",candidate_only:true,complete_source:false,concrete_Lean_instance:false,ordinary_opening_complete:false,canonical_H5:91,canonical_O5:30,canonical_O6:20,candidate_O5:20,candidate_O6:30,all_actual_prefixes_checked:true,all_X7_before_O7_checked:true,all_X8_before_O8_checked:true,actual_counter_OWIN_checked:true,all_row_masks_disjoint_from_actual_frames:true,all_local_games_fresh:true,local_slices:slices,distinct_local_games:localResults.length,local_states:nodes,selection_matching_queries:examined,row_matching_rechecks:37,binding_matching_rechecks:113,total_matching_queries:examined+37+113,retained_rows:37,used_rows:37,row_counts:rowCounts,roots:1,pure_bindings:113,ordinary_cold_execution_claimed:false,native_public_runtime_admission_required:true,original_endpoint_reads:0,scope,statistics,data_pins:Object.fromEntries(Object.entries(data).map(([n,s])=>[n,pin(s)])),binding_sha256:shaRows(bindings.map(v=>[v.frame,v.index,v.cell,v.token,v.reply])),row_witness_sha256:shaRows(witnesses.map(v=>[v.token,v.frame,v.index,v.cell,rows[v.token-1][1][0].find(p=>!before[v.frame].includes(p))])),initial_H7_sha256:shaRows(initialRecords),counter_H8_sha256:shaRows(counterRecords),initial_H7_records:initialRecords,counter_H8_records:counterRecords,witness_policy:"first_compatible_selected_domain_board"};
return{data,native_selection:native,audit,local_games:localResults};
}