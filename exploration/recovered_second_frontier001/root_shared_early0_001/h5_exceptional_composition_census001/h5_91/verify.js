function auditH591BoundedCensus(raw, refs, u) {
  const ok=u.ok, same=u.same, sort=a=>a.slice().sort((a,b)=>a-b);
  for(const [k,p] of Object.entries(refs))u.checked(u.bytes(raw[k]),p);
  const target=u.parse(raw.targets),receipt=u.parse(raw.exceptional3_receipt),seeds=u.parse(raw.exceptional3_seeds);
  const B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[p/25|0,(p/5|0)%5,p%5]),L=[];
  for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
    const d=C[b].map((v,j)=>(v-C[a][j])/4);
    if(d.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;
    L.push(Array.from({length:5},(_,j)=>25*(C[a][0]+j*d[0])+5*(C[a][1]+j*d[1])+C[a][2]+j*d[2]));
  }
  ok(L.length===109,"Cube lines");
  const won=a=>{const s=new Set(a);return L.some(e=>e.every(p=>s.has(p)));};
  const X5=[0,1,60,91,120],O5=[4,30,31,33,62],legal=B.filter(p=>!X5.includes(p)&&!O5.includes(p));
  ok(legal.length===115&&!won(X5)&&!won(O5),"H5 actual prefix");
  ok(legal.every(v=>!won([...X5,v])),"Every legal X6 is nonwinning");
  ok(receipt.complete_source===true&&receipt.complete_local_H6_controller===true,"Accepted exceptional3 receipt");
  const def=u.parse(raw.exceptional3_default),wrapper=u.parse(raw.exceptional3_wrapper);
  ok(wrapper.real_no_argument_constructor_passed===true&&wrapper.real_explicit_constructor_passed===true&&same(wrapper.scope,receipt.scope),"Accepted constructor boundaries");
  for(const [p,pin]of Object.entries(receipt.proof_inputs))ok(same(def[p],pin)&&same(wrapper.proof_inputs[p],pin),"Accepted child proof closure");
  const direct=receipt.scope.roots.filter(r=>same(r.before_o5,O5)&&X5.every(v=>r.x6.includes(v)));
  ok(same(sort(direct.map(r=>r.X6)),[32,34]),"Exact accepted literal starts");
  for(const d of direct){ok(same(sort([...X5,d.X6]),d.x6),"Actual accepted X6");ok(d.reply_O6===20,"Accepted O6");}
  const fourth=target.books.find(b=>b.id==="H5_90_X6_91");
  ok(!!fourth&&same(fourth.x6,sort([...X5,90]))&&same(fourth.before_O6,O5)&&fourth.O6===20,"Fourth earlier actual H6 identity");
  const remaining=legal.filter(v=>![32,34].includes(v)),later=remaining.filter(v=>v!==90);
  ok(remaining.length===113&&later.length===112,"Remaining H6 sizes");
  ok(target.prior_forced_child_count===113&&target.prior_forced_children.length===113,"Historical child count");
  ok(target.prior_forced_children_not_in_current_query_domain===true&&target.deeper6327_alternative_not_in_current_query_domain===true,"Historical query boundary");
  ok(same(sort(target.prior_forced_children.map(r=>r.X6)),remaining),"Historical child values");
  for(const r of target.prior_forced_children){
    ok(r.status==="UNKNOWN"&&same(r.x,sort([...X5,r.X6,34]))&&same(r.before_o,[4,30,31,32,33,62]),"Historical forced prefix");
    ok(r.h5_90_X6_91_same_actual_board===(r.X6===90),"Historical alias flag");
  }
  const forcing=[];
  for(const q of [32,34]){
    const forced=q===32?34:32;
    let callbacks=0,offHole=0,forcedLeaves=0;const leaves=[];
    for(const v of remaining){
      const x6=sort([...X5,v]),o6=sort([...O5,q]);ok(!won(x6)&&!won(o6),"No earlier terminal");
      const choices=B.filter(p=>!x6.includes(p)&&!o6.includes(p));ok(choices.length===113,"Actual H6 rank");
      for(const x7 of choices){
        callbacks++;const xx=sort([...x6,x7]);ok(!won(xx),"X checked before O");
        if(x7===forced){forcedLeaves++;leaves.push({X6:v,x:xx,before_o:o6,remaining_before_O7:112});}
        else {ok(!xx.includes(forced)&&won([...o6,forced]),"Legal immediate O win");offHole++;}
      }
    }
    ok(callbacks===12769&&offHole===12656&&forcedLeaves===113,"Forced branch counts");
    forcing.push({O6:q,forced_X7:forced,H6_roots:113,X7_callbacks:callbacks,off_hole_OWIN:offHole,
      unresolved_forced_leaves:forcedLeaves,all_X_before_O_nonwinning:true,no_O6_terminal:true,
      leaves_sha256:u.sha(u.bytes(u.encoded(leaves)))});
  }
  const setPy=(s,key)=>{const m=s.match(new RegExp("^"+key+"=frozenset\\(\\(([^)]*)\\)\\)","m"));ok(!!m,"Python constant "+key);return sort(m[1].split(",").filter(Boolean).map(Number));};
  const normalO=[4,31,33,62,91],inventory=[];
  for(const role of ["o30_2552","o30_3100","o30_362","narrow90","shared9"]){
    const oo=setPy(raw[role],role==="shared9"?"O5":"BEFORE");
    ok(same(oo,normalO)&&oo.includes(91),"Canonical provider owns91: "+role);
    inventory.push({role,git_blob:refs[role].git_blob,before_o5:oo,rejection:"Actual X5 already owns91"});
  }
  for(const role of ["o30_184_receipt","o30_52_receipt"]){
    const r=u.parse(raw[role]);ok(r.complete_source===true&&same(r.frame.before_o5,normalO)&&r.frame.selected_O6===30,"Later accepted provider frame");
    inventory.push({role,git_blob:refs[role].git_blob,before_o5:r.frame.before_o5,rejection:"Actual X5 already owns91"});
  }
  for(const role of ["force30_free","finite26","primary32_001","primary32_003","primary32_004"]){
    const before=["force30_free","finite26"].includes(role)?sort([...setPy(raw[role],"O5"),30]):setPy(raw[role],"BEFORE");
    const finalBefore=role==="finite26"?sort([...setPy(raw[role],"O5"),30]):before;
    ok(finalBefore.includes(91),"Scoped H7 provider owns91");
    inventory.push({role,git_blob:refs[role].git_blob,before_o6:finalBefore,rejection:"Actual forced X7 already owns91"});
  }
  const perms=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]],maps=[];
  for(const p of perms)for(let m=0;m<8;m++)maps.push(B.map(v=>{
    const c=p.map((a,j)=>m&(1<<j)?4-C[v][a]:C[v][a]);return 25*c[0]+5*c[1]+c[2];
  }));
  const targets=[[4,30,31,33,62,91],[4,31,33,62,90,91],[4,31,33,62,91,104],[4,24,31,33,62,91]];
  let symmetryFits=0;
  for(const oo of targets)for(const map of maps){const so=O5.map(v=>map[v]),sx=X5.map(v=>map[v]);if(so.every(v=>oo.includes(v))&&!sx.some(v=>oo.includes(v)))symmetryFits++;}
  ok(symmetryFits===0,"No one-move canonical-provider O-board fit under cube symmetries");
  const specs={};
  for(const ln of raw.preemptive13.split("\n")){
    const m=ln.match(/^\s*'([^']+)':\(frozenset\(\(([^)]*)\)\),frozenset\(\(([^)]*)\)\)\),/);
    if(m)specs[m[1]]={x:m[2].split(",").filter(Boolean).map(Number),o:sort(m[3].split(",").filter(Boolean).map(Number))};
  }
  ok(Object.keys(specs).length===13,"Preemptive frame inventory");
  let forcedFrameFits=0;
  for(const q of [32,34])for(const {x:bx,o:oo}of Object.values(specs))for(const map of maps){
    const force=q===32?34:32,tx=[...X5,force].map(v=>map[v]),to=sort([...O5,q].map(v=>map[v]));
    if(!same(to,oo)||tx.some(v=>oo.includes(v)))continue;
    const need=bx.filter(v=>!tx.includes(v));if(need.length>1)continue;
    if(need.length===1&&[...X5,...O5,q,force].includes(map.indexOf(need[0])))continue;
    forcedFrameFits++;
  }
  ok(forcedFrameFits===0,"No exact forced frame in preemptive13 under cube symmetries");
  const supportReplies=[];
  for(const f of seeds.frames.filter(f=>f.H5===91)){
    const counts={};for(const [oo]of f.supports){const d=oo.filter(v=>!f.frame.before_o.includes(v));ok(d.length===1,"Support adds one O");counts[d[0]]=(counts[d[0]]||0)+1;}
    const opposite=f.X6===32?34:32;ok(!counts[opposite],"No endpoint-commutable accepted support row");
    supportReplies.push({book_id:f.book_id,replies:counts,opposite_endpoint:opposite,opposite_endpoint_rows:0});
  }
  ok(supportReplies.length===2,"Two91 books");
  const rows=legal.map(v=>{
    const r=direct.find(r=>r.X6===v);
    if(r)return {X6:v,x6:sort([...X5,v]),before_o5:O5,provider:r.id,status:"ACCEPTED_CHILD_AVAILABLE",O6:20,H7_callbacks:113,parent_gate_accepted:false};
    if(v===90)return {X6:v,x6:sort([...X5,v]),before_o5:O5,provider:fourth.id,status:"FOURTH_GATE_REQUIRED",O6:20,H7_callbacks:113,parent_gate_accepted:false};
    return {X6:v,x6:sort([...X5,v]),before_o5:O5,provider:null,status:"UNASSIGNED_IN_EXAMINED_INVENTORY",
      candidate_O6:32,forced_X7:34,unresolved_x7:sort([...X5,v,34]),unresolved_o6:[4,30,31,32,33,62],parent_gate_accepted:false};
  });
  const roots=u.parse(raw.fixed6250_roots);ok(roots.count===6250&&roots.rows.length===6250,"Fixed6250 inventory size");
  ok(roots.rows.every(r=>r[1]!==91&&r[2]!==91),"No literal91 root in fixed6250 rows");
  const audit={format:"H5-91-BOUNDED-COMPOSITION-CENSUS-V1",pass:true,candidate_only:true,source_execution_claimed:false,
    new_source_admission:false,parent_gate_accepted:false,ordinary_opening_complete:false,global_impossibility_claimed:false,
    actual_x5:X5,actual_o5:O5,legal_X6:115,all_X6_nonwinning:true,accepted_child_X6:[32,34],
    fourth_conditional_child_X6:[90],accepted_child_count:2,conditional_child_count_if_fourth_accepted:3,
    currently_unassigned_H6_count:113,unassigned_H6_count_if_fourth_accepted:112,
    historical_forced_leaf_count:113,historical_forced_leaf_status:"UNKNOWN",
    historical_forced_leaf_scope_excluded_from_adaptive4_query:true,
    earlier_H6_X6_90_equals_fourth_root:true,later_forced_X6_90_is_not_a_fourth_provider_start:true,
    forcing,after_conditional_reroute90:{H6_roots:112,X7_callbacks:12656,off_hole_OWIN:12544,unresolved_forced_leaves:112},
    examined_provider_inventory:inventory,preemptive13_names:Object.keys(specs).sort(),
    cube_symmetries_checked:48,canonical_provider_final_O_sets_checked:targets,
    one_move_H6_symmetry_fits:symmetryFits,preemptive_forced_frame_symmetry_fits:forcedFrameFits,
    endpoint_commutation:supportReplies,per_X6_rows_sha256:u.sha(u.bytes(u.encoded(rows))),
    historical_forced_rows_sha256:u.sha(u.bytes(u.encoded(target.prior_forced_children))),
    fixed_O6_30_count_unchanged:6250,H5_accepted_count_unchanged:21,H5_universe:117,
    limitations:["No repository-wide impossibility claim.","Fourth child admission remains conditional in this census.","Parent H5=91 requires its own successful gate.","No new certificate or runtime controller was constructed."]};
  return {audit,rows,historical_forced_rows:target.prior_forced_children};
}
