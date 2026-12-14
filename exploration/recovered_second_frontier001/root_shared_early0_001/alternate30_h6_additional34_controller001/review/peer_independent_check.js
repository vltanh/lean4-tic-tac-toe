function independentlyReviewParent34(u, refs, accepted008Recovery) {
 const ok=u.ok, eq=(a,b,m)=>ok(u.same(a,b),m), J=u.parse, meta=s=>u.rawMeta(u.bytes(s));
 const files=refs.current_files,A=J(refs.authority),R=J(files["routing.json"]),oldR=J(refs.old_routing),
   roots=J(files["roots34.json"]).roots,oldRoots=J(refs.old_roots).rows,G=J(files["review/expected_geometry.json"]),
   E=J(files["review/expected_interfaces.json"]),F=J(files["review/fixture_plan.json"]).fixtures,
   selected=J(refs.source008_domain),accepted=J(accepted008Recovery);
 const flags=u.b64decode(R.base64),oldFlags=u.b64decode(oldR.base64),h7mask=u.b64decode(selected.H7_mask.base64);
 u.checked(flags,R);u.checked(oldFlags,oldR);u.checked(h7mask,selected.H7_mask);
 const B=Array.from({length:125},(_,i)=>i),X0=[0,1,60,120],O5=[4,31,33,62,91],O6=[4,30,31,33,62,91],
       G0=[0,1,120],V=B.filter(x=>!X0.includes(x)&&!O6.includes(x)),GV=B.filter(x=>!G0.includes(x)&&!O5.includes(x)),
       globalRank=new Map(GV.map((x,i)=>[x,i])),localRank=new Map(V.map((x,i)=>[x,i]));
 const C2=x=>x*(x-1)/2,C3=x=>x*(x-1)*(x-2)/6,colex=q=>{q=q.slice().sort((a,b)=>a-b);return q[0]+C2(q[1])+C3(q[2]);},
   globalIndex=(a,b)=>colex([globalRank.get(60),globalRank.get(a),globalRank.get(b)]),
   h7Index=x=>colex(x.filter(p=>!X0.includes(p)).map(p=>localRank.get(p))),
   sort=a=>a.slice().sort((x,y)=>x-y),hashRows=a=>u.sha(u.bytes(a.map(u.encoded).join("")));
 ok(V.length===115&&GV.length===117&&flags.length===246905&&oldFlags.length===246905,"frame cardinality");
 const newlyAssigned=[];for(let i=0;i<flags.length;i++){
  const added=!!(h7mask[i>>3]&(1<<(i&7)));
  if(added){ok(oldFlags[i]===0&&flags[i]===13,"only new source008 codes");newlyAssigned.push(i);}
  else ok(flags[i]===oldFlags[i],"earlier codes preserved");
 }
 ok(newlyAssigned.length===34,"exact34 H7 extension");
 let pairs=0,callbacks=0;const beforeClosed=[],afterClosed=[];
 for(let j=1;j<115;j++)for(let i=0;i<j;i++){
  pairs++;let before=true,after=true;
  for(let k=0;k<115;k++)if(k!==i&&k!==j){
   const idx=colex([i,j,k]);callbacks++;
   if(!oldFlags[idx])before=false;if(!flags[idx])after=false;
  }
  const row=[globalIndex(V[i],V[j]),V[i],V[j]];
  if(before)beforeClosed.push(row);if(after)afterClosed.push(row);
 }
 beforeClosed.sort((a,b)=>a[0]-b[0]);afterClosed.sort((a,b)=>a[0]-b[0]);
 eq(beforeClosed,oldRoots,"full exhaustive predecessor pair census");
 ok(pairs===6555&&callbacks===740715&&beforeClosed.length===6250&&afterClosed.length===6284,"full6555 pair census");
 const oldSet=new Set(beforeClosed.map(r=>r[0]));
 eq(afterClosed.filter(r=>!oldSet.has(r[0])),roots,"new34 exact exhaustive difference");
 ok(!roots.some(r=>r[0]===131268),"hard alternative remains outside");
 // Independent coordinate decomposition:75 axial,30 planar,4 spatial diagonals.
 const lines=[],cell=c=>25*c[0]+5*c[1]+c[2];
 for(let axis=0;axis<3;axis++)for(let a=0;a<5;a++)for(let b=0;b<5;b++){
  const other=[0,1,2].filter(i=>i!==axis);
  lines.push(Array.from({length:5},(_,t)=>{const c=[0,0,0];c[axis]=t;c[other[0]]=a;c[other[1]]=b;return cell(c);}));
 }
 for(let fixed=0;fixed<3;fixed++)for(let layer=0;layer<5;layer++)for(let reverse=0;reverse<2;reverse++){
  const other=[0,1,2].filter(i=>i!==fixed);
  lines.push(Array.from({length:5},(_,t)=>{const c=[0,0,0];c[fixed]=layer;c[other[0]]=t;c[other[1]]=reverse?4-t:t;return cell(c);}));
 }
 for(let sy=0;sy<2;sy++)for(let sz=0;sz<2;sz++)lines.push(Array.from({length:5},(_,t)=>cell([t,sy?4-t:t,sz?4-t:t])));
 ok(lines.length===109&&new Set(lines.map(l=>sort(l).join(","))).size===109,"75+30+4 ordinary lines");
 const won=x=>lines.some(l=>l.every(p=>x.includes(p)));
 function live(x,o){let max=0;const holes=new Set();for(const l of lines){if(l.some(p=>o.includes(p)))continue;const n=l.filter(p=>x.includes(p)).length;max=Math.max(max,n);if(n===4)holes.add(l.find(p=>!x.includes(p)));}return{max,holes:sort([...holes])};}
 ok(!won(O5)&&!won(O6),"no earlier O terminal");
 const coverage=u.b64decode(refs.direct_coverage),supports=J(refs.direct_source).supports,
       finiteIndex=J(refs.finite26_index),finite=new Map();
 for(const e of finiteIndex.entries){const raw=refs.finite26_policies.slice(e.offset,e.offset+e.bytes);u.checked(u.bytes(raw),e);finite.set(e.index,J(raw));}
 const roles=R.role_names,counts=Object.fromEntries(roles.map(k=>[k,0])),distinct=Object.fromEntries(roles.map(k=>[k,new Set()])),
       hist6=[0,0,0,0,0],hist7=[0,0,0,0,0],depths={},rootRows=[],interfaces=[],handoffs=[],source008Use=new Set(),newPerRoot={},
       finiteReached=new Map(),first=new Map(),last=new Map();
 let forced6=0,forced7=0,counters=0,counterDeviationsAccounted=0;
 for(const[index,a,b]of roots){
  const x=sort([...X0,a,b]);ok(index===globalIndex(a,b)&&x.length===6&&new Set(x).size===6&&!x.includes(30)&&!x.some(p=>O5.includes(p))&&!won(x),"literal H6 root");
  const b6=live(x,O5),a6=live(x,O6);ok(b6.holes.every(p=>p===30)&&a6.holes.length===0,"legal complete O6 block");
  forced6+=+(b6.holes.length>0);hist6[a6.max]++;rootRows.push([index,x,30]);
  let count=0,newCount=0;
  for(const xp of B)if(!x.includes(xp)&&!O6.includes(xp)){
   count++;const xx=sort([...x,xp]),j=h7Index(xx),role=roles[flags[j]-1],provider=role==="narrow"?4022:j;
   ok(role!==undefined&&!won(xx),"actual nonwinning X7 before reply");
   const before=live(xx,O6);ok(before.holes.length<=1,"single or absent X7 hole");hist7[before.max]++;forced7+=+(before.holes.length>0);
   let q,rank,kind;
   if(role==="direct"){
    const p=4*j,n=coverage[p]+256*coverage[p+1]+65536*coverage[p+2]+16777216*coverage[p+3];
    ok(n>=1&&n<=supports.length,"bound direct selector");const oo=supports[n-1][0],extra=oo.filter(p=>!O6.includes(p));
    ok(extra.length===1&&O6.every(p=>oo.includes(p))&&new Set(oo).size===7,"direct board O7");q=extra[0];rank=0;kind="pure";
   }else if(role.startsWith("primary")||role==="alternate"){q=role==="alternate"?34:32;rank=1;kind="counter";}
   else{ok(role==="finite26","only finite26 reachable");const row=finite.get(j);ok(row&&row.index===j,"finite indexed entry");q=row.reply;rank=1;kind="finite";finiteReached.set(j,{row,H6_index:index,X7_move:xp,x6:x});}
   ok(Number.isSafeInteger(q)&&!xx.includes(q)&&!O6.includes(q)&&q>=0&&q<125,"legal O7 reply");
   const oo=sort([...O6,q]);ok(!won(oo),"first handoff is nonterminal");
   ok(before.holes.every(p=>p===q),"O7 blocks any X7 winning hole");
   if(kind==="counter"){
    const forced=role==="alternate"?32:34;ok(!xx.includes(forced)&&!oo.includes(forced),"forced counter cell open");
    eq(live(oo,xx).holes,[forced],"unique ordinary O winning hole");
    ok(live(xx,oo).max<=3,"all subsequent single X8 moves remain nonwinning");
    ok(B.filter(p=>!xx.includes(p)&&!oo.includes(p)&&p!==forced).length===110,"all110 offcounter deviations");
    ok(won([...oo,forced]),"ordinary O8 win after deviation");
    counters++;counterDeviationsAccounted+=110;
   }
   counts[role]++;distinct[role].add(j);depths[rank]=(depths[rank]||0)+1;
   interfaces.push([index,xp,role,j,provider]);handoffs.push([index,xp,role,j,provider,q,rank,kind]);
   const rec={H6_index:index,H7_index:j,X7_move:xp,provider_H7_index:provider,x6:x,expected_O7:q,expected_remaining:rank,expected_kind:kind};
   if(!first.has(role))first.set(role,rec);last.set(role,rec);
   if(role==="primary008"){source008Use.add(j);newCount++;}
  }
  ok(count===113&&newCount===1,"each new H6 has113 children and one Source008 use");newPerRoot[index]=newCount;
 }
 eq(counts,G.role_handoffs,"independent role census");eq(counts,E.role_handoffs,"interface role census");
 eq(Object.fromEntries(Object.entries(distinct).map(([k,s])=>[k,s.size])),G.distinct_H7_children,"distinct child census");
 eq(hist6,G.H6_after_O6_live_max,"actual H6 geometry");eq(hist7,G.H7_live_max,"actual H7 geometry");
 ok(forced6===G.forced_O6_starts&&forced7===G.forced_X7_children,"forced geometry");
 eq(sort([...source008Use]),newlyAssigned,"exact new Source008 domain used");
 eq(depths,{"0":1754,"1":2088},"no reachable rank2");eq(depths,E.reply_remaining_counts,"exact rank histogram");
 ok(interfaces.length===3842&&counters===2084&&counterDeviationsAccounted===229240,"callbacks");
 ok(hashRows(rootRows)===G.root_transcript_sha256&&hashRows(interfaces)===G.interface_transcript_sha256&&
    hashRows(interfaces)===E.interface_sha256&&hashRows(handoffs)===E.handoff_sha256,"independent ordinary interface hashes");
 const cb=[],term=[];let nodes=0,pure=0;
 function flat(c){return Array.isArray(c)&&c.length===2&&Number.isSafeInteger(c[0])&&c[0]>=0&&c[0]<3&&Array.isArray(c[1])&&c[1].length===5&&c[1].every(n=>Number.isSafeInteger(n)&&n>=0&&n<2**25);}
 for(const[j,{row}]of [...finiteReached].sort((a,b)=>a[0]-b[0])){
  const node=row.node;nodes++;eq(Object.keys(node).sort(),["book","o","unknown","x"],"finite node shape");eq(node.unknown,[],"finite no unknown leaves");
  ok(node.x.length===7&&node.o.length===7&&!node.x.some(p=>node.o.includes(p))&&!won(node.x)&&!won(node.o),"finite initial actual board");
  const legal=B.filter(p=>!node.x.includes(p)&&!node.o.includes(p));
  eq(Object.keys(node.book).map(Number).sort((a,b)=>a-b),legal,"all111 legal finite transitions");
  for(const xp of legal){
   const xx=sort([...node.x,xp]);ok(!won(xx),"X8 nonwinning before finite response");
   const pair=node.book[String(xp)];ok(Array.isArray(pair)&&pair.length===2,"finite reply pair");const[q,certificate]=pair;
   ok(Number.isSafeInteger(q)&&q>=0&&q<125&&!xx.includes(q)&&!node.o.includes(q),"finite legal O8");
   ok(flat(certificate),"all finite terminal leaves pure, no nested rank2");
   const oo=sort([...node.o,q]);ok(!won(oo),"pure leaves nonterminal before inherited pure continuation");
   cb.push(["finite26",j,[],xp,q,"pure",1,0]);term.push(["finite26",j,[xp],q,"pure",certificate]);pure++;
  }
 }
 ok(nodes===4&&pure===444&&cb.length===444,"four finite nodes444 legal callbacks");
 ok(hashRows(cb)===E.finite_callback_sha256&&hashRows(term)===E.finite_terminal_sha256,"independent finite transcripts");
 const active=roles.filter(k=>counts[k]>0);ok(active.length===8&&F.length===24,"eight active roles24 fixtures");
 for(let i=0;i<16;i++){
  const role=active[Math.floor(i/2)],fixture=F[i],edge=i%2?last.get(role):first.get(role);
  for(const[k,v]of Object.entries(edge))eq(fixture[k],v,"active role fixture "+k);
 }
 const expectedFinite=sort([...finiteReached.keys()]);ok(u.same(expectedFinite,[317,847,51129,126593]),"finite roots");
 for(let i=0;i<8;i++){const f=F[16+i],j=expectedFinite[Math.floor(i/2)];ok(f.role==="finite26"&&f.H7_index===j&&f.expected_remaining===1,"finite fixture mapping");eq(f.forced_prefix,[i%2?124:2],"finite endpoint prefix");}
 const union={};
 for(const role of roles){
  const dep=J(files["dependencies/"+role+".json"]);ok(dep.accepted_completed_source===true&&dep.role===role,"child dependency scope");
  ok(Object.keys(dep.proof_inputs).length===A.expected_child_boundary_counts[role],"child boundary cardinality");
  for(const[p,pin]of Object.entries(dep.proof_inputs)){if(union[p])eq(union[p],pin,"shared child input bytes");else union[p]=pin;}
  for(const key of["authority","receipt","default_descriptor"])eq(u.pin(dep[key]),dep.proof_inputs[dep[key].path],"child boundary includes "+key);
 }
 ok(Object.keys(union).length===468,"468 child union");
 const ownPaths=Object.keys(files).map(p=>A.prefix+"/"+p),expectedStatic=new Set([...Object.keys(union),...ownPaths]);
 eq([...expectedStatic].sort(),Object.keys(A.files).sort(),"closed493 static roster");
 ok(ownPaths.length===25&&expectedStatic.size===493,"25 own493 static");
 for(const[p,pin]of Object.entries(union))eq(u.pin(A.files[p]),pin,"authority inherited boundary");
 for(const[p,raw]of Object.entries(files))u.checked(u.bytes(raw),A.files[A.prefix+"/"+p]);
 eq(A.expected_input_counts,{static:493,initial:494,receipt:498,explicit:499,default:500},"closure progression");
 const source008=J(files["dependencies/primary008.json"]),bare=J(refs.source008_bare);
 eq(source008.proof_inputs,bare,"bound Source008 complete default boundary");
 ok(accepted.sourceCompletionAccepted===true&&accepted.source_job_success===true&&accepted.selected_H7_roots===34&&accepted.complete_ordinary_H7===true,"external actual Source008 acceptance");
 eq(u.pin(accepted.receipt),u.pin(source008.receipt),"root accepted Source008 exact receipt");
 eq(u.pin(accepted.default_descriptor),u.pin(source008.default_descriptor),"root accepted Source008 exact default");
 eq(Object.fromEntries(Object.entries(accepted.default_inputs).map(([p,v])=>[p,u.pin(v)])),bare,"root accepted44-input Source008 boundary");
 eq(bare["exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source008/selected_domain.json"],meta(refs.source008_domain),"accepted Source008 exact selected domain");
 const parent=files["source.py"],verify=files["verify.py"],common=files["common.py"];
 function section(raw,start,end){const a=raw.indexOf(start),b=raw.indexOf(end,a+start.length);ok(a>=0&&b>a,"section anchors");return raw.slice(a,b);}
 const checkedSections={
  state_integrity:section(parent,"    @staticmethod\n    def _json_refs","    def max_remaining("),
  ordinary_start_step:section(parent,"    def start(","    def pin_check("),
  public_hook:section(parent,"\n    def _public(","    @staticmethod"),
  disposal:section(verify,"def release_closed_family(","\ndef aggregate("),
  rss:section(common,"def rss():","\ndef expected_fixture_plan(")
 };
 const old=refs.baseline;
 eq(checkedSections.state_integrity,section(old["source.py"],"    @staticmethod\n    def _json_refs","    def max_remaining("),"state integrity unchanged");
 eq(checkedSections.ordinary_start_step,section(old["source.py"],"    def start(","    def pin_check("),"start step unchanged");
 eq(checkedSections.public_hook,section(old["source.py"],"\n    def _public(","    @staticmethod"),"public hook unchanged");
 eq(checkedSections.disposal,section(old["verify.py"],"def release_closed_family(","\ndef aggregate("),"disposal unchanged");
 eq(checkedSections.rss,section(old["common.py"],"def rss():","\ndef expected_fixture_plan("),"RSS unchanged");
 ok(checkedSections.rss.includes('Path("/proc/self/statm")')&&checkedSections.rss.includes("assert value<=245760"),"current resident admission semantics");
 ok(verify.indexOf("release_closed_family(family)")<verify.indexOf("explicit=source.Family(out)")&&
    verify.indexOf("finally:release_closed_family(explicit)")<verify.indexOf("completed=source.Family()")&&
    verify.includes("finally:release_closed_family(completed)"),"closed family disposal before subsequent construction");
 ok(verify.includes('assert plays["nested_decrements"]=={}')&&verify.includes('len(mutations)==40'),"zero nested depth and40 required mutations");
 const ledger=J(refs.exact_port),ported={...old};let n=0;
 for(const e of ledger.edits){ok(ported[e.file].split(e.old).length-1===e.count,"exact port occurrence");ported[e.file]=ported[e.file].split(e.old).join(e.new);n+=e.count;}
 for(const[k,v]of Object.entries(ported))eq(v,k==="review/workflow.template.yml"?refs.workflow.replace(A.basis,"__BASIS_COMMIT__").replace(meta(refs.authority).sha256,"__AUTHORITY_SHA256__"):files[k],"full port "+k);
 ok(ledger.groups===72&&ledger.edits.length===72&&ledger.replacements===128&&n===128,"72groups128replacements");
 ok(A.resource_plan.rss_admission_kib===245760&&A.resource_plan.sequential_verifier_family_disposal===true&&
    A.resource_plan.child_certificates_replayed===false&&A.resource_plan.RSS_admission_is_not_an_OS_memory_limit===true,"honest resource contract");
 for(const key of["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(A[key]===false,"scope remains conditional/local");
 return{format:"O30-H6-34-INDEPENDENT-PEER-CHECK-V1",status:"PASS_NO_REQUESTED_CHANGES",
  producer:"2067a68317b7ee81f286c3044962a5ad5b28d02d",authority:meta(refs.authority),workflow:meta(refs.workflow),
  independent_lines:"75 axial +30 planar +4 spatial",line_count:109,
  pair_census_method:"Every legal third cell of every one of6555 parent pairs, without early stopping",
  all_pair_child_checks:callbacks,parent_pairs:pairs,accepted_before:6250,conditional_after:6284,conditional_remaining:271,additional_roots:34,
  earlier_role_codes_preserved:true,source008_new_codes:34,source008_interfaces:34,every_added_root_uses_source008_once:true,
  runtime_interfaces:interfaces.length,role_handoffs:counts,reply_remaining_counts:depths,forced_O6_starts:forced6,forced_X7_children:forced7,
  counter_handoffs:counters,offcounter_board_cases_accounted_by_live_max_and_winning_hole:counterDeviationsAccounted,
  finite_nodes:nodes,finite_callbacks:pure,finite_OWIN:0,nested_rank2_entries:0,fixtures:24,active_roles:8,mutation_rejections_required:40,
  completed_child_boundaries:13,child_union:468,own_files:25,input_counts:A.expected_input_counts,
  exact_port_groups:72,exact_port_replacements:128,protected_sections:Object.fromEntries(Object.entries(checkedSections).map(([k,s])=>[k,meta(s)])),
  rss_admission_kib:245760,rss_metric:"current resident pages from /proc/self/statm",process_peak_or_OS_cap_claimed:false,
  sequential_disposal_unchanged:true,accepted008_boundary_matches_root_recovery:true,
  source_execution_claimed:false,child_native_or_public_certificates_replayed:false,source_completion_claimed:false,
  actual_full_parent_gate_required:true,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
  original_endpoint_reads:0,raw_source_log_reads:0,ref_changes:0};
}
