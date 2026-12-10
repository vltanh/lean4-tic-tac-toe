/* Compose the complete square-source prefix with the current opening selector. */
"use strict";
const fs=require("node:fs"),path=require("node:path"),crypto=require("node:crypto");
const {buildResidualPrefixReuse}=require("./initial0_residual_reuse.cjs");
const PINNED={
  "../four_round/verify.py": "08d0ae06d430af7c75d29b39a78379e920b67d8678399000d34b69effe0119a4",
  "../initial0_normal/README.md": "f4b86cb6426167b1a119b993892bac804b626bafb50ef44b88843d35ea308696",
  "../initial0_normal/data.part01": "719f45377ee985ab43219c932c7f209d07fd4bb813ed8cf913be401c0234370d",
  "../initial0_normal/data.part02": "076859e6774541bc7d88e377e5ff95fbef76ab73ea562f0d95e66463e909b6bd",
  "../initial0_normal/data.part03": "9b782fc065a7d62f8fef93a51bb3f74022c5da05b09e4ac54ab2a9f00bfb339f",
  "../initial0_normal/data.part04": "af82b4c85af46cb31f94dc8b236eb597b79f3df7406d181c48890dc582a66838",
  "../initial0_normal/data.part05": "fc2b743d0d6576b19bf2e156f242bb486ada3f8469332d8841a55651bf7b2bc8",
  "../initial0_normal/data.part06": "ee6ebf6002b7ba3043794cbc1c46bc729df90b9a564f4ae68ef771b515b99683",
  "../initial0_normal/data.part07": "051ca64bacc48c01a486d44019d8f2872a2998b3880f308abd87dffeed721f52",
  "../initial0_normal/data.part08": "164dab5261b0ea6ed35a7fad25abf296d83780e9eb0e4356fa7314147aeec3bb",
  "../initial0_normal/data.part09": "3abbb07692d823c531c90e305406a2c63a544a7c9062c7b0d4a27b292f1b136d",
  "../initial0_normal/domains.py": "b863db57445240fe290a0ddeb08f1d4d691a5b2bef98c2d292faa417267e848b",
  "../initial0_normal/manifest.json": "ed1af43df0c3807cc919c64e343635f4db9101f2c6ecd91e854dbe1d4a060a32",
  "../initial0_normal/round_bound.py": "581f256fc60c6a30583974d2085193165e1520d89bd99406207d25e7320076ec",
  "../initial0_normal/source_replay.json": "4b3bd0347a11d524b73a2311c5f5ff646552d7324f662041be2b519c0b663b59",
  "../initial0_normal/sources.py": "612158a9af3bd9489dc5d955891410f0944a0f4eb1fd23eaff4cc280d6a0b186",
  "../initial0_normal/strategy.py": "d732730042636ce4cc1c76dc8c023dff20e4eff042565a4cf9f37aefaf0f2c03",
  "../initial0_normal/verify.py": "571a0f6014b26ac0ace9e1c5155a5f8495e46af563ecde356139007be81010c0",
  "../three_round/verify.py": "395580c0c80ce5918a63f90ee990f8b359717214ac7159ec9d95862eb2519b78",
  "initial0_outer_forced.json": "05c4a187b3ae45fb301cd82f33f407ee356385ba66720b4c78ec4b1a53055830",
  "initial0_outer_forced.py": "1041d9aad6840c5618afe65b646d3a6d00b566fd877247fae6919f6efeeb98c3",
  "initial0_outer_forks.py": "5c7f501be1af6273ed66d6a0137361d91037b70a82efe71102a331a05867c156",
  "initial0_prefix_reduction.py": "66db9cf376e0771de63412a9d05503886cf9b5e29c8fbf90c78ef00886138cb4",
  "initial0_residual_reuse.cjs": "bd12341ad382f7b77929a9e96388a37afe97cc49a70501e4db2e63f97b7b8577",
  "initial0_residual_reuse.json": "146aa06bfc9c29f95d52c6a63e47332d0669c43008c282edd5ff349548ed18cb",
  "initial0_square_prefix_reduction.md": "54f14e1192fb4a1a0429389bf5f283d94647c62b35339fdcba655e6287246837",
  "initial0_square_prefix_reduction.py": "12a38487dbbe28461e258078e0ada427ce598f3e53f61bf0f97f95aafb3b8552",
  "initial0_square_source.json": "efcaf652ecd84f4222e8658b9f1d53be41e1856eb304174d3f71e8830472c68d",
  "initial0_square_source.md": "5e9dd9d9ade082dd2708147383553a5e0b67c70ac8e9d1e415af76fc609d5fca",
  "initial0_square_source.py": "e8ae108615e2ddf5de3fcfd6fd8773b615d4040e88d7a55bb7c2a6e48a968634",
  "initial0_square_source_replay.json": "8b921933ad4b99c1e00a789fc8f10bd32c475d91961abbde0b0fdfae00836363",
  "threat_closure_geometry.py": "565e80bd07caa405dded4d461b4c40d9489876f1f070d43b54e32eb533ca3cd4",
  "threat_closure_replay.py": "cdb120d67a1614db1d02182632e6460db3ac3f375c3021448131a10aba1195a2"
};


