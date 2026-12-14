function deriveRegularFourLeanSeeds(u,git,seedRaw,modelRaw,tenDomainRaw){
"use strict";const ok=u.ok,same=(a,b,m)=>ok(u.same(a,b),m),seed=u.parse(seedRaw),model=u.parse(modelRaw),old=u.parse(tenDomainRaw),B=Array.from({length:125},(_,i)=>i),base=[0,1,60,120],o6=[4,30,31,33,62,91],o7=[4,30,31,32,33,62,91],h7=[52621,142524,240757,244563],h8=[48132,133696,228213,231840];
ok(git.gitBlob(seedRaw)==="f658d976fb8b16ca63b4d950aa660477200e994a"&&git.gitBlob(modelRaw)==="2ed9a4d20fb482ee8d7bd890137de78cbced0c34"&&git.gitBlob(tenDomainRaw)==="ddadbeb1d15608825456be5be768f1c16adeb1c9","exact frozen candidate/model/domain inputs");
same(seed.H7,h7,"fourH7");same(seed.H8,h8,"fourH8");same(seed.O8,[2,2,2,2],"fourO8");same(model.literal_indices,h7,"independent model roots");
ok(seed.format==="REGULAR-H7-CANDIDATE-SEED-V1"&&seed.root_count===4&&seed.support_rows.length===178&&seed.support_row_count===178,"four-root178-support candidate");
const eqset=(x,y)=>x.length===y.length&&x.every(p=>y.includes(p)),lines=[],seen=new Set();
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const aa=[Math.floor(a/25),Math.floor(a/5)%5,a%5],bb=[Math.floor(b/25),Math.floor(b/5)%5,b%5],delta=aa.map((t,i)=>bb[i]-t);if(delta.some(t=>t%4!==0))continue;const step=delta.map(t=>t/4);if(step.some(t=>t< -1||t>1))continue;const edge=Array.from({length:5},(_,k)=>25*(aa[0]+k*step[0])+5*(aa[1]+k*step[1])+aa[2]+k*step[2]).sort((x,y)=>x-y),key=edge.join(",");if(!seen.has(key)){seen.add(key);lines.push(edge);}}
lines.sort((a,b)=>{for(let i=0;i<5;i++)if(a[i]!==b[i])return a[i]-b[i];return 0;});ok(lines.length===109,"109 independent lines");
const won=x=>lines.some(e=>e.every(p=>x.includes(p))),rank3=(extra,vars)=>{const r=extra.map(p=>vars.indexOf(p)).sort((a,b)=>a-b);ok(r.length===3&&r.every(n=>n>=0),"actual colex triple");return r[0]+r[1]*(r[1]-1)/2+r[2]*(r[2]-1)*(r[2]-2)/6;};
same(old.frame.base_x,base,"old common frameX");same(old.frame.before_o,o6,"old common frameO");same(old.frame.variables,B.filter(p=>!base.includes(p)&&!o6.includes(p)),"H7 variable order");same(old.child_frame.base_x,[0,1,34,60,120],"childbase");same(old.child_frame.before_o,o7,"childO7");same(old.child_frame.variables,B.filter(p=>!old.child_frame.base_x.includes(p)&&!o7.includes(p)),"H8 variable order");
function bytes64(bytes){const abc="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";let out="";for(let i=0;i<bytes.length;i+=3){const a=bytes[i],b=bytes[i+1]||0,c=bytes[i+2]||0;out+=abc[a>>2]+abc[((a&3)<<4)|(b>>4)]+(i+1<bytes.length?abc[((b&15)<<2)|(c>>6)]:"=")+(i+2<bytes.length?abc[c&63]:"=");}return out;}
function descriptor(indices,size){const data=new Uint8Array(Math.ceil(size/8));for(const n of indices){ok(Number.isSafeInteger(n)&&n>=0&&n<size,"indexbitset");data[n>>3]|=1<<(n&7);}return{encoding:"LSB0-COLEX-BITSET-V1",universe:size,set_bits:indices.length,bytes:data.length,sha256:u.sha(data),base64:bytes64(data)};}
const domain={format:"REGULAR-FOUR-H7-LEAN-DOMAIN-V1",frame:old.frame,child_frame:old.child_frame,counter_O7:32,forced_X8:34,H7_indices:h7,H8_indices:h8,O8:[2,2,2,2],H7_mask:descriptor(h7,246905),H8_mask:descriptor(h8,234136),selected_positions:4,selected_pure_leaf_bindings:436,source_receipts_are_not_Lean_premises:true,untrusted_candidate_input:true,source_admission:false,concrete_Lean_instance:false,ordinary_opening_complete:false};
const bindings=[],used=new Set(),leafRows=[];let counter=0,components=0,crossings=0;
function transform(p,axis){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5],axes=[0,1,2].filter(j=>j!==axis).concat([axis]);return 25*xyz[axes[0]]+5*xyz[axes[1]]+xyz[axes[2]];}
for(let rootNo=0;rootNo<4;rootNo++){
 const root=seed.roots[rootNo],extra=root.X7.filter(p=>!base.includes(p)),x7=root.X7,x8=x7.concat([34]).sort((a,b)=>a-b),o8=o7.concat([2]).sort((a,b)=>a-b);
 ok(root.root===rootNo&&root.H7===h7[rootNo]&&root.H8===h8[rootNo]&&root.O7===32&&root.O8===2&&root.forced_X8===34,"exact root data");
 same(extra,[[20,24,77],[17,100,104],[20,27,124],[7,100,124]][rootNo],"actual literal triples");ok(rank3(extra,old.frame.variables)===root.H7&&rank3(extra,old.child_frame.variables)===root.H8,"actual colex labels");
 same(root.before_O7,o6,"actual beforeO7");same(root.frame,{x:x8,o:o8},"actual H8 frame");
 ok(x7.length===7&&x8.length===8&&o8.length===8&&!x8.some(p=>o8.includes(p)),"disjoint frames");ok([x7,o6,o7,x8,o8,x7.concat([2])].every(x=>!won(x)),"live frames and safeXatO8");
 for(const p of B.filter(p=>!x7.includes(p)&&!o7.includes(p))){const q=p===34?2:34;ok(!x7.includes(q)&&q!==p&&!o7.includes(q)&&!won(x7.concat([p])),"actual X-before-O and legal counter");ok(won(o7.concat([q]))===(p!==34),"forced and OWIN counter timings");counter++;}
 same(root.selectors.map(r=>r[0]),B.filter(p=>!x8.includes(p)&&!o8.includes(p)),"all109 actual X9");ok(root.selectors.length===109,"109 selectors");
 same(root.selected_support_tokens,[...new Set(root.selectors.map(r=>r[1]))].sort((a,b)=>a-b),"selected token roster");
 for(const[p,token,q]of root.selectors){
  const binding={index:root.H7,H8_index:root.H8,X9:p,O8:2,token,reply:q};bindings.push(binding);
  ok(Number.isInteger(token)&&token>=1&&token<=178&&Number.isInteger(q),"exact token/reply");const[oo,axis,masks]=seed.support_rows[token-1],x=x8.concat([p]).sort((a,b)=>a-b),o=o8.concat([q]).sort((a,b)=>a-b);
  same(oo,o,"row owns actual O9");ok(new Set(x).size===9&&new Set(o).size===9&&!x.some(p=>o.includes(p))&&!won(x)&&!won(o),"actual pure9/9 leaf");
  ok([0,1,2].includes(axis)&&masks.length===5&&masks.every(m=>Number.isInteger(m)&&m>=0&&m<2**25),"literal support mask row");
  const mapped=B.map(p=>transform(p,axis)),support=B.filter(p=>(masks[mapped[p]%5]>>Math.floor(mapped[p]/5))&1),spare=B.filter(p=>!x.includes(p)&&!o.includes(p)&&!support.includes(p));
  ok(!support.some(p=>x.includes(p)||o.includes(p)),"support disjoint actual board");
  const local=[],cross=[];for(let layer=0;layer<5;layer++){const edges=lines.filter(e=>!e.some(p=>o.includes(p))&&e.every(p=>mapped[p]%5===layer)).map(e=>e.filter(p=>support.includes(p)));if(edges.length){ok(edges.every(e=>e.length>=2),"local live edge at least2");local.push(edges);}}
  for(const edge of lines)if(!edge.some(p=>o.includes(p))&&new Set(edge.map(p=>mapped[p]%5)).size>1)cross.push(edge);
  const slots=cross.flatMap(e=>[e.filter(p=>spare.includes(p)),e.filter(p=>spare.includes(p))]),owner=new Map();
  function place(i,seen){for(const p of slots[i]){if(seen.has(p))continue;seen.add(p);if(!owner.has(p)||place(owner.get(p),seen)){owner.set(p,i);return true;}}return false;}
  for(const i of slots.map((_,i)=>i).sort((a,b)=>slots[a].length-slots[b].length||a-b))ok(place(i,new Set()),"fresh exact crossing matching");
  const inverse=new Map([...owner].map(([p,i])=>[i,p])),pairs=cross.map((e,i)=>[inverse.get(2*i),inverse.get(2*i+1)].sort((a,b)=>a-b));ok(new Set(pairs.flat()).size===pairs.length*2,"disjoint crossing pairs");
  for(let i=0;i<pairs.length;i++)ok(pairs[i].every(p=>spare.includes(p)&&cross[i].includes(p)),"crossing pair contained and vacant");
  used.add(token);components+=local.length+pairs.length;crossings+=pairs.length;leafRows.push({index:root.H7,X9:p,reply:q,token,axis,local_components:local.length,crossing_pairs:pairs.length,component_uses:local.length+pairs.length});
 }
}
ok(bindings.length===436&&counter===444&&used.size===178&&Array.from({length:178},(_,i)=>i+1).every(t=>used.has(t)),"all436 leaves and178 used supports");
const expectedCallbacks=[];ok(model.entries.length===4,"four actual model entry nodes");
for(let i=0;i<4;i++){
 const root=seed.roots[i],entry=model.entries[i],node=entry.node,child=node.book["34"][1];
 ok(entry.index===root.H7&&entry.reply===32&&node.book["34"][0]===2,"actual model entry and forced reply");
 same(node.x,root.X7,"native model actual X7");same(node.o,o7,"native model actual O7");same(node.unknown,[],"no unresolved root callbacks");
 same(child.x,root.frame.x,"native model actual X8");same(child.o,root.frame.o,"native model actual O8");same(child.unknown,[],"no unresolved child callbacks");
 same(Object.keys(node.book).map(Number).sort((a,b)=>a-b),B.filter(p=>!root.X7.includes(p)&&!o7.includes(p)),"all111 native root callbacks");
 same(Object.keys(child.book).map(Number).sort((a,b)=>a-b),root.selectors.map(r=>r[0]),"all109 native pure callbacks");
 for(const p of B.filter(p=>!root.X7.includes(p)&&!o7.includes(p))){
  if(p!==34){same(node.book[String(p)],[34,"OWIN"],"native OWIN exact reply");expectedCallbacks.push([root.H7,[p],34,"OWIN",0]);continue;}
  expectedCallbacks.push([root.H7,[34],2,"finite",1]);
  for(const[x9,token,q]of root.selectors){const[oo,axis,masks]=seed.support_rows[token-1];same(child.book[String(x9)],[q,[axis,masks]],"native pure exact certificate");expectedCallbacks.push([root.H7,[34,x9],q,"pure",0]);}
 }
}
same(expectedCallbacks,model.finite_callbacks,"all880 native callback records exactly translated");
ok(u.sha(u.bytes(expectedCallbacks.map(x=>u.encoded(x)).join("")))===model.finite_callback_sha256,"native callback digest");

const proofs={format:"REGULAR-FOUR-H7-LEAN-TRANSLATION-AUDIT-V1",status:"PASS_CANDIDATE_TRANSLATION",source_seed:meta(seedRaw),source_model:meta(modelRaw),baseline_domain:meta(tenDomainRaw),H7:h7,H8:h8,literal_triples:[[20,24,77],[17,100,104],[20,27,124],[7,100,124]],O8:[2,2,2,2],roots:4,bindings:436,supports:178,counter_X8_timing_checks:444,native_model_callbacks_preserved:880,native_finite_callback_sha256:model.finite_callback_sha256,component_uses:components,crossing_pairs:crossings,leaf_partition_size:32,leaf_files:14,H7_mask_sha256:domain.H7_mask.sha256,H8_mask_sha256:domain.H8_mask.sha256,leaf_geometry:leafRows,local_pynauty_proof_count:null,native_source_execution:false,Lean_kernel_execution:false,source_admission:false,full_game_complete:false};
function meta(raw){return{...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)};}
return{bindings,domain,audit:proofs};
}