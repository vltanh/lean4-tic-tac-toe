/* Union of the complete initially-owned-zero and endpoint opening sources.
 * Source selection is separate from the Python ordinary-game policies.
 */
"use strict";
const fs=require("node:fs"),path=require("node:path"),crypto=require("node:crypto");
const {buildInitial0PrefixReuse}=require("./initial0_prefix_reuse.cjs");

function buildOpeningPrefixUnion() {
  const assert=(condition,message)=>{if(!condition)throw new Error(message);};
  const sort=a=>[...a].sort((a,b)=>a-b),key=a=>sort(a).join(",");
  const digest=p=>crypto.createHash("sha256").update(fs.readFileSync(path.join(__dirname,p))).digest("hex");
  const setHash=roots=>crypto.createHash("sha256").update(roots.map(key).sort().join("\n")).digest("hex");
  const pins={
    "initial0_prefix_reuse.cjs":"0218418c6027c409de5112d65b604aab371d93bd3618a0d3b4cfda0b598177d5",
    "initial0_prefix_reuse.json":"783a87459b67ae44e267e2b6a2384699c52946504298d85a5fcb186716f40345",
    "endpoint20_prefix_reuse.cjs":"4f39a8b06d4d6d81815131a36680f3b81bef7c04f71cbbbd7323555d80e93a9d",
    "endpoint20_prefix_reuse.json":"4be6ef24ed81dc3960921ba80b672f852b9c5c2bcad412bd2c263a2788cddfe4"
  };
  const endpointReport=JSON.parse(fs.readFileSync(path.join(__dirname,"endpoint20_prefix_reuse.json"),"utf8"));
  const recheck=()=>{
    for(const [name,sha] of Object.entries(pins))assert(digest(name)===sha,"source bytes: "+name);
    for(const [name,sha] of Object.entries(endpointReport.source_hashes))assert(digest(name)===sha,"endpoint premise bytes: "+name);
  };
  recheck();
  const initial=buildInitial0PrefixReuse();
  assert(initial.report.fifth.complete===41821&&initial.report.fourth.complete===45124
    &&initial.report.third.complete===16,"complete initial0 source union");
  assert(endpointReport.fifth.complete===35083&&endpointReport.fourth.complete===38943
    &&endpointReport.third.complete===6,"current public endpoint baseline");
  const board=Array.from({length:125},(_,p)=>p),O3=[33,62,91];
  const roots=new Map(initial.fourthRoots.map(x=>[key(x),x]));
  const endpointRoots=endpointReport.fourth.new_roots;
  assert(endpointRoots.length===2,"exact endpoint addition");
  const lineMap=new Map();
  for(let a=0;a<125;a++)for(let b=a+1;b<125;b++) {
    const u=[Math.floor(a/25),Math.floor(a/5)%5,a%5],v=[Math.floor(b/25),Math.floor(b/5)%5,b%5];
    const d=v.map((p,i)=>p-u[i]);if(d.some(p=>![-4,0,4].includes(p)))continue;
    const line=sort(Array.from({length:5},(_,t)=>25*(u[0]+t*d[0]/4)+5*(u[1]+t*d[1]/4)+u[2]+t*d[2]/4));
    lineMap.set(key(line),line);
  }
  const lines=[...lineMap.values()];assert(lines.length===109,"independent endpoint carriers");
  const won=x=>lines.some(l=>l.every(p=>x.includes(p)));
  const quiet=(x,o)=>lines.every(l=>l.some(p=>o.includes(p))||l.filter(p=>x.includes(p)).length<4);
  const endpointEntries=new Map();
  for(const mapping of [board,board.map(p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5)]) {
    const source=[1,4,20,120],target=sort(source.map(p=>mapping[p]));
    assert(new Set(mapping).size===125&&lines.every(l=>lineMap.has(key(l.map(p=>mapping[p]))))
      &&key(O3.map(p=>mapping[p]))===key(O3)&&mapping[0]===0,"endpoint line-preserving transport");
    assert(quiet(target,[0,...O3])&&!target.includes(0),"safe actual endpoint O4");
    const inverse=[];mapping.forEach((p,i)=>{inverse[p]=i;});
    endpointEntries.set(key(target),{source:"endpoint20_prefix",target,reply:0,source_x4:source,
      mapping,inverse,maximum_ordinary_round:9,policy_module:"endpoint20_prefix",initial_entry:"initial",advance_entry:"advance"});
  }
  function endpointFifthBinding(points,move) {
    const row=endpointEntries.get(key(points));assert(row,"complete endpoint required");
    assert(Number.isInteger(move)&&move>=0&&move<125&&!points.includes(move)&&![0,...O3].includes(move),"legal actual endpoint X5");
    const virtual=row.inverse[move],sourceX=sort([...row.source_x4,virtual]),target=sort([...points,move]);
    const exceptional=virtual===124,sourceReply=exceptional?24:124,reply=row.mapping[sourceReply];
    const sourceO=sort([0,...O3,sourceReply]),actualO=sort([0,...O3,reply]);
    assert(!won(target)&&!won(actualO)&&!target.includes(reply)&&![0,...O3].includes(reply),"safe actual endpoint O5");
    assert(key(sourceX.map(p=>row.mapping[p]))===key(target)&&key(sourceO.map(p=>row.mapping[p]))===key(actualO),"exact endpoint source state");
    return {kind:"source_binding",source:exceptional?"endpoint20_interception":"endpoint20_normal_prefix",
      target,o_before:[0,...O3],reply,o_after:actualO,source_x5:sourceX,source_o5:sourceO,
      mapping:row.mapping,inverse:row.inverse,policy_module:"endpoint20_prefix",advance_entry:"advance",
      maximum_ordinary_round:exceptional?9:8};
  }
  for(const x of endpointRoots) {
    assert(!roots.has(key(x))&&initial.fourthSource(x).source==="unresolved","distinct endpoint branch");
    const entry=endpointEntries.get(key(x));
    assert(entry.source==="endpoint20_prefix"&&entry.reply===0,"complete actual O4=0 source");
    roots.set(key(x),sort(x));
  }
  const fourthRoots=[...roots.values()];
  assert(fourthRoots.length===45126&&initial.report.fourth.baseline_complete===38941
    &&endpointRoots.every(x=>roots.has(key(x))),"all prior public roots retained");
  assert(setHash(fourthRoots)==="83887390bba1b203db82d49f6974e592cf9a7aa3e04ee7252fbe32fa6a6e9170","independent fourth set");
  const endpointKeys=new Set(endpointRoots.map(key));
  function fourthSource(points) {
    const previous=initial.fourthSource(points);
    return previous.source!=="unresolved"?previous:(endpointEntries.get(key(points))||previous);
  }
  function fifthContinuation(x4,move) {
    return endpointKeys.has(key(x4))?endpointFifthBinding(x4,move):initial.fifthContinuation(x4,move);
  }
  let extraFifthHistories=0;
  for(const x of endpointRoots)for(const move of board.filter(p=>!x.includes(p)&&![0,...O3].includes(p))) {
    const entry=fifthContinuation(x,move);
    assert(entry.kind==="source_binding"&&entry.maximum_ordinary_round<=9
      &&key(entry.target)===key([...x,move])&&key(entry.o_before)==="0,33,62,91",
      "actual endpoint fifth source binding");
    extraFifthHistories++;
  }
  assert(extraFifthHistories===234,"all endpoint fifth histories");
  const counts=new Map();
  for(const x of fourthRoots)for(const p of x.filter(p=>p!==1)) {
    const id=key(x.filter(q=>q!==p));counts.set(id,(counts.get(id)||0)+1);
  }
  const thirdRoots=[...counts].filter(([,n])=>n===119).map(([id])=>id.split(",").map(Number));
  const thirdKeys=new Set(thirdRoots.map(key));
  assert(thirdRoots.length===18&&initial.report.third.roots.every(x=>thirdKeys.has(key(x)))
    &&endpointReport.third.roots.every(x=>thirdKeys.has(key(x))),"both complete third families retained");
  function thirdSource(points) {
    assert(Array.isArray(points)&&points.length===3&&new Set(points).size===3&&points.includes(1)
      &&points.every(p=>Number.isInteger(p)&&p>=0&&p<125&&!O3.includes(p)),"third domain");
    const target=sort(points);
    if(!thirdKeys.has(key(target)))return {source:"unresolved",target};
    return {source:"opening_prefix_union",target,o_before:[33,62],reply:91,o_after:[...O3],
      actual_game_policy:false,maximum_ordinary_round:10,
      children:board.filter(p=>!target.includes(p)&&!O3.includes(p)).map(p=>({X4:p,...fourthSource([...target,p])}))};
  }
  let thirdBindings=0;
  for(const x of thirdRoots)for(const child of thirdSource(x).children) {
    assert(child.source!=="unresolved"&&key(child.target)===key([...x,child.X4]),"exact third-child source binding");
    thirdBindings++;
  }
  assert(thirdBindings===2142,"all eighteen third roots");
  const oneChildGaps=[],missingCounts={};
  for(const [id,n] of counts)if(n===118) {
    const x=id.split(",").map(Number),missing=board.filter(p=>!x.includes(p)&&!O3.includes(p)&&!roots.has(key([...x,p])));
    assert(missing.length===1,"exact third complement");
    oneChildGaps.push({x3:x,missing});missingCounts[missing[0]]=(missingCounts[missing[0]]||0)+1;
  }
  assert(oneChildGaps.length===724&&missingCounts[4]===700&&missingCounts[120]===24,"independent nearest third frontier");
  const report={format:"opening-prefix-union-v1",baseline_commit:"e04dcfbe1678d058c53915c016cfb2ea87215ce9",
    source_hashes:pins,
    fifth:{domain:273819,baseline_complete:35083,added:6738,complete:41821,unresolved:231998,
      exact_set_sha256:initial.report.fifth.exact_set_sha256,root_census:"initial0_prefix_reuse.json"},
    fourth:{baseline_complete:38943,added:6183,complete:45126,regular_reply4:42525,reply120:2599,reply0:2,
      legal_fifth_histories:initial.report.fourth.legal_fifth_histories+extraFifthHistories,
      actual_O5_wins:initial.report.fourth.actual_O5_wins,
      exact_fifth_source_entries:initial.report.fourth.exact_fifth_source_entries+extraFifthHistories,
      exact_set_sha256:setHash(fourthRoots),endpoint_roots:endpointRoots},
    third:{baseline_complete:6,added:12,complete:18,roots:thirdRoots,actual_X4_bindings:thirdBindings},
    nearest_frontier:{one_missing_fourth_child:oneChildGaps.length,missing_child_counts:missingCounts,roots:oneChildGaps},
    maximum_ordinary_round:10,endpoint_maximum_round:9,all_prior_public_roots_retained:true,
    source_archives_replayed_here:false,complete_source_policies_are_explicit_premises:true,
    actual_game_policy_exported:false,lean_source_policy_bridge_proved:false,empty_board_solution_claimed:false};
  assert(report.fourth.legal_fifth_histories===5279742&&report.fourth.exact_fifth_source_entries===132590,
    "complete physical fifth history totals");
  recheck();
  return {report,fifthSource:initial.fifthSource,fourthRoots,fourthSource,fifthContinuation,thirdRoots,thirdSource};
}
module.exports={buildOpeningPrefixUnion};
if(require.main===module)console.log(JSON.stringify(buildOpeningPrefixUnion().report,null,2));
