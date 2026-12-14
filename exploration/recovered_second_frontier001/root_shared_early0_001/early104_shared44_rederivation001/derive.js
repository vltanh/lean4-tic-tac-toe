function makeShared44Rederivation(u,git,refs){
"use strict";
const PINS={"input/pins.json":{"git_blob":"50af4fa4337e12b55775d9c16b3aaf1a6252431c","bytes":8424,"sha256":"57f3f4327075b96864528a706731a1e5672a2c0c510f5f06cb7934cf854939d3"},"input/inputs/targets.json":{"git_blob":"cfd43cb0d1fce925207b07e2e842c3e5e1a6cb3f","bytes":380894,"sha256":"dd20eecb4172b8e2fe4913627015a89e176624ed002eec69e1bc5bbfc9938985"},"input/inputs/families.json":{"git_blob":"2ab9f0d9f9c231fb86eb9cda6f9c711de25b3371","bytes":41521,"sha256":"b809f25bcf0296f389421056df1fa57645cc22a920c02d0de553226b1fbdce48"},"input/inputs/proposals.json":{"git_blob":"9c634667a481e799e47db49a778ac6f0e972c767","bytes":55946,"sha256":"8eec7f137ab8ba820fc532a1924d0a7df07c731cfebdd3e52936600ed0a21234"},"input/inputs/pilot_schedule.json":{"git_blob":"7a8f9f88cd307f22e89ac7fd12f596e406f9605b","bytes":59981,"sha256":"7f57406f0ed0c70f79b7cce1e471bb60d9a615e2338d6fe510e6704cd5a33dba"},"output/h7/candidates.json":{"git_blob":"9ef1d7999639333274e9f8fcedd3adf7ebd42100","bytes":45890,"sha256":"0a22c16f3c479b301e4e93c56ae67498935425f4251080c4f0e5149c57f97ad5"},"output/virtual_x32/candidates.json":{"git_blob":"1021569202c7e035ac162c5979cf8531d3325e87","bytes":59428,"sha256":"e46b7c3b7eba68be45872eaed86f72ce5df5983ab1e69065695ec48c827a3de0"},"output/virtual_x34/candidates.json":{"git_blob":"de19b990ce4ca2e20b188d0dde38fdd72a2c2212","bytes":56406,"sha256":"51ace353785321c36e66849ea988c55aefbdb80f797193ffc53cb34f308f5ece"},"output/h7/inputs.json":{"git_blob":"452509c67098ad614924d0dd8ec4861d7e08acb6","bytes":2577,"sha256":"3384606c1994fd7944d3bd1c1427d4088f809fb46fbb63c85a0c2a57275a7d32"},"output/virtual_x32/inputs.json":{"git_blob":"ce4d51fddfe77a9e5dde9730f24d07b2f308167e","bytes":2526,"sha256":"3e222ba998ddd7903009eb8d949f2f897fc99c57da3c1eb3c7672a56620509e5"},"output/virtual_x34/inputs.json":{"git_blob":"1d3367d693d80857e4062bfd6a96b77baecceeb3","bytes":2526,"sha256":"9d323a8423fb16ae455da648cc414846178f9b3955579bf3626abae4bc87a39e"},"output/h7/report.json":{"git_blob":"38b4c3ac4383b422df99ce5d648f7e8443cc40e8","bytes":1436,"sha256":"73e5b7e1452a6cff7935c6c0086fa5370515e0cf0a4178eb6fffaf9a5697e053"},"output/virtual_x32/report.json":{"git_blob":"41d7f1598cda6d092c2f5c6715890ccb791522d6","bytes":1502,"sha256":"39e39cb5a796457831046b96bbbd2edec2f369c3d02f2884d12f62aad88acbd3"},"output/virtual_x34/report.json":{"git_blob":"61bd32842055941ba827695074b8365410440d78","bytes":1479,"sha256":"0d0e5cd6d34d64d625dced03bcddd15aca2d4311a8db2ccd39d9e0e81d292f97"},"output/h7/state.json":{"git_blob":"71f83626ed8f842b39c8de26b6f9999f63131e09","bytes":2610,"sha256":"31183f996a73472e02b2a9577b618b59b205962c548c9dae6b896355f310c5cf"},"output/virtual_x32/state.json":{"git_blob":"50f9b409af3357415d778e19be52eb835bfec2f2","bytes":2559,"sha256":"b5e1c6a092227e3ed82599c3c2264e494087bbe0174c4b907695b1b22db784e7"},"output/virtual_x34/state.json":{"git_blob":"955606215cb3dc13dcbed87f421a287e1eedab31","bytes":2558,"sha256":"8698c892b7d6995fc1c635ec907184d5c8cf74871b779833aa34b90554054d80"},"output/h7/positive.jsonl":{"git_blob":"5ea106fb0538e7365728873a1da990bf8d899f90","bytes":105010,"sha256":"c4737ed7a735a03cc10f049854de76e2e8a077f9e9c9a857d8f84f077179dd5d"},"output/virtual_x32/positive.jsonl":{"git_blob":"92796d9b5da64e1b178e168a32ead2bf2dabcbd3","bytes":160096,"sha256":"29d715630ee675d78d4800765d68bab393478cfc0318102828108ed05af7abc6"},"output/virtual_x34/positive.jsonl":{"git_blob":"483c8df16c708ab6aeb5bbdbc119f488461fb7d8","bytes":150245,"sha256":"61f0e163c34a9032d0de1e71176b430ab5871a9dfcb6232e5f1b37a8ccaa156a"},"output/h7/attempts.jsonl":{"git_blob":"c98a7c5c487ae88c18313574572483cef7abbdfd","bytes":114899,"sha256":"ce314732ee59c7d5b4358c5d379979ece5a2ab816cf38248af1db4355ec729b0"},"output/virtual_x32/attempts.jsonl":{"git_blob":"1cd96108019be512fadf864144e3b857a23082da","bytes":201866,"sha256":"579b1834056a753fe3661e2ab9b1d9b26be55448239b8eb832eecbfa574bd46d"},"output/virtual_x34/attempts.jsonl":{"git_blob":"7f6e9fb69fdf529dbaee4407ec8bbbe4f751592d","bytes":204655,"sha256":"2155e8b5e88b63caf7febdf292af73649d8e0d52d21f339d9d63aec1b8e1dbbe"},"output/virtual_x34/public_check_unknown.jsonl":{"git_blob":"dfa964b25dff0f64a803cc2e267e30be9b69d94b","bytes":613,"sha256":"cbca62a9b1b6b0ea02a84d0b6134a3b9ca212365e4bec553fb6d605434d7d99e"},"output/route_candidates.json":{"git_blob":"426a2c95879ce08db215efcabfa079dd6111b6f2","bytes":870814,"sha256":"7b185d890610f3f787459991b7c329aa6a0d61411be161777923753c90c6e2de"},"output/recovered_receipt.json":{"git_blob":"744d8a0bcf963f73265662b1bb8fb6f579f7234d","bytes":3296,"sha256":"5c6ee915d51151cb5aecc7508c7629ce675a3eb72f92a4da13a5c70c17995bef"},"geometry":{"git_blob":"20def01e310a5aff3fe19f0a6732c07dcebe3518","bytes":2873,"sha256":"860bf98147905a132dfac6be2535e83ade18b94f824f20bbdd16da0222107614"},"local":{"git_blob":"34d8b8c2ff7754c601af9318363f8c454bf60b9f","bytes":1912,"sha256":"05cd0abd7a2850aabd190dce17c5fdc08bb67e7cfed5f91732577bd03464bf5d"}};
const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
eq(Object.keys(refs).sort(),Object.keys(PINS).sort(),"Exact raw-reference set");
for(const[k,p]of Object.entries(PINS))eq(pin(refs[k]),p,"Raw pin "+k);
const G=eval("("+refs.geometry+")")(),local=eval("("+refs.local+")"),B=G.B,C=G.C,sort=G.sort;
const parse=k=>u.parse(refs[k]),names=["h7","virtual_x32","virtual_x34"];
const targets=parse("input/inputs/targets.json"),seeds=parse("input/inputs/proposals.json"),schedule=parse("input/inputs/pilot_schedule.json"),oldFamilies=parse("input/inputs/families.json");
const familyValues=[2,3,19,22,23,35,36,38,41,42,43,44,46,48,49,55,56,58,61,63,64,66,71,74,79,81,82,83,84,86,93,95,97,102,103,108,109,111,114,115,117,121,122,123],familySet=new Set(familyValues);
const base=[[0,1,20,60,120],[0,1,20,32,60,90,120],[0,1,20,34,60,90,120]],before=[[4,31,33,62,91,104],[4,30,31,33,34,62,91,104],[4,30,31,32,33,62,91,104]],roles=["H7_DIRECT","PURE_VIRTUAL_X32","PURE_VIRTUAL_X34"];
eq(targets.family_values,familyValues,"Literal44 scope");eq(oldFamilies.family_values,familyValues,"Old families");
ok(targets.candidate_only===true&&targets.complete_source===false,"Candidate targets");
const O5=[4,31,33,62,91],fixed=[0,1,120],h6vars=B.filter(p=>![...fixed,...O5].includes(p));
function h6index(x){const z=sort(x.filter(p=>!fixed.includes(p)).map(p=>h6vars.indexOf(p)));ok(z.length===3&&z[0]>=0,"H6 indexing");return z[0]+z[1]*(z[1]-1)/2+z[2]*(z[2]-1)*(z[2]-2)/6;}
function cells(a,n){ok(Array.isArray(a)&&a.length===n&&a.every(p=>Number.isInteger(p)&&p>=0&&p<125),"Cells");eq(a,sort([...new Set(a)]),"Sorted unique cells");}
function rowCheck(row,fi){ok(Array.isArray(row)&&row.length===3&&[0,1,2].includes(row[1]),"Flat row");cells(row[0],before[fi].length+1);ok(row[2].length===5&&row[2].every(h=>Number.isInteger(h)&&h>=0&&h<(1<<25)),"Plane masks");ok(before[fi].every(p=>row[0].includes(p))&&!base[fi].some(p=>row[0].includes(p)),"Actual frame O set");const prep=G.prepare(row,base[fi],before[fi]);ok(prep!==null,"Disjoint local support");return prep;}
function jsonl(raw,cap){ok(typeof raw==="string"&&raw.length<=cap&&(!raw||raw.endsWith("\n")),"Whole bounded journal");return raw?raw.trimEnd().split("\n").map(s=>u.parse(s)):[];}
const frames=names.map((name,fi)=>{
 const table=parse("output/"+name+"/candidates.json"),report=parse("output/"+name+"/report.json"),lease=parse("output/"+name+"/inputs.json"),state=parse("output/"+name+"/state.json");
 const variables=B.filter(p=>![...base[fi],...before[fi]].includes(p)),boards=[],pairs=[],selected=[],flags=[],holes=[];
 for(let j=1;j<variables.length;j++)for(let i=0;i<j;i++){
  const index=i+j*(j-1)/2,x=sort([...base[fi],variables[i],variables[j]]),st=G.status(x,before[fi]),win=G.won(x);
  eq(index,boards.length,"Colex2");boards.push(x);pairs.push([variables[i],variables[j]]);flags.push(win?1:st.holes.length?2:st.fork?3:0);holes.push(st.holes);
  if((familySet.has(variables[i])||familySet.has(variables[j]))&&!(fi===0&&(variables[i]===90||variables[j]===90))){ok(!win&&st.holes.length<=1,"Selected X-before-O timing");selected.push(index);}
 }
 const raw=boards.length,spec={name:"early104_shared44_"+name,base_x:base[fi],before_o:before[fi],degree:2,variables,raw};
 eq(spec,targets.frames[fi].frame,"Frozen frame");eq(table.frame,spec,"Current frame");eq(lease.frame,spec,"Lease frame");
 eq(targets.frames[fi].selected_colex_pairs,selected.map(i=>[i,...pairs[i]]),"Fresh selected pairs");
 const mask=new Uint8Array(Math.ceil(raw/8));for(const i of selected)mask[i>>3]|=1<<(i&7);
 const selection={mode:"only_pinned_bitset",encoding:"LSB0-COLEX-BITSET-V1",universe:raw,...u.rawMeta(mask),set_bits:selected.length,base64:u.b64encode(mask)};
 eq(selection,targets.frames[fi].selection,"Fresh target mask");eq(selection,table.target_selection,"Table selection");eq(selection,lease.target_selection,"Lease selection");
 for(const item of[table,lease]){ok(item.candidate_only===true&&item.complete_source===false,"Current candidate only");eq(item.family_values,familyValues,"Families");eq(item.frame_role,roles[fi],"Frame role");eq(item.fixed_reply,null,"Variable legal replies");eq(item.scope_name,name,"Scope");eq(item.target_count,selected.length,"Target count");
  eq(item.inputs,u.rawMeta(u.bytes(refs["input/pins.json"])),"Exact runtime roster");eq(item.seed_file,u.rawMeta(u.bytes(refs["input/inputs/proposals.json"])),"Seed pin");eq(item.target_file,u.rawMeta(u.bytes(refs["input/inputs/targets.json"])),"Target pin");eq(item.schedule_file,u.rawMeta(u.bytes(refs["input/inputs/pilot_schedule.json"])),"Schedule pin");}
 eq(state.identity,lease,"State lease");ok(table.saved_selectors_used===false&&table.finite_books_materialized===false,"No imported selectors/source");
 const rows=table.supports,preps=rows.map(r=>rowCheck(r,fi));eq(new Set(rows.map(r=>JSON.stringify(r))).size,rows.length,"Unique retained originals");
 const positives=jsonl(refs["output/"+name+"/positive.jsonl"],1<<20),attempts=jsonl(refs["output/"+name+"/attempts.jsonl"],512<<10),unknowns=fi===2?jsonl(refs["output/virtual_x34/public_check_unknown.jsonl"],32<<10):[];
 eq(positives.length,rows.length,"Positive row count");eq(rows,positives.map(e=>e.row),"Original positive row order");
 const frameHash=u.sha(u.bytes(u.encoded(spec)));
 for(const e of positives){ok(e.candidate_only===true&&e.public_checked===true&&e.frame_sha256===frameHash,"Archived positive claims/identity");ok(Number.isInteger(e.witness)&&e.witness>=0&&e.witness<raw&&Number.isInteger(e.candidate_gain)&&e.candidate_gain>0,"Positive witness/gain");eq(e.witness_x,boards[e.witness],"Witness actual X");}
 eq(raw,[6441,5995,5995][fi],"Raw count");eq(selected.length,[3982,3850,3850][fi],"Selected count");eq(rows.length,[318,467,438][fi],"Original support count");
 return{name,fi,spec,table,report,lease,state,variables,boards,pairs,selected,selectedSet:new Set(selected),flags,holes,rows,preps,positives,attempts,unknowns,frameHash};
});
function pop(n){let k=0;for(;n;n&=n-1)k++;return k;}
function cmp(a,b){if(Array.isArray(a)){for(let i=0;i<Math.min(a.length,b.length);i++){const z=cmp(a[i],b[i]);if(z)return z;}return a.length-b.length;}return a-b;}
const gameMap=new Map(),sliceRefs=[];
function addGames(row,fi,ri,projection){
 const [o,a,m]=row;
 for(let z=0;z<5;z++){
  const es=[];
  for(const line of G.L)if(line.every(p=>C[p][a]===z)&&!line.some(p=>o.includes(p))){
   let bits=0;for(const p of line){const ij=C[p].filter((_,k)=>k!==a),bit=1<<(5*ij[0]+ij[1]);if(m[z]&bit)bits|=bit;}es.push(bits);
  }
  const edges=[...new Set(es)].sort((a,b)=>a-b),key=edges.join(",");
  if(!gameMap.has(key))gameMap.set(key,{edges,origins:[]});
  gameMap.get(key).origins.push([fi,ri,projection,z]);sliceRefs.push([fi,ri,projection,z,key]);
 }
}
frames.forEach(f=>f.rows.forEach((row,ri)=>{addGames(row,f.fi,ri,"canonical");addGames(G.transform(row),f.fi,ri,"xy");}));
const games=[...gameMap.entries()].sort(([a],[b])=>a<b?-1:a>b?1:0).map(([key,g],id)=>({id,key,edges:g.edges,origins:g.origins}));
function localBatch(start,end){
 ok(Number.isInteger(start)&&Number.isInteger(end)&&0<=start&&start<end&&end<=games.length&&end-start<=200,"Local slice bounds");
 const results=[];
 for(const game of games.slice(start,end)){const q=local(game.edges.slice(),{nodes:1000000,memo:250000,millis:10000});ok(q.result===true,"Fresh local failed/UNKNOWN "+game.id);
  results.push({id:game.id,edge_sha256:u.sha(u.bytes(u.encoded(game.edges))),result:true,nodes:q.nodes,memo:q.memo,pairing:q.pairing});}
 return{format:"SHARED44-FRESH-LOCAL-SLICE-V1",start,end,results};
}
function frame(fi){
 ok(Number.isInteger(fi)&&fi>=0&&fi<3,"Frame id");const f=frames[fi],selector=Array(f.boards.length).fill(0),admissions=[];let queries=0;
 f.rows.forEach((row,k)=>{
  let gain=0,witness=-1;const reply=row[0].find(p=>!before[fi].includes(p));
  for(let i=0;i<selector.length;i++)if(!selector[i]&&f.flags[i]!==1){queries++;if(G.match(f.preps[k],f.boards[i])){
   ok(!f.boards[i].includes(reply)&&(!f.holes[i].length||f.holes[i].length===1&&f.holes[i][0]===reply),"Matching legal forced reply");
   selector[i]=k+1;gain++;if(witness<0)witness=i;
  }}
  const e=f.positives[k];eq(gain,e.candidate_gain,"Fresh journal gain "+fi+"/"+k);eq(witness,e.witness,"Fresh first journal witness "+fi+"/"+k);
  admissions.push([k+1,witness,gain]);
 });
 eq(selector,f.table.proposal_selector,"Fresh full raw selector "+fi);
 const missing=f.selected.filter(i=>!selector[i]),bits=new Uint8Array(Math.ceil(selector.length/8));for(const i of missing)bits[i>>3]|=1<<(i&7);
 const unknown={encoding:"LSB0-COLEX-UNKNOWN-BITSET-V1",universe:selector.length,...u.rawMeta(bits),set_bits:missing.length,base64:u.b64encode(bits)};
 eq(unknown,f.table.unknown_bitset,"Unknown bitset");eq(f.table.domain_coverage,{raw:selector.length,required:selector.length-f.flags.filter(x=>x===1).length,covered:selector.filter(Boolean).length},"All-domain count");eq(f.table.candidate_covered_targets,f.selected.length-missing.length,"Current coverage");
 const imports=seeds.frames[fi].supports.slice().sort((a,b)=>a[2].reduce((s,h)=>s+pop(h),0)-b[2].reduce((s,h)=>s+pop(h),0)||cmp(a,b));
 eq(u.sha(u.bytes(u.encoded(imports))),f.lease.import_pool_sha256,"Exact import normalization/order");eq(f.state.import_cursor,imports.length,"Completed imports");
 const positiveByOrigin=new Map(),originCounts={current_frame_proposal:0,native_search:0};
 for(let k=0;k<f.positives.length;k++){
  const e=f.positives[k],o=e.origin;ok(o&&Object.hasOwn(originCounts,o.kind),"Positive origin kind");originCounts[o.kind]++;
  if(o.kind==="current_frame_proposal"){ok(Number.isInteger(o.index)&&o.index>=0&&o.index<imports.length,"Import origin index");eq(e.row,imports[o.index],"Imported original row");}
  else{ok(f.selectedSet.has(o.index)&&o.reply===e.row[0].find(p=>!before[fi].includes(p)),"Native actual origin");ok(G.match(f.preps[k],f.boards[o.index]),"Native positive actual crossing");const key=o.index+"/"+o.reply;ok(!positiveByOrigin.has(key),"Unique positive query origin");positiveByOrigin.set(key,k);}
 }
 const counts=new Map(),tried=new Map(),events=[],passCounts=[0,0],passPositive=[0,0],passFamilies=[new Set(),new Set()],seenPositive=new Set();let lastPass=1,repeats=0;
 const preferred=[24,124,80,40,103,23,84,44,104,100,20],allowed=preferred.filter(p=>![...base[fi],...before[fi]].includes(p));allowed.push(...B.filter(p=>![...base[fi],...before[fi],...allowed].includes(p)));
 for(let ei=0;ei<f.attempts.length;ei++){
  const e=f.attempts[ei],i=e.index;ok(e.candidate_only===true&&e.frame_sha256===f.frameHash&&f.selectedSet.has(i),"Attempt identity/domain");eq(e.x,f.boards[i],"Attempt actual X");eq(e.family_values,f.pairs[i].filter(p=>familySet.has(p)),"Attempt families");
  ok([1,2].includes(e.pass)&&e.pass>=lastPass,"Pass order");lastPass=e.pass;passCounts[e.pass-1]++;e.family_values.forEach(v=>passFamilies[e.pass-1].add(v));
  const n=counts.get(i)||0,seen=tried.get(i)||new Set();let choices;
  if(f.holes[i].length)choices=f.holes[i].length===1?f.holes[i].filter(p=>allowed.includes(p)):[];
  else{choices=allowed.filter(p=>!f.boards[i].includes(p));const r=((e.pass-1)*2+n)%choices.length;choices=choices.slice(r).concat(choices.slice(0,r));}
  const fresh=choices.filter(p=>!seen.has(p)),q=fresh.length?fresh[0]:choices.length?choices[n%choices.length]:null;
  eq(e.reply,q,"Deterministic attempted reply "+fi+"/"+ei);ok(["UNKNOWN","POSITIVE","NO_LEGAL_SINGLE_BLOCK"].includes(e.result),"Attempt result");
  if(q===null)eq(e.result,"NO_LEGAL_SINGLE_BLOCK","No legal reply");else{ok(!f.boards[i].includes(q)&&!before[fi].includes(q),"Actual reply legality");eq(e.growth,8,"Growth");const axes=[0,1,2].sort((a,b)=>((a-n-e.pass)%3+3)%3-((b-n-e.pass)%3+3)%3);eq(e.axes,axes,"Attempt axis order");if(seen.has(q))repeats++;seen.add(q);}
  if(e.result==="POSITIVE"){const key=i+"/"+q;ok(positiveByOrigin.has(key)&&!seenPositive.has(key),"Positive query journal linkage");seenPositive.add(key);passPositive[e.pass-1]++;}
  counts.set(i,n+1);tried.set(i,seen);events.push([ei,e.pass,i,q,e.result,n]);
 }
 ok(passCounts.every(n=>n<=512)&&f.attempts.length<=1024,"Bounded query history");eq(f.report.pass,2,"Final pass2");eq(f.report.queries_this_pass,passCounts[1],"Pass2 query census");eq(f.report.positive_queries_this_pass,passPositive[1],"Pass2 positive census");
 eq(f.report.queried_family_values_this_pass,sort([...passFamilies[1]]),"Pass2 family census");eq(f.report.queried_family_values_total,sort([...new Set([...passFamilies[0],...passFamilies[1]])]),"All queried families");
 eq(f.report.unknown,missing.length,"Reported unknown");eq(f.report.unknown_sample,missing.slice(0,32),"Reported sample");eq(f.report.unknown_bitset,u.rawMeta(bits),"Reported unknown pin");eq(f.report.retained_originals,f.rows.length,"Reported rows");eq(f.report.import_rows,imports.length,"Reported imports");eq(f.report.import_cursor,imports.length,"Reported cursor");ok(f.report.journal_replayed===true,"Reported journal replay");
 const unmatched=[...positiveByOrigin.keys()].filter(k=>!seenPositive.has(k));ok(unmatched.length<=2,"Only bounded interrupted positive journal window");
 for(const e of f.unknowns){ok(e.candidate_only===true&&e.result==="UNKNOWN"&&e.frame_sha256===f.frameHash&&e.reason==="public_check_time_cap","Unknown journal shape");ok(e.origin.kind==="current_frame_proposal"&&Number.isInteger(e.origin.index),"Unknown import origin");const row=imports[e.origin.index];eq(e.row_sha256,u.sha(u.bytes(u.encoded(row))),"Unknown proposal pin");ok(G.match(G.prepare(row,base[fi],before[fi]),f.boards[e.witness]),"Unknown proposal witness crossing only");}
 return{format:"SHARED44-FRESH-FRAME-V1",name:f.name,frame:fi,raw:selector.length,selected:f.selected.length,supports:f.rows.length,matching_queries:queries,all_domain_covered:selector.filter(Boolean).length,covered:f.selected.length-missing.length,unknown:missing.length,unknown_bitset:unknown,selector,admissions,admissions_sha256:u.sha(u.bytes(u.encoded(admissions))),journal:{events,attempts:f.attempts.length,positive_origins:originCounts,pass_queries:passCounts,pass_positive:passPositive,distinct_targets:counts.size,distinct_index_replies:[...tried.values()].reduce((s,t)=>s+t.size,0),repeated_index_reply_events:repeats,unmatched_positive_origins:unmatched,public_check_unknown_records:f.unknowns.length,producer_public_execution_replayed:false}};
}
function finish(frameResults,localResults){
 eq(frameResults.map(x=>x.name),names,"Three fresh frames");const lr=localResults.flatMap(x=>x.results).sort((a,b)=>a.id-b.id);eq(lr.map(x=>x.id),games.map(g=>g.id),"Every local game exactly once");lr.forEach((r,i)=>{ok(r.result===true,"Fresh local positive");eq(r.edge_sha256,u.sha(u.bytes(u.encoded(games[i].edges))),"Local game source");});
 const familyResults=[],interfaceRows=[],selectedUse=frames.map(()=>new Set()),completeValues=[];let familyCovered=0,first=0,counter=0;
 for(const v of familyValues){
  const x6=sort([...base[0],v]),cx=sort([...x6,90]),co=sort([...before[0],30]),xyx=sort(x6.map(G.xy));
  ok(!G.won(x6)&&!G.won(before[0])&&!G.won(cx)&&!G.won(co)&&G.won([...co,32,34]),"Actual route boards");eq(G.status(cx,before[0]).holes,[30],"Forced special90 reply");
  for(const move of B.filter(p=>![...x6,...before[0]].includes(p))){ok(!G.won([...x6,move]),"All initial X7 timing");first++;}
  for(const move of B.filter(p=>![...cx,...co].includes(p))){ok(!G.won([...cx,move]),"All counter X8 timing");counter++;}
  const nodes={},coverage={};
  frames.forEach((f,fi)=>{
   const moves=f.variables.filter(p=>p!==v&&!(fi===0&&p===90)),book={},unknown=[];
   for(const move of moves){const z=sort([f.variables.indexOf(v),f.variables.indexOf(move)]),i=z[0]+z[1]*(z[1]-1)/2,token=frameResults[fi].selector[i];ok(f.selectedSet.has(i),"Family selected domain");interfaceRows.push([v,fi,move,i,token]);
    if(token){const row=f.rows[token-1],q=row[0].find(p=>!before[fi].includes(p));book[String(move)]=[q,row.slice(1)];familyCovered++;}else unknown.push(move);
   }
   eq(moves.length,fi===0?112:109,"Full literal book size");nodes[f.name]={x:sort([...base[fi],v]),o:before[fi],book,unknown};coverage[f.name]=Object.keys(book).length;
  });
  const complete=names.every(n=>nodes[n].unknown.length===0);if(complete)completeValues.push(v);
  familyResults.push({family_value:v,canonical_H6_index:h6index(x6),X6:x6,before_O5:O5,O6:104,XY_H6_index:h6index(xyx),XY_X6:xyx,XY_O6:24,direct_selected_target_count:112,direct_partial_book:nodes.h7,special_X7:90,mandatory_O7:30,counter_actual_x:cx,counter_actual_o:co,counter_endpoints:[32,34],pure_virtual_books:{virtual_x32:nodes.virtual_x32,virtual_x34:nodes.virtual_x34},complete_pure_virtual_book_names:names.slice(1).filter(n=>nodes[n].unknown.length===0),all330_selected_leaves_have_candidates:complete,selected_candidate_coverage:coverage,unknown_cells:Object.fromEntries(names.map(n=>[n,nodes[n].unknown])),ordinary_strategy_claimed:false});
 }
 const route=parse("output/route_candidates.json");eq(route.families,familyResults,"Entire archived per-family book reconstruction");eq(route.complete_family_values,completeValues,"Complete families");eq(route.family_candidate_covered,familyCovered,"Covered family leaves");eq(route.family_unknown,14520-familyCovered,"Unknown family leaves");eq(route.shared_unknown,Object.fromEntries(frameResults.map(f=>[f.name,f.unknown])),"Shared unknowns");eq(first,4972,"All44 first interfaces");eq(counter,4884,"All44 counter interfaces");eq(interfaceRows.length,14520,"All family pure leaves");eq(completeValues,[41,61,64,79,81,84,93,121,123],"Nine complete candidates");
 const selectedInterfaces=interfaceRows.filter(r=>completeValues.includes(r[0]));for(const r of selectedInterfaces)selectedUse[r[1]].add(r[4]-1);
 const corpusFrames=frames.map((f,fi)=>{const used=sort([...selectedUse[fi]]),remap=new Map(used.map((n,i)=>[n,i+1]));return{name:f.name,frame:f.spec,supports:used.map(n=>f.rows[n]),origins:used.map(n=>({original_row_zero_based:n,original_token:n+1,candidate_file:PINS["output/"+f.name+"/candidates.json"]})),bindings:selectedInterfaces.filter(r=>r[1]===fi).map(([v,_,move,i,token])=>[v,move,i,remap.get(token-1)]),retained_rows:used.length};});
 let xyQueries=0;
 for(const [v,fi,move,i,token]of selectedInterfaces){const row=G.transform(frames[fi].rows[token-1]),x=frames[fi].boards[i].map(G.xy),bf=base[fi].map(G.xy),of=before[fi].map(G.xy);ok(G.match(G.prepare(row,bf,of),x),"Fresh XY complete-family crossing");const q=row[0].find(p=>!of.includes(p)),h=G.status(x,of).holes;ok(!h.length||h.length===1&&h[0]===q,"Fresh XY legal forced reply");xyQueries++;}
 const chosen=familyResults.filter(f=>completeValues.includes(f.family_value)),rootIds=chosen.flatMap(f=>[f.canonical_H6_index,f.XY_H6_index]);eq(new Set(rootIds).size,18,"Disjoint18 roots");
 const remaining=frames.map((f,fi)=>({name:f.name,frame:f.spec,indices:f.selected.filter(i=>!frameResults[fi].selector[i]),targets:f.selected.filter(i=>!frameResults[fi].selector[i]).map(i=>[i,...f.pairs[i],f.pairs[i].filter(p=>familySet.has(p))])}));
 const bundles=oldFamilies.closure_bundles.map(b=>({...b,candidate_complete_families:b.canonical_families.filter(v=>completeValues.includes(v)),all_early_families_have_candidates:b.canonical_families.every(v=>completeValues.includes(v)),ordinary_admission_required:true}));
 const totalNodes=lr.reduce((s,r)=>s+r.nodes,0),scope={canonical_families:9,actual_H6_roots:18,shared_frames:3,pure_family_bindings:selectedInterfaces.length,canonical_first_interfaces:9*113,canonical_initial_counter_interfaces:9*111,canonical_and_XY_first_interfaces:18*113,canonical_and_XY_initial_counter_interfaces:18*111,actual_free_cell_start_rank:113,no_shallow_counter_handoff_bound:true};
 const summary={format:"SHARED44-FRESH-REDERIVATION-V1",candidate_only:true,complete_source:false,ordinary_opening_complete:false,concrete_Lean_instance:false,source_receipts_adopted_as_validity:false,original_endpoint_reads:0,frames:frameResults.map(f=>({name:f.name,raw:f.raw,selected:f.selected,supports:f.supports,covered:f.covered,unknown:f.unknown,all_domain_covered:f.all_domain_covered,matching_queries:f.matching_queries,admissions_sha256:f.admissions_sha256,journal:{...f.journal,events:undefined}})),shared_selected:11682,shared_covered:frameResults.reduce((s,f)=>s+f.covered,0),shared_unknown:frameResults.reduce((s,f)=>s+f.unknown,0),family_leaves:14520,family_covered:familyCovered,family_unknown:14520-familyCovered,complete_family_values:completeValues,local_slices_canonical:1223*5,local_slices_canonical_and_XY:sliceRefs.length,distinct_local_games:games.length,local_states:totalNodes,all_local_positive:true,all_raw_selectors_rebuilt:true,all_positive_gains_and_first_witnesses_rebuilt:true,attempt_events:frameResults.reduce((s,f)=>s+f.journal.attempts,0),fresh_XY_selected_crossings:xyQueries,complete_scope:scope,complete_corpus_rows:corpusFrames.map(f=>f.retained_rows),candidate_H5_bundles:bundles.filter(b=>b.all_early_families_have_candidates).map(b=>({H5_values:b.H5_values,canonical_families:b.canonical_families,pending_O30_roots_from_design:b.pending_O30_roots})),future_native_public_runtime_admission_required:true,matching_queries:frameResults.reduce((s,f)=>s+f.matching_queries,0)+xyQueries};
 const common={candidate_only:true,complete_source:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
 return{"audit.json":u.encoded(summary),"complete9_candidates.json":u.encoded({...common,format:"EARLY104-SHARED9-COMPLETE-PROPOSALS-V1",family_values:completeValues,scope,frames:corpusFrames,families:chosen}),"remaining_targets.json":u.encoded({...common,format:"SHARED44-REMAINING-TARGETS-V1",shared_unknown:summary.shared_unknown,family_unknown:summary.family_unknown,frames:remaining,families:familyResults.map(f=>({family_value:f.family_value,canonical_H6_index:f.canonical_H6_index,XY_H6_index:f.XY_H6_index,unknown_cells:f.unknown_cells})),closure_bundles:bundles}),"local_games.json":u.encoded({format:"SHARED44-FRESH-LOCAL-GAMES-V1",local_slices:sliceRefs.length,games:games.map((g,i)=>({...g,...lr[i]}))}),"interfaces.json":u.encoded({format:"SHARED44-FRESH-INTERFACES-V1",columns:["family_v","frame","move","shared_index","original_token"],rows:interfaceRows}),"frame_audits.json":u.encoded(frameResults)};
}
return{catalog:()=>({games:games.length,slices:sliceRefs.length,rows:frames.map(f=>f.rows.length),local_game_digest:u.sha(u.bytes(u.encoded(games.map(g=>g.edges))))}),localBatch,frame,finish};
}
