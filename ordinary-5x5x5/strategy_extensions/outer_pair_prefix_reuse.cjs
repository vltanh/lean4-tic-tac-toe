/* Exact backward composition of the completed initial0 outer-pair source.
 * Complete source policies are byte-bound premises; replay their gates
 * separately. This census checks actual ordinary timing and every binding.
 */
"use strict";
const fs=require("node:fs"),path=require("node:path"),crypto=require("node:crypto");
const {buildCornerPrefixReuse}=require("./corner_prefix_reuse.cjs");

function buildOuterPairPrefixReuse() {
  const assert=(ok,message)=>{if(!ok)throw new Error(message);};
  const sort=a=>a.sort((x,y)=>x-y),key=a=>sort([...a]).join(",");
  const digest=p=>crypto.createHash("sha256").update(fs.readFileSync(p)).digest("hex");
  const setHash=roots=>crypto.createHash("sha256").update(roots.map(key).sort().join("\n")).digest("hex");
  const caseDir=path.resolve(__dirname,"..");
  const sourceHashes={
    "strategy_extensions/corner_prefix_reuse.cjs":"6c5581d72f980c3813bf41c60362be3fd24461084ce21d51d8bf01e071708463",
    "strategy_extensions/corner_prefix_reuse.json":"ebf2c9f124fbc1531d7329859657d4872e04c0df1987f7ca5601a5b6bc137253",
    "initial0_outer_pair/manifest.json":"03bbc9e702aedbee5a71ccda1e77b5a5d0c8c204bcfc28b5f24351dc3656660c"
  };
  for(const [name,sha] of Object.entries(sourceHashes))
    assert(digest(path.join(caseDir,name))===sha,"source bytes: "+name);
  const manifest=JSON.parse(fs.readFileSync(path.join(caseDir,"initial0_outer_pair/manifest.json"),"utf8"));
  for(const [name,meta] of Object.entries(manifest.files)) {
    assert(!name.includes("/")&&!name.includes("..")&&!name.includes("\\"),"package file path");
    const p=path.join(caseDir,"initial0_outer_pair",name);
    assert(fs.statSync(p).size===meta.bytes&&digest(p)===meta.sha256,"package bytes: "+name);
  }
  for(const [name,meta] of Object.entries(manifest.dependencies)) {
    assert(!name.includes("..")&&!name.includes("\\")&&!path.isAbsolute(name),"dependency path");
    const p=path.join(caseDir,name);
    assert(fs.statSync(p).size===meta.bytes&&digest(p)===meta.sha256,"dependency bytes: "+name);
  }
  const theorem=manifest.theorem;
  assert(manifest.complete===true&&theorem.x_count===5
    &&key(theorem.canonical_initial_base)==="1,20,104,120"
    &&key(theorem.o4)==="4,33,62,91"&&key(theorem.excluded_fifth_cells)==="0,24,124"
    &&theorem.canonical_roots===114&&theorem.physical_roots===228
    &&JSON.stringify(theorem.orientations)==='["identity","XY"]'
    &&theorem.maximum_round===10,"exact complete outer-pair premise");
  const base=buildCornerPrefixReuse();
  const previous=JSON.parse(fs.readFileSync(path.join(__dirname,"corner_prefix_reuse.json"),"utf8"));
  assert(base.report.fifth.complete===34653&&base.report.fourth.complete===38293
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
  const canonical=board.filter(p=>![1,20,104,120,...K,0,24,124].includes(p)).map(p=>sort([1,20,104,120,p]));
  assert(canonical.length===114&&canonical.every(x=>quiet(x,K)),"safe canonical fifth roots");
  const sourceImages=new Map(),added=new Map();
  for(const source of canonical)for(const m of stabK) {
    const target=sort(source.map(p=>m.mapping[p]));if(!A.every(p=>target.includes(p)))continue;
    assert(!target.some(p=>K.includes(p))&&quiet(target,K),"safe source image");
    const entry={target,source:"initial0_outer_pair",source_x5:source,mapping:m.mapping,inverse:m.inverse,
      first_reply:m.mapping[0],maximum_round:10};
    assert(!target.includes(entry.first_reply)&&!K.includes(entry.first_reply),"actual O5 legality");
    sourceImages.set(key(target),entry);
    if(base.fifthSource(target).source==="unresolved")added.set(key(target),entry);
  }
  assert(sourceImages.size===232&&added.size===214,"retained source images and new fifth roots");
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
  assert(domain===273819&&closed.size===34867,"complete fifth union");
  assert(setHash([...closed.values()])==="368bf998e521ed03c91c37ff8430239468189509d20af9d5aeb2019d2de497df","independent fifth census");
  const counts=new Map(),counter=new Map(),excluded=[];
  for(const x of closed.values()) {
    const parent=x.filter(p=>p!==120);if(quiet(parent,K))counter.set(key(parent),parent);else excluded.push(parent);
    for(const p of x.filter(p=>!A.includes(p))) {const r=x.filter(q=>q!==p),id=key(r),row=counts.get(id)||{x:r,count:0};row.count++;counts.set(id,row);}
  }
  const allChild=[...counts.values()].filter(r=>r.count===117).map(r=>r.x);
  const expectedExcluded=[[1,6,11,16,21],[1,26,51,76,101]].flatMap(l=>l.filter(p=>p!==1).map(p=>l.filter(q=>q!==p)));
  assert(counter.size===34859&&allChild.length===377&&JSON.stringify(excluded.map(key).sort())===JSON.stringify(expectedExcluded.map(key).sort()),"regular fourth census and exact exclusions");
  for(const x of allChild) {
    assert(quiet(x,K),"safe all-child parent");
    for(const p of board.filter(p=>!x.includes(p)&&!K.includes(p)))assert(closed.has(key([...x,p])),"all117 legal fifth children");
  }
  const regular=[...counter.values(),...allChild],identity=stabO3.findIndex(m=>m.mapping.every((p,i)=>p===i));
  assert(regular.length===35236&&identity>=0,"regular family and identity");
  const selected=new Map(regular.map(x=>[key(x),{x,source:x,motion:identity,reply:4}]));
  for(let i=0;i<stabO3.length;i++)for(const source of regular) {
    const m=stabO3[i],x=sort(source.map(p=>m.mapping[p]));if(!x.includes(1)||selected.has(key(x)))continue;
    selected.set(key(x),{x,source,motion:i,reply:m.mapping[4]});
  }
  const fourthRoots=[...selected.values()].map(r=>r.x),oldKeys=new Set(base.fourthRoots.map(key));
  assert(selected.size===38503&&base.fourthRoots.every(x=>selected.has(key(x))),"complete fourth extension");
  assert(setHash(fourthRoots)==="6bec7ea8919fa3ec779234d5a75de976126df20dbd68e88cd5644973da22ef15","independent fourth census");
  function fourthSource(points) {
    assert(Array.isArray(points)&&points.length===4&&new Set(points).size===4&&points.includes(1)
      &&points.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&!points.some(p=>O3.includes(p)),"fourth domain");
    const r=selected.get(key(points));if(!r)return {target:sort([...points]),source:"unresolved"};
    const m=stabO3[r.motion];return {target:r.x,source:"outer_pair_prefix_reuse",reply:r.reply,source_x4:r.source,mapping:m.mapping,inverse:m.inverse};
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
  assert(JSON.stringify(third.map(key).sort())===JSON.stringify(previous.third.roots.map(key).sort()),"same four third roots");
  function thirdSource(points) {
    assert(Array.isArray(points)&&points.length===3&&new Set(points).size===3&&points.includes(1)
      &&points.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&!points.some(p=>[33,62].includes(p)),"third domain");
    if(!third.some(x=>key(x)===key(points)))return {target:sort([...points]),source:"unresolved"};
    return {target:sort([...points]),reply:91,source:"outer_pair_prefix_reuse",
      children:board.filter(p=>!points.includes(p)&&!O3.includes(p)).map(p=>({X4:p,...fourthSource([...points,p])}))};
  }
  let thirdBindings=0;
  for(const x of third)for(const child of thirdSource(x).children){assert(child.source!=="unresolved","complete third child");thirdBindings++;}
  assert(thirdBindings===476,"third bindings");
  const oneGaps=[],twoGaps=[];
  for(const {x,count} of counts.values())if(count>=115&&count<117) {
    const missing=board.filter(p=>!x.includes(p)&&!K.includes(p)&&!closed.has(key([...x,p])));
    assert(missing.length===117-count,"exact child complement");(count===116?oneGaps:twoGaps).push({x4:x,missing});
  }
  assert(oneGaps.length===216&&oneGaps.every(r=>key(r.missing)==="0")&&twoGaps.length===0,"nearest frontier");
  const report={format:"outer-pair-prefix-reuse-v1",baseline_commit:"d7ffb15869dc871ac5da69362d9767487725e959",source_hashes:sourceHashes,
    generated_lines:109,generated_motions:192,K_stabilizer:12,O3_stabilizer:24,
    fifth:{domain,baseline_complete:34653,canonical_source_roots:114,physical_source_roots:228,retained_source_images:232,
      added:214,complete:closed.size,unresolved:domain-closed.size,exact_set_sha256:setHash([...closed.values()]),
      new_roots:[...added.keys()].map(k=>k.split(",").map(Number))},
    fourth:{regular_reply4:regular.length,regular_with120:allChild.length,regular_without120:counter.size,
      baseline_complete:38293,added:210,complete:selected.size,legal_fifth_histories:histories,
      actual_O5_wins:wins,exact_fifth_source_entries:bindings,exact_set_sha256:setHash(fourthRoots),
      new_roots:fourthRoots.filter(x=>!oldKeys.has(key(x)))},
    third:{complete:third.length,roots:third,actual_X4_bindings:thirdBindings},
    nearest_frontier:{one_missing_child:216,two_missing_children:0,roots:oneGaps},maximum_ordinary_round:10,
    source_archives_replayed_here:false,complete_source_policies_are_explicit_premises:true,
    lean_source_policy_bridge_proved:false,empty_board_solution_claimed:false};
  for(const [name,sha] of Object.entries(sourceHashes))assert(digest(path.join(caseDir,name))===sha,"source changed during census");
  return {report,fifthSource,fourthRoots,fourthSource,fifthContinuation,thirdSource};
}
module.exports={buildOuterPairPrefixReuse};
if(require.main===module)console.log(JSON.stringify(buildOuterPairPrefixReuse().report,null,2));
