/* Bind the two endpoint fourth-root policies into the occupied-set selector. */
"use strict";
const fs=require("node:fs"),path=require("node:path"),crypto=require("node:crypto");
const {buildSquarePrefixReuse}=require("./initial0_square_reuse.cjs");

// Finalized only after the complete Python prefix and all dependencies freeze.
const PINNED={
  "../four_round/verify.py": "08d0ae06d430af7c75d29b39a78379e920b67d8678399000d34b69effe0119a4",
  "../three_round/verify.py": "395580c0c80ce5918a63f90ee990f8b359717214ac7159ec9d95862eb2519b78",
  "endpoint20_interception.json": "556283ee101757ece0be66e3cf258d953f02dcc820f53d88eab4b7d417484219",
  "endpoint20_interception.md": "01547d4d12e5a79334ad639e31acb4a2b54f289dec07ecac81037a4ec304096d",
  "endpoint20_interception.py": "257ba1a4b25a56d2fa63d2cba7469790df3f423548ec78607c81ae23b9b2e61f",
  "endpoint20_opposite_source.json": "417106d76fc48328c44200d915e0540a4224fd211f57d81d0054fe7ec1592be3",
  "endpoint20_opposite_source.md": "c59ec6f6317e9cd8066b266717300bd938706f23b787b6b3ea5636a89c38d89a",
  "endpoint20_opposite_source.py": "06ca8f6f6ac1601ebc307b56d3b597cc3861d5683fcfb103c39ec796ff6ff3f7",
  "endpoint20_prefix.md": "8c08c276d99e86bcc23c66b3f54679cfe80b41ad51fd7063c4938d4a44562956",
  "endpoint20_prefix.py": "9a1a74af1f7b6d9c240695796c5f8d22072b0fd9f560caab207ff216bb67310a",
  "endpoint20_prefix_replay.json": "dd82463064bd01152e302f2d8eddca164971ec299014f8ff31ef6d9b5885a7c9",
  "global_quiet_double_complete.coverage.gz": "e7042788e653f41becdad9a4e3f5c10c7316e095b31a6ca3ffaeb86cb66045d0",
  "global_quiet_double_complete.json.gz": "66a84fa8714e5b4967fc3bb2b7d58cfbe8817082f744dcba93717a2183ff30d8",
  "global_quiet_double_complete.manifest.json": "3550e04cdfdf26b01a555b7c934cdae14917e99f146336961cf872a2317f9fbf",
  "global_quiet_double_complete.py": "f1eb91c094142bf1f9ace180437939fb2e82afa02a1c110fa3cce99d2e28276c",
  "global_quiet_double_counter_pair.py": "cbe37a8f24795854133952b5f6682a128f6537e1b94ad7b3b2bc417f822819b3",
  "initial0_square_reuse.cjs": "b4b8c51e0746e4eb07e8ec1291494f732964efdf494c32c6bab48570dee5c1c3",
  "initial0_square_reuse.json": "63b8f40749586614430eb2d4d38ec573bd74fffe0967effb78a136a463d4baae",
  "opening_transport_double.py": "d8e06482fd169dedd5cd6df660d157a9b413440d0ad4c30e9fc7bad8c389a929",
  "threat_closure_geometry.py": "565e80bd07caa405dded4d461b4c40d9489876f1f070d43b54e32eb533ca3cd4",
  "threat_closure_replay.py": "cdb120d67a1614db1d02182632e6460db3ac3f375c3021448131a10aba1195a2"
};

function checkedSourcePins(assert) {
  const required=["endpoint20_prefix.py","endpoint20_opposite_source.py",
    "endpoint20_opposite_source.json","endpoint20_interception.py",
    "endpoint20_interception.json","global_quiet_double_counter_pair.py",
    "initial0_square_reuse.cjs"];
  assert(required.every(p=>Object.hasOwn(PINNED,p)),"endpoint proof pins are not finalized");
  const digest=p=>crypto.createHash("sha256").update(fs.readFileSync(path.join(__dirname,p))).digest("hex");
  function recheck() {
    for(const [p,sha] of Object.entries(PINNED))
      assert(/^[0-9a-f]{64}$/.test(sha)&&digest(p)===sha,"endpoint source bytes: "+p);
  }
  recheck();
  return {hashes:{...PINNED},recheck};
}

