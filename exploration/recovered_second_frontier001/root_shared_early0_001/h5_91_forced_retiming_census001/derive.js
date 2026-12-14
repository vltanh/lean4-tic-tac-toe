function deriveH591RetimingCensus(u,input){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),parse=k=>u.parse(input[k]),B=Array.from({length:125},(_,i)=>i),sort=a=>[...a].sort((a,b)=>a-b),add=(a,p)=>sort([...a,p]),L=[];
for(const dx of[-1,0,1])for(const dy of[-1,0,1])for(const dz of[-1,0,1]){const d=[dx,dy,dz];if(d.find(x=>x)!==1)continue;for(let a=0;a<5;a++)for(let b=0;b<5;b++)for(let c=0;c<5;c++){if([a,b,c].some((v,i)=>v+4*d[i]<0||v+4*d[i]>=5))continue;L.push(Array.from({length:5},(_,k)=>25*(a+k*dx)+5*(b+k*dy)+c+k*dz));}}
ok(L.length===109&&new Set(L.map(l=>sort(l).join(","))).size===109,"Independent cube lines");
const won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));},free=(x,o)=>{const s=new Set([...x,...o]);return B.filter(p=>!s.has(p));};
const ix=parse("accepted_index"),receipt=parse("accepted_receipt"),boundary=parse("accepted_default_map"),union=parse("candidate_union"),historical=parse("historical_targets"),counter=parse("fourth_counter_candidate");
const inputPath=suffix=>{const p=Object.keys(receipt.proof_inputs).find(p=>p.includes("/exceptional_h5_adaptive3_source001/")&&p.endsWith(suffix));ok(!!p,"Accepted source path "+suffix);return p;};
ok(receipt.complete_source===true&&receipt.complete_local_H6_controller===true,"Accepted Exceptional3 source");
u.checked(u.bytes(input.accepted_index),receipt.proof_inputs[inputPath("/index.json")]);
u.checked(u.bytes(input.accepted_policies),receipt.proof_inputs[inputPath("/policies.jsonl")]);
const rp=Object.keys(boundary).find(p=>p.endsWith("/verified.json"));ok(!!rp,"Default binds verified");u.checked(u.bytes(input.accepted_receipt),boundary[rp]);
u.checked(u.bytes(input.accepted_policies),ix.policies);
const lines=input.accepted_policies.trimEnd().split("\n"),rows=lines.map(s=>JSON.parse(s));ok(rows.length===112&&ix.rows.length===112&&ix.bindings.length===339,"Accepted exact domains");
let offset=0;for(let i=0;i<rows.length;i++){const meta=ix.rows[i],raw=lines[i]+"\n";ok(meta.token===i+1&&meta.frame===rows[i][0]&&meta.offset===offset,"Accepted row token and frame");u.checked(u.bytes(raw),meta);offset+=u.bytes(raw).length;}
for(const b of ix.bindings){const row=rows[b.token-1],before=ix.scope.frames[b.frame].before_o;ok(row[0]===b.frame,"Accepted binding frame");const q=row[1][0].filter(p=>!before.includes(p));eq(q,[b.reply],"Selected row exact reply");}
const x5=[0,1,60,91,120],o5=[4,30,31,33,62],all=free(x5,o5),historicalVars=all.filter(a=>a!==32&&a!==34),remaining=historicalVars.filter(a=>a!==90);
ok(all.length===115&&historicalVars.length===113&&remaining.length===112,"H5 remaining domain");
eq(historical.prior_forced_children.map(r=>r.X6),historicalVars,"Historical113 exact domain");
for(const r of historical.prior_forced_children){eq(r.x,sort([...x5,r.X6,34]),"Historical forced X");eq(r.before_o,add(o5,32),"Historical forced O");ok(r.status==="UNKNOWN","Historical label only");}
const roster=[],orientations=[];let callbackChecks=0,offHoleWins=0,forcedChecks=0;
for(const [O6,forced]of[[32,34],[34,32]]){
 const frame=ix.scope.roots.findIndex(r=>r.H5===91&&r.X6===forced);ok(frame>=0,"Accepted opposite endpoint book");
 const root=ix.scope.roots[frame],f=ix.scope.frames[frame],selected=new Map(ix.bindings.filter(b=>b.frame===frame).map(b=>[b.cell,b]));
 eq(root.before_o5,o5,"Canonical before O6");ok(root.reply_O6===20,"Canonical20 reply");eq(root.x6,add(x5,forced),"Canonical root board");
 const counts={},covered=[],blocked=[],unknown=[],calls=[];
 for(const a of remaining){
  const x6=add(x5,a),o6=add(o5,O6);ok(!won(x6)&&!won(o5)&&!won(o6),"Actual X6/O6 prefix nonterminal");ok(free(x6,o5).includes(O6),"Actual O6 legal");
  const children=free(x6,o6);ok(children.length===113&&children.includes(forced),"113 actual X7 callbacks");
  for(const xp of children){const xx=add(x6,xp);ok(!won(xx),"Actual X7 checked before O7");callbackChecks++;if(xp!==forced){ok(free(xx,o6).includes(forced),"Winning reply legal");const oo=add(o6,forced);ok(won(oo)&&[30,31,32,33,34].every(p=>oo.includes(p)),"Immediate actual O win");offHoleWins++;}else{ok(!won(o6),"Forced branch not terminal");forcedChecks++;}}
  const xx=add(x6,forced),binding=selected.get(a)||null,canonicalLegal=f.variables.includes(a),actual20Legal=free(xx,o6).includes(20);
  ok(canonicalLegal===!!binding&&canonicalLegal===actual20Legal,"Canonical20 occupation obstruction");
  let q=null,token=null,issued=null,match=false,desired=null;
  if(binding){q=binding.reply;token=binding.token;counts[q]=(counts[q]||0)+1;issued=rows[token-1][1][0];desired=add(o6,20);ok(!won(desired),"Retimed20 prefix nonterminal");eq(xx,add(root.x6,a),"Canonical and actual forced X sets equal");match=q===O6;ok(match===u.same(issued,desired),"Reply condition exactly characterizes O-set equality");calls.push([a,q,token]);}
  else blocked.push(a);
  if(match)covered.push(a);else unknown.push(a);
  roster.push({X6:a,O6,forced_X7:forced,accepted_book:root.id,accepted_frame:frame,canonical_X7:a,canonical_callback_legal:canonicalLegal,required_accepted_O7:O6,selected_O7:q,selected_token:token,actual_retimed_O7:20,actual_retimed_reply_legal:actual20Legal,forced_x7:xx,actual_o6:o6,desired_after_o7:desired,issued_after_o7:issued,adoptable:match,reason:binding?"Selected accepted reply differs from required endpoint":"X6=20 occupies the canonical O6 and proposed actual O7 cell",off_hole_terminal_children:112});
 }
 orientations.push({O6,forced_X7:forced,accepted_book:root.id,remaining_H6:112,legal_accepted_callbacks:calls.length,selected_reply_counts:counts,blocked_canonical_callbacks:blocked,covered,uncovered:unknown,selected_calls:calls});
}
const unionCovered=remaining.filter(a=>roster.some(r=>r.X6===a&&r.adoptable)),uncovered=remaining.filter(a=>!unionCovered.includes(a));
const before20=[4,20,30,31,33,62],wanted=Object.fromEntries([32,34].map(q=>[q,add(before20,q)]));
const corpus=[];
for(const[name,entries]of[["accepted112",rows.map((r,i)=>({frame:r[0],token:i+1,row:r[1]}))],["fresh_candidate_union138",union.frames.flatMap((f,i)=>f.supports.map((row,j)=>({frame:i,token:j+1,row})))]]){
 const matches={32:[],34:[]};for(const r of entries)for(const q of[32,34])if(u.same(r.row[0],wanted[q]))matches[q].push({frame:r.frame,token:r.token,row:r.row});
 corpus.push({name,row_count:entries.length,exact_seven_O_matches:matches});
}
ok(counter.continuation_response.row[0].length===8,"Fourth forced support is eight O");
const audit={format:"H591-OPPOSITE-ENDPOINT-RETIMING-AUDIT-V1",candidate_only:true,complete_source:false,source_admission:false,cube_lines:109,current_remaining_H6:112,orientations:orientations.map(({selected_calls,...x})=>x),union_covered:unionCovered,union_uncovered:uncovered,union_covered_count:unionCovered.length,union_uncovered_count:uncovered.length,prefix_checks:{X7_before_O7:callbackChecks,off_hole_actual_OWIN:offHoleWins,forced_nonterminal:forcedChecks,canonical_callback_evaluations:222,occupied20_obstructions:2},support_census:corpus,fourth_counter_support:{row:counter.continuation_response.row,seven_O_direct_row:false,reason:"The existing counter continuation has eight O stones and an extra X stone; it is not a direct seven-O certificate."},historical_provenance:{prior_forced_rows:113,labels:"UNKNOWN",scope_separate:historical.prior_forced_children_not_in_current_query_domain===true,exclusion_proven_by_historical_labels:false,exact_selector_exclusion_independently_reproduced_here:true},new_row_selection_requires_fresh_source_admission:true,no_global_impossibility_claim:true,original_endpoint_reads:0,refs_changed:false};
ok(callbackChecks===25312&&offHoleWins===25088&&forcedChecks===224,"All timing counts");ok(unionCovered.length===0&&uncovered.length===112,"Exact zero accepted selector coverage");
return{audit,roster:{format:"H591-OPPOSITE-ENDPOINT-RETIMING-ROSTER-V1",candidate_only:true,complete_source:false,columns:"Named per-orientation records",remaining,covered:unionCovered,uncovered,rows:roster},orientations};
}
