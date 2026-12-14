/* Reuse independently checked residual-slice roots in the opening selector. */
"use strict";
const fs=require("node:fs"),path=require("node:path"),crypto=require("node:crypto");
const {buildOuterPairPrefixReuse}=require("./outer_pair_prefix_reuse.cjs");
const PINNED={
  "outer_pair_prefix_reuse.cjs": "484cac649dd80a69db5c64eb5edd1a07cc509471670d92f8dfc8b9137e642563",
  "outer_pair_prefix_reuse.json": "0b589f67730c8960ed61803b866b412500fba0cc3a05cf5d852661944c7ad20a",
  "initial0_residual_roots.py": "27a2db802005e3fc0875df6259ff56ba938468b0891cc2aa26448e88c51fd62d",
  "initial0_residual_roots.json": "65ade685c68a29bd2081f2c56878ec0f41d507d0052b10860a65358812697b40",
  "initial0_residual_roots.md": "31bde6303d42bd3a3092e82d3b5d3112c97707009a8f1a464d398b5c9365cc59"
};

function buildResidualPrefixReuse() {
  const assert=(b,m)=>{if(!b)throw new Error(m);};
  const sort=a=>a.sort((a,b)=>a-b),key=a=>sort([...a]).join(",");
  const digest=p=>crypto.createHash("sha256").update(fs.readFileSync(p)).digest("hex");
  assert(Object.keys(PINNED).length===5,"source pins must be finalized");
  for(const [p,sha] of Object.entries(PINNED))assert(digest(path.join(__dirname,p))===sha,"source bytes: "+p);
  const data=JSON.parse(fs.readFileSync(path.join(__dirname,"initial0_residual_roots.json"),"utf8"));
  assert(data.format==="initial0-residual-roots-v1"&&key(data.base_x)==="19,20,24,120,124"
    &&key(data.base_o)==="0,4,33,62,91,100","exact completed source premise");
  assert(Array.isArray(data.anchors)&&data.anchors.length&&new Set(data.anchors).size===data.anchors.length,"anchors");
  const base=buildOuterPairPrefixReuse(),board=Array.from({length:125},(_,i)=>i);
  assert(base.report.fifth.complete===34867&&base.report.fourth.complete===38503,"published baseline");
  const A=[1,120],K=[4,33,62,91],O3=[33,62,91],lineMap=new Map();
  for(let a=0;a<125;a++)for(let b=a+1;b<125;b++) {
    const u=[Math.floor(a/25),Math.floor(a/5)%5,a%5],v=[Math.floor(b/25),Math.floor(b/5)%5,b%5],d=v.map((p,i)=>p-u[i]);
    if(d.some(p=>![-4,0,4].includes(p)))continue;
    const l=sort(Array.from({length:5},(_,t)=>25*(u[0]+t*d[0]/4)+5*(u[1]+t*d[1]/4)+u[2]+t*d[2]/4));lineMap.set(key(l),l);
  }
  const lines=[...lineMap.values()];assert(lines.length===109,"winning lines");
  const quiet=(x,o)=>lines.every(l=>l.some(p=>o.includes(p))||l.filter(p=>x.includes(p)).length<4);
  const G=p=>25*Math.floor(p/25)+5*(4-p%5)+(4-Math.floor(p/5)%5);
  const XY=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5;
  const seeds=new Map();
  for(const a of data.anchors) {
    assert(Number.isInteger(a)&&a>=0&&a<125&&!data.base_x.includes(a)&&!data.base_o.includes(a),"legal fixed anchor");
    const canonical=sort([19,20,24,120,a]);
    assert(canonical.length===5&&new Set(canonical).size===5&&lines.every(l=>l.some(p=>K.includes(p))||l.filter(p=>canonical.includes(p)).length<=2),"two-mark setup bound");
    const x=sort(canonical.map(G));seeds.set(key(x),x);const y=sort(x.map(XY));seeds.set(key(y),y);
  }
  const perms=a=>a.length?a.flatMap((p,i)=>perms(a.filter((_,j)=>j!==i)).map(r=>[p,...r])):[[]],motions=new Map();
  for(const rank of perms([0,1,2,3,4]).filter(r=>r.every((p,i)=>r[4-i]===4-p)))
    for(const axes of perms([0,1,2]))for(let bits=0;bits<8;bits++) {
      const mapping=board.map(p=>{const c=[Math.floor(p/25),Math.floor(p/5)%5,p%5],q=axes.map((a,j)=>(bits>>j)&1?4-rank[c[a]]:rank[c[a]]);return 25*q[0]+5*q[1]+q[2];});
      if(!motions.has(mapping.join(",")))motions.set(mapping.join(","),{mapping});
    }
  assert(motions.size===192,"generated motions");
  for(const m of motions.values()) {
    assert(new Set(m.mapping).size===125&&lines.every(l=>lineMap.has(key(l.map(p=>m.mapping[p])))),"line-preserving motion");
    m.inverse=[];m.mapping.forEach((p,i)=>{m.inverse[p]=i;});
  }
  const stabK=[...motions.values()].filter(m=>key(K.map(p=>m.mapping[p]))===key(K));
  const stabO3=[...motions.values()].filter(m=>key(O3.map(p=>m.mapping[p]))===key(O3));
  assert(stabK.length===12&&stabO3.length===24,"stabilizers");
  const added=new Map();
  for(const x of seeds.values())for(const m of stabK) {
    const target=sort(x.map(p=>m.mapping[p]));if(!A.every(p=>target.includes(p)))continue;
    assert(quiet(target,K),"safe new fifth source");
    if(base.fifthSource(target).source!=="unresolved")continue;
    added.set(key(target),{target,source:"initial0_residual_roots",source_root:x,
      mapping:m.mapping,inverse:m.inverse,maximum_round:10});
  }
  function fifthSource(points) {return added.get(key(points))||base.fifthSource(points);}
  const regular=new Map(),affected=new Map();
  for(const {target:x} of added.values()) {
    const counter=x.filter(p=>p!==120);assert(quiet(counter,K),"safe fourth counter parent");
    regular.set(key(counter),counter);
    for(const p of x.filter(q=>!A.includes(q))) {
      const parent=x.filter(q=>q!==p);affected.set(key(parent),parent);
    }
  }
  for(const x of affected.values()) {
    const children=board.filter(p=>!x.includes(p)&&!K.includes(p));assert(children.length===117,"fourth child count");
    if(children.every(p=>fifthSource([...x,p]).source!=="unresolved")) {
      assert(quiet(x,K),"safe all-child parent");regular.set(key(x),x);
    }
  }
  const newFourth=new Map();
  for(const x of regular.values())for(const m of stabO3) {
    const target=sort(x.map(p=>m.mapping[p]));if(!target.includes(1))continue;
    const reply=m.mapping[4];assert(!target.includes(reply)&&!O3.includes(reply),"legal O4");
    assert(key(K.map(p=>m.mapping[p]))===key([...O3,reply])&&quiet(target,[...O3,reply]),"physical O4 state");
    if(base.fourthSource(target).source!=="unresolved")continue;
    newFourth.set(key(target),{target,reply,source:"initial0_residual_reuse",source_x4:x,mapping:m.mapping,inverse:m.inverse});
  }
  function fourthSource(points) {return newFourth.get(key(points))||base.fourthSource(points);}
  let histories=0,wins=0,bindings=0;
  for(const row of newFourth.values())for(const p of board.filter(p=>!row.target.includes(p)&&!O3.includes(p)&&p!==row.reply)) {
    histories++;const virtual=row.inverse[p],o4=[...O3,row.reply],hole=row.mapping[120];
    if(!row.source_x4.includes(120)&&virtual!==120) {
      assert(!row.target.includes(hole)&&p!==hole&&lineMap.has(key([...o4,hole])),"actual counter win");wins++;
    } else {
      const x=sort([...row.source_x4,virtual]);assert(fifthSource(x).source!=="unresolved","exact completed fifth handoff");bindings++;
      assert(key(x.map(p=>row.mapping[p]))===key([...row.target,p]),"physical fifth state");
    }
  }
  assert(histories===117*newFourth.size&&wins+bindings===histories,"complete new physical histories");
  const fourthRoots=[...base.fourthRoots,...[...newFourth.values()].map(r=>r.target)];
  assert(new Set(fourthRoots.map(key)).size===fourthRoots.length,"no fourth overlap");
  const third=new Map(base.report.third.roots.map(x=>[key(x),x])),thirdCandidates=new Map();
  for(const row of newFourth.values())for(const p of row.target.filter(q=>q!==1)) {const x=row.target.filter(q=>q!==p);thirdCandidates.set(key(x),x);}
  for(const x of thirdCandidates.values())if(board.filter(p=>!x.includes(p)&&!O3.includes(p)).every(p=>fourthSource([...x,p]).source!=="unresolved"))third.set(key(x),x);
  const near=new Map(base.report.nearest_frontier.roots.map(r=>[key(r.x4),r.x4]));
  for(const [id,x] of affected)near.set(id,x);
  const one=[],two=[];
  for(const x of near.values()) {
    const missing=board.filter(p=>!x.includes(p)&&!K.includes(p)&&fifthSource([...x,p]).source==="unresolved");
    if(missing.length===1)one.push({x4:x,missing});if(missing.length===2)two.push({x4:x,missing});
  }
  const report={format:"initial0-residual-reuse-v1",baseline_commit:"acf53f0b81e551d2efb6ea4a561f26ed446fe639",source_hashes:PINNED,
    generated_lines:109,generated_motions:192,K_stabilizer:12,O3_stabilizer:24,
    fifth:{domain:273819,baseline_complete:34867,added:added.size,complete:34867+added.size,unresolved:273819-34867-added.size,new_roots:[...added.keys()].map(k=>k.split(",").map(Number))},
    fourth:{baseline_complete:38503,added:newFourth.size,complete:fourthRoots.length,new_roots:[...newFourth.values()].map(r=>r.target),new_legal_fifth_histories:histories,new_actual_O5_wins:wins,new_exact_source_bindings:bindings},
    third:{complete:third.size,roots:[...third.values()]},nearest_frontier:{one_missing_child:one.length,two_missing_children:two.length,one,two},
    maximum_ordinary_round:10,source_archives_replayed_here:false,complete_source_policies_are_explicit_premises:true,
    lean_source_policy_bridge_proved:false,empty_board_solution_claimed:false};
  for(const [p,sha] of Object.entries(PINNED))assert(digest(path.join(__dirname,p))===sha,"source changed during census");
  return {report,fifthSource,fourthSource,fourthRoots};
}
module.exports={buildResidualPrefixReuse};
if(require.main===module)console.log(JSON.stringify(buildResidualPrefixReuse().report,null,2));