function buildEndpoint20PrefixReuse() {
  const assert=(b,m)=>{if(!b)throw new Error(m);};
  const sort=a=>[...a].sort((a,b)=>a-b),key=a=>sort(a).join(",");
  const pins=checkedSourcePins(assert);
  const opposite=JSON.parse(fs.readFileSync(path.join(__dirname,"endpoint20_opposite_source.json"),"utf8"));
  assert(opposite.format==="endpoint20-opposite-source-v1"
    &&key(opposite.base_x)==="1,4,20,31,120"
    &&key(opposite.base_o)==="0,33,62,91,93,124","opposite source frame");
  const exception=JSON.parse(fs.readFileSync(path.join(__dirname,"endpoint20_interception.json"),"utf8"));
  assert(exception.format==="endpoint20-interception-v1","exception source frame");
  const base=buildSquarePrefixReuse(),board=Array.from({length:125},(_,i)=>i);
  assert(base.report.fifth.complete===35083&&base.report.fourth.complete===38941
    &&base.report.third.complete===4,"published square-prefix baseline");
  const O3=[33,62,91],O4=[0,...O3],seeds=[[1,4,20,120],[1,4,100,120]];
  const lineMap=new Map();
  for(let first=0;first<125;first++)for(let last=first+1;last<125;last++) {
    const a=[Math.floor(first/25),Math.floor(first/5)%5,first%5];
    const b=[Math.floor(last/25),Math.floor(last/5)%5,last%5],d=b.map((p,i)=>p-a[i]);
    if(d.some(p=>![-4,0,4].includes(p)))continue;
    const line=sort(Array.from({length:5},(_,t)=>25*(a[0]+t*d[0]/4)+5*(a[1]+t*d[1]/4)+a[2]+t*d[2]/4));
    lineMap.set(key(line),line);
  }
  const lines=[...lineMap.values()];assert(lines.length===109,"independent winning carriers");
  const won=x=>lines.some(line=>line.every(p=>x.includes(p)));
  const safe=(x,o)=>lines.every(line=>line.some(p=>o.includes(p))||line.filter(p=>x.includes(p)).length<4);
  const permutations=a=>a.length?a.flatMap((p,i)=>permutations(a.filter((_,j)=>j!==i)).map(r=>[p,...r])):[[]];
  const motions=new Map();
  for(const rank of permutations([0,1,2,3,4]).filter(r=>r.every((p,i)=>r[4-i]===4-p)))
    for(const axes of permutations([0,1,2]))for(let flips=0;flips<8;flips++) {
      const mapping=board.map(p=>{
        const c=[Math.floor(p/25),Math.floor(p/5)%5,p%5];
        const q=axes.map((a,i)=>(flips>>i)&1?4-rank[c[a]]:rank[c[a]]);
        return 25*q[0]+5*q[1]+q[2];
      });
      if(!motions.has(mapping.join(",")))motions.set(mapping.join(","),{mapping});
    }
  assert(motions.size===192,"complete motion group");
  for(const motion of motions.values()) {
    assert(new Set(motion.mapping).size===125
      &&lines.every(line=>lineMap.has(key(line.map(p=>motion.mapping[p])))),"carrier-preserving motion");
    motion.inverse=[];motion.mapping.forEach((p,i)=>{motion.inverse[p]=i;});
  }
  const stabilizer=[...motions.values()].filter(m=>key(O3.map(p=>m.mapping[p]))===key(O3));
  assert(stabilizer.length===24,"O3 stabilizer");
  const allImages=new Map(),added=new Map();
  for(const sourceRoot of seeds)for(const motion of stabilizer) {
    assert(safe(sourceRoot,O4)&&!won(sourceRoot)&&!won(O4),"safe actual source prefix");
    const target=sort(sourceRoot.map(p=>motion.mapping[p]));
    if(!target.includes(1))continue;
    const reply=motion.mapping[0],actualO=sort([...O3,reply]);
    assert(!target.includes(reply)&&!O3.includes(reply)
      &&key(O4.map(p=>motion.mapping[p]))===key(actualO)&&safe(target,actualO),"physical fourth frame");
    const entry={kind:"source_entry",source:"endpoint20_prefix",target,reply,
      source_x4:[...sourceRoot],source_o3:[...O3],source_reply:0,
      mapping:motion.mapping,inverse:motion.inverse,maximum_ordinary_round:9,
      policy_module:"endpoint20_prefix",initial_entry:"initial",advance_entry:"advance"};
    allImages.set(key(target),entry);
    if(base.fourthSource(target).source==="unresolved")added.set(key(target),entry);
  }
  assert(allImages.size===2&&added.size===2,"exact endpoint orbit union");
  const fourthSource=points=>added.get(key(points))||base.fourthSource(points);
  const fifthSource=points=>base.fifthSource(points);
  const fourthRoots=[...base.fourthRoots,...[...added.values()].map(row=>row.target)];
  assert(new Set(fourthRoots.map(key)).size===fourthRoots.length&&fourthRoots.length===38943,"fourth union");

  function endpointFifthBinding(points,move) {
    const row=added.get(key(points));assert(row,"an endpoint fourth source is required");
    const x=row.target,o=[...O3,row.reply];
    assert(Number.isInteger(move)&&board.includes(move)&&!x.includes(move)&&!o.includes(move),"legal actual X5");
    const virtual=row.inverse[move],sourceX=sort([...row.source_x4,virtual]),actualX=sort([...x,move]);
    const exceptional=virtual===124;
    const sourceReply=exceptional?(row.source_x4.includes(20)?24:104):124;
    const reply=row.mapping[sourceReply],sourceO=sort([...O4,sourceReply]),actualO=sort([...o,reply]);
    assert(!won(actualX)&&!actualX.includes(reply)&&!o.includes(reply),"safe legal O5 reply");
    assert(key(sourceX.map(p=>row.mapping[p]))===key(actualX)
      &&key(sourceO.map(p=>row.mapping[p]))===key(actualO),"exact fifth source state");
    assert(!won(actualO),"this binding is a continuation, not an O5 win");
    return {kind:"source_binding",source:exceptional?"endpoint20_interception":"endpoint20_normal_prefix",
      target:actualX,o_before:sort(o),reply,o_after:actualO,source_x5:sourceX,source_o5:sourceO,
      source_x4:[...row.source_x4],source_move:virtual,mapping:row.mapping,inverse:row.inverse,
      policy_module:"endpoint20_prefix",advance_entry:"advance",maximum_ordinary_round:exceptional?9:8};
  }

  let fifthHistories=0,normalBindings=0,exceptionBindings=0;
  for(const row of added.values()) {
    const legal=board.filter(p=>!row.target.includes(p)&&!O3.includes(p)&&p!==row.reply);
    assert(legal.length===117,"all actual fifth moves");
    for(const move of legal) {
      const binding=endpointFifthBinding(row.target,move);fifthHistories++;
      if(binding.source==="endpoint20_interception")exceptionBindings++;else normalBindings++;
    }
  }
  assert(fifthHistories===234&&normalBindings===232&&exceptionBindings===2,"complete prefix bindings");

  // Only predecessors of newly completed fourth roots can become newly complete.
  const candidates=new Map(),third=new Map(base.report.third.roots.map(x=>[key(x),sort(x)]));
  for(const row of added.values())for(const p of row.target.filter(p=>p!==1)) {
    const x=row.target.filter(q=>q!==p);candidates.set(key(x),x);
  }
  for(const x of candidates.values()) {
    const legal=board.filter(p=>!x.includes(p)&&!O3.includes(p));assert(legal.length===119,"third child count");
    if(legal.every(p=>fourthSource([...x,p]).source!=="unresolved"))third.set(key(x),sort(x));
  }
  const thirdRoots=[...third.values()].sort((a,b)=>key(a).localeCompare(key(b)));
  const thirdEntries=thirdRoots.map(x=>({kind:"source_entry",source:"all_fourth_children",
    target:x,o_before:[33,62],reply:91,o_after:[...O3],covered_X4_moves:119,
    continuation_selector:"thirdChildSource",actual_game_policy:false}));
  const thirdIndex=new Map(thirdEntries.map(row=>[key(row.target),row]));
  function thirdSource(points) {
    const target=sort(points);
    assert(target.length===3&&new Set(target).size===3&&target.every(p=>Number.isInteger(p)&&board.includes(p))
      &&target.includes(1)&&target.every(p=>!O3.includes(p)),"third source domain");
    return thirdIndex.get(key(target))||{kind:"source_entry",source:"unresolved",target};
  }
  function thirdChildSource(points,move) {
    const row=thirdSource(points);assert(row.source!=="unresolved","complete third source required");
    assert(Number.isInteger(move)&&board.includes(move)&&!row.target.includes(move)&&!O3.includes(move),"legal actual X4");
    const entry=fourthSource([...row.target,move]);
    assert(entry.source!=="unresolved","exact completed fourth child");return entry;
  }
  for(const row of thirdEntries)for(const move of board.filter(p=>!row.target.includes(p)&&!O3.includes(p)))
    assert(thirdChildSource(row.target,move).source!=="unresolved","all concrete third entries");
  const oldThird=new Set(base.report.third.roots.map(key)),newThird=thirdRoots.filter(x=>!oldThird.has(key(x)));
  assert(thirdRoots.length===6&&newThird.length===2
    &&new Set(newThird.map(key)).has("1,20,120")&&new Set(newThird.map(key)).has("1,100,120"),"exact third additions");
  const selectedFrontier=[[1,4,20],[1,4,100],[1,4,120]].map(x=>({x3:x,
    missing:board.filter(p=>!x.includes(p)&&!O3.includes(p)&&fourthSource([...x,p]).source==="unresolved")}));
  assert(selectedFrontier.map(r=>r.missing.length).join(",")==="118,118,117","remaining selected third gaps");
  const report={format:"endpoint20-prefix-reuse-v1",source_hashes:pins.hashes,
    generated_lines:109,generated_motions:192,O3_stabilizer:24,
    fifth:{domain:273819,baseline_complete:35083,added:0,complete:35083,unresolved:238736,new_roots:[]},
    fourth:{baseline_complete:38941,added:added.size,complete:fourthRoots.length,
      new_roots:[...added.values()].map(r=>r.target),new_legal_fifth_histories:fifthHistories,
      new_normal_fifth_bindings:normalBindings,new_exceptional_fifth_bindings:exceptionBindings,
      new_actual_O5_wins:0,new_exact_source_bindings:fifthHistories},
    third:{baseline_complete:4,added:newThird.length,complete:thirdRoots.length,roots:thirdRoots,
      new_roots:newThird,entries:thirdEntries,selected_frontier:selectedFrontier},
    nearest_frontier:base.report.nearest_frontier,maximum_ordinary_round:10,new_prefix_maximum_round:9,
    source_archives_replayed_here:false,complete_source_policies_are_explicit_premises:true,
    source_premises_bound_by_bytes:true,actual_game_policy_exported:false,
    lean_source_policy_bridge_proved:false,empty_board_solution_claimed:false};
  pins.recheck();
  return {report,fifthSource,fourthSource,fourthRoots,endpointFifthBinding,
    thirdSource,thirdChildSource,thirdRoots,thirdEntries};
}

module.exports={buildEndpoint20PrefixReuse};
if(require.main===module)console.log(JSON.stringify(buildEndpoint20PrefixReuse().report,null,2));
