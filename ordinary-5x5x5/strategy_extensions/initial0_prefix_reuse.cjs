/* Exact backward composition of the completed initially-owned-zero source.
 * Complete source policies are byte-bound premises; replay their gates
 * separately. This census checks actual ordinary timing and every binding.
 */
"use strict";
const fs=require("node:fs"),path=require("node:path"),crypto=require("node:crypto");
const {buildOuterPairPrefixReuse}=require("./outer_pair_prefix_reuse.cjs");

function buildInitial0PrefixReuse() {
  const assert=(ok,message)=>{if(!ok)throw new Error(message);};
  const sort=a=>a.sort((x,y)=>x-y),key=a=>sort([...a]).join(",");
  const digest=p=>crypto.createHash("sha256").update(fs.readFileSync(p)).digest("hex");
  const setHash=roots=>crypto.createHash("sha256").update(roots.map(key).sort().join("\n")).digest("hex");
  const caseDir=path.resolve(__dirname,"..");
  const sourceHashes={
    "strategy_extensions/outer_pair_prefix_reuse.cjs":"484cac649dd80a69db5c64eb5edd1a07cc509471670d92f8dfc8b9137e642563",
    "strategy_extensions/outer_pair_prefix_reuse.json":"0b589f67730c8960ed61803b866b412500fba0cc3a05cf5d852661944c7ad20a",
    "strategy_extensions/initial0_residual_reuse.json":"146aa06bfc9c29f95d52c6a63e47332d0669c43008c282edd5ff349548ed18cb",
    "strategy_extensions/initial0_square_reuse.json":"63b8f40749586614430eb2d4d38ec573bd74fffe0967effb78a136a463d4baae",
    "initial0_prefix/manifest.json":"70a7d0b5842f2665f9b58bba58fa0e07641b720c9e8bf06058634617e1fea969"
  };
  for(const [name,sha] of Object.entries(sourceHashes))
    assert(digest(path.join(caseDir,name))===sha,"source bytes: "+name);
  const manifest=JSON.parse(fs.readFileSync(path.join(caseDir,"initial0_prefix/manifest.json"),"utf8"));
  for(const [name,meta] of Object.entries(manifest.files)) {
    assert(!name.includes("/")&&!name.includes("..")&&!name.includes("\\"),"package file path");
    const p=path.join(caseDir,"initial0_prefix",name);
    assert(fs.statSync(p).size===meta.bytes&&digest(p)===meta.sha256,"package bytes: "+name);
  }
  for(const [name,meta] of Object.entries(manifest.premises)) {
    assert(!name.includes("..")&&!name.includes("\\")&&!path.isAbsolute(name),"dependency path");
    const p=path.join(caseDir,name);
    assert(fs.statSync(p).size===meta.bytes&&digest(p)===meta.sha256,"dependency bytes: "+name);
  }
  assert(manifest.format==="initial0-prefix-v1"&&manifest.complete===true
    &&manifest.initial_roots===6783&&manifest.maximum_round===10
    &&key(manifest.source.base_x)==="19,24,120,124"
    &&key(manifest.source.base_o)==="0,4,33,62,91,100"
    &&manifest.source.degree===3&&manifest.source.total===246905
    &&manifest.source.winning_exclusions===3,"exact complete initially-owned-zero premise");
  const base=buildOuterPairPrefixReuse();
  const previous=JSON.parse(fs.readFileSync(path.join(__dirname,"outer_pair_prefix_reuse.json"),"utf8"));
  const regressions=["initial0_residual_reuse.json","initial0_square_reuse.json"].map(name=>
    JSON.parse(fs.readFileSync(path.join(__dirname,name),"utf8")));
  assert(base.report.fifth.complete===34867&&base.report.fourth.complete===38503
    &&setHash(base.fourthRoots)===previous.fourth.exact_set_sha256,"previous complete source union");
  const board=Array.from({length:125},(_,p)=>p),A=[1,120],K=[4,33,62,91],O3=[33,62,91];
  const lineMap=new Map();
  for(let a=0;a<125;a++)for(let b=a+1;b<125;b++) {
    const u=[Math.floor(a/25),Math.floor(a/5)%5,a%5],v=[Math.floor(b/25),Math.floor(b/5)%5,b%5];
    const d=v.map((p,i)=>p-u[i]);if(d.some(p=>![-4,0,4].includes(p)))continue;
    const line=sort(Array.from({length:5},(_,t)=>25*(u[0]+t*d[0]/4)+5*(u[1]+t*d[1]/4)+u[2]+t*d[2]/4));
    lineMap.set(key(line),line);
  }
  const lines=[...lineMap.values()];assert(lines.length===109,"fresh lines");
  const quiet=(x,o)=>lines.every(l=>l.some(p=>o.includes(p))||l.filter(p=>x.includes(p)).length<4);
  const perms=a=>a.length?a.flatMap((p,i)=>perms(a.filter((_,j)=>j!==i)).map(r=>[p,...r])):[[]];
  const motions=new Map();
  for(const rank of perms([0,1,2,3,4]).filter(r=>r.every((p,i)=>r[4-i]===4-p)))
    for(const axes of perms([0,1,2]))for(let bits=0;bits<8;bits++) {
      const mapping=board.map(p=>{const c=[Math.floor(p/25),Math.floor(p/5)%5,p%5];
        const q=axes.map((a,j)=>(bits>>j)&1?4-rank[c[a]]:rank[c[a]]);return 25*q[0]+5*q[1]+q[2];});
      if(!motions.has(mapping.join(",")))motions.set(mapping.join(","),{rank,axes,bits,mapping});
    }
  assert(motions.size===192,"generated motions");
  for(const m of motions.values()) {
    assert(new Set(m.mapping).size===125&&lines.every(l=>lineMap.has(key(l.map(p=>m.mapping[p])))),"line-preserving bijection");
    m.inverse=[];m.mapping.forEach((p,i)=>{m.inverse[p]=i;});
  }
  const stabK=[...motions.values()].filter(m=>key(K.map(p=>m.mapping[p]))===key(K));
  const stabO3=[...motions.values()].filter(m=>key(O3.map(p=>m.mapping[p]))===key(O3));
  assert(stabK.length===12&&stabO3.length===24,"exact stabilizers");
  const free=board.filter(p=>![0,1,120,124,...K].includes(p)),canonical=[];
  for(let i=0;i<free.length;i++)for(let j=i+1;j<free.length;j++) {
    const x=sort([0,1,120,free[i],free[j]]);if(quiet(x,K))canonical.push(x);
  }
  assert(canonical.length===6783,"safe canonical fifth roots");
  const small=new Set([[0,1,20,24,120],[0,1,20,100,120],[0,1,100,104,120]].map(key));
  function canonicalReply(x) {
    if(!x.includes(24)&&!x.includes(100))return 24;
    if(!x.includes(20)&&!x.includes(104))return 104;
    if(key(x)==="0,1,24,104,120")return 124;
    assert(small.has(key(x)),"exact exceptional source root");return 60;
  }
  const sourceImages=new Map(),added=new Map();
  for(const source of canonical)for(const m of stabK) {
    const target=sort(source.map(p=>m.mapping[p]));if(!A.every(p=>target.includes(p)))continue;
    assert(!target.some(p=>K.includes(p))&&quiet(target,K),"safe source image");
    const entry={target,source:"initial0_prefix",source_x5:source,mapping:m.mapping,inverse:m.inverse,
      first_reply:m.mapping[canonicalReply(source)],maximum_round:10};
    assert(!target.includes(entry.first_reply)&&!K.includes(entry.first_reply),"actual O5 legality");
    sourceImages.set(key(target),entry);
    if(base.fifthSource(target).source==="unresolved")added.set(key(target),entry);
  }
  assert(sourceImages.size===7241&&added.size===6954,"retained source images and new fifth roots");
  function fifthSource(points) {
    assert(Array.isArray(points)&&points.length===5&&new Set(points).size===5
      &&points.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&A.every(p=>points.includes(p))
      &&!points.some(p=>K.includes(p)),"fifth domain");
    return added.get(key(points))||base.fifthSource(points);
  }
  const variables=board.filter(p=>!A.includes(p)&&!K.includes(p)),closed=new Map();let domain=0;
  for(let i=0;i<variables.length;i++)for(let j=i+1;j<variables.length;j++)for(let k=j+1;k<variables.length;k++) {
    const x=sort([...A,variables[i],variables[j],variables[k]]);domain++;
    if(fifthSource(x).source!=="unresolved")closed.set(key(x),x);
  }
  assert(domain===273819&&closed.size===41821,"complete fifth union");
  assert(setHash([...closed.values()])==="fdb64936f6b39fbdda4df16cffc217cbed4555d1d0017e6a19b1f28a619a45bf","independent fifth census");
  // Concurrent public contributions are checked as claimed sets, without
  // importing their policies: this complete source proves every claim again.
  const priorAddedFifth=new Set();let previousFifthCount=34867,previousFourthCount=38503;
  for(const r of regressions) {
    assert(r.fifth.baseline_complete===previousFifthCount&&r.fourth.baseline_complete===previousFourthCount,
      "consecutive public regression baselines");
    assert(r.fifth.new_roots.length===r.fifth.added&&r.fourth.new_roots.length===r.fourth.added,
      "public regression list lengths");
    for(const x of r.fifth.new_roots) {
      const id=key(x);assert(added.has(id)&&!priorAddedFifth.has(id),"independently retained public fifth root");
      priorAddedFifth.add(id);
    }
    previousFifthCount+=r.fifth.added;previousFourthCount+=r.fourth.added;
    assert(r.fifth.complete===previousFifthCount&&r.fourth.complete===previousFourthCount,"public regression totals");
  }
  assert(priorAddedFifth.size===216&&previousFifthCount===35083&&previousFourthCount===38941,
    "current published baseline");
  const quietBothFree=[...closed.values()].filter(x=>!x.includes(0)&&!x.includes(124)&&quiet(x,K)).length;
  const extraCounts=new Map();
  for(const x of closed.values())for(const p of x.filter(p=>!A.includes(p)))extraCounts.set(p,(extraCounts.get(p)||0)+1);
  const fullyCoveredExtraCells=sort([...extraCounts].filter(([,n])=>n===6903).map(([p])=>p));
  assert(quietBothFree===28106&&key(fullyCoveredExtraCells)==="0,20,37,57,100,124","independent complete fixed-cell families");
  const counts=new Map(),counter=new Map(),excluded=[];
  for(const x of closed.values()) {
    const parent=x.filter(p=>p!==120);if(quiet(parent,K))counter.set(key(parent),parent);else excluded.push(parent);
    for(const p of x.filter(p=>!A.includes(p))) {const r=x.filter(q=>q!==p),id=key(r),row=counts.get(id)||{x:r,count:0};row.count++;counts.set(id,row);}
  }
  const allChild=[...counts.values()].filter(r=>r.count===117).map(r=>r.x);
  const expectedExcluded=[[1,6,11,16,21],[1,26,51,76,101]].flatMap(l=>l.filter(p=>p!==1).map(p=>l.filter(q=>q!==p)));
  assert(counter.size===41813&&allChild.length===712&&JSON.stringify(excluded.map(key).sort())===JSON.stringify(expectedExcluded.map(key).sort()),"regular fourth census and exact exclusions");
  for(const x of allChild) {
    assert(quiet(x,K),"safe all-child parent");
    for(const p of board.filter(p=>!x.includes(p)&&!K.includes(p)))assert(closed.has(key([...x,p])),"all117 legal fifth children");
  }
  const regular=[...counter.values(),...allChild],identity=stabO3.findIndex(m=>m.mapping.every((p,i)=>p===i));
  assert(regular.length===42525&&identity>=0,"regular family and identity");
  const selected=new Map(regular.map(x=>[key(x),{x,source:x,motion:identity,reply:4}]));
  for(let i=0;i<stabO3.length;i++)for(const source of regular) {
    const m=stabO3[i],x=sort(source.map(p=>m.mapping[p]));if(!x.includes(1)||selected.has(key(x)))continue;
    selected.set(key(x),{x,source,motion:i,reply:m.mapping[4]});
  }
  const fourthRoots=[...selected.values()].map(r=>r.x),oldKeys=new Set(base.fourthRoots.map(key));
  assert(selected.size===45124&&base.fourthRoots.every(x=>selected.has(key(x))),"complete fourth extension");
  assert(setHash(fourthRoots)==="c22118dc62d087a9d7cf3d6d2dc72b64f7edd39d0e26b49281c6831dfa185110","independent fourth census");
  for(const r of regressions)for(const x of r.fourth.new_roots) {
    const id=key(x);assert(selected.has(id)&&!oldKeys.has(id),"independently retained public fourth root");
    oldKeys.add(id);
  }
  assert(oldKeys.size===38941,"complete previous physical fourth domain");
  function fourthSource(points) {
    assert(Array.isArray(points)&&points.length===4&&new Set(points).size===4&&points.includes(1)
      &&points.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&!points.some(p=>O3.includes(p)),"fourth domain");
    const r=selected.get(key(points));if(!r)return {target:sort([...points]),source:"unresolved"};
    const m=stabO3[r.motion];return {target:r.x,source:"initial0_prefix_reuse",reply:r.reply,source_x4:r.source,mapping:m.mapping,inverse:m.inverse};
  }
  function fifthContinuation(x4,p) {
    const r=fourthSource(x4);assert(r.source!=="unresolved","complete fourth source required");
    const o4=[...O3,r.reply];assert(Number.isInteger(p)&&p>=0&&p<125&&!x4.includes(p)&&!o4.includes(p),"legal actual X5");
    const virtual=r.inverse[p],x5=sort([...x4,p]);
    if(!r.source_x4.includes(120)&&virtual!==120)return {kind:"OWIN",reply:r.mapping[120],x5,o5:sort([...o4,r.mapping[120]])};
    const child=sort([...r.source_x4,virtual]),entry=fifthSource(child);assert(entry.source!=="unresolved","complete fifth source required");
    return {kind:"source",x5,o4:sort(o4),source_x5:child,mapping:r.mapping,inverse:r.inverse,continuation:entry};
  }
  let histories=0,wins=0,bindings=0;
  for(const r of selected.values()) {
    const m=stabO3[r.motion],o4=[...O3,r.reply],occupied=new Set([...r.x,...o4]);
    assert(!r.x.includes(r.reply)&&!r.x.some(p=>O3.includes(p))&&quiet(r.x,o4),"actual O4 legality and X5 safety");
    assert(key(r.source.map(p=>m.mapping[p]))===key(r.x)&&key(K.map(p=>m.mapping[p]))===key(o4),"exact source fourth position");
    let n=0;
    for(const p of board) {
      if(occupied.has(p))continue;n++;histories++;
      const virtual=m.inverse[p];
      if(!r.source.includes(120)&&virtual!==120) {
        const q=m.mapping[120];assert(!occupied.has(q)&&q!==p&&lineMap.has(key([...o4,q])),"actual O5 winning line");wins++;
      } else {
        const child=sort([...r.source,virtual]);assert(fifthSource(child).source!=="unresolved"
          &&key(child.map(q=>m.mapping[q]))===key([...r.x,p]),"exact completed fifth entry");bindings++;
        const actual=fifthContinuation(r.x,p);assert(actual.kind==="source"&&key(actual.source_x5)===key(child),"source selector interface");
      }
    }
    assert(n===117,"all actual fifth choices");
    if(!r.source.includes(120)) {
      const p=board.find(p=>!occupied.has(p)&&p!==m.mapping[120]);
      const actual=fifthContinuation(r.x,p);assert(actual.kind==="OWIN"&&lineMap.has(key(actual.o5)),"winning selector interface");
    }
  }
  assert(histories===selected.size*117&&wins+bindings===histories,"complete fifth partition");
  const thirdCounts=new Map();
  for(const x of fourthRoots)for(const p of x.filter(p=>p!==1)) {const id=key(x.filter(q=>q!==p));thirdCounts.set(id,(thirdCounts.get(id)||0)+1);}
  const third=[...thirdCounts].filter(([id,n])=>n===119).map(([id])=>id.split(",").map(Number));
  const expectedThird=[[0,1,45],[1,20,45],[0,1,95],[1,20,95],[1,57,95],[0,1,105],[1,100,105],[0,1,115],[1,37,115],[1,100,115],[0,1,121],[1,37,121],[1,57,121],[0,1,123],[1,121,124],[1,123,124]];
  assert(JSON.stringify(third.map(key).sort())===JSON.stringify(expectedThird.map(key).sort()),"independent sixteen third roots");
  assert(previous.third.roots.every(x=>third.some(y=>key(x)===key(y))),"old third roots retained");
  assert(regressions.every(r=>r.third.roots.every(x=>third.some(y=>key(x)===key(y)))),"concurrent third roots retained");
  function thirdSource(points) {
    assert(Array.isArray(points)&&points.length===3&&new Set(points).size===3&&points.includes(1)
      &&points.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&!points.some(p=>[33,62].includes(p)),"third domain");
    if(!third.some(x=>key(x)===key(points)))return {target:sort([...points]),source:"unresolved"};
    return {target:sort([...points]),reply:91,source:"initial0_prefix_reuse",
      children:board.filter(p=>!points.includes(p)&&!O3.includes(p)).map(p=>({X4:p,...fourthSource([...points,p])}))};
  }
  let thirdBindings=0;
  for(const x of third)for(const child of thirdSource(x).children){assert(child.source!=="unresolved","complete third child");thirdBindings++;}
  assert(thirdBindings===1904,"all sixteen third bindings");
  const oneGaps=[],twoGaps=[];
  for(const {x,count} of counts.values())if(count>=115&&count<117) {
    const missing=board.filter(p=>!x.includes(p)&&!K.includes(p)&&!closed.has(key([...x,p])));
    assert(missing.length===117-count,"exact child complement");(count===116?oneGaps:twoGaps).push({x4:x,missing});
  }
  assert(oneGaps.length===0&&twoGaps.length===0,"no one- or two-child regular fourth gaps");
  const report={format:"initial0-prefix-reuse-v1",baseline_commit:"1f783844a8ead0816718dc000be38746339e7ac0",
    construction_baseline_commit:"acf53f0b81e551d2efb6ea4a561f26ed446fe639",source_hashes:sourceHashes,
    concurrent_public_claims_independently_retained:{fifth:216,fourth:438,policies_imported:false},
    generated_lines:109,generated_motions:192,K_stabilizer:12,O3_stabilizer:24,
    fifth:{domain,baseline_complete:35083,canonical_source_roots:6783,retained_source_images:7241,
      construction_added:6954,added:6738,complete:closed.size,unresolved:domain-closed.size,exact_set_sha256:setHash([...closed.values()]),
      complete_quiet_with_both_setup_corners_free:quietBothFree,fully_covered_additional_cells:fullyCoveredExtraCells,
      new_roots:[...added.keys()].filter(k=>!priorAddedFifth.has(k)).map(k=>k.split(",").map(Number))},
    fourth:{regular_reply4:regular.length,regular_with120:allChild.length,regular_without120:counter.size,
      baseline_complete:38941,construction_added:6621,added:6183,complete:selected.size,legal_fifth_histories:histories,
      actual_O5_wins:wins,exact_fifth_source_entries:bindings,exact_set_sha256:setHash(fourthRoots),
      new_roots:fourthRoots.filter(x=>!oldKeys.has(key(x)))},
    third:{complete:third.length,roots:third,actual_X4_bindings:thirdBindings},
    nearest_frontier:{one_missing_child:0,two_missing_children:0,roots:oneGaps},maximum_ordinary_round:10,
    source_archives_replayed_here:false,complete_source_policies_are_explicit_premises:true,
    lean_source_policy_bridge_proved:false,empty_board_solution_claimed:false};
  for(const [name,sha] of Object.entries(sourceHashes))assert(digest(path.join(caseDir,name))===sha,"source changed during census");
  return {report,fifthSource,fourthRoots,fourthSource,fifthContinuation,thirdSource};
}
module.exports={buildInitial0PrefixReuse};
if(require.main===module)console.log(JSON.stringify(buildInitial0PrefixReuse().report,null,2));
