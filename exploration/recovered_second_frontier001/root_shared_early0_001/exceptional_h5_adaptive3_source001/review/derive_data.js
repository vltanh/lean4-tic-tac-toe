function deriveExceptional3Inputs(u,git,refs){
"use strict";
const PINS={"authority":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive3_source001/authority.json","bytes":22041,"sha256":"c2a7c5841d0d7e6081f47ffaa7cd459c90a779abea68fa2ce49fc91cd6293731","git_blob":"43f0420271de58cc36e725cce75bee2f8a105396"},"candidates":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive3_source001/seeds/candidates.json","bytes":35361,"sha256":"9fdc258457e5bbcbb02ca5e8d7b62b983e549bf74a1c091322c3fbe46b9319f1","git_blob":"8a0307b79d5513966e29ee793cba645d3f73be1e"},"fresh_shared_candidates":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_discovery001/fresh001/complete3_candidates.json","bytes":57452,"sha256":"6708c96c810ec596c02c66c8496aaec39ec279ff4abba19374b07f9410710198","git_blob":"d5a78e6557264ebecdc34eeac3fdd5fd51949820"},"geometry":{"bytes":2873,"git_blob":"20def01e310a5aff3fe19f0a6732c07dcebe3518","sha256":"860bf98147905a132dfac6be2535e83ade18b94f824f20bbdd16da0222107614"},"local":{"bytes":1912,"git_blob":"34d8b8c2ff7754c601af9318363f8c454bf60b9f","sha256":"05cd0abd7a2850aabd190dce17c5fdc08bb67e7cfed5f91732577bd03464bf5d"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>u.rawMeta(u.bytes(s));
eq(Object.keys(refs).sort(),Object.keys(PINS).sort(),"Exact immutable input roster");
for(const[k,p]of Object.entries(PINS)){u.checked(u.bytes(refs[k]),p,1<<20);ok(git.gitBlob(u.bytes(refs[k]))===p.git_blob,"Git raw "+k);}
const spec=u.parse(refs.authority),c=u.parse(refs.candidates),prior=u.parse(refs.fresh_shared_candidates),G=eval("("+refs.geometry+")")(),local=eval("("+refs.local+")"),B=G.B,C=G.C,sort=G.sort;
const prefix="exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive3_source001";
eq(spec.prefix,prefix,"New source namespace");eq(spec.format,"EXCEPTIONAL-H5-ADAPTIVE3-AUTHORITY-V1","Authority format");
eq(spec.basis,"64945dcfeb2047050fd0f74fcb1367d5766d9b1c","Frozen basis");
ok(spec.candidate_inputs_supply_no_validity===true&&spec.whole_H6_router_complete===false&&spec.ordinary_opening_complete===false&&spec.concrete_Lean_instance===false,"Limited unexecuted authority");
eq(Object.keys(spec.files).length,32,"Static32");eq(Object.keys(spec.code).length,10,"Own10");eq(Object.keys(spec.runtime_inputs).length,18,"Runtime18");eq(Object.keys(spec.native_inputs).length,2,"Native2");
eq(spec.expected_closures,{static:32,initial:33,prepared:37,receipt:41,explicit:42,default:43},"Exact closures");
eq(spec.candidate_input.path,prefix+"/seeds/candidates.json","Local candidate path");eq({bytes:spec.candidate_input.bytes,sha256:spec.candidate_input.sha256},pin(refs.candidates),"Candidate bytes");
eq(c.format,"EXCEPTIONAL-H5-ADAPTIVE3-CONTINUATION-SEEDS-V1","Seed shape");
for(const v of [c,prior])ok(v.candidate_only===true&&v.complete_source===false,"No inherited source validity");
ok(c.all_old_rows_are_proposals_only===true&&c.no_original_validity_inherited===true,"Untrusted rows");
eq(prior.scope.complete_book_ids,["H5_30_X6_91","H5_91_X6_32","H5_91_X6_34"],"Three separately derived books");
const bases=[[0,1,30,60,91,120],[0,1,32,60,91,120],[0,1,34,60,91,120]],o5=[[4,31,33,62,90],[4,30,31,33,62],[4,30,31,33,62]],before=o5.map(o=>sort([...o,20])),names=["h5_30_x6_91","h5_91_x6_32","h5_91_x6_34"],ids=["H5_30_X6_91","H5_91_X6_32","H5_91_X6_34"],moves=[[30,90,91],[91,30,32],[91,30,34]],rowCounts=[35,37,40];
const frameSpecs=[],rows=[],preps=[],rowFrames=[],gameMap=new Map();let slices=0;
eq(c.frames.length,3,"Three source books");
for(let f=0;f<3;f++){
 const frame=c.frames[f],vars=B.filter(p=>![...bases[f],...before[f]].includes(p)),fr={name:"exceptional_adaptive3_"+names[f]+"_h7",base_x:bases[f],before_o:before[f],degree:1,variables:vars,raw:113};
 frameSpecs.push(fr);eq(frame.name,names[f],"Book name");eq(frame.book_id,ids[f],"Book id");eq(frame.frame,fr,"Literal frame");eq(frame.selected_indices,vars.map((_,i)=>i),"Full X7 domain");eq(frame.supports.length,rowCounts[f],"Per-book row count");eq([frame.H5,frame.O5,frame.X6],moves[f],"Literal prefix");eq(frame.before_O6,o5[f],"Before actual O6");eq(frame.O6,20,"O6 choice");
 ok(!G.won(bases[f])&&!G.won(o5[f])&&!G.won(before[f])&&G.status(bases[f],o5[f]).holes.length===0,"Legal actual prefix");
 const oldBook=prior.books.find(b=>b.id===ids[f]),oldFrame=prior.frames.find(x=>x.name===oldBook.frame),used=sort([...new Set(oldFrame.bindings.filter(r=>r[0]===oldBook.family_value).map(r=>r[3]-1))]);
 eq(frame.supports,used.map(i=>oldFrame.supports[i]),"Exact per-book projection of shared proposals");eq(frame.origins,used.map(i=>oldFrame.origins[i]),"Exact source origins");eq(new Set(frame.supports.map(r=>JSON.stringify(r))).size,rowCounts[f],"Unique per-book rows");
 for(const row of frame.supports){
  ok(Array.isArray(row)&&row.length===3&&[0,1,2].includes(row[1]),"Flat row shape");const[o,a,ms]=row;
  eq(o,sort([...new Set(o)]),"Sorted unique O7");ok(o.length===7&&o.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&ms.length===5&&ms.every(h=>Number.isInteger(h)&&h>=0&&h<(1<<25)),"Cells and masks");
  ok(before[f].every(p=>o.includes(p))&&!bases[f].some(p=>o.includes(p))&&!G.won(o),"Actual nonterminal O7");
  const prep=G.prepare(row,bases[f],before[f]);ok(prep!==null,"Actual disjoint support");
  rows.push([f,row]);preps.push(prep);rowFrames.push(f);
  for(let z=0;z<5;z++){
   const es=[];for(const line of G.L)if(line.every(p=>C[p][a]===z)&&!line.some(p=>o.includes(p))){let e=0;for(const p of line){const ij=C[p].filter((_,k)=>k!==a);e|=ms[z]&(1<<(5*ij[0]+ij[1]));}es.push(e);}
   const edges=[...new Set(es)].sort((a,b)=>a-b),key=edges.join(",");if(!gameMap.has(key))gameMap.set(key,{edges,origins:[]});gameMap.get(key).origins.push([rows.length,f,z]);slices++;
  }
 }
}
eq(rows.length,112,"112 source support records");eq(slices,560,"560 fresh planar games");
const localResults=[];let nodes=0;
for(const[key,g]of [...gameMap.entries()].sort(([a],[b])=>a<b?-1:a>b?1:0)){const q=local(g.edges.slice(),{nodes:1000000,memo:250000,millis:15000});ok(q.result===true,"Fresh local failed or UNKNOWN");nodes+=q.nodes;ok(nodes<=20000000,"Global local cap");localResults.push({edges:g.edges,origins:g.origins,result:true,nodes:q.nodes,memo:q.memo,pairing:q.pairing});}
const bindings=[],witnesses=Array(rows.length).fill(null),used=new Set();let examined=0,forced=0;
for(let f=0;f<3;f++)for(let i=0;i<113;i++){
 const cell=frameSpecs[f].variables[i],x=sort([...bases[f],cell]);ok(!G.won(x),"X7 before O7 nonwin");let winner=0,reply=-1;
 for(let r=0;r<rows.length;r++)if(rowFrames[r]===f){examined++;if(!G.match(preps[r],x))continue;
  if(witnesses[r]===null)witnesses[r]={token:r+1,frame:f,index:i,cell};
  if(!winner){winner=r+1;reply=rows[r][1][0].find(p=>!before[f].includes(p));}
 }
 ok(winner>0,"Every actual X7 has a pure reply");ok(![...x,...before[f]].includes(reply),"Legal actual O7");const holes=G.status(x,before[f]).holes;ok(!holes.length||holes.length===1&&holes[0]===reply,"Forced reply timing");if(holes.length)forced++;
 bindings.push({frame:f,index:i,cell,token:winner,reply});used.add(winner);
}
eq(examined,12656,"All row-board combinations");eq(used.size,112,"Every support used");eq(forced,0,"No forced initial hole");ok(witnesses.every(Boolean),"Every row has actual witness");
for(const w of witnesses){ok(G.match(preps[w.token-1],sort([...bases[w.frame],w.cell])),"Independent actual row witness");}
const scope={book_ids:ids,roots:ids.map((id,f)=>({id,H5:moves[f][0],O5:moves[f][1],X6:moves[f][2],x6:bases[f],before_o5:o5[f],reply_O6:20,after_o6:before[f]})),frames:frameSpecs,selected_indices:frameSpecs.map(f=>f.variables.map((_,i)=>i)),rank_semantics:"actual_free_cells",max_start_remaining:113,pure_children_only:true};
const statistics={H6_roots:3,H7_interfaces:339,pure_bindings:339,candidate_rows:112,frame_rows:rowCounts,row_fixtures:112,pure_fixture_steps:6272,max_start_remaining:113,rank_semantics:"actual_free_cells"};
eq(scope,spec.scope,"Full literal authority scope");eq(statistics,spec.statistics,"Exact declared statistics");
const initial=Object.fromEntries(Object.entries(spec.files).map(([p,v])=>[p,{bytes:v.bytes,sha256:v.sha256}]));
initial[prefix+"/authority.json"]=pin(refs.authority);eq(Object.keys(initial).length,33,"Initial33");
let policies="";const records=[];
for(let i=0;i<rows.length;i++){const raw=u.encoded(rows[i]);records.push({token:i+1,frame:rows[i][0],offset:u.bytes(policies).length,...pin(raw)});policies+=raw;}
const native={format:"EXCEPTIONAL-H5-ADAPTIVE3-NATIVE-V1",candidate_selection_only:true,complete_matching_binding_gate:false,support_rows:112,selected_bindings:339,frame_rows:rowCounts,frame_bindings:[113,113,113],row_board_pairs_examined:12656,unresolved:0,used_supports:112,forced_leaf_bindings:0,actual_H7_interfaces:339,actual_H6_roots:3,all_initial_X7_nonwinning:true,all_selected_X_nonwinning:true,saved_candidate_selector_used:false,bindings,row_witnesses:witnesses};
const lines=[String(rows.length)];
for(const[f,row]of rows){const q=row[0].find(p=>!before[f].includes(p));lines.push([f,q,row[1],...row[2]].join(" "));}
lines.push(String(bindings.length));for(const v of bindings)lines.push([v.frame,v.index,v.cell,v.token,v.reply].join(" "));
lines.push(String(witnesses.length));for(const v of witnesses)lines.push([v.token,v.frame,v.index,v.cell].join(" "));
const data={"policies.jsonl":policies,"source.txt":lines.join("\n")+"\n",
 "index.json":u.encoded({format:"EXCEPTIONAL-H5-ADAPTIVE3-INDEX-V1",candidate_only:true,complete_source:false,scope,policies:pin(policies),rows:records,bindings,row_witnesses:witnesses}),
 "source.json":u.encoded({format:"EXCEPTIONAL-H5-ADAPTIVE3-DATA-V1",candidate_only:true,complete_source:false,scope,proof_inputs:initial,statistics})};
const audit={format:"EXCEPTIONAL3-FRESH-SOURCE-INPUT-AUDIT-V1",candidate_only:true,complete_source:false,concrete_Lean_instance:false,ordinary_opening_complete:false,all_actual_prefixes_checked:true,all_X7_before_O7_checked:true,all_row_masks_disjoint_from_actual_frames:true,all_local_games_fresh:true,local_slices:slices,distinct_local_games:localResults.length,local_states:nodes,matching_queries:examined+112,retained_rows:112,used_rows:112,row_counts:rowCounts,roots:3,pure_bindings:339,ordinary_cold_execution_claimed:false,native_public_runtime_admission_required:true,original_endpoint_reads:0,scope,statistics,data_pins:Object.fromEntries(Object.entries(data).map(([n,s])=>[n,pin(s)])),binding_sha256:u.sha(u.bytes(bindings.map(v=>u.encoded([v.frame,v.index,v.cell,v.token,v.reply])).join(""))),row_witness_sha256:u.sha(u.bytes(witnesses.map(v=>u.encoded([v.token,v.frame,v.index,v.cell,rows[v.token-1][1][0].find(p=>!before[v.frame].includes(p))])).join("")))};
return{data,native_selection:native,audit,local_games:localResults};
}
