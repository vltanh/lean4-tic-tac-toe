/* Exact backward composition of the seven additional fifth-move proofs.
 * The completed source theorems are explicit premises. Run their gates
 * separately; this census checks source hashes, geometry and every prefix.
 */
"use strict";
const fs = require("node:fs");
const path = require("node:path");
const crypto = require("node:crypto");
const {buildMainPrefixReuse} = require("./main_prefix_reuse.cjs");

function buildSevenPrefixReuse() {
  const assert = (b,m) => { if (!b) throw new Error(m); };
  const sort = a => a.sort((x,y) => x-y);
  const key = a => sort([...a]).join(",");
  const digest = p => crypto.createHash("sha256").update(fs.readFileSync(p)).digest("hex");
  const caseDir = path.resolve(__dirname,"..");
  const sourceHashes = {
    "strategy_extensions/main_prefix_reuse.cjs":"5183d5aa4d7b4480ab6f2c25c6caa3de2c80edb72d40f2e207f196a28960e476",
    "strategy_extensions/quiet_fifth_predecessors.cjs":"5b7fb5c0ca5b3d2266b5ee28c1cc6045caa272714078a4105b287c5704399132",
    "seven_fifth_roots/manifest.json":"c9379b51b17b690425024162aad6a09fb7ee95aeb211845cb6131cb89d4d7cd1"
  };
  for (const [name,sha] of Object.entries(sourceHashes))
    assert(digest(path.join(caseDir,name))===sha,"source hash: "+name);
  const manifest = JSON.parse(fs.readFileSync(path.join(caseDir,"seven_fifth_roots/manifest.json"),"utf8"));
  for (const [name,meta] of Object.entries(manifest.files)) {
    assert(/^[a-z_]+\.(py|md)$/.test(name)||name==="README.md"||name==="proof.json.gz","package path");
    const p=path.join(caseDir,"seven_fifth_roots",name);
    assert(fs.statSync(p).size===meta.bytes&&digest(p)===meta.sha256,"package hash: "+name);
  }
  for (const [name,meta] of Object.entries(manifest.published_sources)) {
    assert(!name.includes("..")&&!name.includes("\\")&&!path.isAbsolute(name),"premise path");
    const p=path.join(caseDir,name);
    assert(fs.statSync(p).size===meta.bytes&&digest(p)===meta.sha256,"premise hash: "+name);
  }
  const roots = [[0,1,120,121,122],[0,1,120,121,123],[0,1,120,122,123],
    [1,9,20,104,120],[1,19,20,104,120],[1,24,29,100,120],[1,24,79,100,120]];
  assert(manifest.complete===true&&manifest.maximum_round===10&&manifest.roots.length===7
    &&key(manifest.o4)==="4,33,62,91"
    &&JSON.stringify(manifest.roots.map(key).sort())===JSON.stringify(roots.map(key).sort()),"seven exact source roots");
  const base=buildMainPrefixReuse();
  assert(base.report.fifth.complete===34642&&base.report.fourth.complete===35000,"baseline census");
  const board=Array.from({length:125},(_,p)=>p), A=[1,120], K=[4,33,62,91];
  const lines=new Map();
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)
    for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++) {
      if(!(dx||dy||dz)||[x+4*dx,y+4*dy,z+4*dz].some(p=>p<0||p>4))continue;
      const line=sort(Array.from({length:5},(_,t)=>25*(x+t*dx)+5*(y+t*dy)+z+t*dz));
      lines.set(key(line),line);
    }
  assert(lines.size===109,"geometric lines");
  const live=[...lines.values()].filter(l=>!l.some(p=>K.includes(p)));
  const quiet=x=>live.every(l=>l.filter(p=>x.includes(p)).length<4);
  const perms=a=>a.length?a.flatMap((v,i)=>perms(a.filter((_,j)=>i!==j)).map(b=>[v,...b])):[[]];
  const motions=new Map();
  for(const rank of perms([0,1,2,3,4]).filter(r=>r.every((v,i)=>r[4-i]===4-v)))
    for(const axes of perms([0,1,2]))for(let bits=0;bits<8;bits++) {
      const map=board.map(p=>{
        const c=[Math.floor(p/25),Math.floor(p/5)%5,p%5];
        const d=axes.map((a,j)=>(bits>>j)&1?4-rank[c[a]]:rank[c[a]]);
        return 25*d[0]+5*d[1]+d[2];
      });
      motions.set(map.join(","),map);
    }
  assert(motions.size===192,"generated motions");
  for(const map of motions.values())
    assert(new Set(map).size===125&&[...lines.values()].every(l=>lines.has(key(l.map(p=>map[p])))),"line-preserving bijection");
  const stabilizer=[...motions.values()].filter(m=>key(K.map(p=>m[p]))===key(K));
  assert(stabilizer.length===12,"K stabilizer");
  const added=new Map();
  for(const root of roots)for(const map of stabilizer) {
    const target=sort(root.map(p=>map[p]));
    if(!A.every(p=>target.includes(p)))continue;
    assert(quiet(target)&&!target.some(p=>K.includes(p)),"safe transported fifth root");
    assert(base.fifthSource(target).source==="unresolved","new source disjoint from old union");
    added.set(key(target),{target,source:"seven_fifth_roots",source_root:root,mapping:map});
  }
  assert(added.size===7&&roots.every(x=>added.has(key(x))),"complete retained seven-root orbit");
  const fifthSource=x=>added.get(key(x))||base.fifthSource(x);
  const closed=new Map(),variables=board.filter(p=>!A.includes(p)&&!K.includes(p));
  let domain=0;
  for(let i=0;i<variables.length;i++)for(let j=i+1;j<variables.length;j++)for(let k=j+1;k<variables.length;k++) {
    const x=sort([...A,variables[i],variables[j],variables[k]]);domain++;
    if(fifthSource(x).source!=="unresolved")closed.set(key(x),x);
  }
  assert(domain===273819&&closed.size===34649,"complete fifth union");
  const counts=new Map(),without120=new Map(),unsafe=[];
  for(const x of closed.values()) {
    const parent=x.filter(p=>p!==120);
    if(quiet(parent))without120.set(key(parent),parent);else unsafe.push(parent);
    for(const p of x.filter(p=>!A.includes(p))) {
      const r=x.filter(q=>q!==p),id=key(r),entry=counts.get(id)||{root:r,count:0};
      entry.count++;counts.set(id,entry);
    }
  }
  const with120=[...counts.values()].filter(r=>r.count===117).map(r=>r.root);
  const excluded=[];
  for(const line of [[1,6,11,16,21],[1,26,51,76,101]])
    for(const p of line.filter(p=>p!==1))excluded.push(line.filter(q=>q!==p));
  assert(unsafe.length===8&&JSON.stringify(unsafe.map(key).sort())===JSON.stringify(excluded.map(key).sort()),"exact eight axial-four exclusions");
  assert(with120.length===373&&without120.size===34641,"fourth census");
  let bindings=0;
  for(const x of with120) {
    assert(quiet(x),"safe fourth parent");
    const moves=board.filter(p=>!x.includes(p)&&!K.includes(p));
    assert(moves.length===117,"legal fifth choices");
    for(const p of moves) { assert(closed.has(key([...x,p])),"covered fifth child");bindings++; }
  }
  assert(lines.has(key([...K,120])),"actual O5 winning line");
  for(const x of without120.values())
    assert(x.length===4&&x.includes(1)&&!x.includes(120)&&!x.some(p=>K.includes(p))
      &&quiet(x)&&closed.has(key([...x,120])),"safe forced-counter predecessor");
  const fourthRoots=[...with120,...without120.values()];
  const fourthKeys=new Set(fourthRoots.map(key));
  const oldFourth=new Set(base.fourthRoots.map(key));
  const newFourth=fourthRoots.filter(x=>!oldFourth.has(key(x)));
  assert(fourthKeys.size===35014&&newFourth.length===14
    &&base.fourthRoots.every(x=>fourthKeys.has(key(x))),"fourth union extends baseline");
  const oneChildGaps=[];
  for(let i=0;i<variables.length;i++)for(let j=i+1;j<variables.length;j++) {
    const x=sort([...A,variables[i],variables[j]]);
    if(counts.get(key(x))?.count!==116)continue;
    const missing=board.filter(p=>!x.includes(p)&&!K.includes(p)&&!closed.has(key([...x,p])));
    assert(missing.length===1,"one-child frontier");
    oneChildGaps.push({x4:x,missing_x5:missing[0],pending_x5:sort([...x,missing[0]])});
  }
  assert(oneChildGaps.length===4&&oneChildGaps.every(r=>r.missing_x5===0),"remaining four initial-0 corner roots");
  const report={format:"main-prefix-seven-v1",baseline_commit:"a90bc66b138a01e3e8e064772d7149104f148b0b",
    source_hashes:sourceHashes,generated_line_preserving_motions:192,stabilizer_of_K:12,
    fifth:{domain,baseline_complete:34642,new_complete:7,complete:closed.size,unresolved:domain-closed.size,
      new_roots:roots,retained_orbit:added.size},
    fourth:{X_must_include:1,O3:[33,62,91],reply:4,baseline_complete:35000,new_complete:14,
      complete:fourthRoots.length,with_120:with120.length,without_120:without120.size,
      legal_fifth_histories:fourthRoots.length*117,actual_O5_counter_wins:without120.size*116,
      certified_fifth_continuations:bindings+without120.size,all_child_bindings:bindings,
      counter_source_bindings:without120.size,excluded_live_fours:excluded,new_roots:newFourth},
    one_child_gaps:oneChildGaps,maximum_ordinary_round:10,
    new_books_replayed_here:false,full_source_archives_replayed:false,
    lean_kernel_theorem:false,empty_board_solution_claimed:false};
  return {report,fifthSource,fourthRoots};
}

module.exports={buildSevenPrefixReuse};
if(require.main===module)console.log(JSON.stringify(buildSevenPrefixReuse().report,null,2));
