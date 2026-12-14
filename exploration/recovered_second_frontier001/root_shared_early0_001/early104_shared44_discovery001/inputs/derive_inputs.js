function deriveSharedEarly104(u,git,refs){
"use strict";
const INPUTS={"geometry":{"git_blob":"20def01e310a5aff3fe19f0a6732c07dcebe3518","bytes":2873,"sha256":"860bf98147905a132dfac6be2535e83ade18b94f824f20bbdd16da0222107614"},"H5candidate":{"git_blob":"b9c5e81d5299c35b234697f7101d2c73b51700ff","bytes":119517,"sha256":"e34cd4069ef3088947c579cc4e336bd021d5bc974d18fa4a2c0342c1dcd16298"},"roots6198":{"git_blob":"4f6e745baa1637f4b271142a70f687ba44e8410e","bytes":91606,"sha256":"37213e68062ddfb2dfbc772aab537119239fb21a7b8a0310edd78873c4e34c92"},"roots2552":{"git_blob":"91ea18fb0eea9cabccc35d8a1221783b152e2966","bytes":38689,"sha256":"737f33b8ab2b90738623485a9f5505997281634187f4c169a726961c7fe4204a"},"roots3100":{"git_blob":"f8d2ac4a6e2a449ddc15763334c707de7732819a","bytes":91114,"sha256":"3008b460d3c6727128bcc4cbb71064fb5d5c24ddad861c4d4191663dd37cdd77"},"roots362":{"git_blob":"9771aeb37c7e5216fab1baea1002985483b7dcb8","bytes":5712,"sha256":"9bc83561616569a90b5fa5622db9dd883d6e612808ad51bbeba7f9592bc8b718"},"receipt_parent116":{"git_blob":"540310084ddaa4d3eb41c86ff7018b1214e60496","bytes":122361,"sha256":"b78ab6b69f1b97992f1babbbc42cb3241e28611e9deb64d4be16f6cbdcf85a78"},"descriptor_parent116":{"git_blob":"39ab2f4ec2b3aeb4c67303743e277ffc3af035ca","bytes":387,"sha256":"5ab1e6671beaa03a54e19b76f09ab14c35ae520ca1fbd826b88b9611a6c801ff"},"authority_parent116":{"git_blob":"7a8afebdf5a26369add7b106192c9a7959ee5cb4","bytes":21745,"sha256":"5ee4ad2b94ef168f0666a19c77e6430fd4636a2712140fa12b088ee4bfbec8c3"},"candidate_parent116":{"git_blob":"2c006fefa110efb246b9fafb3eb46fb2c16e7287","bytes":23588,"sha256":"0379e1c8be6c9edc14fdd055a16f172ae1428d58fb916e8c4923b0e0e1a342aa"},"receipt_parent106":{"git_blob":"73724ae5a29617761a17733a725d87fef7993c5a","bytes":123334,"sha256":"2089f603fb19e19bbb612f5c850f24e2dea5b5b37541d433db51bdbe5bed8917"},"descriptor_parent106":{"git_blob":"6d36b0e02607640a75b00f93639b24d1007fffad","bytes":387,"sha256":"86332847b6f2cb21b498e520e743bd789aa8244860cb105d83de6cbd5b7a7bfc"},"authority_parent106":{"git_blob":"9fd7944fa2a439e6f463740bce73e13bdddf638f","bytes":21745,"sha256":"1f405ac31736934dbe3494ccf627b1e90e82159b8ae6c53e39a6570356830c48"},"candidate_parent106":{"git_blob":"b42904790a5984451d02a0b00e592a2f513352bc","bytes":23543,"sha256":"57a016c139ac8e63bf684ef0f3c64d40b481916eb0c6fa583b253a37478f8026"},"receipt_hard24":{"git_blob":"bf10aa0679eef9722f3473a713a2cdd88a3b8d70","bytes":71377,"sha256":"78df07bfb4a2066afc4446a8c49b18416f15c1d1f5131c24f5ea9c704c98887f"},"descriptor_hard24":{"git_blob":"b10fc917b0e4a32e45b14691b3a4c2d5d8b74382","bytes":379,"sha256":"64a7e7cb8c3e0f7b75553de93f6b88d5c9f2319626e974242a1a324b0045e08a"},"authority_hard24":{"git_blob":"dce223e02d8d2976cef1f8f76b923ba49326a9ba","bytes":21219,"sha256":"f4ce36760f3101aa95e942563e30d707843e0d7b19ac360db8fae5a06f9b2275"},"candidate_hard24":{"git_blob":"4a8ace7bc29c28cc92e6439fe17b4ac41df4b4aa","bytes":21659,"sha256":"dce25a5f41fb6a496930d4776446a232eaf6eb0460e0c76d67f0e88fbd533d33"},"receipt_parent92":{"git_blob":"efc7b513a71c98205a714423953f39656fd0f921","bytes":123702,"sha256":"f7de7a0365292a931c9cf8d09df0efebf288106e0b76e051a055950e25a0665c"},"descriptor_parent92":{"git_blob":"89ce28aa12659ec8ebac37d57468302697080609","bytes":385,"sha256":"d8cc684824900b47fecb73efc5e848128ca68bb354323a083c4df542e6e47893"},"authority_parent92":{"git_blob":"2fdf8ebc7b70fb3e20a4743286b0b20965a20094","bytes":21705,"sha256":"f8ba777922e62f46a7735dc806303bb4c54fa33732639635126a90bbe46bf07c"},"candidate_parent92":{"git_blob":"6d8911a004a3411bccb54adeeb00288f89bae9b0","bytes":23972,"sha256":"40905cdbc48f3ffacef16a865f00f26e5d0561416384e6786d28965d0755ab92"},"receipt_parent94":{"git_blob":"586ed5382e4028e84491e2682b0a87784f6e4aab","bytes":125890,"sha256":"3d7662f6742ed2e19097d872db9d90546fb3a22aaaab6e223bc72538a88b7279"},"descriptor_parent94":{"git_blob":"f05d1708d7cc29696198bdf1b13e39d9c671de7d","bytes":385,"sha256":"760b53aeec2e44e6d5de56e1352c7d51f36f7f99b1cd91670238ca4ced6258f8"},"authority_parent94":{"git_blob":"ca5ca39352bda08bc3537ade006f42d924d6de23","bytes":21705,"sha256":"e0dfe4cad21d1461e513919459438075a857718576070df43b28a2edd26d547c"},"candidate_parent94":{"git_blob":"9939aec0bc1f78d96164375418c96a9aec0f8a68","bytes":25296,"sha256":"c14a0b83292a92f9a4299a172fd5bd320fc861753882ffcc95d435e527ca02d7"},"dependency_o30":{"git_blob":"8d9cb888b22ee0a4326ee7e3c50afae28b86209c","bytes":74004,"sha256":"56146bebe19b409d590748b8ade80ac89b6c59c1ae8ae352ee5dfb11f9a5614d"},"dependency_o30_3100":{"git_blob":"d8b89b0b4a1fd3c7593514a4c0df45b5ff70c958","bytes":86131,"sha256":"4bebd52044deeae083fde45da8d5b1e2ff3ffb7b2f290ab6ca5408cc6bc2343e"},"dependency_narrow90":{"git_blob":"139e1678bf3e437cd67cb4bb625994d0e1b7ea1a","bytes":7075,"sha256":"6ac6348614c67eebc9eb35d24ffacdcfab579f70d73746c4e041a82a5106cdc3"},"dependency_o30_362":{"git_blob":"c4279b454155f9e8cf6c43d8ea2a5ce0b6643c6a","bytes":88078,"sha256":"926e53df547eefe95e5f67a54fa0fe1a780669b9633b03862b1ea982cc6c021b"},"prior_mask_hints":{"git_blob":"b70d67b26e04c9f548631a65e3355d0687922246","bytes":9586,"sha256":"5e919a3672a09e76db5aca918a2c6af1ce749dd7d27ecfa3f84df62b8e9064b3"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
eq(Object.keys(refs).sort(),Object.keys(INPUTS).sort(),"Exact31 raw inputs");
for(const[k,p]of Object.entries(INPUTS))eq(pin(refs[k]),p,"Input "+k);
const G=eval("("+refs.geometry+")")(),B=G.B,sort=G.sort,BASE=[0,1,60,120],O5=[4,31,33,62,91],XFIX=[0,1,120];
ok(G.L.length===109,"109 lines");
const V=B.filter(p=>![...XFIX,...O5].includes(p)),pos=new Map(V.map((p,i)=>[p,i]));
function h6index(x){ok(x.length===6&&new Set(x).size===6&&XFIX.every(p=>x.includes(p))&&!x.some(p=>O5.includes(p)),"H6 board");const z=sort(x.filter(p=>!XFIX.includes(p)).map(p=>pos.get(p)));return z[0]+z[1]*(z[1]-1)/2+z[2]*(z[2]-1)*(z[2]-2)/6;}
const roles=["o30","o30_3100","o30_362"],names=["roots2552","roots3100","roots362"],counts=[2552,3100,362],accepted=new Map();
for(let r=0;r<3;r++){
 const rows=JSON.parse(refs[names[r]]).roots,dep=JSON.parse(refs["dependency_"+roles[r]]);
 ok(dep.accepted_completed_source===true,"Completed O30 premise");
 ok(rows.length===counts[r],"O30 count");
 const matchingPaths=Object.entries(dep.proof_inputs).filter(([path,p])=>p.bytes===INPUTS[names[r]].bytes&&p.sha256===INPUTS[names[r]].sha256);
 ok(matchingPaths.length===1,"Exact roster in accepted proof boundary");
 for(const[id,a,b]of rows){eq(h6index(sort([...BASE,a,b])),id,"O30 colex");ok(!accepted.has(id),"Disjoint O30 rosters");accepted.set(id,roles[r]);}
}
ok(accepted.size===6014,"Accepted O30 union");
const narrow=JSON.parse(refs.dependency_narrow90);ok(narrow.accepted_completed_source===true&&Object.keys(narrow.proof_inputs).length===37,"Accepted narrow90 premise");
const conditional=JSON.parse(refs.roots6198).rows,conditionalSet=new Set(conditional.map(r=>r[0]));
ok(conditional.length===6198&&conditionalSet.size===6198&&[...accepted.keys()].every(i=>conditionalSet.has(i)),"Conditional6198/accepted6014");
for(const[id,a,b]of conditional)eq(h6index(sort([...BASE,a,b])),id,"Conditional colex");
const early=new Map(),acceptedScopes=[];
for(const name of["parent106","parent116","hard24","parent92","parent94"]){
 const a=JSON.parse(refs["authority_"+name]),r=JSON.parse(refs["receipt_"+name]),d=JSON.parse(refs["descriptor_"+name]),s=a.scope;
 eq(d.authority,u.rawMeta(u.bytes(refs["authority_"+name])),"Authority descriptor "+name);
 eq(d.verified,u.rawMeta(u.bytes(refs["receipt_"+name])),"Receipt descriptor "+name);
 ok(r.complete_source===true&&r.complete_local_H6_controller===true&&r.actual_free_cell_rank_checked===true&&r.max_start_remaining===113&&r.rank_semantics==="actual_free_cells","Accepted earlier scope");
 eq(r.scope,s,"Earlier receipt scope");eq(s.before_o5,O5,"Earlier O5");
 eq(a.candidate_input.git_blob,INPUTS["candidate_"+name].git_blob,"Candidate premise");
 const entries=[{H6_index:s.H6_index,x6:s.x6,reply_O6:s.reply_O6,projection:"canonical"},...(s.XY_companion?[{...s.XY_companion,projection:"xy"}]:[])];
 for(const q of entries){eq(h6index(q.x6),q.H6_index,"Earlier H6 colex");ok(!early.has(q.H6_index)&&!accepted.has(q.H6_index),"Earlier exact disjoint domain");early.set(q.H6_index,{role:name,projection:q.projection,x6:q.x6,reply_O6:q.reply_O6});}
 acceptedScopes.push({name,authority:INPUTS["authority_"+name],receipt:INPUTS["receipt_"+name],descriptor:INPUTS["descriptor_"+name],roots:entries});
}
ok(early.size===9,"Nine existing early roots");
const originalH5=JSON.parse(refs.H5candidate).parents;
ok(originalH5.length===114,"114 fixed-O5 quiet parents");
const single=originalH5.filter(p=>p.hard_targets.length===1&&p.regular_targets.length===0);
ok(single.length===47,"47 single-hard parents");
const parents=[],remaining=[],reuse=[],needed=new Set();
for(const p of single){
 const v=p.X5_move,x5=sort([...BASE,v]);eq(p.x5,x5,"X5");eq(p.after_O5,O5,"O5");
 const moves=B.filter(q=>![...x5,...O5].includes(q));ok(moves.length===115&&!G.won(x5)&&!G.won(O5),"H5 timing");
 const counts={o30:0,o30_3100:0,o30_362:0,narrow90:0,accepted_early:0,pending_O30_wrapper:0,missing_early:0};
 const pending=[],hard=[],reused=[];
 for(const move of moves){const x6=sort([...x5,move]),id=h6index(x6);ok(!G.won(x6),"All actual X6 precede O6 nonwinning");
  if(move===30){counts.narrow90++;continue;}
  if(accepted.has(id)){counts[accepted.get(id)]++;continue;}
  if(early.has(id)){counts.accepted_early++;const e={H5:v,X6:move,H6:id,...early.get(id)};reused.push(e);reuse.push(e);continue;}
  if(conditionalSet.has(id)){counts.pending_O30_wrapper++;pending.push([move,id]);continue;}
  ok(move===20||move===100,"Only two exceptional early branches");
  counts.missing_early++;const e={H5:v,X6:move,H6:id,x6};hard.push(e);remaining.push(e);needed.add(move===20?v:G.xy(v));
 }
 ok(counts.narrow90===1&&Object.values(counts).reduce((a,b)=>a+b,0)===115,"Exact first-response partition");
 parents.push({H5:v,x5,interfaces:115,roles:counts,pending_O30_roots:pending,remaining_early:hard,reused_early:reused});
}
ok(reuse.length===6&&remaining.length===88&&new Set(remaining.map(x=>x.H6)).size===88,"Six reuses/eighty-eight missing roots");
ok(parents.filter(p=>p.remaining_early.length).length===45&&needed.size===44,"45 H5/44 canonical families");
const familyValues=sort([...needed]),W=new Set(familyValues);
const specs=[
 {name:"h7",base_x:[0,1,20,60,120],before_o:[4,31,33,62,91,104],role:"H7_DIRECT"},
 {name:"virtual_x32",base_x:[0,1,20,32,60,90,120],before_o:[4,30,31,33,34,62,91,104],role:"PURE_VIRTUAL_X32"},
 {name:"virtual_x34",base_x:[0,1,20,34,60,90,120],before_o:[4,30,31,32,33,62,91,104],role:"PURE_VIRTUAL_X34"}
];
const frames=specs.map((s,fi)=>{
 const variables=B.filter(p=>![...s.base_x,...s.before_o].includes(p)),targets=[];let i=0,rawWins=0;
 for(let b=1;b<variables.length;b++)for(let a=0;a<b;a++,i++){
  const p=variables[a],q=variables[b],x=sort([...s.base_x,p,q]);if(G.won(x))rawWins++;
  if(!(W.has(p)||W.has(q))||(fi===0&&(p===90||q===90)))continue;
  const h=G.status(x,s.before_o).holes;ok(!G.won(x)&&h.length<=1,"Selected leaf timing");targets.push([i,p,q]);
 }
 const bytes=new Uint8Array(Math.ceil(i/8));for(const[id]of targets)bytes[id>>3]|=1<<(id&7);
 return{...s,degree:2,variables,raw:i,raw_X_wins:rawWins,targets,selection:{mode:"only_pinned_bitset",encoding:"LSB0-COLEX-BITSET-V1",universe:i,...u.rawMeta(bytes),set_bits:targets.length,base64:u.b64encode(bytes)}};
});
eq(frames.map(f=>[f.variables.length,f.raw,f.targets.length]),[[114,6441,3982],[110,5995,3850],[110,5995,3850]],"Three shared frames");
const donorNames=["parent106","parent116","parent92","parent94","hard24"],donorMaps=frames.map(()=>new Map()),donorSources=[];let inputRows=0;
for(const name of donorNames){const c=JSON.parse(refs["candidate_"+name]),a=JSON.parse(refs["authority_"+name]),xy=name==="hard24";
 ok(c.candidate_only===true&&c.complete_source===false&&c.frames.length===3,"Raw candidate premise");eq(c.frames.map(f=>f.supports.length),a.statistics.frame_rows,"Accepted corpus rows");
 donorSources.push({name,transform:xy?"xy":"identity",pin:INPUTS["candidate_"+name],frame_rows:c.frames.map(f=>f.supports.length)});
 c.frames.forEach((f,fi)=>{eq(f.frame,a.scope.frames[fi],"Original donor frame");f.supports.forEach((row,ri)=>{
  inputRows++;const actual=xy?G.transform(row):row,key=JSON.stringify(actual),old=donorMaps[fi].get(key)||{row:actual,origins:[]};
  ok(G.prepare(actual,frames[fi].base_x,frames[fi].before_o)!==null,"Actual global frame donor");
  old.origins.push({source:name,frame:fi,row:ri,transform:xy?"xy":"identity"});donorMaps[fi].set(key,old);
 });});
}
const donors=donorMaps.map(m=>[...m.entries()].sort(([a],[b])=>a<b?-1:a>b?1:0).map(([k,v])=>v));
eq(inputRows,524,"Original donor rows");eq(donors.map(x=>x.length),[108,104,66],"Deduplicated donors");
const screen=frames.map((f,fi)=>{
 const preps=donors[fi].map(d=>G.prepare(d.row,f.base_x,f.before_o)),chosen=[],used=new Set();let queries=0;
 for(const[id,a,b]of f.targets){const x=[...f.base_x,a,b];let token=-1;
  for(let k=0;k<preps.length;k++){queries++;if(G.match(preps[k],x)){token=k;used.add(k);break;}}
  if(token>=0){const row=donors[fi][token].row,q=row[0].find(p=>!f.before_o.includes(p)),h=G.status(x,f.before_o).holes;ok(!h.length||h[0]===q,"Forced response matches actual hole");}
  chosen.push([id,token]);
 }
 return{frame:fi,queries,selected:chosen.length,covered:chosen.filter(x=>x[1]>=0).length,unknown:chosen.filter(x=>x[1]<0).length,used:sort([...used]),chosen};
});
eq(screen.map(s=>[s.covered,s.unknown,s.queries]),[[2166,1816,316521],[2498,1352,264515],[2269,1581,176731]],"Fresh full donor matching");
const lookup=screen.map(s=>new Map(s.chosen)),familyRows=[],interfaceRows=[],forced=[];let firstCount=0,counterCount=0,coveredInterfaces=0;
for(const v of familyValues){
 const x6=sort([...BASE,20,v]),id=h6index(x6),xyx=sort(x6.map(G.xy)),xyid=h6index(xyx),o6=[...O5,104],cx=sort([...x6,90]),co=sort([...o6,30]);
 ok(!G.won(x6)&&G.status(x6,O5).holes.length===0&&!G.won(o6),"Legal unforced early104");
 eq(G.status(cx,o6).holes,[30],"Forced special90/30");ok(!G.won(cx)&&!G.won(co)&&G.won([...co,32,34]),"Actual two-endpoint counter");
 const fm=B.filter(p=>![...x6,...o6].includes(p)),cm=B.filter(p=>![...cx,...co].includes(p));eq([fm.length,cm.length],[113,111],"First/counter domains");
 for(const p of fm){ok(!G.won([...x6,p]),"Initial X-before-O timing");firstCount++;}
 for(const p of cm){ok(!G.won([...cx,p]),"Counter X-before-O timing");counterCount++;}
 const frame_coverage=frames.map((f,fi)=>{
  const rank=new Map(f.variables.map((p,i)=>[p,i])),moves=f.variables.filter(p=>p!==v&&!(fi===0&&p===90)),missing=[];let covered=0;
  for(const move of moves){const[a,b]=sort([rank.get(v),rank.get(move)]),index=a+b*(b-1)/2,token=lookup[fi].get(index);ok(Number.isInteger(token),"Shared index exists");
   const actual=sort([...f.base_x,v,move]),holes=G.status(actual,f.before_o).holes;
   if(holes.length)forced.push([v,fi,move,holes[0]]);
   if(token>=0){covered++;coveredInterfaces++;}else missing.push(move);
   interfaceRows.push([v,fi,move,index]);
  }
  eq(moves.length,fi===0?112:109,"Literal family book domain");return{frame:fi,total:moves.length,covered,unknown_cells:missing};
 });
 const covers=remaining.filter(e=>e.H6===id||e.H6===xyid).map(e=>({H5:e.H5,H6:e.H6,projection:e.H6===id?"canonical":"xy"}));ok(covers.length===2,"Exactly two requested root projections");
 familyRows.push({v,canonical_H6:id,x6,reply_O6:104,XY_H6:xyid,XY_x6:xyx,XY_reply_O6:24,self_XY:G.xy(v)===v,covers,frame_coverage});
}
eq([firstCount,counterCount,interfaceRows.length,coveredInterfaces],[4972,4884,14520,8837],"Full current family counts");
const pendingH5=new Set(parents.filter(p=>p.remaining_early.length).map(p=>p.H5)),bundles=[];
while(pendingH5.size){
 const v=Math.min(...pendingH5),mate=G.xy(v),values=sort([v,...mate!==v&&pendingH5.has(mate)?[mate]:[]]);values.forEach(x=>pendingH5.delete(x));
 const ff=familyRows.filter(f=>f.covers.some(c=>values.includes(c.H5))),sets=frames.map(()=>new Set());
 for(const f of ff)for(const c of f.frame_coverage){const rank=new Map(frames[c.frame].variables.map((p,i)=>[p,i]));for(const move of c.unknown_cells){const[a,b]=sort([rank.get(f.v),rank.get(move)]);sets[c.frame].add(a+b*(b-1)/2);}}
 const waiting=sort([...new Set(values.flatMap(v=>parents.find(p=>p.H5===v).pending_O30_roots.map(r=>r[1])))]);
 bundles.push({H5_values:values,canonical_families:sort(ff.map(f=>f.v)),distinct_unknown:sets.reduce((s,x)=>s+x.size,0),unknown_by_frame:sets.map(x=>x.size),pending_O30_roots:waiting,accepted_other_child_premises:waiting.length===0});
}
bundles.sort((a,b)=>Number(b.accepted_other_child_premises)-Number(a.accepted_other_child_premises)||(a.distinct_unknown/a.H5_values.length)-(b.distinct_unknown/b.H5_values.length)||a.H5_values[0]-b.H5_values[0]);
ok(bundles.length===27,"27 H5 XY bundles");
const priority=[...new Set(bundles.flatMap(b=>b.canonical_families))];eq(sort(priority),familyValues,"Every family scheduled");
const schedules=frames.map((f,fi)=>{
 const visited=new Set(),order=[],add=i=>{if(!visited.has(i)){visited.add(i);order.push(i);}},indexOf=(v,p)=>{const[a,b]=sort([f.variables.indexOf(v),f.variables.indexOf(p)]);return a+b*(b-1)/2;};
 const forcedMissing=f.targets.filter(([id,a,b])=>lookup[fi].get(id)<0&&G.status([...f.base_x,a,b],f.before_o).holes.length).map(x=>x[0]);
 for(const id of forcedMissing)add(id);
 const firstVisit=[];
 for(const v of priority){const family=familyRows.find(x=>x.v===v),missing=family.frame_coverage[fi].unknown_cells;if(missing.length){const id=indexOf(v,missing[0]);add(id);firstVisit.push([v,id]);}}
 for(const b of bundles){const queues=b.canonical_families.map(v=>{const f0=familyRows.find(x=>x.v===v);return f0.frame_coverage[fi].unknown_cells.map(p=>indexOf(v,p));});for(let j=0;j<Math.max(...queues.map(q=>q.length));j++)for(const q of queues)if(j<q.length)add(q[j]);}
 for(const[id]of f.targets)if(lookup[fi].get(id)<0)add(id);
 const missingPrefix=order.length;eq(missingPrefix,screen[fi].unknown,"All old unknown scheduled");
 for(const[id]of f.targets)add(id);
 eq(order.length,f.targets.length,"Entire selected domain remains eligible");
 return{name:f.name,forced_missing_prefix:forcedMissing,one_probe_per_family:firstVisit,prior_unknown_prefix:missingPrefix,index_order:order};
});
const masks=sort([...new Set([...JSON.parse(refs.prior_mask_hints).masks,...donors.flat().flatMap(d=>d.row[2])])]);
ok(masks.length===1223&&masks.every(n=>Number.isInteger(n)&&n>=0&&n<1<<25),"1223 proposal masks");
const common={candidate_only:true,complete_source:false,ordinary_opening_complete:false,concrete_Lean_instance:false,original_outputs_read:false};
const outputs={};
outputs["census.json"]=u.encoded({...common,format:"EARLY104-SHARED44-CENSUS-V1",basis:"d8eba27d1ade521d42e7c3c700f29db2eb403e62",
 accepted_O30_roots:6014,conditional_O30_roots:6198,pending_O30_wrapper_roots:184,accepted_early_scopes:acceptedScopes,single_hard_H5_values:single.map(p=>p.X5_move),
 accepted_exceptional_reuses:reuse,remaining_exceptional_H6_roots:remaining,remaining_H5_values:parents.filter(p=>p.remaining_early.length).map(p=>p.H5),parents,
 canonical_families:44,actual_H6_roots:88,canonical_first_interfaces:4972,actual_with_XY_first_interfaces:9944,canonical_initial_counter_interfaces:4884,actual_with_XY_initial_counter_interfaces:9768,
 family_pure_interfaces:14520,actual_with_XY_pure_interfaces:29040,shared_targets:11682,matching_queries:757767,candidate_covered_shared:6933,candidate_unknown_shared:4749,
 candidate_covered_family_interfaces:8837,candidate_unknown_family_interfaces:5683,local_validity_inherited:false,ordinary_execution:false,native_public_admission_pending:true,
 every_first_X_and_virtual_X_nonwinning:true,forced_family_leaf_interfaces:forced,early_controller_rank:"actual_free_cells",start_rank:113,
 no_shallow_general_counter_handoff_bound:true,whole_H4_H5_parent_complete:false});
outputs["families.json"]=u.encoded({...common,format:"EARLY104-SHARED44-FAMILIES-V1",family_values:familyValues,families:familyRows,closure_bundles:bundles});
outputs["targets.json"]=u.encoded({...common,format:"EARLY104-SHARED44-TARGETS-V1",family_values:familyValues,
 before_O5:O5,canonical_base_x:[0,1,20,60,120],O6:104,special_X7:90,mandatory_O7:30,counter_endpoints:[32,34],rank_semantics:"actual_free_cells",
 frames:frames.map(f=>({frame:{name:"early104_shared44_"+f.name,base_x:f.base_x,before_o:f.before_o,degree:2,variables:f.variables,raw:f.raw},name:f.name,role:f.role,selected_count:f.targets.length,selection:f.selection,selected_colex_pairs:f.targets,raw_X_wins:f.raw_X_wins})),
 interface_columns:["family_v","frame","move","shared_index"],interfaces:interfaceRows,all_selected_X_before_O_checked:true});
outputs["proposals.json"]=u.encoded({...common,format:"EARLY104-SHARED44-PROPOSALS-V1",source_rows:524,deduplicated_rows:278,source_inputs:donorSources,
 frames:donors.map((dd,fi)=>({name:frames[fi].name,supports:dd.map(d=>d.row),origins:dd.map(d=>d.origins)})),saved_selectors_used:false,old_validity_inherited:false});
outputs["global_mask_hints.json"]=u.encoded({...common,format:"EARLY104-SHARED44-MASK-HINTS-V1",mask_count:masks.length,masks,
 prior_hints:INPUTS.prior_mask_hints,current_donor_masks:430,untrusted_Finder_hints_only:true});
outputs["fresh_matching.json"]=u.encoded({...common,format:"EARLY104-SHARED44-FRESH-MATCHING-V1",matching_witnesses_checked:true,local_game_validity_adopted:false,native_public_admission_pending:true,
 frames:screen,selected_matching_sha256:u.sha(u.bytes(u.encoded(screen.map(s=>s.chosen))))});
outputs["pilot_schedule.json"]=u.encoded({...common,format:"EARLY104-SHARED44-PILOT-SCHEDULE-V1",family_priority:priority,
 scheduling_only:true,no_imported_Coverage:true,all_selected_targets_remain_eligible:true,query_scope_from_prior_candidates:false,
 pass_count:2,frames_per_pass:3,one_active_frame:true,maximum_queries_per_frame_pass:512,attempt_history_per_frame:1024,
 frame_seconds:170,process_wall_seconds:210,import_seconds_per_frame_pass:45,native_seconds_per_query:2,public_seconds_per_check:3,
 native_local_calls:500000,native_nodes:500000,plane_options:256,initial_growth:8,
 native_seeds:[44001,44032,44034],fresh_reply_rotation:true,forced_holes_first:true,
 support_caps:donors.map(d=>d.length+1024),maximum_retained_rows_all_frames:3350,
 resource_caps:{worker_RSS_KiB:245760,prepare_RSS_KiB:393216,process_log_bytes:131072,export_files:64,per_file_bytes:2097152,
 raw_member_bytes:16777216,envelope_bytes:25165824,gzip_bytes:8388608,framing_bytes:12582912},
 snapshots_current_admissions_only:true,partial_frames_and_UNKNOWN_retained:true,
 current_complete_family_requires:[112,109,109],pure_virtual_OWIN_shortcuts_forbidden:true,
 finalizer_materializes_only_pure_books_and_general_counter_recipe:true,ordinary_strategy_claimed:false,schedules});
return outputs;
}