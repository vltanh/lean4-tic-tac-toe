function deriveH6Additional4Interfaces(u,g,makeSHA,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=a=>a.slice().sort((a,b)=>a-b);
const pins={"direct_coverage":{"bytes":987620,"sha256":"afbcf5417a10814a0a3f9757f5ecf025faeb29e8214454e40a5c6950ec275e57"},"direct_source":{"bytes":123707,"sha256":"4946b30ac0d4071454d6c43a5b10ef21ed72ed944823672524fc31cd608f712f"},"finite22_index":{"bytes":12815,"sha256":"c447b9530313f18f8c82e1a20bba865ef1e830d4ce0a9d486365b00ac469f1ab"},"finite22_policies":{"bytes":373183,"sha256":"040b8cee743c77b38e9e9e8aad452c4bad5275b50f4116e7287f1dd2992da49c"},"finite26_index":{"bytes":14839,"sha256":"c5c2e4a89628029f5d2413651eec66eed2afb096ed3c8bd4fd508b824814c4b8"},"finite26_policies":{"bytes":176505,"sha256":"f6aa0dee22d765c63fc27a4e350be025fbdd82371c84f068f1f7e7786af728ef"},"finite4_index":{"bytes":3199,"sha256":"b7d328e895186fa7b535a76fc7a34247663a59721d30b4cf83afa2c9c6201cb6"},"finite4_policies":{"bytes":89027,"sha256":"5a4b307080d22a51b88dce7d644cdfc9cce51a875918443627e80b17ddf17dc0"},"roots":{"bytes":235,"sha256":"966a754fe1763f6eb7295635198eb03721f187a406b3c5a0d9b4213677a366af"},"routing":{"bytes":330272,"sha256":"dddd1fa3e92f13d725c7c04387dd2b600790f280af0657cb233be442a3376065"},"serializer":{"bytes":732,"sha256":"c47f39180e9e6c72ad7bdda3349abee673dc22899d1ac5bd2c8a80599aafcb0c"}};
eq(Object.keys(refs).sort(),Object.keys(pins).sort(),"Exact input roster");
for(const[k,p]of Object.entries(pins))u.checked(k==="direct_coverage"?u.b64decode(refs[k]):u.bytes(refs[k]),p,2<<20);
u={...u,encoded:eval("("+refs.serializer+")")};
const roots=u.parse(refs.roots).roots,routing=u.parse(refs.routing),flags=u.b64decode(routing.base64);
u.checked(flags,{bytes:routing.bytes,sha256:routing.sha256},246905);
const roles=routing.role_names,BASE=[0,1,60,120],O=[4,30,31,33,62,91],vars=g.B.filter(p=>!BASE.includes(p)&&!O.includes(p));
const c2=n=>n*(n-1)/2,c3=n=>n*(n-1)*(n-2)/6;
function index(x){const a=x.filter(p=>!BASE.includes(p)).map(p=>vars.indexOf(p)).sort((a,b)=>a-b);ok(a.length===3&&a[0]>=0&&a[0]<a[1]&&a[1]<a[2],"Broad colex");return a[0]+c2(a[1])+c3(a[2]);}
const cover=u.b64decode(refs.direct_coverage),direct=u.parse(refs.direct_source).supports;
ok(cover.length===4*246905&&direct.length===1651,"Accepted direct binding");
const tables={};for(const role of ["finite26","finite22","finite4"]){const doc=u.parse(refs[role+"_index"]),raw=refs[role+"_policies"];tables[role]={};for(const e of doc.entries){ok(e.offset>=0&&e.offset+e.bytes<=raw.length,"Entry interval");const part=raw.slice(e.offset,e.offset+e.bytes);u.checked(u.bytes(part),e,1<<20);const row=u.parse(part);ok(row.index===e.index&&row.reply===e.reply,"Exact indexed entry");tables[role][e.index]={entry:e,row};}}
function expectedReply(role,i){if(role==="direct"){const j=4*i,t=cover[j]+256*cover[j+1]+65536*cover[j+2]+16777216*cover[j+3];ok(t>=1&&t<=direct.length,"Direct token");const q=direct[t-1][0].filter(p=>!O.includes(p));ok(q.length===1,"Direct reply");return[q[0],0,"pure"];}if(role==="primary"||role==="primary002"||role==="primary004"||role==="primary005"||role==="primary006"||role==="primary007"||role==="primary008"||role==="primary009"||role==="primary010"||role==="primary011")return[32,1,"counter"];if(role==="alternate")return[34,1,"counter"];const e=tables[role]?.[role==="narrow"?4022:i]?.entry;ok(e,"Accepted finite entry");return[e.reply,e.remaining,"finite"];}
const assessmentRows=[],first={},last={},finiteFirst={},batches=[],allHash=makeSHA(),handoffHash=makeSHA(),depthCounts={0:0,1:0,2:0};
const totals=Object.fromEntries(roles.map(r=>[r,0]));let batch=null;
for(let r=0;r<roots.length;r++){if(r%160===0){batch={number:r/160,first_root:roots[r][0],last_root:null,H6_roots:0,interfaces:0,role_handoffs:Object.fromEntries(roles.map(k=>[k,0])),forced_counter_handoffs:0,actual_OWIN_samples:0,_hash:makeSHA(),_handoff:makeSHA()};batches.push(batch);}
const [ri,a,z]=roots[r],x=sort([...BASE,a,z]);batch.H6_roots++;batch.last_root=ri;
for(const xp of g.B){if(x.includes(xp)||O.includes(xp))continue;const xx=sort([...x,xp]),i=index(xx),role=roles[flags[i]-1];ok(role,"Bound interface");const local=role==="narrow"?4022:i,[q,remaining,kind]=expectedReply(role,i);
ok(!xx.includes(q)&&!O.includes(q),"Actual initial reply legal");
const rec={H6_index:ri,x6:x,X7_move:xp,role,H7_index:i,provider_H7_index:local,expected_O7:q,expected_remaining:remaining,expected_kind:kind};
if(!first[role])first[role]=rec;last[role]=rec;if(kind==="finite"&&!finiteFirst[role+":"+i])finiteFirst[role+":"+i]=rec;
assessmentRows.push([ri,xp,role,i]);const line=u.bytes(u.encoded([ri,xp,role,i,local]));allHash.update(line);batch._hash.update(line);
const hl=u.bytes(u.encoded([ri,xp,role,i,local,q,remaining,kind]));handoffHash.update(hl);batch._handoff.update(hl);
batch.interfaces++;batch.role_handoffs[role]++;totals[role]++;depthCounts[remaining]++;
if(kind==="counter"){batch.forced_counter_handoffs++;batch.actual_OWIN_samples++;}
}}
for(const x of batches){x.interface_sha256=x._hash.digest();x.handoff_sha256=x._handoff.digest();delete x._hash;delete x._handoff;ok(x.interfaces===113*x.H6_roots,"Exhaustive batch");}
ok(roots.length===4&&batches.length===1&&Object.keys(finiteFirst).length===0,"Exact bounded roster");
ok(u.sha(u.bytes(u.encoded(assessmentRows)))==="ca5c33b15e70cd8f390f100e319e5fc8e28a135f6bc99c768f4bc472e85adadb","Prior four-column assessment");const interfaceSha=allHash.digest();ok(interfaceSha==="d1ad935b4b303540994d73df3ba9703df4349d4a24d5533c95d41ac95e3f51db","Prior interface census");
function pure(v){return Array.isArray(v)&&v.length===2&&Number.isInteger(v[0])&&v[0]>=0&&v[0]<=2&&Array.isArray(v[1])&&v[1].length===5&&v[1].every(h=>Number.isInteger(h)&&h>=0&&h<2**25);}
const callbacks=makeSHA(),terminals=makeSHA(),finiteRows=[];let callbackCount=0,nodeCount=0,pureCount=0,owinCount=0;
function walk(role,i,node,x,o,remaining,path,counts){ok(remaining===1||remaining===2,"Depth");ok(node&&typeof node==="object"&&!Array.isArray(node),"Node");eq(Object.keys(node).sort(),["book","o","unknown","x"],"Node fields");eq(node.x,x,"Node X");eq(node.o,o,"Node O");eq(node.unknown,[],"No unknowns");ok(!g.won(x)&&!g.won(o),"Nonterminal node");
const free=g.B.filter(p=>!x.includes(p)&&!o.includes(p));eq(Object.keys(node.book).map(Number).sort((a,b)=>a-b),free,"All legal children");
nodeCount++;counts.nodes++;
for(const xp of free){const edge=node.book[String(xp)];ok(Array.isArray(edge)&&edge.length===2,"Edge");const[q,child]=edge,xx=sort([...x,xp]);ok(Number.isInteger(q)&&!xx.includes(q)&&!o.includes(q)&&!g.won(xx),"X-before-O legality");const oo=sort([...o,q]),holes=g.status(xx,o).holes;ok(g.won(oo)||(holes.length<=1&&(!holes.length||holes[0]===q)),"Block the X threat unless this O move already wins");
const kind=child==="OWIN"?"OWIN":pure(child)?"pure":"finite",after=kind==="finite"?remaining-1:0;
callbacks.update(u.bytes(u.encoded([role,i,path,xp,q,kind,remaining,after])));callbackCount++;counts.callbacks++;
if(kind==="finite"){ok(!g.won(oo),"Continue before O win");walk(role,i,child,xx,oo,after,[...path,xp],counts);}
else{ok(kind==="OWIN"?g.won(oo):pure(child),"Exact leaf type");terminals.update(u.bytes(u.encoded([role,i,[...path,xp],q,kind,child])));if(kind==="pure"){pureCount++;counts.pure++;}else{owinCount++;counts.OWIN++;}}
}}
function prefixFor(node,mode){const result=[];while(node&&typeof node==="object"&&!Array.isArray(node)){const keys=Object.keys(node.book).map(Number).sort((a,b)=>mode==="low"?a-b:b-a);const nested=keys.filter(k=>node.book[String(k)][1]&&typeof node.book[String(k)][1]==="object"&&!Array.isArray(node.book[String(k)][1]));const flat=keys.filter(k=>pure(node.book[String(k)][1]));const xp=(nested.length?nested:flat.length?flat:keys)[0];ok(Number.isInteger(xp),"Fixture branch");result.push(xp);node=node.book[String(xp)][1];}return result;}
for(const rec of Object.values(finiteFirst).sort((a,b)=>roles.indexOf(a.role)-roles.indexOf(b.role)||a.H7_index-b.H7_index)){const{entry,row}=tables[rec.role][rec.provider_H7_index],counts={nodes:0,callbacks:0,pure:0,OWIN:0};walk(rec.role,rec.H7_index,row.node,sort([...rec.x6,rec.X7_move]),sort([...O,row.reply]),entry.remaining,[],counts);finiteRows.push({...rec,entry:{bytes:entry.bytes,sha256:entry.sha256},statistics:counts,low_prefix:prefixFor(row.node,"low"),high_prefix:prefixFor(row.node,"high")});}
const fixtures=[];function fixture(rec,style,forced_prefix){fixtures.push({id:fixtures.length,...rec,style,forced_prefix});}
for(const role of roles){if(!first[role])continue;const forced=(role==="primary"||role==="primary002"||role==="primary004"||role==="primary005"||role==="primary006"||role==="primary007"||role==="primary008"||role==="primary009"||role==="primary010"||role==="primary011")?[34]:role==="alternate"?[32]:[];fixture(first[role],"lowest",forced);fixture(last[role],"highest",forced);}
for(const rec of finiteRows){const clean=Object.fromEntries(Object.entries(rec).filter(([k])=>!["entry","statistics","low_prefix","high_prefix"].includes(k)));fixture(clean,"lowest",rec.low_prefix);fixture(clean,"highest",rec.high_prefix);}
ok(fixtures.length===10,"Exact fullplay fixture count");
const plan={format:"O30-H6-4-FIXTURE-PLAN-V1",fixtures,source_validity_requires_completed_boundaries:true,child_source_validity_claimed_by_derivation:false,source009_and_source010_receipts_required:true,source011_receipt_required:true,python_execution_claimed:false};
const report={format:"O30-H6-4-INTERFACE-EXPECTATIONS-V1",runtime_H6_starts:4,runtime_X7_interfaces:452,role_handoffs:totals,reply_remaining_counts:Object.fromEntries(Object.entries(depthCounts).filter(([,n])=>n>0)),interface_sha256:interfaceSha,handoff_sha256:handoffHash.digest(),runtime_batches:batches,forced_counter_handoffs:164,actual_counter_OWIN_samples:164,all110_counter_deviations_replayed_here:false,reachable_finite_entries:finiteRows,finite_nodes:nodeCount,finite_callbacks:callbackCount,finite_pure_terminals:pureCount,finite_OWIN_terminals:owinCount,finite_terminals:pureCount+owinCount,finite_callback_sha256:callbacks.digest(),finite_terminal_sha256:terminals.digest(),fixture_count:10,fixture_plan:u.rawMeta(u.bytes(u.encoded(plan))),inputs:pins,child_validity_requires_completed_receipts:true,child_source_validity_claimed_by_derivation:false,source009_and_source010_receipts_required:true,source011_receipt_required:true,complete_controller:false,child_certificates_replayed:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
ok(batches.reduce((n,b)=>n+b.forced_counter_handoffs,0)===164,"Counter use count");
return{plan,report};
}
