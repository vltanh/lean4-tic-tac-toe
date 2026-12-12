/* Exact transport of the completed seven-prefix theorem before O4.
 * Run: node --max-old-space-size=256
 *        ordinary-5x5x5/strategy_extensions/opening_symmetry_reuse.cjs
 * Published complete source policies are explicit premises. No cached root
 * sets, discovery outputs, or private files are read by this proof.
 */
"use strict";
const fs = require("node:fs");
const path = require("node:path");
const crypto = require("node:crypto");

function buildOpeningSymmetryReuse() {
  const assert = (b,m) => { if (!b) throw new Error(m); };
  const sort = a => a.sort((x,y) => x-y);
  const key = a => sort([...a]).join(",");
  const digest = p => crypto.createHash("sha256").update(fs.readFileSync(p)).digest("hex");
  const sourceHashes = {
    "main_prefix_seven.cjs":"2eb20aa2cf5bb5a209c48e24ce8d4355eb75a1b3deee589623d8802f9dd08dd2",
    "main_prefix_seven.json":"98e62b985bea7d79a0a5aa6be1d20188e8bceb6e66c2e5a36900b9a0fc38e621"
  };
  for (const [name,sha] of Object.entries(sourceHashes))
    assert(digest(path.join(__dirname,name))===sha,"completed source bytes: "+name);
  const base = require("./main_prefix_seven.cjs").buildSevenPrefixReuse();
  const premise = JSON.parse(fs.readFileSync(path.join(__dirname,"main_prefix_seven.json"),"utf8"));
  assert(base.report.fifth.complete===34649&&base.report.fourth.complete===35014,
         "exact completed source domain");
  assert(premise.fourth.complete===35014&&premise.maximum_ordinary_round===10,
         "source theorem report");

  const board=Array.from({length:125},(_,p)=>p), O3=[33,62,91], K=[4,...O3];
  const bits=board.map(p=>1n<<BigInt(p));
  const mask=a=>a.reduce((m,p)=>m|bits[p],0n);
  const lineMap=new Map();
  // Fresh endpoint construction, distinct from the premise's direction loop.
  for(let a=0;a<125;a++)for(let b=a+1;b<125;b++) {
    const u=[Math.floor(a/25),Math.floor(a/5)%5,a%5];
    const v=[Math.floor(b/25),Math.floor(b/5)%5,b%5];
    const delta=v.map((x,i)=>x-u[i]);
    if(delta.some(x=>![-4,0,4].includes(x)))continue;
    const line=Array.from({length:5},(_,t)=>25*(u[0]+t*delta[0]/4)
      +5*(u[1]+t*delta[1]/4)+u[2]+t*delta[2]/4);
    lineMap.set(key(line),sort(line));
  }
  const lines=[...lineMap.values()],lineMasks=new Set(lines.map(mask));
  assert(lines.length===109,"fresh line geometry");
  const permutations=a=>a.length?a.flatMap((v,i)=>permutations(a.filter((_,j)=>j!==i))
    .map(t=>[v,...t])):[[]];
  const ranks=permutations([0,1,2,3,4]).filter(r=>r.every((v,i)=>r[4-i]===4-v));
  assert(ranks.length===8,"common rank permutations");
  const motions=new Map();
  for(const rank of ranks)for(const axes of permutations([0,1,2]))
    for(const flips of [0,1].flatMap(a=>[0,1].flatMap(b=>[0,1].map(c=>[a,b,c])))) {
      const mapping=board.map(p=>{
        const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5];
        const out=axes.map((a,j)=>flips[j]?4-rank[xyz[a]]:rank[xyz[a]]);
        return 25*out[0]+5*out[1]+out[2];
      });
      if(!motions.has(mapping.join(",")))motions.set(mapping.join(","),{rank,axes,flips,mapping});
    }
  assert(motions.size===192,"distinct generated motions");
  for(const m of motions.values()) {
    assert(new Set(m.mapping).size===125,"cell bijection");
    assert(lines.every(l=>lineMap.has(key(l.map(p=>m.mapping[p])))),"every winning line preserved");
    m.inverse=[];m.mapping.forEach((p,i)=>{m.inverse[p]=i;});
  }
  const stabilizer=[...motions.values()].filter(m=>key(O3.map(p=>m.mapping[p]))===key(O3));
  assert(stabilizer.length===24,"O3 stabilizer");
  assert(stabilizer.every(m=>key([m.mapping[4],m.mapping[120]])==="4,120"),"counter endpoints");
  const identity=stabilizer.findIndex(m=>m.mapping.every((p,i)=>p===i));
  assert(identity>=0,"identity orientation");
  const selected=new Map(),options=new Map();
  const oldRoots=base.fourthRoots.map(x=>sort([...x]));
  const oldKeys=new Set(oldRoots.map(key));
  assert(oldKeys.size===35014,"distinct source fourth roots");
  for(const x of oldRoots) {
    selected.set(key(x),{target:x,source:x,motion:identity,reply:4});
    options.set(key(x),new Set([4]));
  }
  let retainedImages=0;
  for(let mi=0;mi<stabilizer.length;mi++)for(const source of oldRoots) {
    const m=stabilizer[mi],target=sort(source.map(p=>m.mapping[p]));
    if(!target.includes(1))continue;
    retainedImages++;
    const id=key(target),reply=m.mapping[4];
    assert(!target.includes(reply)&&!target.some(p=>O3.includes(p)),"actual O4 legality");
    if(!options.has(id))options.set(id,new Set());
    options.get(id).add(reply);
    if(!selected.has(id))selected.set(id,{target,source,motion:mi,reply});
  }
  assert(selected.size===38285,"transported fourth union");
  const added=[...selected.values()].filter(r=>!oldKeys.has(key(r.target)))
    .sort((a,b)=>key(a.target).localeCompare(key(b.target)));
  assert(added.length===3271&&added.every(r=>r.reply===120),"new physical first replies");
  let only4=0,only120=0,both=0;
  for(const [id,choices] of options) {
    if(choices.size===2){assert(choices.has(4)&&choices.has(120),"dual replies");both++;}
    else if(choices.has(4))only4++;
    else {assert(choices.has(120),"reply120");only120++;}
    const target=selected.get(id).target;
    // A four before O4 is allowed only when this actual O4 blocks it.
    for(const q of choices) {
      const o=[...O3,q];
      assert(!target.includes(q),"chosen cell free");
      assert(lines.every(l=>l.some(p=>o.includes(p))||l.filter(p=>target.includes(p)).length<4),
             "no immediate X win after the actual O4");
    }
  }
  assert(only4===34404&&only120===3271&&both===610,"complete reply options");

  function checked(points,n,occupied) {
    assert(Array.isArray(points)&&points.length===n&&new Set(points).size===n
      &&points.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&points.includes(1)
      &&!points.some(p=>occupied.includes(p)),"physical occupied-set domain");
    return sort([...points]);
  }
  function fourthSource(points) {
    const x=checked(points,4,O3),row=selected.get(key(x));
    if(!row)return {target_x4:x,source:"unresolved"};
    const m=stabilizer[row.motion];
    return {target_x4:x,O3:[...O3],reply:row.reply,source:"main_prefix_seven",
      source_x4:[...row.source],source_O3:[...O3],source_O4_reply:4,
      motion:row.motion,mapping:[...m.mapping],inverse:[...m.inverse],
      legal_reply_options:sort([...options.get(key(x))])};
  }
  function fifthContinuation(points,xp) {
    const x=checked(points,4,O3),row=selected.get(key(x));
    assert(row,"a certified fourth source is required");
    const m=stabilizer[row.motion],o4=[...O3,row.reply];
    assert(Number.isInteger(xp)&&xp>=0&&xp<125&&!x.includes(xp)&&!o4.includes(xp),"legal physical X5");
    const xx=sort([...x,xp]);
    assert(!lineMasks.has(mask(xx)),"X must not win before O's reply");
    const p=m.inverse[xp],sourceX5=sort([...row.source,p]);
    assert(key(sourceX5.map(a=>m.mapping[a]))===key(xx),"exact source X5");
    assert(key(K.map(a=>m.mapping[a]))===key(o4),"exact source O4");
    if(!row.source.includes(120)&&p!==120) {
      const q=m.mapping[120];
      assert(!xx.includes(q)&&!o4.includes(q)&&lineMasks.has(mask([...o4,q])),"actual O5 counterwin");
      return {kind:"OWIN",reply:q,x5:xx,o5:sort([...o4,q])};
    }
    const entry=base.fifthSource(sourceX5);
    assert(entry.source!=="unresolved","completed source child");
    return {kind:"source",x5:xx,o4:sort(o4),source:"main_prefix_seven",
      source_x5:sourceX5,motion:row.motion,mapping:[...m.mapping],inverse:[...m.inverse],
      continuation:JSON.parse(JSON.stringify(entry))};
  }

  // Exhaust every actual fifth choice; source policies themselves remain the
  // pinned published premise. There is no change of move count on transport.
  let histories=0,immediateWins=0,sourceBindings=0,newOwns4=0;
  for(const row of selected.values()) {
    const m=stabilizer[row.motion],o4=[...O3,row.reply],occupied=new Set([...row.target,...o4]);
    assert(key(row.source.map(p=>m.mapping[p]))===key(row.target),"source parent equality");
    let choices=0;
    for(const xp of board) {
      if(occupied.has(xp))continue;
      choices++;histories++;
      const xx=[...row.target,xp],p=m.inverse[xp];
      assert(!lineMasks.has(mask(xx)),"every physical X5 is nonwinning");
      if(!row.source.includes(120)&&p!==120) {
        const q=m.mapping[120];
        assert(!occupied.has(q)&&q!==xp&&lineMasks.has(mask([...o4,q])),"legal immediate win");
        immediateWins++;
      } else {
        const child=sort([...row.source,p]);
        assert(base.fifthSource(child).source!=="unresolved","all physical source children");
        assert(key(child.map(a=>m.mapping[a]))===key(xx),"physical source child equality");
        sourceBindings++;
      }
    }
    assert(choices===117,"all117 fifth choices");
    if(!oldKeys.has(key(row.target))&&row.target.includes(4))newOwns4++;
  }
  assert(histories===4479345&&immediateWins===4395240&&sourceBindings===84105,"complete physical fifth histories");
  assert(newOwns4===22,"new roots already owning the counter endpoint");

  const counts=new Map();
  for(const row of selected.values())for(const p of row.target.filter(p=>p!==1)) {
    const x=row.target.filter(a=>a!==p),id=key(x),prior=counts.get(id)||{x,count:0};
    prior.count++;counts.set(id,prior);
  }
  const third=[...counts.values()].filter(r=>r.count===119).map(r=>r.x)
    .sort((a,b)=>key(a).localeCompare(key(b)));
  const expectedThird=[[1,37,115],[1,37,121],[1,57,95],[1,57,121]];
  assert(JSON.stringify(third.map(key).sort())===JSON.stringify(expectedThird.map(key).sort()),"exact complete third roots");
  const thirdKeys=new Set(third.map(key)),thirdBindings=[];
  const thirdVariables=board.filter(p=>p!==1&&!O3.includes(p));
  let thirdDomain=0;
  for(let i=0;i<thirdVariables.length;i++)for(let j=i+1;j<thirdVariables.length;j++) {
    const id=key([1,thirdVariables[i],thirdVariables[j]]),n=counts.get(id)?.count||0;
    assert(n<=119&&thirdKeys.has(id)===(n===119),"exhaustive third-domain criterion");thirdDomain++;
  }
  assert(thirdDomain===7260,"all proposed O3=91 third roots");
  let thirdFour=0,third120=0;
  for(const x of third) {
    let n=0;
    for(const p of board.filter(p=>!x.includes(p)&&!O3.includes(p))) {
      const entry=fourthSource([...x,p]);
      assert(entry.source!=="unresolved","all119 physical X4 choices");
      assert(!x.includes(91)&&!entry.target_x4.includes(entry.reply),"actual O3/O4 legal");
      assert(key(entry.source_x4.map(a=>entry.mapping[a]))===key([...x,p]),"third source binding");
      if(entry.reply===4)thirdFour++;else {assert(entry.reply===120&&p===4,"the X4=4 collision");third120++;}
      thirdBindings.push({x3:[...x],x4_move:p,o4_reply:entry.reply,
        source_x4:[...entry.source_x4],motion:entry.motion});n++;
    }
    assert(n===119,"complete third frontier");
  }
  assert(thirdBindings.length===476&&thirdFour===472&&third120===4,"physical third-child partition");
  function thirdSource(points) {
    const x=checked(points,3,O3);
    if(!thirdKeys.has(key(x)))return {target_x3:x,source:"unresolved"};
    return {target_x3:x,O2:[33,62],reply:91,source:"opening_symmetry_reuse",
      children:board.filter(p=>!x.includes(p)&&!O3.includes(p))
        .map(p=>({x4_move:p,...fourthSource([...x,p])}))};
  }

  // Exercise the exported transport adapter on both fifth-step cases for
  // every new root. The exhaustive loop above checks its full algebra.
  let interfaceCalls=0;
  for(const row of added) {
    const m=stabilizer[row.motion],available=board.filter(p=>!row.target.includes(p)&&!O3.includes(p)&&p!==row.reply);
    if(!row.source.includes(120)) {
      assert(fifthContinuation(row.target,m.mapping[120]).kind==="source","forced endpoint interface");interfaceCalls++;
      const p=available.find(p=>p!==m.mapping[120]);
      assert(fifthContinuation(row.target,p).kind==="OWIN","ordinary counter interface");interfaceCalls++;
    } else {
      for(const p of available){assert(fifthContinuation(row.target,p).kind==="source","all-child interface");interfaceCalls++;}
    }
  }
  for(const x of third)assert(thirdSource(x).children.length===119,"third selector interface");
  for (const [name,sha] of Object.entries(sourceHashes))
    assert(digest(path.join(__dirname,name))===sha,"premise changed during verification");
  const canonicalDigest=roots=>crypto.createHash("sha256").update(roots.map(key).sort().join("\n")).digest("hex");
  const fourthRoots=[...selected.values()].map(r=>[...r.target]);
  const report={format:"opening-symmetry-reuse-v1",
    completed_source_baseline_commit:"f742e7410c28eafe846076eb1b7f6cdf243a2c45",source_hashes:sourceHashes,
    generated_lines:109,generated_motions:192,O3:[...O3],O3_stabilizer:24,retained_images:retainedImages,
    fourth:{initial_X_cell:1,baseline_complete:35014,new_complete:3271,complete:38285,
      first_reply_options:{only4,only120,both},new_roots_owning4:22,new_roots_with4_free:3249,
      legal_fifth_histories:histories,actual_O5_counter_wins:immediateWins,
      certified_fifth_source_bindings:sourceBindings,selector_interface_calls:interfaceCalls,
      exact_set_sha256:canonicalDigest(fourthRoots)},
    third:{O2:[33,62],reply:91,initial_X_cell:1,domain:thirdDomain,complete:4,roots:third,
      actual_X4_bindings:476,O4_reply4:472,O4_reply120:4,bindings:thirdBindings},
    motions:stabilizer.map(m=>({rank:[...m.rank],axes:[...m.axes],flips:[...m.flips]})),
    new_fourth_witnesses:added.map(r=>({x4:[...r.target],O4:r.reply,source_x4:[...r.source],motion:r.motion})),
    maximum_ordinary_round:10,guard_checked_after_actual_O4:true,
    full_source_archives_replayed:false,completed_source_theorems_are_explicit_premises:true,
    lean_source_policy_bridge_proved:false,empty_board_solution_claimed:false};
  return {report,fourthRoots,fourthSource,fifthContinuation,thirdSource};
}

module.exports={buildOpeningSymmetryReuse};
if(require.main===module)console.log(JSON.stringify(buildOpeningSymmetryReuse().report,null,2));
