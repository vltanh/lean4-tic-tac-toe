function auditAlternate30DirectInputs(poolRaw,maskRaw,u){
"use strict";
const fail=m=>{throw new Error(m);},ok=(x,m)=>{if(!x)fail(m);};
const pool=u.parse(poolRaw),mask=u.parse(maskRaw),base=[0,1,60,120],before=[4,30,31,33,62,91];
const beforeSet=new Set(before),fixedSet=new Set(base),vars=Array.from({length:125},(_,i)=>i).filter(i=>!fixedSet.has(i)&&!beforeSet.has(i));
const same=(a,b,m)=>ok(u.same(a,b),m);
same(u.rawMeta(u.bytes(poolRaw)),{bytes:159627,sha256:"9ecff9d8f7311ec52dac5910df7f498908a298b64d511414ab961e771f0b9644"},"pool bytes");
same(u.rawMeta(u.bytes(maskRaw)),{bytes:41351,sha256:"ce5ef2f3527ad026750a73cbe8973869f44282c5aeb688f9b8eb022a899be7d7"},"mask source bytes");
same(pool.frame,{name:"alternate30_quiet_endpoint_h7",base_x:base,before_o:before,degree:3,variables:vars,raw:246905},"exact geometric frame");
ok(pool.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&pool.candidate_only===true&&pool.complete_source===false&&pool.fixed_reply===null,"proposal status");
ok(Array.isArray(pool.supports)&&pool.supports.length===1651,"support count");
const unique=new Set();
for(const row of pool.supports){
 ok(Array.isArray(row)&&row.length===3,"row");
 const [o,a,ms]=row;
 ok(Array.isArray(o)&&o.length===7&&o.every((p,i)=>Number.isInteger(p)&&p>=0&&p<125&&(!i||o[i-1]<p)),"O set");
 ok(before.every(v=>o.includes(v))&&!o.some(v=>fixedSet.has(v)),"O extension");
 ok(Number.isInteger(a)&&a>=0&&a<3&&Array.isArray(ms)&&ms.length===5&&ms.every(v=>Number.isInteger(v)&&v>=0&&v<33554432),"certificate shape");
 for(let p=0;p<125;p++){
  const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5],other=xyz.filter((_,j)=>j!==a),local=5*other[0]+other[1];
  if(ms[xyz[a]]&(1<<local))ok(!fixedSet.has(p)&&!o.includes(p),"occupied fixed support");
 }
 unique.add(u.encoded(row));
}
ok(unique.size===1651,"unique rows");
same(Object.keys(mask).sort(),["encoding","universe","bytes","sha256","set_bits","base64"].sort(),"mask fields");
ok(mask.encoding==="LSB0-COLEX-BITSET-V1"&&mask.universe===246905&&mask.bytes===30864&&mask.set_bits===186095,"mask metadata");
const selected=u.b64decode(mask.base64);ok(u.b64encode(selected)===mask.base64&&selected.length===30864&&selected[30863]>>>1===0,"mask bytes/padding");
same(u.rawMeta(selected),{bytes:30864,sha256:"78fb1f5ffe15a4130014c201d246cef9fa1aafb2b05f8d8269f95ae514d2ee36"},"mask digest");
const ls=new Map();
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const x=[Math.floor(a/25),Math.floor(a/5)%5,a%5],y=[Math.floor(b/25),Math.floor(b/5)%5,b%5],delta=y.map((v,i)=>v-x[i]);
 if(delta.some(v=>v%4))continue;const d=delta.map(v=>v/4);if(d.some(v=>Math.abs(v)>1))continue;
 const line=Array.from({length:5},(_,k)=>25*(x[0]+k*d[0])+5*(x[1]+k*d[1])+x[2]+k*d[2]).sort((a,b)=>a-b);
 ls.set(line.join(","),line);
}
const lines=[...ls.values()].sort((a,b)=>{for(let i=0;i<5;i++)if(a[i]!==b[i])return a[i]-b[i];return 0;});
ok(lines.length===109,"109 lines");
const live=lines.filter(l=>!l.some(p=>beforeSet.has(p))).map(cells=>({cells,fixed:cells.filter(p=>fixedSet.has(p)).length,extra:cells.filter(p=>!fixedSet.has(p))}));
ok(live.length===71&&Math.max(...live.map(l=>l.fixed))===1,"nonwinning full-frame bound");
const rawCounts=[0,0,0,0],selectedCounts=[0,0,0,0],forced=[],flags=new Uint8Array(246905);
let index=0,count=0;
for(let k=2;k<115;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){
 ok(index===i+j*(j-1)/2+k*(k-1)*(k-2)/6,"colex");
 const extras=[vars[i],vars[j],vars[k]],holes=new Set(),tails=[];
 let kind=0;
 for(const l of live){
  const n=l.fixed+extras.filter(v=>l.extra.includes(v)).length;
  ok(n<5,"nonwinning board");
  if(n===4){const remaining=l.extra.filter(v=>!extras.includes(v));ok(remaining.length===1,"unique line hole");holes.add(remaining[0]);}
  else if(n===3)tails.push(l.extra.filter(v=>!extras.includes(v)).sort((a,b)=>a-b));
 }
 ok(holes.size<=1,"unique current hole");
 if(holes.size)kind=2;
 else if(tails.some((a,ii)=>tails.slice(0,ii).some(b=>a.join(",")!==b.join(",")&&a.some(v=>b.includes(v)))))kind=3;
 flags[index]=kind;rawCounts[kind]++;
 if(selected[index>>>3]&(1<<(index&7))){
  selectedCounts[kind]++;count++;
  if(holes.size)forced.push({index,hole:[...holes][0],x:base.concat(extras).sort((a,b)=>a-b)});
 }
 index++;
}
ok(index===246905&&count===186095&&forced.length===4,"domain count");
return {format:"ALTERNATE30-DIRECT-H7-INPUT-AUDIT-V1",pool:u.rawMeta(u.bytes(poolRaw)),mask:u.rawMeta(selected),
 raw_positions:index,selected_positions:count,excluded_positions:index-count,raw_counts:rawCounts,selected_counts:selectedCounts,
 forced_initial:forced,flags:u.rawMeta(flags),unique_supports:unique.size,
 all_raw_X7_nonwinning:true,all_initial_forced_holes_unique:true,literal_selected_domain_only:true,
 certificate_validity_checked:false,native_execution:false,whole_H7_frame_complete:false,whole_H6_router_complete:false};
}