function deriveFreeO7Bindings(data,u,makeSHA){
"use strict";
const {ok,same,parse}=u,B=Array.from({length:125},(_,i)=>i),X0=[0,1,60,90,120],O0=[4,30,31,33,62,91],O5=[4,31,33,62,91],V=B.filter(p=>!X0.includes(p)&&!O0.includes(p));
const sorted=a=>a.slice().sort((a,b)=>a-b),cells=(a,n,label)=>{ok(Array.isArray(a)&&a.length===n&&a.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&same(a,sorted([...new Set(a)])),label);return a;};
const keys=(a,ks,label)=>ok(u.object(a)&&same(Object.keys(a).sort(),ks.slice().sort()),label);
const lines=[];
for(const start of B)for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const ds=[dx,dy,dz];if(ds.find(v=>v)!==1)continue;
 const a=[Math.floor(start/25),Math.floor(start/5)%5,start%5],end=a.map((v,i)=>v+4*ds[i]);
 if(end.some(v=>v<0||v>4))continue;
 lines.push(Array.from({length:5},(_,k)=>25*(a[0]+k*dx)+5*(a[1]+k*dy)+a[2]+k*dz));
}
ok(lines.length===109&&V.length===114,"Independent geometry size");
const won=x=>lines.some(e=>e.every(p=>x.includes(p)));
function geometry(x,o){
 let max=0;const holes=new Set(),tails=[];
 for(const e of lines){if(e.some(p=>o.includes(p)))continue;const live=e.filter(p=>x.includes(p)).length;max=Math.max(max,live);
 if(live===4)holes.add(e.find(p=>!x.includes(p)));if(live===3)tails.push(e.filter(p=>!x.includes(p)));}
 const fork=tails.some((a,i)=>tails.slice(0,i).some(b=>!same(sorted(a),sorted(b))&&a.some(p=>b.includes(p))));
 return{kind:max===5?1:holes.size?2:fork?3:0,max,holes:sorted([...holes])};
}
const decode=i=>{let j=1;while(j*(j-1)/2<=i)j++;j--;const a=i-j*(j-1)/2;ok(a>=0&&a<j&&j<114,"Colex index");return sorted(X0.concat(V[a],V[j]));};
const frame={name:"force30_free_o7",base_x:X0,before_o:O0,degree:2,variables:V,raw:6441};
const controller={base_x6:X0,before_o5:O5,reply_o6:30,admitted_H6:114,legal_X7_interfaces:12882,H7_predecessor_multiplicity:2,whole_H6_router_complete:false,local_H6_only:true};
const hist=[0,0,0,0];let max=0;
for(let i=0;i<6441;i++){const q=geometry(decode(i),O0);hist[q.kind]++;max=Math.max(max,q.max);}
for(const v of V){const q=geometry(sorted(X0.concat(v)),O5);ok(q.kind===2&&same(q.holes,[30]),"Unique forced O6");}
ok(same(hist,[6441,0,0,0])&&max===3,"Independent H7 census");
const geometryResult={frame,controller_frame:controller,counts:hist,max_live_X7:max,X7_interfaces:12882,multiplicity:2,flags:u.rawMeta(new Uint8Array(6441)),multiplicity_file:u.rawMeta(new Uint8Array(6441).fill(2))};
if(data===null)return{geometry:geometryResult};
const direct=parse(data.direct),index=parse(data.finite_index),coverage=u.b64decode(data.coverage_base64),policies=u.bytes(data.policies);
ok(direct.format==="FORCE30-FREE-O7-DIRECT-V1"&&direct.candidate_only===true&&direct.complete_source===false&&same(direct.frame,frame),"Direct data frame");
ok(index.format==="FORCE30-FREE-O7-FINITE-INDEX-V1"&&index.candidate_only===true&&index.complete_source===false&&same(index.frame,frame),"Finite index frame");
ok(Array.isArray(direct.supports)&&direct.supports.length>0&&direct.supports.length<=693,"Direct support count");
function flat(cert,x,o){
 ok(Array.isArray(cert)&&cert.length===2&&Number.isInteger(cert[0])&&cert[0]>=0&&cert[0]<=2,"Flat axis");
 const axis=cert[0],m=cert[1];ok(Array.isArray(m)&&m.length===5&&m.every(n=>Number.isInteger(n)&&n>=0&&n<33554432),"Flat masks");
 for(const p of x.concat(o)){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5],local=xyz.filter((_,a)=>a!==axis);ok(!(m[xyz[axis]]&(1<<(5*local[0]+local[1]))),"Occupied local support");}
}
const rows=direct.supports,replies=[],seen=new Set();
for(const row of rows){ok(Array.isArray(row)&&row.length===3,"Direct row");const o=cells(row[0],7,"Direct O cells"),q=o.filter(p=>!O0.includes(p));ok(O0.every(p=>o.includes(p))&&q.length===1&&!X0.includes(q[0]),"One free O7 reply");flat(row.slice(1),X0,o);const key=u.encoded(row);ok(!seen.has(key),"Unique direct row");seen.add(key);replies.push(q[0]);}
ok(coverage.length===25764,"Exact selector bytes");
const tokens=Array.from({length:6441},(_,i)=>(coverage[4*i]|coverage[4*i+1]<<8|coverage[4*i+2]<<16|coverage[4*i+3]<<24)>>>0);
const groups=new Map(),missing=[];
for(let i=0;i<6441;i++){const t=tokens[i];ok(t<=rows.length,"Selector token");if(!t){missing.push(i);continue;}const x=decode(i),row=rows[t-1];ok(!x.some(p=>row[0].includes(p)),"Actual legal O reply");flat(row.slice(1),x,row[0]);if(!groups.has(t))groups.set(t,[]);groups.get(t).push(i);}
ok(groups.size===rows.length&&same(missing,[4022]),"Exact direct/finite partition");
ok(index.root_count===1&&Array.isArray(index.entries)&&index.entries.length===1,"One finite root");
ok(same(index.policies,u.rawMeta(policies)),"Policy file pin");
const item=index.entries[0];ok(item.index===4022&&item.reply===32&&item.remaining===2&&item.offset===0&&item.bytes===policies.length&&item.sha256===u.sha(policies),"Exact indexed finite bytes");
const entry=parse(data.policies);keys(entry,["index","reply","node"],"Finite entry keys");ok(entry.index===4022&&entry.reply===32&&u.encoded(entry)===data.policies,"Canonical finite entry");
const stats={roots:1,root_child_bindings:0,finite_nodes:0,callbacks:0,terminals:0,pure_terminals:0,OWIN_terminals:0,max_remaining:0},localDigest=makeSHA(),globalDigest=makeSHA();let firstPure=null;
function walk(node,x,o,level,path){
 keys(node,["x","o","book","unknown"],"Finite node keys");
 ok(level<2&&same(node.x,x)&&same(node.o,o)&&same(node.unknown,[])&&!x.some(p=>o.includes(p))&&x.length===7+level&&o.length===7+level&&!won(x)&&!won(o),"Actual finite node board");
 const legal=B.filter(p=>!x.includes(p)&&!o.includes(p));ok(legal.length===111-2*level,"Finite legal move count");
 ok(u.object(node.book)&&same(Object.keys(node.book).sort(),legal.map(String).sort()),"Exact finite child keys");stats.finite_nodes++;let depth=1;
 for(const xp of legal){const pair=node.book[String(xp)];ok(Array.isArray(pair)&&pair.length===2,"Finite edge pair");const [q,child]=pair,xx=sorted(x.concat(xp));ok(Number.isInteger(q)&&B.includes(q)&&!xx.includes(q)&&!o.includes(q)&&!won(xx),"X-first nonwin then legal O reply");const oo=sorted(o.concat(q)),next=path.concat(xp);stats.callbacks++;if(level===0)stats.root_child_bindings++;
 if(u.object(child)){depth=Math.max(depth,1+walk(child,xx,oo,level+1,next));}else{if(child==="OWIN"){ok(won(oo),"Actual ordinary OWIN");stats.OWIN_terminals++;}else{flat(child,xx,oo);stats.pure_terminals++;if(firstPure===null)firstPure={path:next,x:xx,o:oo};}stats.terminals++;localDigest.update(u.bytes(u.encoded([xx,oo,child])));globalDigest.update(u.bytes(u.encoded([4022,next,xx,oo,child])));}
 }
 ok(depth<=2-level,"Finite depth bound");return depth;
}
stats.max_remaining=walk(entry.node,decode(4022),sorted(O0.concat(32)),0,[]);
const signature=localDigest.digest();ok(same(stats,{roots:1,root_child_bindings:111,finite_nodes:2,callbacks:220,terminals:219,pure_terminals:109,OWIN_terminals:110,max_remaining:2}),"Exact4022 book statistics");
ok(same(item.statistics,stats)&&same(index.statistics,stats)&&item.terminal_sha256===signature,"Finite statistics and terminal signature");
const binding=makeSHA(),fixtures=[];
for(const [token,indices]of [...groups.entries()].sort((a,b)=>a[0]-b[0])){for(const i of indices)binding.update(u.bytes(u.encoded([i,replies[token-1],token])));fixtures.push({source_index:indices[0],finite_path:[],initial_X_marks:7,virtual_steps:56,virtual_result:"DRAW",ordinary_already_terminal_at_pure_leaf:won(rows[token-1][0])});}
binding.update(u.bytes(u.encoded([4022,32,0])));
fixtures.push({source_index:4022,finite_path:firstPure.path,initial_X_marks:9,virtual_steps:54,virtual_result:"DRAW",ordinary_already_terminal_at_pure_leaf:won(firstPure.o)});
const handoff=makeSHA();let interfaces=0;
for(let a=0;a<V.length;a++)for(let b=0;b<V.length;b++){if(a===b)continue;const lo=Math.min(a,b),hi=Math.max(a,b),i=lo+hi*(hi-1)/2,t=tokens[i];handoff.update(u.bytes(u.encoded([V[a],i,V[b],t?replies[t-1]:32,t?"pure":"finite",t?0:2])));interfaces++;}
ok(interfaces===12882,"Independent H6 interface count");
const normalized=[rows.length+" 1",...rows.map((row,i)=>[replies[i],row[1],...row[2]].join(" ")),"4022 32"].join("\n")+"\n";
ok(data.normalized===normalized,"Exact normalized native source input");
return{geometry:geometryResult,direct_positions:6440,finite_positions:1,original_supports:rows.length,finite_statistics:stats,direct_binding_sha256:binding.digest(),terminal_sha256:globalDigest.digest(),finite_policy_terminal_sha256:signature,handoff_sha256:handoff.digest(),expected_fixtures:fixtures,selector:u.rawMeta(coverage),normalized:u.rawMeta(u.bytes(normalized)),candidate_or_local_game_validity_replayed:false};
}
