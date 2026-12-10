/*
 * Exact source reuse and backward opening composition.
 * Run: node ordinary-5x5x5/strategy_extensions/main_prefix_reuse.cjs
 * Large published source theorems are premises, not replayed by this gate.
 * See main_prefix_reuse.md and main_prefix_reuse.json.
 */
"use strict";
const {completeQuietPredecessorCensus} = require("./quiet_fifth_predecessors.cjs");

function symmetryFifthCensus(closedQuietRoots) {
  const assert=(b,m)=>{if(!b)throw new Error(m);};
  const board=Array.from({length:125},(_,i)=>i), A=[1,120], K=[4,33,62,91];
  const sort=a=>a.sort((x,y)=>x-y), key=a=>sort([...a]).join(",");
  const lineMap=new Map();
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)
    for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++) {
      if(!(dx||dy||dz))continue;
      if([x+4*dx,y+4*dy,z+4*dz].some(a=>a<0||a>4))continue;
      const line=sort(Array.from({length:5},(_,t)=>25*(x+t*dx)+5*(y+t*dy)+z+t*dz));
      lineMap.set(key(line),line);
    }
  const lines=[...lineMap.values()];
  assert(lines.length===109,"lines");
  const perms=a=>a.length?a.flatMap((v,i)=>perms(a.filter((_,j)=>i!==j)).map(b=>[v,...b])):[[]];
  const ranks=perms([0,1,2,3,4]).filter(r=>r.every((v,i)=>r[4-i]===4-v));
  assert(ranks.length===8,"rank permutations");
  const motions=new Map();
  for(const rank of ranks)for(const axes of perms([0,1,2]))for(let bits=0;bits<8;bits++){
    const flips=axes.map((_,j)=>(bits>>j)&1);
    const mapping=board.map(p=>{
      const c=[Math.floor(p/25),Math.floor(p/5)%5,p%5];
      const out=axes.map((a,j)=>flips[j]?4-rank[c[a]]:rank[c[a]]);
      return 25*out[0]+5*out[1]+out[2];
    });
    const id=mapping.join(",");
    if(!motions.has(id))motions.set(id,{rank,axes,flips,mapping});
  }
  assert(motions.size===192,"distinct generated motions");
  for(const {mapping} of motions.values()){
    assert(new Set(mapping).size===125,"cell bijection");
    assert(lines.every(l=>lineMap.has(key(l.map(p=>mapping[p])))),"winning-line preservation");
  }
  const symmetries=[...motions.values()].filter(m=>key(K.map(p=>m.mapping[p]))===key(K));
  assert(symmetries.length===12 && symmetries.every(m=>m.mapping[120]===120),"K stabilizer");
  assert(key(new Set(symmetries.map(m=>m.mapping[1])))==="1,3,9,19,29,79","anchor orbit");
  const quietClosed=new Set(closedQuietRoots.map(key));
  assert(quietClosed.size===13461,"quiet source roots");
  const live=lines.filter(l=>!l.some(p=>K.includes(p)));
  const complete=new Map(), classCounts={forced:0,both_corners:0,initial124:0,quiet:0};
  const available=board.filter(p=>!A.includes(p)&&!K.includes(p));
  let domain=0;
  for(let i=0;i<available.length;i++)for(let j=i+1;j<available.length;j++)for(let k=j+1;k<available.length;k++){
    const root=sort([...A,available[i],available[j],available[k]]);
    const owned=new Set(root);domain++;
    let source=null;
    if(live.some(l=>l.filter(p=>owned.has(p)).length===4))source="forced";
    else if(owned.has(0)&&owned.has(124))source="both_corners";
    else if(owned.has(124)&&!owned.has(0))source="initial124";
    else if(quietClosed.has(key(root)))source="quiet";
    if(source){complete.set(key(root),{root,source});classCounts[source]++;}
  }
  assert(domain===273819,"main domain");
  assert(classCounts.forced===32&&classCounts.both_corners===117&&classCounts.initial124===6783&&classCounts.quiet===13461,"complete source counts");
  const added=new Map();
  for(const {root,source} of complete.values())for(const motion of symmetries){
    const target=sort(root.map(p=>motion.mapping[p])), id=key(target);
    if(!A.every(p=>target.includes(p))||complete.has(id)||added.has(id))continue;
    assert(!target.some(p=>K.includes(p)),"target disjointness");
    assert(!live.some(l=>l.filter(p=>target.includes(p)).length>=4),"new target quiet");
    added.set(id,{target,source,source_root:root,rank:motion.rank,axes:motion.axes,flips:motion.flips});
  }
  const witnesses=[...added.values()].sort((a,b)=>{for(let i=0;i<5;i++)if(a.target[i]!==b.target[i])return a.target[i]-b.target[i];return 0;});
  const newClasses={both_setup_corners_free:0,initially_owned_0:0};
  const sourceCounts={};
  for(const w of witnesses){
    assert(!w.target.includes(124),"124-owned roots already complete");
    newClasses[w.target.includes(0)?"initially_owned_0":"both_setup_corners_free"]++;
    sourceCounts[w.source]=(sourceCounts[w.source]||0)+1;
  }
  assert(witnesses.length===28&&newClasses.both_setup_corners_free===16&&newClasses.initially_owned_0===12,"new root census");
  return {motions:[...motions.values()],symmetries,lines,initial_completed:[...complete.values()],generated_symmetries:motions.size,K_stabilizer:symmetries.length,anchor_orbit:[1,3,9,19,29,79],main_fifth_domain:domain,prior_complete:complete.size,prior_classes:classCounts,new_whole_roots:witnesses.length,new_classes:newClasses,witness_source_classes:sourceCounts,total_complete:complete.size+witnesses.length,remaining_main_roots:domain-complete.size-witnesses.length,maximum_ordinary_round:10,source_tables_replayed:false,empty_board_solution_claimed:false,witnesses};
}

