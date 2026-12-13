function auditAllResidualH8Geometry(source,hints,hintText,u){
 "use strict";const ok=u.ok,B=[0,1,120],O=[4,31,33,60,62,91],V=Array.from({length:125},(_,i)=>i).filter(v=>!B.includes(v)&&!O.includes(v));
 const lines=new Map();for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){
 if(!(a||b||c)||[x+4*a,y+4*b,z+4*c].some(v=>v<0||v>4))continue;const l=Array.from({length:5},(_,k)=>x+k*a+5*(y+k*b)+25*(z+k*c)).sort((a,b)=>a-b);lines.set(l.join(","),l);}
 ok(lines.size===109,"109 lines");
 const cells=(v,n)=>Array.isArray(v)&&v.length===n&&v.every((x,i)=>Number.isInteger(x)&&x>=0&&x<125&&(i===0||v[i-1]<x));
 const choose=(n,k)=>{if(n<k)return 0;let z=1;for(let i=1;i<=k;i++)z=z*(n-k+i)/i;return z;};
 const rank=x=>x.filter(v=>!B.includes(v)).reduce((s,v,i)=>s+choose(V.indexOf(v),i+1),0);
 function tactics(x,o){const xs=new Set(x),os=new Set(o),holes=new Set(),tails=[];let wins=0;for(const l of lines.values()){if(l.some(v=>os.has(v)))continue;const f=l.filter(v=>!xs.has(v));if(!f.length)wins++;else if(f.length===1)holes.add(f[0]);else if(f.length===2)tails.push(f);}
 let fork=false;for(let i=0;i<tails.length;i++)for(let j=0;j<i;j++)if(tails[i].join(",")!==tails[j].join(",")&&tails[i].some(v=>tails[j].includes(v)))fork=true;return{wins,holes:[...holes].sort((a,b)=>a-b),fork};}
 const parents=new Map(),batchOf=new Map();for(const b of source.batches)for(const i of b.selected_indices){ok(!batchOf.has(i),"Disjoint batches");batchOf.set(i,b.batch);}
 let total=0;for(const p of source.targets){ok(cells(p.x7,7)&&B.every(v=>p.x7.includes(v))&&!p.x7.some(v=>O.includes(v))&&rank(p.x7)===p.index,"Parent colex");ok(u.same(p.before_o6,O),"Fixed before");const t=tactics(p.x7,O);ok(!t.wins&&u.same(t.holes,[p.reply]),"Unique forced O7");const oo=[...O,p.reply].sort((a,b)=>a-b);ok(cells(oo,7),"O7");
  const legal=Array.from({length:125},(_,i)=>i).filter(i=>!p.x7.includes(i)&&!oo.includes(i));ok(legal.length===111,"111 replies");for(const xp of legal){const q=tactics([...p.x7,xp],oo);ok(!q.wins&&!q.holes.length&&!q.fork,"Every H8 quiet");total++;}
  parents.set(p.index,{...p,o7:oo,legal});
 }
 ok(parents.size===96&&batchOf.size===96&&total===10656,"96 full domains");ok(u.same([...parents.keys()],source.repair_parent_indices),"Exact sorted parent list");
 const groups=new Map(),aliases=new Set();for(const g of hints.boards){ok(cells(g.x8,8)&&cells(g.before_o7,7)&&!g.x8.some(v=>g.before_o7.includes(v)),"Actual H8 board");
  const key=g.x8.join(",")+"|"+g.before_o7.join(",");ok(g.group_key===key&&!groups.has(key),"Unique actual key");const t=tactics(g.x8,g.before_o7);ok(!t.wins&&!t.holes.length&&!t.fork,"Missing quiet");ok(g.reported_present_aliases.length===0&&g.unobserved_batch_aliases.length===0,"Observed missing only");
  for(const [batch,i,xp]of g.missing_aliases){const p=parents.get(i);ok(p&&batchOf.get(i)===batch&&p.legal.includes(xp),"Exact alias source");ok(u.same([...p.x7,xp].sort((a,b)=>a-b),g.x8)&&u.same(p.o7,g.before_o7),"Physical equality");const k=[batch,i,xp].join(",");ok(!aliases.has(k),"Alias once");aliases.add(k);}
  groups.set(key,g);
 }
 ok(groups.size===74&&aliases.size===130&&total-aliases.size===10526,"74/130/10526 partition");
 const hints4=[],keys=new Set();let tip="0".repeat(64),graftAliases=0;ok(hintText.endsWith("\n"),"Hint final LF");
 for(const [i,line]of hintText.slice(0,-1).split("\n").entries()){const raw=line+"\n",v=u.parse(raw);ok(u.encoded(v)===raw&&v.sequence===i&&v.previous_sha256===tip,"Hint chain");tip=u.sha(u.bytes(raw));const g=groups.get(v.key);ok(g&&!keys.has(v.key)&&u.same(g.x8,v.x8)&&u.same(g.before_o7,v.before_o7),"Hint actual board");ok(Number.isInteger(v.reply)&&v.reply>=0&&v.reply<125&&!v.x8.includes(v.reply)&&!v.before_o7.includes(v.reply),"Legal hint O8");ok(Array.isArray(v.certificate)&&v.certificate.length===2&&Number.isInteger(v.certificate[0])&&v.certificate[0]>=0&&v.certificate[0]<3&&v.certificate[1].length===5&&v.certificate[1].every(m=>Number.isInteger(m)&&m>=0&&m<33554432),"Flat proposal shape");keys.add(v.key);graftAliases+=g.missing_aliases.length;hints4.push({key:v.key,reply:v.reply,aliases:g.missing_aliases.length});}
 ok(keys.size===4&&graftAliases===8,"4 hints/8 aliases");
 const remainingParents=new Set();for(const[key,g]of groups)if(!keys.has(key))for(const[,i]of g.missing_aliases)remainingParents.add(i);
 return{format:"MAIN60-ALL-RESIDUAL-H8-INDEPENDENT-GEOMETRY-V1",status:"PASS",lines:109,source_batches:source.batches.length,selected_parents:96,H8_bindings:10656,all_H8_quiet:true,retained_bindings:10526,missing_aliases:130,actual_missing_boards:74,fresh_hint_boards:4,fresh_hint_aliases:8,remaining_actual_boards_after_fresh_hints:70,remaining_aliases_after_fresh_hints:122,partial_parents_after_geometric_hint_graft:remainingParents.size,hints:hints4,native_or_certificate_replay:false,hint_certificate_validity_adopted:false};
}
