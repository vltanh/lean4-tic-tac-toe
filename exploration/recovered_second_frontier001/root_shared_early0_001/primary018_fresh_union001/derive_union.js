function derivePrimary018Union(u,refs){
"use strict";
const RP={"prior_union":{"git_blob":"06bc6d450341598ad097909d2c03b89faf0a58ef","bytes":262108,"sha256":"c856d301531deef1cb6fe94a20938942bab7855300d825b21c3faa4181a8db40"},"repair004":{"git_blob":"e9e85f83f38f2c61c154b6a29cf23460c2b8fb7f","bytes":42309,"sha256":"3ba64e059c4abd06ae7bdd38bc22206f8e9360ed1b6424a51322e5bded5c8571"},"parent_targets":{"git_blob":"c9af6a8bacb7c7e5fdc660f53566a1563b32312b","bytes":81393,"sha256":"d4a9a83e53ca81d75deeb2288d0e398bc355ec216af1f2d3e507009906cb45e6"},"compact":{"git_blob":"548298f2289d2517a87a959ba26a752533fba069","bytes":659974,"sha256":"dbd63df9509ac7798d43cf471e488dbbc943e02faef459451001c0b56bee8b58"},"targets017":{"git_blob":"79722ac782fe742423e8b2ca315e083b2c9a6153","bytes":40700,"sha256":"b1e3abfd4afa257e3ec95a636cb0550fcbdcffd27dc9fc06a6d9fda6d6bffd9d"},"targets018":{"git_blob":"3f6782eac3c446165010c9ef50b40598431d5e5f","bytes":62932,"sha256":"310a44eb16d9f20f5e2029d27f5cad84eeae8d1cdf0bb70d7734949e68b70a6a"},"original018":{"git_blob":"3bf2c2075c09ccde0b293ed7cdeb278fed3c40ae","bytes":121416,"sha256":"0df2ada6e001f8f68b42961abbe782f10ea552eb1bb75f2f34138129a559a6af"},"report018":{"git_blob":"f55b7432760007592849d91b3c03ec993338fcfb","bytes":1201,"sha256":"a9db43cd60ce70b8b207b081b30f96d0732333b2ad795a49f84539b78657653d"},"recovery018":{"git_blob":"2db2e1ddbdff833a6de08d1d5323d52b88f427f8","bytes":4601,"sha256":"e8960ccab2636c510f0e6b79acac806d04eb6c72e7fa662c8aef32b4f99619d2"},"geometry":{"git_blob":"a0923d67b2b00840ccdebccf6af46f66c9bff266","bytes":910,"sha256":"354e1afebfe52c44a043cff113d519cafc90616cb01517880a5b6229209e4b60"},"matching":{"git_blob":"647b1495a6075256a43ad8c6b07eb58896decd25","bytes":1533,"sha256":"5b865ed6e0a1c40d710f78e882f3914fcbbd7c62c87102b3fd28ca88e2f78f82"},"XY":{"git_blob":"02c4db71aba2c2e244d4420f97b60374228d6b9f","bytes":365,"sha256":"60bc7a8dd03c04aafb701a0e18debfd72dffeb28f98409d6a153c4618267f9be"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>u.rawMeta(u.bytes(s));
eq(Object.keys(refs).sort(),Object.keys(RP).sort(),"Exact input roster");
for(const[k,p]of Object.entries(RP))u.checked(u.bytes(refs[k]),p);
const prior=u.parse(refs.prior_union),repair=u.parse(refs.repair004),parent=u.parse(refs.parent_targets),compact=u.parse(refs.compact),t17=u.parse(refs.targets017),t18=u.parse(refs.targets018),original=u.parse(refs.original018),report=u.parse(refs.report018),recovery=u.parse(refs.recovery018);
const geom=eval("("+refs.geometry+")")({}),tools=eval("("+refs.matching+")")(geom.lines),XY=eval("("+refs.XY+")"),B=geom.B,sort=a=>a.slice().sort((a,b)=>a-b);
const base=[0,1,34,60,120],before=[4,30,31,32,33,62,91],variables=B.filter(p=>!base.includes(p)&&!before.includes(p)),frame={name:"alternate30_counter32_h8",base_x:base,before_o:before,degree:3,raw:234136,variables};
for(const d of [prior,repair,parent,compact,t17,t18,original])eq(d.frame,frame,"Exact primary H8 frame");
ok(t17.target_count===7133&&t18.target_count===3337&&parent.target_count===60395,"Frozen nested domains");
function bits(s,n,encoding="LSB0-COLEX-BITSET-V1"){ok(s.encoding===encoding&&s.universe===234136&&s.bytes===29267,"Exact bitset shape");const b=u.b64decode(s.base64);eq(u.b64encode(b),s.base64,"Canonical base64");u.checked(b,s);let c=0;for(const x of b){let z=x;while(z){c+=z&1;z>>>=1;}}ok(c===n,"Exact bit count");if(Object.hasOwn(s,"set_bits"))ok(s.set_bits===c,"Recorded set bits");return b;}
const has=(b,i)=>!!(b[i>>3]&(1<<(i&7))),set=(b,i)=>{b[i>>3]|=1<<(i&7);};
const parentBits=bits(parent.target_mask,60395),targetBits=bits(t17.target_mask,7133),target18=bits(t18.target_mask,3337),priorUnknown=bits(prior.unknown_bitset,3363),oldUnknown=bits(repair.unknown_bitset,3337),originalUnknown=bits(original.unknown_bitset,1670,"LSB0-COLEX-UNKNOWN-BITSET-V1");
eq([...target18],[...oldUnknown],"018 literal target equals exact Hall004 residual");eq([...bits(compact.unknown_bitset,7133)],[...targetBits],"Base compact complement is the 7133 domain");
for(let i=0;i<234136;i++){ok(!has(targetBits,i)||has(parentBits,i),"7133 subset60395");ok(!has(target18,i)||has(priorUnknown,i),"3337 subset3363");ok(!has(priorUnknown,i)||has(targetBits,i),"3363 subset7133");ok(!has(originalUnknown,i)||has(target18,i),"Current unknown subset3337");}
ok(compact.candidate_covered_targets===53262&&prior.candidate_covered_targets===3770&&repair.additional_candidate_covered===26,"Prior coverage premise counts");
ok(original.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&original.supports.length===1096&&original.candidate_only===true&&original.complete_source===false&&original.saved_selectors_used===false,"Exact archived018 candidate shape");
ok(original.target_count===3337&&original.candidate_covered_targets===1667&&report.unknown===1670&&report.retained_originals===1096,"Original018 counts");
eq(original.target_file,pin(refs.targets018),"Original target identity");ok(report.import_rows===0&&report.import_cursor===0&&report.import_complete===true&&report.prior_coverage_imported===false,"Zero prior imports");
ok(recovery.clean_original_execution===true&&recovery.candidate_only===true&&recovery.source_completion_accepted===false&&recovery.candidate_covered_targets_total===1667&&recovery.unknown_targets_total===1670,"Authenticated archived candidate-only recovery");
const rows=[],origins=[],map=new Map(),ids={original:[],originalXY:[],prior:[],repair:[]};
function key(row){return JSON.stringify(row);}
function shape(row){ok(Array.isArray(row)&&row.length===3,"Row triple");const[o,a,m]=row;ok(Array.isArray(o)&&o.length===8&&new Set(o).size===8&&o.every(x=>Number.isInteger(x)&&x>=0&&x<125)&&u.same(o,sort(o)),"Final O8 set");ok(before.every(p=>o.includes(p))&&!base.some(p=>o.includes(p)),"Exact O7 prefix and fixed X disjoint");ok(Number.isInteger(a)&&a>=0&&a<3&&Array.isArray(m)&&m.length===5&&m.every(v=>Number.isInteger(v)&&v>=0&&v<2**25),"Flat mask shape");for(const p of o){const c=[p/25|0,(p/5|0)%5,p%5],ij=c.filter((_,i)=>i!==a);ok(!(m[c[a]]&(1<<(5*ij[0]+ij[1]))),"No O cell allocated to local masks");}}
function add(row,origin){shape(row);const k=key(row);if(map.has(k))return map.get(k);const id=rows.length;map.set(k,id);rows.push(row);origins.push(origin);return id;}
for(let i=0;i<original.supports.length;i++)ids.original.push(add(original.supports[i],{source:"original018",source_row:i,XY:false}));
ids.originalXY.push(...ids.original);
for(let i=0;i<original.supports.length;i++)ids.originalXY.push(add(XY(original.supports[i]),{source:"original018",source_row:i,XY:true}));
for(const[source,d]of [["prior",prior],["repair",repair]])for(let i=0;i<d.supports.length;i++)ids[source].push(add(d.supports[i],{source:source==="prior"?"prior_union":"repair004",source_row:i,XY:false}));
for(const n of Object.keys(ids))ids[n]=[...new Set(ids[n])];
for(const n of ["prior","repair"]){const s=new Set(ids[n]);for(const id of s){const q=map.get(key(XY(rows[id])));ok(q!==undefined&&s.has(q),"Prior pool exact XY closure");}}
const prepared=rows.map(tools.prepare);for(const p of prepared)ok(!base.some(v=>p.excluded[v]),"No fixed X cell reserved");
const triples=new Map(),xs=new Map();let i=0;for(let k=2;k<variables.length;k++)for(let j=1;j<k;j++)for(let a=0;a<j;a++,i++)if(has(targetBits,i)){const v=[variables[a],variables[j],variables[k]],x=sort(base.concat(v));const st=geom.status(x,before);ok(st.max<=3&&st.holes.length===0,"All old residual X8 boards quiet");triples.set(i,v);xs.set(i,x);}
ok(i===234136&&xs.size===7133,"All colex targets enumerated exactly");
const pos=new Map(variables.map((v,i)=>[v,i])),choose2=n=>n*(n-1)/2,choose3=n=>n*(n-1)*(n-2)/6,xy=p=>25*((p/5|0)%5)+5*(p/25|0)+p%5;
function mirror(index){const v=sort(triples.get(index).map(xy).map(v=>pos.get(v)));return v[0]+choose2(v[1])+choose3(v[2]);}
for(const index of xs.keys())ok(xs.has(mirror(index)),"Original7133 domain XY invariant");
const resultBits=new Uint8Array(29267),observed018=new Uint8Array(29267),observedPrior=new Uint8Array(29267),witnesses=[],membership=[],rowWitness=new Map(),cache=new Int8Array(rows.length);
const counts={prior_union:0,repair004_on7133:0,prior_union_plus_repair004:0,original018_on7133:0,original018_plus_XY_on7133:0,original018_on3337:0,original018_plus_XY_on3337:0,original018_overlap_prior:0,XY_increment_over_original018:0,union:0};
for(const[index,x]of xs){
cache.fill(0);
function find(group){for(const id of group){let v=cache[id];if(!v){v=tools.match(prepared[id],x)?1:-1;cache[id]=v;}if(v===1)return id;}return -1;}
const old=find(ids.prior),repairHit=find(ids.repair),cur=find(ids.original),curXY=find(ids.originalXY),oldHit=old>=0||repairHit>=0;
ok((old<0)===has(priorUnknown,index),"Prior1752 coverage freshly reproduced");ok(!oldHit===has(oldUnknown,index),"Prior1752+Hall004 coverage freshly reproduced");
if(old>=0)counts.prior_union++;if(repairHit>=0)counts.repair004_on7133++;if(oldHit)counts.prior_union_plus_repair004++;
if(cur>=0)counts.original018_on7133++;if(curXY>=0)counts.original018_plus_XY_on7133++;
if(cur>=0&&oldHit)counts.original018_overlap_prior++;if(cur<0&&curXY>=0)counts.XY_increment_over_original018++;
if(has(target18,index)){if(cur>=0)counts.original018_on3337++;else set(observed018,index);if(curXY>=0)counts.original018_plus_XY_on3337++;}
if(!oldHit)set(observedPrior,index);
const selected=curXY>=0?curXY:old>=0?old:repairHit;
membership.push([index,old>=0?1:0,repairHit>=0?1:0,cur>=0?1:0,curXY>=0?1:0]);
if(selected<0)set(resultBits,index);else{counts.union++;witnesses.push([index,selected]);if(!rowWitness.has(selected))rowWitness.set(selected,index);}
}
eq([...observed018],[...originalUnknown],"Original018 exact residual independently reconstructed");eq([...observedPrior],[...oldUnknown],"Prior exact residual independently reconstructed");
ok(counts.prior_union===3770&&counts.prior_union_plus_repair004===3796&&counts.original018_on3337===1667,"Exact original counts");
const retained=new Set(witnesses.map(v=>v[1]));for(const id of [...retained]){const q=map.get(key(XY(rows[id])));ok(q!==undefined,"Global XY row exists");retained.add(q);if(!rowWitness.has(q))rowWitness.set(q,mirror(rowWitness.get(id)));}
const kept=[...retained].sort((a,b)=>a-b),newId=new Map(kept.map((v,i)=>[v,i])),support=kept.map(id=>rows[id]),origin=kept.map(id=>origins[id]);
for(const id of kept)ok(tools.match(prepared[id],xs.get(rowWitness.get(id))),"Every retained row has a fresh actual crossing witness");
const unknown=[...xs.keys()].filter(i=>has(resultBits,i)),hist={},frequency={},pairs={};let orbits=0;for(const index of unknown){const mi=mirror(index);ok(has(resultBits,mi),"Fresh union residual XY invariant");if(index<=mi)orbits++;const v=triples.get(index),st=geom.status(xs.get(index),before);hist[st.max]=(hist[st.max]||0)+1;for(const p of v)frequency[p]=(frequency[p]||0)+1;for(let a=0;a<3;a++)for(let b=a+1;b<3;b++){const k=v[a]+","+v[b];pairs[k]=(pairs[k]||0)+1;}}
function bitRecord(b){return{encoding:"LSB0-COLEX-BITSET-V1",universe:234136,...u.rawMeta(b),set_bits:unknown.length,base64:u.b64encode(b)};}
const bitset=bitRecord(resultBits),inputPins=Object.fromEntries(Object.entries(refs).map(([k,s])=>[k,pin(s)]));
const candidate={format:"PRIMARY018-FRESH-UNION-PROPOSALS-V1",candidate_only:true,complete_source:false,frame,supports:support,origins:origin,XY_closed:true,target_file:pin(refs.targets017),target_count:7133,candidate_covered_targets:counts.union,unknown_targets:unknown.length,unknown_bitset:bitset,prior_frozen_candidate_covered:53262,full60395_candidate_covered:53262+counts.union,source_inputs:inputPins,saved_selectors_used:false,fresh_actual_crossing_matching:true,fresh_native_or_public_execution:false};
const audit={format:"PRIMARY018-FRESH-UNION-AUDIT-V1",candidate_only:true,complete_source:false,input_pins:inputPins,counts,raw_union_rows:rows.length,selected_witness_rows:kept.length,matching_queries:tools.attempts(),original018_coverage_reproduced_exactly:true,prior1752_and_Hall004_coverage_reproduced_exactly:true,prior_frozen_candidate_covered:53262,full60395_candidate_covered:53262+counts.union,unknown_targets:unknown.length,unknown_bitset:bitset,residual_XY_orbits:orbits,residual_live_X8_max:hist,residual_cell_frequency:frequency,residual_pair_frequency:pairs,hard_pair20_100:unknown.filter(i=>{const v=triples.get(i);return v.includes(20)&&v.includes(100);}),witnesses:witnesses.map(([i,id])=>[i,newId.get(id)]),row_witnesses:kept.map(id=>[newId.get(id),rowWitness.get(id)]),overlap_membership:membership,new_original_output_retrievals:0,new_native_or_public_execution:false,new_local_game_replay:false,source_validity_inherited:false,primary3800_source_mutated:false,old_018_target_mutated:false};
return{candidates:u.encoded(candidate),audit:u.encoded(audit)};
}
