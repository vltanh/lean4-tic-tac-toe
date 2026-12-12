/* Complete source composition after closing the four initial0 corner roots.
 * Source policies are explicit, byte-bound premises of this finite census.
 */
"use strict";
const fs=require("node:fs"),path=require("node:path"),crypto=require("node:crypto");
const {buildSevenPrefixReuse}=require("./main_prefix_seven.cjs");

function buildCornerPrefixReuse() {
  const assert=(b,m)=>{if(!b)throw new Error(m);};
  const sort=a=>a.sort((a,b)=>a-b),key=a=>sort([...a]).join(",");
  const digest=p=>crypto.createHash("sha256").update(fs.readFileSync(p)).digest("hex");
  const caseDir=path.resolve(__dirname,"..");
  const sourceHashes={
    "strategy_extensions/main_prefix_seven.cjs": "2eb20aa2cf5bb5a209c48e24ce8d4355eb75a1b3deee589623d8802f9dd08dd2",
    "strategy_extensions/main_prefix_seven.json": "98e62b985bea7d79a0a5aa6be1d20188e8bceb6e66c2e5a36900b9a0fc38e621",
    "strategy_extensions/opening_symmetry_reuse.cjs": "7444cd6db4a7316ea8fc78a391f0c9d63dc0067254eea4c04111d2f1babcf11b",
    "strategy_extensions/opening_symmetry_reuse.json": "2960d927fe4c82072413b899ea2600386cd36b5c63d11f86c623f618f9d6f0cc",
    "initial0_startup_small/manifest.json": "aee9a68f17235e7684a5c791902762fe783c608116388ba74a43eeec2265fa54",
    "initial0_startup_small/domains.py": "78d29bd81eee9ba094becf0f075becf36be153fa2db44ba2a2ced7cd2b482d24",
    "initial0_startup_small/strategy.py": "11807c922e13bf2142b82a1e153603fd0bc2f97e2217b59b73fb0f374a39fa9e",
    "initial0_startup_small/verify.py": "3b2e6c3b4d64021d73c63f83e3704b797d841b5483a890459db0788842d68dc2",
    "initial0_corner_roots/manifest.json": "3a9b87bd6d96faba42cd873e7436b486434e5a1dd4190ea9eca59151f13a1cb7"
};
  for(const [p,sha] of Object.entries(sourceHashes))
    assert(digest(path.join(caseDir,p))===sha,"source bytes: "+p);
  for(const pkg of ["initial0_startup_small","initial0_corner_roots"]) {
    const manifest=JSON.parse(fs.readFileSync(path.join(caseDir,pkg,"manifest.json"),"utf8"));
    for(const [name,meta] of Object.entries(manifest.files)) {
      assert(!name.includes("/")&&!name.includes("..")&&!name.includes("\\"),"package file path");
      const p=path.join(caseDir,pkg,name);
      assert(fs.statSync(p).size===meta.bytes&&digest(p)===meta.sha256,"package file: "+pkg+"/"+name);
    }
    for(const [name,meta] of Object.entries(manifest.dependencies||{})) {
      assert(!name.includes("..")&&!name.includes("\\")&&!path.isAbsolute(name),"dependency path");
      const p=path.join(caseDir,name);
      assert(fs.statSync(p).size===meta.bytes&&digest(p)===meta.sha256,"dependency file: "+name);
    }
  }
  const base=buildSevenPrefixReuse(),oldOpening=JSON.parse(fs.readFileSync(path.join(__dirname,"opening_symmetry_reuse.json"),"utf8"));
  assert(base.report.fifth.complete===34649&&base.report.fourth.complete===35014,"seven-prefix premise");
  const addedRoots=[[0,1,20,24,120],[0,1,20,100,120],[0,1,24,104,120],[0,1,100,104,120]];
  const startupKey="0,1,24,104,120",added=new Map(addedRoots.map(x=>[key(x),{
    target:x,source:key(x)===startupKey?"initial0_startup_small":"initial0_corner_roots",
    source_root:x,first_reply:key(x)===startupKey?124:60,maximum_round:8}]));
  const cornerManifest=JSON.parse(fs.readFileSync(path.join(caseDir,"initial0_corner_roots/manifest.json"),"utf8"));
  assert(cornerManifest.complete===true&&cornerManifest.theorem.maximum_handoff_round===8
    &&key(cornerManifest.theorem.o4)==="4,33,62,91"
    &&JSON.stringify(cornerManifest.theorem.x5_roots.map(key).sort())===JSON.stringify(addedRoots.filter(x=>key(x)!==startupKey).map(key).sort()),"exact new corner premise");
  const board=Array.from({length:125},(_,p)=>p),A=[1,120],K=[4,33,62,91],O3=[33,62,91];
  const lineMap=new Map();
  for(let a=0;a<125;a++)for(let b=a+1;b<125;b++) {
    const u=[Math.floor(a/25),Math.floor(a/5)%5,a%5],v=[Math.floor(b/25),Math.floor(b/5)%5,b%5],d=v.map((p,i)=>p-u[i]);
    if(d.some(p=>![-4,0,4].includes(p)))continue;
    const l=sort(Array.from({length:5},(_,t)=>25*(u[0]+t*d[0]/4)+5*(u[1]+t*d[1]/4)+u[2]+t*d[2]/4));lineMap.set(key(l),l);
  }
  const lines=[...lineMap.values()];assert(lines.length===109,"lines");
  const quiet=(x,o)=>lines.every(l=>l.some(p=>o.includes(p))||l.filter(p=>x.includes(p)).length<4);
  const perms=a=>a.length?a.flatMap((p,i)=>perms(a.filter((_,j)=>j!==i)).map(r=>[p,...r])):[[]],motions=new Map();
  for(const rank of perms([0,1,2,3,4]).filter(r=>r.every((p,i)=>r[4-i]===4-p)))
    for(const axes of perms([0,1,2]))for(let bits=0;bits<8;bits++) {
      const mapping=board.map(p=>{const c=[Math.floor(p/25),Math.floor(p/5)%5,p%5],q=axes.map((a,j)=>(bits>>j)&1?4-rank[c[a]]:rank[c[a]]);return 25*q[0]+5*q[1]+q[2];});
      if(!motions.has(mapping.join(",")))motions.set(mapping.join(","),{rank,axes,bits,mapping});
    }
  assert(motions.size===192,"generated motions");
  for(const m of motions.values()) {
    assert(new Set(m.mapping).size===125&&lines.every(l=>lineMap.has(key(l.map(p=>m.mapping[p])))),"line-preserving bijection");
    m.inverse=[];m.mapping.forEach((p,i)=>{m.inverse[p]=i;});
  }
  const stabK=[...motions.values()].filter(m=>key(K.map(p=>m.mapping[p]))===key(K));
  const stabO3=[...motions.values()].filter(m=>key(O3.map(p=>m.mapping[p]))===key(O3));
  assert(stabK.length===12&&stabO3.length===24,"stabilizers");
  const orbit=new Set();
  for(const x of addedRoots)for(const m of stabK) {
    const target=sort(x.map(p=>m.mapping[p]));if(!A.every(p=>target.includes(p)))continue;
    assert(added.has(key(target))&&quiet(target,K)&&base.fifthSource(target).source==="unresolved","new complete fifth orbit");orbit.add(key(target));
  }
  assert(orbit.size===4,"four retained new fifth roots");
  function fifthSource(points) {
    assert(Array.isArray(points)&&points.length===5&&new Set(points).size===5
      &&points.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&A.every(p=>points.includes(p))&&!points.some(p=>K.includes(p)),"fifth domain");
    return added.get(key(points))||base.fifthSource(points);
  }
  const variables=board.filter(p=>!A.includes(p)&&!K.includes(p)),closed=new Map();let fifthDomain=0;
  for(let i=0;i<variables.length;i++)for(let j=i+1;j<variables.length;j++)for(let k=j+1;k<variables.length;k++) {
    const x=sort([...A,variables[i],variables[j],variables[k]]);fifthDomain++;
    if(fifthSource(x).source!=="unresolved")closed.set(key(x),x);
  }
  assert(fifthDomain===273819&&closed.size===34653,"complete fifth union");
  const counts=new Map(),counter=new Map(),excluded=[];
  for(const x of closed.values()) {
    const p=x.filter(q=>q!==120);if(quiet(p,K))counter.set(key(p),p);else excluded.push(p);
    for(const q of x.filter(q=>!A.includes(q))) {const p=x.filter(r=>r!==q),id=key(p),row=counts.get(id)||{x:p,count:0};row.count++;counts.set(id,row);}
  }
  const allChild=[...counts.values()].filter(r=>r.count===117).map(r=>r.x);
  assert(counter.size===34645&&allChild.length===377&&excluded.length===8,"regular fourth census");
  const expectedExcluded=[[1,6,11,16,21],[1,26,51,76,101]].flatMap(l=>l.filter(p=>p!==1).map(p=>l.filter(q=>q!==p)));
  assert(JSON.stringify(excluded.map(key).sort())===JSON.stringify(expectedExcluded.map(key).sort()),"exact unsafe fourth parents");
  for(const x of allChild) {
    assert(quiet(x,K),"safe all-child parent");
    for(const p of board.filter(p=>!x.includes(p)&&!K.includes(p)))assert(closed.has(key([...x,p])),"all117 fifth children");
  }
  const regular=[...counter.values(),...allChild],regularKeys=new Set(regular.map(key));
  assert(regularKeys.size===35022&&base.fourthRoots.every(x=>regularKeys.has(key(x))),"regular extension");
  const identity=stabO3.findIndex(m=>m.mapping.every((p,i)=>p===i));assert(identity>=0,"identity");
  function transport(roots) {
    const selected=new Map(roots.map(x=>[key(x),{x,source:x,motion:identity,reply:4}]));
    for(let mi=0;mi<stabO3.length;mi++)for(const source of roots) {
      const m=stabO3[mi],x=sort(source.map(p=>m.mapping[p]));if(!x.includes(1)||selected.has(key(x)))continue;
      selected.set(key(x),{x,source,motion:mi,reply:m.mapping[4]});
    }
    return selected;
  }
  const oldTransport=transport(base.fourthRoots),selected=transport(regular);
  const setHash=roots=>crypto.createHash("sha256").update(roots.map(key).sort().join("\n")).digest("hex");
  assert(oldTransport.size===38285&&setHash([...oldTransport.values()].map(r=>r.x))===oldOpening.fourth.exact_set_sha256,"previous complete symmetry domain");
  assert(selected.size===38293&&[...oldTransport.keys()].every(k=>selected.has(k)),"full fourth union");
  const fourthRoots=[...selected.values()].map(r=>r.x),newFourth=fourthRoots.filter(x=>!oldTransport.has(key(x)));
  assert(newFourth.length===8,"eight new physical fourth roots");
  let histories=0,wins=0,bindings=0;
  for(const row of selected.values()) {
    const m=stabO3[row.motion],o=[...O3,row.reply],occupied=new Set([...row.x,...o]),hole=m.mapping[120];
    assert(!row.x.includes(row.reply)&&!row.x.some(p=>O3.includes(p))&&quiet(row.x,o),"actual O4 legality and X5 safety");
    assert(key(row.source.map(p=>m.mapping[p]))===key(row.x)&&key(K.map(p=>m.mapping[p]))===key(o),"exact source parent");
    let n=0;
    for(const p of board) {
      if(occupied.has(p))continue;n++;histories++;
      const virtual=m.inverse[p];
      if(!row.source.includes(120)&&virtual!==120) {
        assert(!occupied.has(hole)&&p!==hole&&lineMap.has(key([...o,hole])),"actual O5 win");wins++;
      } else {
        const child=sort([...row.source,virtual]);assert(fifthSource(child).source!=="unresolved"&&key(child.map(q=>m.mapping[q]))===key([...row.x,p]),"exact fifth source entry");bindings++;
      }
    }
    assert(n===117,"all physical fifth choices");
  }
  assert(histories===4480281&&wins===4395704&&bindings===84577,"physical fifth partition");
  function fourthSource(points) {
    assert(Array.isArray(points)&&points.length===4&&new Set(points).size===4&&points.includes(1)
      &&points.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&!points.some(p=>O3.includes(p)),"fourth domain");
    const row=selected.get(key(points));if(!row)return {target:sort([...points]),source:"unresolved"};
    const m=stabO3[row.motion];return {target:row.x,source:"corner_prefix_reuse",reply:row.reply,source_x4:row.source,mapping:m.mapping,inverse:m.inverse};
  }
  function fifthContinuation(x4,p) {
    const row=fourthSource(x4);assert(row.source!=="unresolved","complete fourth source required");
    const o4=[...O3,row.reply];assert(Number.isInteger(p)&&p>=0&&p<125&&!x4.includes(p)&&!o4.includes(p),"legal fifth move");
    const virtual=row.inverse[p],x5=sort([...x4,p]);
    if(!row.source_x4.includes(120)&&virtual!==120)return {kind:"OWIN",reply:row.mapping[120],x5,o5:sort([...o4,row.mapping[120]])};
    const child=sort([...row.source_x4,virtual]),entry=fifthSource(child);assert(entry.source!=="unresolved","complete fifth source required");
    return {kind:"source",x5,o4:sort(o4),source_x5:child,mapping:row.mapping,inverse:row.inverse,continuation:entry};
  }
  const thirdCounts=new Map();
  for(const x of fourthRoots)for(const p of x.filter(p=>p!==1)){const id=key(x.filter(q=>q!==p));thirdCounts.set(id,(thirdCounts.get(id)||0)+1);}
  const third=[...thirdCounts].filter(([k,n])=>n===119).map(([k])=>k.split(",").map(Number));
  assert(JSON.stringify(third.map(key).sort())===JSON.stringify(oldOpening.third.roots.map(key).sort()),"same four complete third roots");
  let thirdBindings=0;
  for(const x of third)for(const p of board.filter(p=>!x.includes(p)&&!O3.includes(p))) {
    assert(fourthSource([...x,p]).source!=="unresolved","complete third child");thirdBindings++;
  }
  assert(thirdBindings===476,"third bindings");
  const oneGaps=[],twoGaps=[];
  for(const {x,count} of counts.values())if(count>=115&&count<117) {
    const missing=board.filter(p=>!x.includes(p)&&!K.includes(p)&&!closed.has(key([...x,p])));
    assert(missing.length===117-count,"remaining child count");(count===116?oneGaps:twoGaps).push({x4:x,missing});
  }
  assert(oneGaps.length===0&&twoGaps.length===214,"nearest remaining frontier");
  for(const row of twoGaps)assert((row.x4.includes(20)&&key(row.missing)==="0,104")||(row.x4.includes(100)&&key(row.missing)==="0,24"),"two-gap families");
  const report={format:"corner-prefix-reuse-v1",baseline_commit:"b9d162cc8991e2645fc92217a48eb2468ac2dd0f",source_hashes:sourceHashes,
    generated_lines:109,generated_motions:192,K_stabilizer:12,O3_stabilizer:24,
    fifth:{domain:fifthDomain,baseline_complete:34649,added:4,complete:closed.size,unresolved:fifthDomain-closed.size,new_sources:[...added.values()]},
    fourth:{regular_reply4:regular.length,regular_with120:allChild.length,regular_without120:counter.size,baseline_transported:38285,added:8,complete:selected.size,
      legal_fifth_histories:histories,actual_O5_wins:wins,exact_fifth_source_entries:bindings,new_roots:newFourth,exact_set_sha256:setHash(fourthRoots)},
    third:{complete:third.length,roots:third,actual_X4_bindings:thirdBindings},
    nearest_frontier:{one_missing_child:0,two_missing_children:214,roots:twoGaps},maximum_ordinary_round:10,new_source_maximum_round:8,
    source_archives_replayed_here:false,complete_source_policies_are_explicit_premises:true,lean_source_policy_bridge_proved:false,empty_board_solution_claimed:false};
  for(const [p,sha] of Object.entries(sourceHashes))assert(digest(path.join(caseDir,p))===sha,"source changed during census");
  return {report,fifthSource,fourthRoots,fourthSource,fifthContinuation};
}
module.exports={buildCornerPrefixReuse};
if(require.main===module)console.log(JSON.stringify(buildCornerPrefixReuse().report,null,2));
