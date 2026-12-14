function deriveH53090Census(u,input){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),parse=k=>u.parse(input[k]),sort=a=>[...a].sort((a,b)=>a-b),B=Array.from({length:125},(_,i)=>i),add=(a,p)=>sort([...a,p]);
const X4=[0,1,60,120],O4=[4,31,33,62],canonicalO5=[4,31,33,62,91],L=[];
for(const dx of [-1,0,1])for(const dy of [-1,0,1])for(const dz of [-1,0,1]){
 const step=[dx,dy,dz];if(step.find(v=>v)!==1)continue;
 for(let a=0;a<5;a++)for(let b=0;b<5;b++)for(let c=0;c<5;c++){
  const origin=[a,b,c];if(origin.some((v,i)=>v+4*step[i]<0||v+4*step[i]>=5))continue;
  L.push(Array.from({length:5},(_,k)=>25*(a+k*dx)+5*(b+k*dy)+c+k*dz));
 }
}
ok(L.length===109&&new Set(L.map(l=>sort(l).join(","))).size===109,"109 independent cube lines");
const won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));},free=(x,o)=>{const s=new Set([...x,...o]);return B.filter(p=>!s.has(p));};
const holes=(x,o)=>free(x,o).filter(p=>won(add(x,p)));
ok(!won(X4)&&!won(O4),"H4 nonterminal");
const narrow=parse("narrow_receipt"),o30=parse("o30_receipt"),ex3=parse("exceptional3_receipt"),ex4=parse("fourth_authority"),fourthDelivery=parse("fourth_delivery");
const deps={narrow90:parse("narrow_dependency"),o30:parse("o30_dependency")},receipts={narrow90:narrow,o30:o30};
for(const [role,dep]of Object.entries(deps)){
 ok(dep.accepted_completed_source===true,"Accepted dependency declaration "+role);
 const r=receipts[role];ok(r.complete_local_H6_controller===true&&r.ordinary_terminal_timing_checked===true,"Accepted local controller flags "+role);
 for(const [path,pin]of Object.entries(r.proof_inputs))eq(pin,dep.proof_inputs[path],"Exact receipt-to-dependency input "+path);
 const name=role==="o30"?"o30":"narrow";
 for(const file of ["domains","source"]){const path=dep.prefix+"/"+file+".py";u.checked(u.bytes(input[name+"_"+file]),dep.proof_inputs[path]);}
 u.checked(u.bytes(input[name+"_authority"]),dep.authority);
 u.checked(u.bytes(input[name+"_receipt"]),dep.receipt);
}
ok(o30.complete_source===true,"O30 completed source");
eq(parse("narrow_authority").frame,narrow.frame,"Narrow authority frame");
eq(parse("o30_authority").frame,o30.frame,"O30 authority frame");
u.checked(u.bytes(input.o30_default),deps.o30.default_descriptor);
const o30Default=parse("o30_default");u.checked(u.bytes(input.o30_receipt),o30Default.verified);u.checked(u.bytes(input.o30_authority),o30Default.authority);
eq(narrow.frame.before_o5,canonicalO5,"Narrow canonical before O6");
eq(narrow.frame.base_x6,[0,1,30,60,120],"Narrow base");
ok(narrow.frame.reply_o6===90&&narrow.runtime_H6_starts===114&&narrow.max_start_remaining===2,"Narrow root contract");
eq(o30.frame.before_o5,canonicalO5,"O30 canonical before O6");
eq(o30.frame.base_x,X4,"O30 fixed X4");
ok(o30.frame.selected_O6===30&&o30.runtime_H6_starts===2552&&o30.max_start_remaining===3,"O30 root contract");
ok(ex3.complete_source===true&&ex3.complete_local_H6_controller===true&&ex3.ordinary_X_before_O_checked===true,"Exceptional3 completed local source");
const ex3Boundary=parse("exceptional3_default_map"),ex3Wrapper=parse("exceptional3_wrapper");
eq(ex3Wrapper.proof_inputs,ex3Boundary,"Exceptional3 default boundary");
const ex3ReceiptPath=Object.keys(ex3Boundary).find(p=>p.endsWith("/verified.json"));ok(!!ex3ReceiptPath,"Exceptional3 verified in default boundary");u.checked(u.bytes(input.exceptional3_receipt),ex3Boundary[ex3ReceiptPath]);
ok(ex3Wrapper.real_explicit_constructor_passed===true&&ex3Wrapper.real_no_argument_constructor_passed===true,"Exceptional3 real constructors");
ok(fourthDelivery.ordinary_source_accepted===false&&fourthDelivery.source_execution_claimed===false,"Fourth frozen producer is not source admission");
eq(fourthDelivery.scope,ex4.scope,"Fourth producer scope");
const rdoc=parse("o30_roots"),all6250=parse("accepted_6250_roots");
ok(rdoc.count===2552&&rdoc.roots.length===2552&&all6250.count===6250&&all6250.rows.length===6250,"Exact fixed O30 domain sizes");
const rootPath=Object.keys(o30.proof_inputs).find(p=>p.endsWith("/roots2552.json"));
ok(!!rootPath,"Receipt binds roots2552");u.checked(u.bytes(input.o30_roots),o30.proof_inputs[rootPath]);
const variables=B.filter(p=>![0,1,120,...canonicalO5].includes(p)),rank=new Map(variables.map((p,i)=>[p,i]));
const globalIndex=x=>{const r=x.filter(p=>![0,1,120].includes(p)).map(p=>rank.get(p)).sort((a,b)=>a-b);ok(r.length===3&&r.every(Number.isInteger),"Global H6 ranks");return r[0]+r[1]*(r[1]-1)/2+r[2]*(r[2]-1)*(r[2]-2)/6;};
const roots=new Map(),accepted=new Map(all6250.rows.map(r=>[r[0],r]));
for(const row of rdoc.roots){ok(row.length===3,"Root tuple");const x=sort([...X4,row[1],row[2]]);ok(new Set(x).size===6&&globalIndex(x)===row[0],"Fresh full2552 root indexing");ok(!roots.has(row[0]),"Unique2552 roots");roots.set(row[0],row);}
ok(accepted.size===6250,"Unique6250 roots");
const narrowVars=free(narrow.frame.base_x6,add(canonicalO5,90));ok(narrowVars.length===114,"Fresh narrow domain");
const rows=[],parents=[],prefixes=[];let actualX6Checks=0,canonicalChecks=0,actualX7Checks=0;
for(const H5 of [30,90]){
 const O5=H5===30?90:30,x5=add(X4,H5),o5=add(O4,O5),vars=free(x5,o5);
 ok(!won(x5)&&!won(o5)&&vars.length===115,"Actual H5 and O5 nonterminal");
 eq(holes(x5,O4),[O5],"Unique actual O5 block");
 const counts={},timing={X5_before_O5:true,O5_nonterminal:true,X6_before_O6_checked:0,X6_wins:0,O6_nonterminal:0,X7_before_provider_reply_checked:0,X7_wins:0};
 prefixes.push({H5,O5,x5,before_o5:O4,after_o5:o5,forced_block_holes:[O5],remaining_after_O5:115});
 for(const X6 of vars){
  const xx=add(x5,X6);ok(!won(xx),"Actual X6 win must precede O6");actualX6Checks++;timing.X6_before_O6_checked++;
  let role,providerIndex,providerReply,canonicalBefore,after,actualReply,status,childRank,book=null;
  if(X6===91){
   role=H5===30?"exceptional3":"exceptional4";const scope=H5===30?ex3.scope:ex4.scope;
   book=scope.roots.find(r=>r.H5===H5&&r.X6===91);ok(!!book,"Exceptional literal root");
   eq(book.x6,xx,"Exceptional exact X6");eq(book.before_o5,o5,"Exceptional exact O5");ok(book.reply_O6===20,"Exceptional O6");
   providerIndex=scope.roots.indexOf(book);providerReply=20;actualReply=20;canonicalBefore=o5;after=book.after_o6;
   status=H5===30?"accepted_child":"pending_fourth_source_gate";childRank=113;book=book.id;
  }else{
   role=H5===30?"narrow90":"o30";providerReply=O5;actualReply=91;canonicalBefore=canonicalO5;after=add(canonicalO5,providerReply);status="accepted_child";childRank=role==="narrow90"?2:3;
   ok(free(xx,canonicalBefore).includes(providerReply)&&!won(canonicalBefore),"Canonical provider reply legal");
   eq(holes(xx,canonicalBefore),[providerReply],"Canonical forced reply");
   canonicalChecks++;
   if(role==="narrow90"){providerIndex=narrowVars.indexOf(X6);ok(providerIndex>=0&&narrowVars.filter(v=>xx.includes(v)).length===1,"Narrow exact admission");}
   else{providerIndex=globalIndex(xx);const row=roots.get(providerIndex);ok(!!row,"Accepted2552 route exists");eq(row.slice(1),sort([H5,X6]),"Exact2552 variable pair");eq(accepted.get(providerIndex),row,"Membership in6250 without Parent34");}
  }
  ok(free(xx,o5).includes(actualReply),"Actual O6 is free");eq(add(o5,actualReply),after,"Actual and issued child O sets identical");ok(!won(after),"Actual O6 remains nonterminal");
  const next=free(xx,after);ok(next.length===113,"Actual H6 remaining113");timing.O6_nonterminal++;
  for(const X7 of next){ok(!won(add(xx,X7)),"Every actual X7 is nonwinning before provider O7");actualX7Checks++;timing.X7_before_provider_reply_checked++;}
  counts[role]=(counts[role]||0)+1;
  rows.push({H5,X6,actual_O5:O5,actual_O6:actualReply,x6:xx,actual_before_O6:o5,after_O6:after,provider_role:role,provider_index:providerIndex,provider_book:book,provider_canonical_before_O6:canonicalBefore,provider_reply:providerReply,provider_initial_remaining:childRank,outer_remaining:113,status});
 }
 parents.push({H5,actual_O5:O5,legal_X6:115,provider_counts:counts,accepted_child_branches:H5===30?115:114,conditional_child_branches:H5===30?0:1,uncovered_child_branches:0,actual_parent_gate_observed:false,parent_accepted:false,next_gate_condition:H5===30?"Fresh H5=30 composition gate":"Accepted fourth H6 source followed by fresh H5=90 composition gate",timing});
}
ok(rows.length===230&&actualX6Checks===230&&canonicalChecks===228&&actualX7Checks===25990,"Exact census totals");
const roster=Object.fromEntries(Object.entries(deps).map(([role,d])=>[role,{accepted_completed_source:true,prefix:d.prefix,module:d.module,authority:d.authority,receipt:d.receipt,default_descriptor:d.default_descriptor,proof_input_count:Object.keys(d.proof_inputs).length,initial_child_rank:role==="narrow90"?2:3}]));
return{format:"H5-30-90-IMMUTABLE-PROVIDER-CENSUS-V1",candidate_only:true,complete_source:false,source_execution_claimed:false,parent_gates_observed:false,concrete_Lean_instance:false,ordinary_opening_complete:false,scope:[30,90],actual_X4:X4,actual_O4:O4,cube_line_count:L.length,parents,prefixes,rows,provider_roster:roster,checks:{actual_X6_before_O6:actualX6Checks,canonical_retimed_starts:canonicalChecks,actual_X7_before_provider_reply:actualX7Checks,actual_terminal_prefixes:0,distinct_H6_children:230,o30_full_domain_indices_rederived:2552,all114_H590_ordinary_branches_in_original2552:true,parent34_added34_used:false},composition_requirements:["Issue actual O5=90 for H5=30 and O5=30 for H5=90 after checking the X5 prefix.","For X6 other than91 call the accepted provider at its canonical O5=91; authenticate its returned90 or30 and issued child, then return actual O6=91 and adopt that identical child.","Authenticate exact child owner, weak issued-state registration, snapshot and public boundary before adoption and every callback.","Use actual free-cell outer rank115 then113 and preserve the separate child ranks2,3 or113; a live child may have finite rank0.","Check X wins before every O reply; preserve ordinary terminal timing, including the final X-only draw pass.","Bind every accepted child receipt and complete default map; fourth producer bytes alone do not satisfy child source admission.","Run and accept each new parent composition gate before increasing the accepted H5 count."],counting_boundary:{accepted_H5_count_unchanged:21,accepted_H5_total:117,accepted_fixed_O6_30_H6_count_unchanged:6250,fourth_source_status:"pending_at_census_input_freeze",scope_limit:"Exact named accepted providers and fourth producer candidate; no new parent source admission."}};
}