function buildMainPrefixReuse() {
  const assert=(b,m)=>{if(!b)throw new Error(m);};
  const sort=a=>a.sort((x,y)=>x-y), key=a=>sort([...a]).join(",");
  const board=Array.from({length:125},(_,i)=>i), A=[1,120], K=[4,33,62,91];
  const O5=[0,...K], source121O=[0,31,62,124], source121B=[1,93,121];
  const q=completeQuietPredecessorCensus();
  const s=symmetryFifthCensus(q.closed_roots);
  const liveK=s.lines.filter(l=>!l.some(p=>K.includes(p)));
  const liveO5=s.lines.filter(l=>!l.some(p=>O5.includes(p)));
  const quiet=(x,o)=>s.lines.every(l=>l.some(p=>o.includes(p))||l.filter(p=>x.includes(p)).length<4);
  const won=x=>s.lines.some(l=>l.every(p=>x.includes(p)));
  const inverse=m=>{const r=[];m.mapping.forEach((p,i)=>{r[p]=i;});return r;};
  const compact=m=>({rank:m.rank,axes:m.axes,flips:m.flips});
  const image=(x,m)=>sort(x.map(p=>m.mapping[p]));
  const identity=s.symmetries.find(m=>m.mapping.every((p,i)=>p===i));
  assert(identity,"identity");
  const closed=new Map();
  for(const {root,source} of s.initial_completed)
    closed.set(key(root),{target:root,source,source_root:root,motion:compact(identity)});
  for(const w of s.witnesses)
    closed.set(key(w.target),{target:w.target,source:w.source,source_root:w.source_root,
                             motion:{rank:w.rank,axes:w.axes,flips:w.flips}});
  assert(closed.size===20421,"initial and transported union");

  // Every generic source is the full published B+two-extras family.
  const generic=new Map();
  for(const m of s.symmetries)
    generic.set(key(image([1,57,120],m)),{base:image([1,57,120],m),motion:m,inverse:inverse(m)});
  assert(generic.size===12,"generic source images");
  // These source O4 marks lie on a different body diagonal; use all192
  // checked motions, retaining precisely those whose image is actual K.
  const normalMotions=s.motions.filter(m=>key(image(source121O,m))===key(K));
  assert(normalMotions.length===12,"second-pair source transports");
  const normal=new Map();
  for(const m of normalMotions)
    if(!normal.has(key(image(source121B,m))))
      normal.set(key(image(source121B,m)),{base:image(source121B,m),motion:m,inverse:inverse(m)});
  assert(JSON.stringify([...normal.keys()].sort())===
         JSON.stringify(["8,16,120","28,76,120","34,94,120"].sort()),"second-pair bases");

  const variables=board.filter(p=>!A.includes(p)&&!K.includes(p));
  const candidateRows=[];
  let genericCount=0,genericNew=0,normalCount=0,normalNew=0;
  const D=[[0,31,93,124],[24,43,81,100],[20,41,83,104]];
  for(let i=0;i<variables.length;i++)for(let j=i+1;j<variables.length;j++)for(let k=j+1;k<variables.length;k++){
    const x=sort([...A,variables[i],variables[j],variables[k]]);
    const g=[...generic.values()].find(r=>r.base.every(p=>x.includes(p)));
    if(g){
      genericCount++;
      const sourceRoot=sort(x.map(p=>g.inverse[p]));
      assert([1,57,120].every(p=>sourceRoot.includes(p))&&sourceRoot.length===5,"generic fixed base");
      assert(!sourceRoot.some(p=>K.includes(p))&&quiet(sourceRoot,K),"generic exact domain");
      const d=D.findIndex(line=>!line.some(p=>sourceRoot.includes(p)));
      assert(d>=0,"an unused diagonal exists");
      const reply=g.motion.mapping[[0,24,104][d]];
      assert(!x.includes(reply)&&!K.includes(reply),"transported fifth reply legal");
      if(!closed.has(key(x))){
        closed.set(key(x),{target:x,source:"generic_four",source_root:sourceRoot,
                          motion:compact(g.motion),first_reply:reply,source_diagonal:d});
        genericNew++;
      }
    }
    const n=[...normal.values()].find(r=>r.base.every(p=>x.includes(p)));
    if(n)candidateRows.push({x,n});
  }
  assert(genericCount===14602&&genericNew===13885&&closed.size===34306,"generic union");
  for(const {x,n} of candidateRows){
    normalCount++;
    const sourceRoot=sort(x.map(p=>n.inverse[p]));
    assert(source121B.every(p=>sourceRoot.includes(p))&&sourceRoot.length===5,"second-pair base");
    assert(!sourceRoot.some(p=>source121O.includes(p))&&quiet(sourceRoot,source121O),"second-pair exact domain");
    if(!closed.has(key(x))){
      // Feed virtual X5=93 into the published normal_x5 mode. Its parent
      // has the exact four-X domain, with no additional history premise.
      const parent=sourceRoot.filter(p=>p!==93);
      assert(parent.length===4&&[1,121].every(p=>parent.includes(p)),"normal_x5 entry parent");
      closed.set(key(x),{target:x,source:"two_round_121.normal_x5",source_root:sourceRoot,
                        motion:compact(n.motion),source_parent:parent,source_last_move:93});
      normalNew++;
    }
  }
  assert(normalCount===351&&normalNew===336&&closed.size===34642,"second-pair union");
  const classes={forced:0,both_corners_free:0,only0:0,only124:0,both_corners_owned:0};
  for(const {target:x} of closed.values()){
    if(!quiet(x,K))classes.forced++;
    else classes[x.includes(0)?(x.includes(124)?"both_corners_owned":"only0"):
                 (x.includes(124)?"only124":"both_corners_free")]++;
  }
  assert(classes.forced===32&&classes.both_corners_free===27456&&classes.only0===254
         &&classes.only124===6783&&classes.both_corners_owned===117,"final fifth classes");

  // Exact backward census. If120 is already X, all117 children must be
  // covered. Otherwise only X5=120 needs a source; every other reply loses
  // immediately to O5=120, and the quiet guard prevents X winning first.
  const childCounts=new Map(),counterRoots=new Map();
  let unsafeCounter=0;
  for(const {target:x} of closed.values()){
    const before=x.filter(p=>p!==120);
    assert(before.length===4&&before.includes(1),"counter predecessor");
    if(quiet(before,K))counterRoots.set(key(before),before);else unsafeCounter++;
    for(const p of x.filter(p=>!A.includes(p))){
      const root=x.filter(a=>a!==p),id=key(root);
      const row=childCounts.get(id)||{root,count:0};
      row.count++;childCounts.set(id,row);
    }
  }
  assert(counterRoots.size===34634&&unsafeCounter===8,"counter roots and four exclusions");
  const with120=[...childCounts.values()].filter(r=>r.count===117).map(r=>r.root);
  assert(with120.length===366,"all-child fourth roots");
  let checkedBindings=0;
  for(const root of with120){
    assert(quiet(root,K),"safe fourth source");
    for(const p of board.filter(p=>!root.includes(p)&&!K.includes(p))){
      assert(closed.has(key([...root,p])),"all117 actual fifth choices");
      checkedBindings++;
    }
  }
  assert(checkedBindings===42822,"fourth-family bindings");
  const counterLine=[4,33,62,91,120];
  assert(s.lines.some(l=>key(l)===key(counterLine))&&won([...K,120]),"actual O counter win");
  for(const x of counterRoots.values()){
    assert(!x.includes(120)&&!x.includes(4)&&x.includes(1)&&quiet(x,K),"counter safety");
    assert(closed.has(key([...x,120])),"forced counter child");
  }
  const fourthRoots=[...counterRoots.values(),...with120].sort((a,b)=>key(a).localeCompare(key(b)));
  assert(new Set(fourthRoots.map(key)).size===35000,"complete fourth domain");

  // Preserve small exact remaining obligations for subsequent work.
  const oneChildGaps=[];
  const partners=board.filter(p=>!A.includes(p)&&!K.includes(p));
  for(let i=0;i<partners.length;i++)for(let j=i+1;j<partners.length;j++){
    const root=sort([...A,partners[i],partners[j]]);
    if((childCounts.get(key(root))?.count||0)!==116)continue;
    const missing=board.filter(p=>!root.includes(p)&&!K.includes(p)&&!closed.has(key([...root,p])));
    assert(missing.length===1,"single remaining child");
    oneChildGaps.push({x4:root,missing_x5:missing[0],pending_x5:sort([...root,missing[0]])});
  }
  assert(oneChildGaps.length===11,"nearby unresolved fourth roots");

  // Retiming one X mark into an already published first_diagonal source
  // supplies32 further delayed states. This is a logical extension, not
  // a change to the original Python dispatcher's OpenBranch behavior.
  const delayedReuse=[];
  const xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5;
  const oFours=s.lines.filter(l=>l.filter(p=>O5.includes(p)).length===4);
  assert(oFours.length===1&&oFours[0].filter(p=>!O5.includes(p))[0]===120,"no immediate O6 win");
  for(const row of q.pending_delayed){
    const x=row.x6,h=row.hole;
    const fourLines=liveO5.filter(l=>l.filter(p=>x.includes(p)).length===4);
    assert(fourLines.length===1&&fourLines[0].find(p=>!x.includes(p))===h&&!won(x),"unique physical block");
    let witness=null;
    for(const marker of [37,57]){
      if(!x.includes(marker))continue;
      for(const p of [...x].sort((a,b)=>a-b)){
        if([1,marker,120].includes(p))continue;
        const parent=x.filter(a=>a!==p);
        if(parent.some(a=>[31,93,124].includes(a)))continue;
        const transform=marker===57?a=>a:xy;
        const sourceRoot=sort(parent.map(transform));
        assert([1,57,120].every(a=>sourceRoot.includes(a))&&sourceRoot.length===5,"first-diagonal fixed base");
        assert(!sourceRoot.some(a=>[...O5,31,93,124].includes(a)),"first-diagonal exact exclusions");
        assert(quiet(sourceRoot,O5)&&!parent.some(a=>O5.includes(a)),"source safety");
        assert(key(O5.map(transform))===key(O5),"same physical O5");
        witness={x6:x,forced_hole:h,virtual_x5:parent,last_x:p,
                 source_x5:sourceRoot,motion:marker===57?"identity":"XY"};
        break;
      }
      if(witness)break;
    }
    if(witness)delayedReuse.push(witness);
  }
  const delayedStars=delayedReuse.filter(r=>liveO5.find(l=>l.filter(p=>r.x6.includes(p)).length===4)
                                                    .some(p=>A.includes(p))).length;
  assert(delayedReuse.length===32&&delayedStars===8,"delayed logical reuse");
  const report={
    format:"main-prefix-source-reuse-v1",
    source_commit:"5e059e206c88d0704a7e49c170f5e3fb8a80d98e",
    generated_symmetries:192,stabilizer_of_K:12,
    fifth:{main_domain:273819,baseline_complete:20393,prior_domain_symmetry_additions:28,
      generic_source_images:12,generic_source_union:genericCount,generic_additions:genericNew,
      second_pair_source_images:3,second_pair_source_union:normalCount,second_pair_additions:normalNew,
      complete:closed.size,classes,unresolved:273819-closed.size},
    fourth:{initial_x_must_include:1,O3:[33,62,91],reply:4,
      complete:35000,without_120:counterRoots.size,with_120:with120.length,
      legal_fifth_histories:4095000,actual_O5_counter_wins:4017544,
      certified_fifth_continuations:77456,source_child_bindings_enumerated:checkedBindings,
      counter_source_bindings_enumerated:counterRoots.size,excluded_live_fours:unsafeCounter},
    delayed:{original_python_adapter_pending:740,new_logical_source_reuses:32,
      star_reuses:8,nonstar_reuses:24,remaining_after_logical_reuse:708,
      original_python_adapter_modified:false,maximum_round:9},
    maximum_ordinary_round:10,
    full_source_archives_replayed:false,lean_kernel_theorem:false,empty_board_solution_claimed:false,
    generic_source_bases:[...generic.values()].map(g=>g.base),
    second_pair_bases:[...normal.values()].map(n=>n.base),
    prior_domain_transport_witnesses:s.witnesses,
    delayed_source_witnesses:delayedReuse,
    one_child_gaps:oneChildGaps
  };
  return {report,
    fifthSource(points){
      assert(Array.isArray(points)&&points.length===5&&new Set(points).size===5
        &&points.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&A.every(p=>points.includes(p))
        &&!points.some(p=>K.includes(p)),"main fifth input");
      return closed.get(key(points))||{target:sort([...points]),source:"unresolved"};
    },
    fourthRoots
  };
}

module.exports = {buildMainPrefixReuse};
if (require.main === module) {
  console.log(JSON.stringify(buildMainPrefixReuse().report, null, 2));
}
