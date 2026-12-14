function deriveShared9Data(u,git,deriveStatic,refs){
 const pin=raw=>({git_blob:git.gitBlob(u.bytes(raw)),...u.rawMeta(u.bytes(raw))});
 const bytesMeta=raw=>u.rawMeta(u.bytes(raw)),enc=u.encoded;
 u.ok(pin(refs.candidates).git_blob==="f101461528e2bc687bacf0cbbb0b512b1506b43d","Exact540 proposal bytes");
 u.ok(pin(refs.selection).git_blob==="eb23ef2361cea28b5a4ea53cb0a3f90f094bad42","Frozen fresh selection");
 const a=JSON.parse(refs.authority),c=JSON.parse(refs.candidates),se=JSON.parse(refs.selection),g=eval("("+refs.geometry+")")();
 const st=deriveStatic(u,g,c),values=st.scope.family_values,frames=st.scope.frames,pairs=st.pairs,initial={};
 u.ok(u.same(a.scope,st.scope)&&u.same(a.statistics,st.statistics),"Exact authority shape");
 for(const [name,p] of Object.entries(a.files))initial[name]={bytes:p.bytes,sha256:p.sha256};
 initial[a.prefix+"/authority.json"]=bytesMeta(refs.authority);
 u.ok(Object.keys(initial).length===33,"Initial closure");
 const rows=[],records=[];let policies="",offset=0;
 for(let f=0;f<3;f++)for(const row of c.frames[String(f)].supports){
  const record=[f,row],raw=enc(record),p=bytesMeta(raw),token=rows.length+1;
  records.push({token,frame:f,offset,bytes:p.bytes,sha256:p.sha256});offset+=p.bytes;policies+=raw;rows.push(record);
 }
 const bindings=se.frames.flatMap(v=>v.bindings),witnesses=se.frames.flatMap(v=>v.witnesses);
 u.ok(rows.length===540&&bindings.length===2862&&witnesses.length===540,"Exact data roster");
 const lookup=new Map(bindings.map(v=>[v.frame+":"+v.index,v]));
 for(let f=0;f<3;f++){
  u.ok(u.same(bindings.filter(v=>v.frame===f).map(v=>v.index),st.scope.selected_indices[f]),"Exact selected binding order");
  for(const v of bindings.filter(v=>v.frame===f)){
   u.ok(u.same(v.cells,pairs[f][v.index]),"Binding pair");const row=rows[v.token-1];
   u.ok(row[0]===f&&row[1][0].filter(q=>!frames[f].before_o.includes(q)).length===1,"Binding row frame");
   u.ok(row[1][0].includes(v.reply)&&!frames[f].before_o.includes(v.reply),"Binding reply");
  }
 }
 for(let t=1;t<=540;t++){const w=witnesses[t-1];u.ok(w.token===t&&w.frame===rows[t-1][0]&&u.same(w.cells,pairs[w.frame][w.index]),"Witness identity");}
 const txt=[String(rows.length)];
 for(const [f,row] of rows){const q=row[0].filter(p=>!frames[f].before_o.includes(p));u.ok(q.length===1,"Row reply");txt.push([f,q[0],row[1],...row[2]].join(" "));}
 txt.push(String(bindings.length));for(const v of bindings)txt.push([v.frame,v.index,...v.cells,v.token,v.reply].join(" "));
 txt.push(String(witnesses.length));for(const v of witnesses)txt.push([v.token,v.frame,v.index,...v.cells].join(" "));
 const data={"policies.jsonl":policies,"source.txt":txt.join("\n")+"\n",
  "source.json":enc({format:"EARLY104-SHARED9-DATA-V1",candidate_only:true,complete_source:false,scope:st.scope,proof_inputs:initial,statistics:st.statistics}),
  "index.json":enc({format:"EARLY104-SHARED9-INDEX-V1",candidate_only:true,complete_source:false,scope:st.scope,policies:bytesMeta(policies),rows:records,bindings,row_witnesses:witnesses})};
 const witnessRows=witnesses.map(w=>{const row=rows[w.token-1][1],q=row[0].find(p=>!frames[w.frame].before_o.includes(p));return[w.token,w.frame,w.index,w.cells,q];});
 const bindingRows=bindings.map(w=>[w.frame,w.index,w.cells,w.token,w.reply]);
 const mirrorWitness=witnessRows.map(([t,f,i,cc,q])=>[t,f,i,cc.map(g.xy),g.xy(q)]);
 const mirrorBinding=bindingRows.map(([f,i,cc,t,q])=>[f,i,cc.map(g.xy),t,g.xy(q)]);
 const digest=records=>bytesMeta(records.map(enc).join("")).sha256;
 const publicBatches=[];
 for(let batch=0;batch<5;batch++){
  const tokens=Array.from({length:Math.min(128,540-128*batch)},(_,i)=>128*batch+i+1),ss=new Set(tokens);
  const ww=witnessRows.filter(r=>ss.has(r[0])),bb=bindingRows.filter(r=>ss.has(r[3])),mw=mirrorWitness.filter(r=>ss.has(r[0])),mb=mirrorBinding.filter(r=>ss.has(r[3]));
  publicBatches.push({batch_id:batch,batch_count:5,tokens,fresh_rows:tokens.length,planar_local_games:5*tokens.length,actual_certificate_checks:ww.length+bb.length,
   row_witnesses:ww.length,selected_bindings:bb.length,row_witness_records:ww,binding_records:bb,row_witness_sha256:digest(ww),binding_sha256:digest(bb),
   mirrored_fresh_rows:tokens.length,mirrored_planar_local_games:5*tokens.length,mirrored_actual_certificate_checks:mw.length+mb.length,
   mirrored_row_witnesses:mw.length,mirrored_selected_bindings:mb.length,mirrored_row_witness_records:mw,mirrored_binding_records:mb,
   mirrored_row_witness_sha256:digest(mw),mirrored_binding_sha256:digest(mb)});
 }
 const owner=w=>Math.min(...w.cells.filter(v=>values.includes(v)));
 const index=(f,v,p)=>{const pp=[v,p].sort((a,b)=>a-b),vs=frames[f].variables,a=vs.indexOf(pp[0]),b=vs.indexOf(pp[1]);u.ok(a>=0&&b>a,"Pair coordinate");return a+b*(b-1)/2;};
 const get=(f,v,p)=>{const r=lookup.get(f+":"+index(f,v,p));u.ok(r,"Family binding");return r;};
 const runtime=[],totals={first:0,counter:0,endpoint:0,equal:0,unequal:0,safe_next:0,pending:0,OWIN:0,pure_handoff:0};
 for(let batch=0;batch<values.length;batch++){
  const value=values[batch],family=st.scope.families[batch],x6=family.x6,o6=frames[0].before_o,x7=g.sort([...x6,90]),o7=g.sort([...o6,30]);
  const ii=[],cc=[],ss=[],pp=[],cases={endpoint:0,equal:0,unequal:0,full_pass:0};
  const legal=(xx,oo,q)=>{u.ok(Number.isInteger(q)&&g.B.includes(q)&&!xx.includes(q)&&!oo.includes(q)&&!g.won(xx),"Actual X-before-O reply");};
  for(const xp of g.B.filter(p=>!x6.includes(p)&&!o6.includes(p))){
   const r=xp===90?null:get(0,value,xp),q=r?r.reply:30;legal([...x6,xp],o6,q);u.ok(!g.won([...o6,q]),"Initial nonterminal reply");
   ii.push([xp,q,r?"single":"counter",111,r?r.token:0]);
  }
  for(const xp of g.B.filter(p=>!x7.includes(p)&&!o7.includes(p))){
   let q,kind,sk,ql=null,qr=null;
   if(xp===32||xp===34){kind="endpoint";q=xp===32?34:32;sk="single";}
   else{
    ql=get(1,value,xp).reply;qr=get(2,value,xp).reply;
    legal([...x7,xp,32],[...o7,34],ql);legal([...x7,xp,34],[...o7,32],qr);
    if(ql===qr){kind="equal";q=ql;sk="counter";}
    else{
     kind="unequal";q=34;sk="pending";const xx=g.sort([...x7,xp]),oo=g.sort([...o7,34]);
     for(const t of g.B.filter(p=>!xx.includes(p)&&!o7.includes(p))){u.ok(!g.won([...xx,t]),"Safe next X");ss.push([xp,t]);}
     for(const t of g.B.filter(p=>!xx.includes(p)&&!oo.includes(p))){
      const answer=t===32?ql:32,win=t!==32;legal([...xx,t],oo,answer);u.ok(g.won([...oo,answer])===win,"Pending actual stopping");
      pp.push([xp,t,answer,win?"OWIN":"single",win?0:107]);
     }
    }
   }
   legal([...x7,xp],o7,q);u.ok(!g.won([...o7,q]),"Counter nonterminal reply");cases[kind]++;cc.push([xp,kind,q,sk,109,ql,qr]);
  }
  const counts=[[43,66],[60,49],[59,50],[53,56],[58,51],[74,35],[72,37],[69,40],[70,39]][batch];
  u.ok(cases.endpoint===2&&cases.equal===counts[0]&&cases.unequal===counts[1],"Fresh per-family preview counts");
  const mapped=q=>q===null?null:g.xy(q),mi=ii.map(r=>[mapped(r[0]),mapped(r[1]),...r.slice(2)]),
   mc=cc.map(r=>[mapped(r[0]),r[1],mapped(r[2]),r[3],r[4],mapped(r[5]),mapped(r[6])]),
   ms=ss.map(r=>r.map(mapped)),mp=pp.map(r=>[mapped(r[0]),mapped(r[1]),mapped(r[2]),...r.slice(3)]);
  const pure=witnesses.filter(w=>owner(w)===value).map(w=>({...w,family_value:value,virtual_steps:w.frame===0?56:54})),steps=pure.reduce((n,w)=>n+w.virtual_steps,0);
  const ordinaryStarts=cc.map(r=>({initial_X8:r[0],first_reply:r[2],first_kind:r[3],counter_case:r[1],initial_remaining:109}));
  runtime.push({batch_id:batch,batch_count:9,family,initial_counter_cases:cases,
   initial_H7_records:ii,initial_counter_records:cc,initial_H7_sha256:digest(ii),initial_counter_sha256:digest(cc),
   safeNext_sha256:digest(ss),pending_callbacks_sha256:digest(pp),initial_unequal_safeNext_checks:ss.length,
   pending_counter_callbacks:pp.length,pending_actual_OWIN:pp.filter(r=>r[3]==="OWIN").length,pending_pure_handoffs:cases.unequal,
   initial_opaque_adoptions:cases.unequal+2,pure_fixture_domains:pure,pure_fixture_steps:steps,ordinary_fixture_starts:ordinaryStarts,
   mirrored:{initial_H7_records:mi,initial_counter_records:mc,initial_H7_sha256:digest(mi),initial_counter_sha256:digest(mc),safeNext_sha256:digest(ms),pending_callbacks_sha256:digest(mp)}});
  totals.first+=ii.length;totals.counter+=cc.length;totals.endpoint+=cases.endpoint;totals.equal+=cases.equal;totals.unequal+=cases.unequal;
  totals.safe_next+=ss.length;totals.pending+=pp.length;totals.OWIN+=pp.filter(r=>r[3]==="OWIN").length;totals.pure_handoff+=cases.unequal;
 }
 u.ok(u.same(totals,{first:1017,counter:999,endpoint:18,equal:558,unequal:423,safe_next:46530,pending:46107,OWIN:45684,pure_handoff:423}),"All initial/pending geometry");
 u.ok(runtime.reduce((n,v)=>n+v.pure_fixture_domains.length,0)===540&&runtime.reduce((n,v)=>n+v.pure_fixture_steps,0)===29536,"All540 fixture domains");
 const geometry=orientation=>({orientation,...totals}),zero=orientation=>({orientation,...Object.fromEntries(Object.keys(totals).map(k=>[k,0]))});
 const nativeBase={format:"EARLY104-SHARED9-NATIVE-V1",support_rows:540,selected_bindings:2862,family_bindings:2970,frame_rows:[188,195,157],frame_bindings:[972,945,945],row_board_pairs_examined:515376,unresolved:0,used_supports:540,forced_leaf_bindings:9,actual_H7_interfaces:1017,special_X7:90,special_O7:30,all_initial_X7_nonwinning:true,all_selected_X_nonwinning:true,XY_line_automorphism_checked:true,saved_candidate_selector_used:false,bindings,row_witnesses:witnesses};
 const nativeSelect={...nativeBase,candidate_selection_only:true,complete_matching_binding_gate:false,mirrored_actual_matching_checks:0,mirrored_matching_gate_complete:false,initial_and_pending_actual_geometry_checked:false,ordinary_geometry:[zero("canonical"),zero("XY")]};
 const nativeCheck={...nativeBase,candidate_selection_only:false,complete_matching_binding_gate:true,mirrored_actual_matching_checks:3402,mirrored_matching_gate_complete:true,initial_and_pending_actual_geometry_checked:true,ordinary_geometry:[geometry("canonical"),geometry("XY")]};
 u.ok(pin(refs.verify).git_blob===a.code[a.prefix+"/verify.py"].git_blob&&pin(refs.common).git_blob===a.code[a.prefix+"/common.py"].git_blob,"Gate and boundary code pins");
 const guards=[...refs.verify.matchAll(/^\s+(?:checks\.append|mutation)\("([^"]+)"/gm)].map(m=>m[1]);
 u.ok(guards.length===33&&new Set(guards).size===33,"Exact substantive guard names");
 const flags=[...refs.common.match(/COMPLETE_FLAGS=\(([\s\S]*?)\)\ndef scope/)[1].matchAll(/"([^"]+)"/g)].map(m=>m[1]);
 const outputs=["source.json","index.json","policies.jsonl","source.txt","native.json",
  ...Array.from({length:5},(_,i)=>"certificates"+String(i).padStart(3,"0")+".json"),
  ...Array.from({length:9},(_,i)=>"runtime"+String(i).padStart(3,"0")+".json"),"guards.json",
  ...a.phase_names.map(v=>v+".log"),"verified.json","performance.json","driver_report.json","termination_preflight.json","selection.json","assembly.json","default_contract.json","@complete.json"].sort();
 u.ok(outputs.length===46&&new Set(outputs).size===46,"Complete46 outputs");
 const expected={format:"EARLY104-SHARED9-PREOUTPUT-EXPECTED-V1",authority:pin(refs.authority),candidate:pin(refs.candidates),
  selection_evidence:pin(refs.selection),scope:st.scope,statistics:st.statistics,census:st.census,
  phase_names:a.phase_names,output_names:outputs,expected_closures:a.expected_closures,initial_inputs:initial,
  data:Object.fromEntries(Object.entries(data).map(([name,raw])=>[name,pin(raw)])),native_select:nativeSelect,native_check:nativeCheck,
  public_batches:publicBatches,runtime_batches:runtime,guard_names:guards,prepublic_mutations:15,complete_flags:flags,
  binding_sha256:digest(bindingRows),row_witness_sha256:digest(witnessRows),
  mirrored_binding_sha256:digest(mirrorBinding),mirrored_row_witness_sha256:digest(mirrorWitness),
  fullplay_paths_are_fresh_producer_claims:true,native_or_public_execution_replayed:false,ordinary_source_accepted:false};
 return {data,expected:enc(expected)};
}