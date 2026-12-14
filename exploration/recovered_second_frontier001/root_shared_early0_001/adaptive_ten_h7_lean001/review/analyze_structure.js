function analyzeAdaptiveTenLeanInputs(u,seed,options){
"use strict";options=options||{};const ok=(x,s)=>{if(!x)throw Error(s)},eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const board=Array.from({length:125},(_,i)=>i),base=[0,1,60,120],o6=[4,30,31,33,62,91],o7=[...o6,32].sort((a,b)=>a-b),H7=[121692,121998,122168,122828,122987,123272,124277,124662,124988,138156],H8=[113771,114016,114176,114806,114959,115234,116209,116584,116902,129513],O8=[24,24,24,104,24,104,104,24,24,104];
const sorted=x=>Array.from(new Set(x)).sort((a,b)=>a-b),union=(...x)=>sorted(x.flat()),bits=x=>{const a=[];for(let i=0;i<25;i++)if(x>>>i&1)a.push(i);return a},pop=x=>bits(x).length,mask=x=>x.reduce((s,p)=>s+2**p,0);
const lines=[];for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const aa=[Math.floor(a/25),Math.floor(a/5)%5,a%5],bb=[Math.floor(b/25),Math.floor(b/5)%5,b%5],d=aa.map((x,i)=>bb[i]-x);if(d.some(x=>x%4)||d.some(x=>Math.abs(x/4)>1))continue;lines.push(Array.from({length:5},(_,i)=>25*(aa[0]+i*d[0]/4)+5*(aa[1]+i*d[1]/4)+aa[2]+i*d[2]/4));}
lines.sort((a,b)=>{for(let i=0;i<5;i++)if(a[i]!==b[i])return a[i]-b[i];return 0});ok(lines.length===109,"109 geometry");
const subset=(a,b)=>a.every(p=>b.has(p)),live=x=>!lines.some(e=>subset(e,new Set(x)));
const variables=board.filter(p=>!base.includes(p)&&!o6.includes(p)),childvars=board.filter(p=>!base.includes(p)&&p!==34&&!o7.includes(p));
function rank(cells,v){const z=cells.map(p=>v.indexOf(p)).sort((a,b)=>a-b);ok(z.length===3&&z[0]>=0,"rank3");return z[0]+z[1]*(z[1]-1)/2+z[2]*(z[2]-1)*(z[2]-2)/6;}
function trans(p,axis){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5],axes=[0,1,2].filter(x=>x!==axis).concat(axis);return 25*xyz[axes[0]]+5*xyz[axes[1]]+xyz[axes[2]];}
function normalize(raw){const small=[];for(const e of sorted(raw).sort((a,b)=>pop(a)-pop(b)||a-b))if(!small.some(t=>(t&e)===t))small.push(e);const layout=bits(small.reduce((a,e)=>a|e,0));return {family:small.map(e=>mask(layout.map((p,i)=>e>>>p&1?i:-1).filter(x=>x>=0))).sort((a,b)=>a-b),layout};}
function match(edges,spare){const slots=edges.flatMap(e=>[e.filter(p=>spare.has(p)),e.filter(p=>spare.has(p))]),owner=new Map();function place(i,seen){for(const p of slots[i]){if(seen.has(p))continue;seen.add(p);if(!owner.has(p)||place(owner.get(p),seen)){owner.set(p,i);return true;}}return false;}const order=slots.map((_,i)=>i).sort((i,j)=>slots[i].length-slots[j].length||i-j);for(const i of order)ok(place(i,new Set()),"crossing matching");const inv=[];for(const[p,i]of owner)inv[i]=p;return edges.map((_,i)=>[inv[2*i],inv[2*i+1]].sort((a,b)=>a-b));}
ok(seed.root_count===10&&seed.support_row_count===142&&seed.roots.length===10&&seed.support_rows.length===142,"ten/142");
ok(eq(seed.H7,H7)&&eq(seed.H8,H8)&&eq(seed.O8,O8),"literal scope");
const used=new Set(),leaves=[],roots=[],local=new Map(),componentUsages=new Map();let crossCount=0,timing=0;
for(let ri=0;ri<10;ri++){
 const r=seed.roots[ri],x7=r.X7,x8=union(x7,[34]),o8=union(o7,[r.O8]),x7s=new Set(x7),o7s=new Set(o7),x8s=new Set(x8),o8s=new Set(o8);
 ok(r.H7===H7[ri]&&r.H8===H8[ri]&&r.O8===O8[ri]&&r.O7===32&&r.forced_X8===34,"root address");
 ok(x7.length===7&&eq(x7,sorted(x7))&&rank(x7.filter(p=>!base.includes(p)),variables)===r.H7,"X7 exact");
 ok(rank(x7.filter(p=>!base.includes(p)),childvars)===r.H8&&eq(r.before_O7,o6)&&eq(r.frame.x,x8)&&eq(r.frame.o,o8),"frame exact");
 ok(live(x7)&&live(o6)&&live(o7)&&live(x8)&&live(o8),"live prefix");
 const first=board.filter(p=>!x7s.has(p)&&!o7s.has(p));ok(first.length===111,"111 replies");
 for(const p of first){ok(live(union(x7,[p])),"X-before-O");const q=p===34?r.O8:34;ok(q!==p&&!x7s.has(q)&&!o7s.has(q),"O8 legal");ok(p===34?live(union(o7,[q])):!live(union(o7,[q])),"O8 terminal timing");timing++;}
 const available=board.filter(p=>!x8s.has(p)&&!o8s.has(p));ok(available.length===109&&eq(r.selectors.map(z=>z[0]),available),"all109 X9");
 const start=leaves.length;
 for(const[p,token,q]of r.selectors){
  ok(Number.isInteger(token)&&token>=1&&token<=142&&Number.isInteger(q),"typed selection");const row=seed.support_rows[token-1],[oo,axis,masks]=row,x=union(x8,[p]),o=new Set(oo);
  ok(oo.length===9&&eq(oo,union(o8,[q]))&&eq(oo,sorted(oo))&&!x.includes(q)&&!o8s.has(q),"O9 exact legal");
  ok(live(x)&&live(oo),"leaf live");ok([0,1,2].includes(axis)&&masks.length===5&&masks.every(m=>Number.isInteger(m)&&m>=0&&m<2**25),"support shape");
  const mapped=board.map(z=>trans(z,axis)),support=new Set(board.filter(z=>masks[mapped[z]%5]>>>Math.floor(mapped[z]/5)&1));
  ok(x.every(z=>!support.has(z))&&oo.every(z=>!support.has(z)),"support disjoint");
  const comps=[],cross=[];for(let layer=0;layer<5;layer++){const c=lines.filter(e=>!e.some(z=>o.has(z))&&e.every(z=>mapped[z]%5===layer)).map(e=>e.filter(z=>support.has(z)));if(c.length)comps.push(c);}
  for(const e of lines)if(!e.some(z=>o.has(z))&&new Set(e.map(z=>mapped[z]%5)).size>1)cross.push(e);
  const pairs=match(cross,new Set(board.filter(z=>!x.includes(z)&&!o.has(z)&&!support.has(z))));crossCount+=pairs.length;
  comps.push(...pairs.map(pair=>[pair]));
  const parts=[];for(const c of comps){const occupied=sorted(c.flat()),rank=new Map(occupied.map((z,i)=>[z,i])),n=normalize(c.map(e=>mask(e.map(z=>rank.get(z))))),layout=n.layout.map(i=>occupied[i]);ok(n.family.every(e=>e!==0),"nonempty target");const key=n.family.join(",");local.set(key,n.family);componentUsages.set(key,(componentUsages.get(key)||0)+1);parts.push({family:n.family,layout});}
  const footprint=parts.flatMap(z=>z.layout);ok(new Set(footprint).size===footprint.length&&footprint.every(z=>!x.includes(z)&&!o.has(z)),"parts disjoint");
  for(const e of lines)ok(e.some(z=>o.has(z))||parts.some(z=>z.family.some(t=>bits(t).every(j=>e.includes(z.layout[j])))),"cover all109 lines");
  leaves.push({ordinal:leaves.length,index:r.H7,H8:r.H8,X9:p,O8:r.O8,O9:q,token,x,o:oo,parts});used.add(token);
 }
 roots.push({index:r.H7,H8:r.H8,X7:x7,X8:x8,O8:r.O8,before_o9:o8,leaf_range:[start,leaves.length],safe_X_at_O8:live(union(x7,[r.O8]))});
}
ok(leaves.length===1090&&used.size===142&&roots.every(r=>r.safe_X_at_O8),"exact leaf scope");
const localFamilies=[...local.values()].sort((a,b)=>Math.max(...a)-Math.max(...b)||a.join(",").localeCompare(b.join(",")));
return{format:"ADAPTIVE-TEN-LEAN-STRUCTURE-V1",source_admission:false,Lean_kernel_compilation:false,exact_seed_selectors_preserved:true,roots,leaves,local_families_without_isomorphism:localFamilies,component_usages:[...componentUsages].sort((a,b)=>a[0].localeCompare(b[0])),statistics:{roots:10,X8_timing_checks:timing,pure_leaf_bindings:leaves.length,used_supports:used.size,component_uses:leaves.reduce((n,r)=>n+r.parts.length,0),crossing_pairs:crossCount,identity_normalized_initial_families:local.size,maximum_local_cells:Math.max(...localFamilies.flat().map(x=>32-Math.clz32(x)))}};
}