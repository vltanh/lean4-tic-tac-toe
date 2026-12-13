function finishParent106116Transfer(u,refs,preparedRaw,batchRaws){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=s=>u.rawMeta(u.bytes(s));
u.ok(typeof preparedRaw==="string"&&u.bytes(preparedRaw).length<=1048576,"Prepared data cap");
const p=u.parse(preparedRaw),T=u.parse(refs.targets);
eq(pin(refs.targets),p.input_pins.targets,"Frozen target contract");u.ok(p.format==="EARLIER-PARENT106116-TRANSFER-PREPARED-V1"&&batchRaws.length>=17&&batchRaws.length<=198,"Bounded full screen");
const cases=[],batchPins=[];let next=0,queries=0,covered=0,totalRaw=0;
for(const raw of batchRaws){u.ok(typeof raw==="string"&&raw.length<=524288,"One bounded batch");totalRaw+=u.bytes(raw).length;u.ok(totalRaw<=4194304,"Aggregate batch bytes");const b=u.parse(raw);u.ok(b.format==="EARLIER-PARENT106116-TRANSFER-BATCH-V1"&&b.start===next&&b.count>=1&&b.count<=12&&b.cases.length===b.count,"Contiguous full batches");
 eq(b.prepared,pin(preparedRaw),"Same checked local corpus");eq(b.targets,pin(refs.targets),"Same198 choices");
 let batchCovered=0;
 for(const c of b.cases){u.ok(c.index===next&&next<198,"Exact case ordinal");const t=T.cases[next];for(const[k,v]of Object.entries(t))eq(c[k],v,"Exact case target "+k);
  const bytes=u.b64decode(c.selector.base64);eq(u.rawMeta(bytes),{bytes:c.selector.bytes,sha256:c.selector.sha256},"Current compact selector");
  u.ok(bytes.length===660&&u.b64encode(bytes)===c.selector.base64&&c.selector.entries===330&&c.selector.encoding==="UINT16LE-SOURCE-ROW-PLUS1-V1","Canonical330-row selector");
  let n=0,off=0;for(let k=0;k<3;k++){const f=c.frames[k];u.ok(f.name===T.frame_order[k]&&f.selected_targets===T.frame_targets[k],"Three finite book scopes");
   const sorted=a=>a.sort((x,y)=>x-y);eq(f.base_x,k?sorted([...c.H6_X,90,k===1?32:34]):c.H6_X,"Actual transferred X base");eq(f.before_o,k?sorted([...T.before_O5,c.early_O6,30,k===1?34:32]):sorted([...T.before_O5,c.early_O6]),"Actual transferred O prefix");
   const vars=Array.from({length:125},(_,i)=>i).filter(v=>!f.base_x.includes(v)&&!f.before_o.includes(v)&&(k!==0||v!==90)),missing=[];let have=0;
   u.ok(vars.length===f.selected_targets,"Exact cell count");
   for(const cell of vars){const token=bytes[off]|bytes[off+1]<<8;off+=2;
    u.ok(token>=0&&token<=p.pool.length,"Global proposal token");
    if(!token)missing.push(cell);else{const row=p.pool[token-1];u.ok(row.local_result==="PASS"&&row.scope_name===f.name&&row.early_O6===c.early_O6,"Selected checked proposal");have++;}}
   eq(missing,f.unknown_cells,"Exact missing cell complement");u.ok(have===f.covered,"Frame count");n+=have;
  }
  u.ok(n===c.covered&&c.unknown===330-n&&c.all330_have_candidates===(n===330),"Exact candidate partition");
  batchCovered+=n;cases.push(c);next++;
 }
 u.ok(b.required===b.count*330&&batchCovered===b.covered&&b.matching_queries<=b.matching_query_cap&&b.matching_query_cap===b.count*330*113,"Bounded complete batch");
 covered+=batchCovered;queries+=b.matching_queries;batchPins.push(pin(raw));
}
u.ok(next===198,"Every earlier-parent choice scanned");
const full=cases.filter(c=>c.all330_have_candidates),eligible=full.filter(c=>!c.prefix_geometry.initial_X_winning&&c.prefix_geometry.initial_safeTwo_sufficient_bound&&c.prefix_geometry.counter_has_two_legal_endpoints&&c.prefix_geometry.endpoints_complete_actual_O_line);
for(const k of["geometry","matching","XY"])eq(pin(refs[k]),p.input_pins[k],"Exact mirror helper "+k);
const g=eval("("+refs.geometry+")")({}),M=eval("("+refs.matching+")")(g.lines),xy=eval("("+refs.XY+")"),xyCell=v=>25*((v/5|0)%5)+5*(v/25|0)+v%5;
const passed=new Set(p.pool.filter(r=>r.local_result==="PASS").map(r=>u.encoded(r.row))),mirrorResults=[];
for(const c of eligible){const tokens=u.b64decode(c.selector.base64);let offset=0,checked=0,unknownLocal=0;
 for(let k=0;k<3;k++){const f=c.frames[k],vars=g.B.filter(v=>!f.base_x.includes(v)&&!f.before_o.includes(v)&&(k!==0||v!==90));
  for(const cell of vars){const token=tokens[offset]|tokens[offset+1]<<8;offset+=2;const row=xy(p.pool[token-1].row);
   if(!passed.has(u.encoded(row))){unknownLocal++;continue;}
   u.ok(M.match(M.prepare(row),[...f.base_x,cell].map(xyCell)),"Fresh XY complete-book crossing");checked++;
  }}
 mirrorResults.push({case_index:c.index,H6_parent_index:c.mirrored_H6_parent_index,checked_bindings:checked,local_unknown_bindings:unknownLocal,all330_fresh:checked===330});
}
const ids=[...new Set([...eligible.map(c=>c.H6_parent_index),...mirrorResults.filter(r=>r.all330_fresh).map(r=>r.H6_parent_index)])].sort((a,b)=>a-b);
return {format:"EARLIER-PARENT106116-TRANSFER-SCREEN-V1",candidate_only:true,complete_source:false,archive_mode:p.archive_mode,
 input_pins:p.input_pins,prepared:pin(preparedRaw),batch_pins:batchPins,source_row_counts:p.source_row_counts,locally_checked_rows:p.statistics,
 cases:198,required_bindings:65340,candidate_covered_bindings:covered,unknown_bindings:65340-covered,matching_queries:queries,matching_query_cap:198*330*113,
 complete_three_book_cases:full.map(c=>({index:c.index,variable:c.variable,early_O6:c.early_O6,H6_X:c.H6_X,prefix_geometry:c.prefix_geometry})),
 sufficient_prefix_geometry_cases:eligible.map(c=>c.index),conditionally_complete_H6_ids:ids,mirrored_complete_cases:mirrorResults,mirrored_matching_queries:M.attempts(),
 best:cases.slice().sort((a,b)=>a.unknown-b.unknown||a.index-b.index).slice(0,24).map(c=>({index:c.index,variable:c.variable,early_O6:c.early_O6,covered:c.covered,unknown:c.unknown,frame_unknowns:c.frames.map(f=>[f.name,f.unknown_cells.length]),safeTwo_sufficient:c.prefix_geometry.initial_safeTwo_sufficient_bound})),
 all_current_crossings_fresh:true,all_local_checks_from_pinned_prepared_artifact:true,prior_candidate_coverage_imported:false,
 native_or_public_admission:false,ordinary_controller_validated:false,Lean_instance_validated:false,original_log_retrievals:0};
}