function buildSquarePrefixReuse() {
  const assert=(b,m)=>{if(!b)throw new Error(m);};
  const sort=a=>a.sort((a,b)=>a-b),key=a=>sort([...a]).join(",");
  const digest=p=>crypto.createHash("sha256").update(fs.readFileSync(p)).digest("hex");
  assert(Object.keys(PINNED).length>=8,"source pins must be finalized");
  for(const [p,sha] of Object.entries(PINNED))assert(digest(path.join(__dirname,p))===sha,"source bytes: "+p);
  const data=JSON.parse(fs.readFileSync(path.join(__dirname,"initial0_square_source.json"),"utf8"));
  assert(data.format==="initial0-square-source-v1"&&key(data.base_x)==="19,20,24,120,124"
    &&key(data.base_o)==="0,4,33,62,91,100","exact completed source premise");
  const base=buildResidualPrefixReuse(),board=Array.from({length:125},(_,i)=>i);
  assert(base.report.fifth.complete===34873&&base.report.fourth.complete===38515,"published baseline");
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
  const anchors=board.filter(p=>!data.base_x.includes(p)&&!data.base_o.includes(p));
  assert(anchors.length===114,"exact canonical square-prefix domain");
  for(const a of anchors) {
    assert(Number.isInteger(a)&&a>=0&&a<125&&!data.base_x.includes(a)&&!data.base_o.includes(a),"legal fixed anchor");
    const canonical=sort([19,20,24,120,a]);
    assert(canonical.length===5&&new Set(canonical).size===5&&quiet(canonical,K),"quiet canonical fifth root");
    const x=sort(canonical.map(G));seeds.set(key(x),x);const y=sort(x.map(XY));seeds.set(key(y),y);
  }
  assert(seeds.size===228,"exact physical square-prefix roots");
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
    added.set(key(target),{target,source:"initial0_square_prefix",source_root:x,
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
    newFourth.set(key(target),{target,reply,source:"initial0_square_reuse",source_x4:x,mapping:m.mapping,inverse:m.inverse});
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
  const near=new Map([...base.report.nearest_frontier.one,...base.report.nearest_frontier.two].map(r=>[key(r.x4),r.x4]));
  for(const [id,x] of affected)near.set(id,x);
  const one=[],two=[];
  for(const x of near.values()) {
    const missing=board.filter(p=>!x.includes(p)&&!K.includes(p)&&fifthSource([...x,p]).source==="unresolved");
    if(missing.length===1)one.push({x4:x,missing});if(missing.length===2)two.push({x4:x,missing});
  }
  const selectedThirdFrontier=[[1,20,120],[1,100,120]].map(x=>({x3:x,
    missing:board.filter(p=>!x.includes(p)&&!O3.includes(p)&&fourthSource([...x,p]).source==="unresolved")}));
  assert(selectedThirdFrontier.every(r=>key(r.missing)==="4"),"exact selected third-position gaps");
  const report={format:"initial0-square-reuse-v1",baseline_commit:"3da20adfcb5534bd829dd11351e5dea7a48173f9",source_hashes:PINNED,
    generated_lines:109,generated_motions:192,K_stabilizer:12,O3_stabilizer:24,
    fifth:{domain:273819,baseline_complete:34873,added:added.size,complete:34873+added.size,unresolved:273819-34873-added.size,new_roots:[...added.keys()].map(k=>k.split(",").map(Number))},
    fourth:{baseline_complete:38515,added:newFourth.size,complete:fourthRoots.length,new_roots:[...newFourth.values()].map(r=>r.target),new_legal_fifth_histories:histories,new_actual_O5_wins:wins,new_exact_source_bindings:bindings},
    third:{complete:third.size,roots:[...third.values()],selected_frontier:selectedThirdFrontier},nearest_frontier:{one_missing_child:one.length,two_missing_children:two.length,one,two},
    maximum_ordinary_round:10,source_archives_replayed_here:false,complete_source_policies_are_explicit_premises:true,
    lean_source_policy_bridge_proved:false,empty_board_solution_claimed:false};
  for(const [p,sha] of Object.entries(PINNED))assert(digest(path.join(__dirname,p))===sha,"source changed during census");
  return {report,fifthSource,fourthSource,fourthRoots};
}
module.exports={buildSquarePrefixReuse};
if(require.main===module)console.log(JSON.stringify(buildSquarePrefixReuse().report,null,2));
