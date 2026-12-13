function auditCompanion004Inputs(union,c32,c34,narrow,late,hints,u) {
"use strict"; const ok=u.ok;
const X=[0,1,20,34,60,90,100,120],O=[4,30,31,32,33,40,62,91],B=Array.from({length:125},(_,i)=>i),V=B.filter(p=>!X.includes(p)&&!O.includes(p));
ok(u.same(hints.base_x,X)&&u.same(hints.before_o8,O)&&hints.available_free_cells_after_O9===107,"Exact H9 hints");
ok(V.length===109&&hints.ranking.length===109&&u.same(hints.ranking.map(r=>r.reply).sort((a,b)=>a-b),V),"All109 replies");
for(const r of hints.ranking)ok(u.same(r.axes,[0,1,2].filter(a=>r.totals[a]<=107))&&r.minimum===Math.min(...r.totals),"Allowed axes");
const before=[4,30,31,33,62,91],node=late.entries["14"].node;
const rows=Object.values(node.book).map(([q,cert])=>[node.o.concat(q).sort((a,b)=>a-b),...cert]);
const groups=[[before.concat(32),c32.supports],[before,union.supports],[before.concat(34),c34.supports],[narrow.frame.before_o,narrow.supports],[node.o,rows]];
ok(u.same(groups.map(g=>g[1].length),[302,693,202,788,111]),"Exact donor row counts");
const xy=p=>(Math.floor(p/5)%5)*25+Math.floor(p/25)*5+p%5;
const orient=(p,a)=>{const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5],axes=[0,1,2].filter(x=>x!==a).concat(a);return xyz[axes[0]]*25+xyz[axes[1]]*5+xyz[axes[2]];};
const motion=row=>{const a=[1,0,2][row[1]],m=[0,0,0,0,0];for(const p of B){const old=orient(p,row[1]);if(row[2][old%5]&(1<<Math.floor(old/5))){const q=orient(xy(p),a);m[q%5]|=1<<Math.floor(q/5);}}return [row[0].map(xy).sort((a,b)=>a-b),a,m];};
const unique=new Map(),masks=new Set();for(let priority=0;priority<groups.length;priority++){const[src,orig]=groups[priority];for(const old of orig){old[2].forEach(h=>masks.add(h));for(const moved of [false,true]){const row=moved?motion(old):old,before=moved?src.map(xy):src,q=row[0].filter(p=>!before.includes(p));ok(q.length===1&&before.every(p=>row[0].includes(p)),"One original reply");if(X.includes(q[0])||O.includes(q[0]))continue;const final=O.concat(q[0]).sort((a,b)=>a-b),hs=row[2].slice();for(const p of X.concat(final)){const a=orient(p,row[1]);hs[a%5]&=~(1<<Math.floor(a/5));}const out=[final,row[1],hs],key=u.encoded(out);if(!unique.has(key))unique.set(key,[priority,out]);}}}
const bits=h=>{let n=0;while(h){h&=h-1;n++;}return n;},cmp=(a,b)=>{if(typeof a==="number")return a-b;for(let i=0;i<Math.min(a.length,b.length);i++){const v=cmp(a[i],b[i]);if(v)return v;}return a.length-b.length;};
const imports=Array.from(unique.values()).sort((a,b)=>a[0]-b[0]||a[1][2].reduce((s,h)=>s+bits(h),0)-b[1][2].reduce((s,h)=>s+bits(h),0)||cmp(a[1],b[1])).map(x=>x[1]);imports.forEach(r=>r[2].forEach(h=>masks.add(h)));
ok(imports.every(r=>r[0].length===9&&O.every(p=>r[0].includes(p))&&X.every(p=>!r[0].includes(p))),"Retargeted exact O9 shape");
return {candidate_only:true,complete_source:false,target_leaves:109,donor_original_rows:groups.reduce((s,g)=>s+g[1].length,0),retargeted_unique_imports:imports.length,import_pool_sha256:u.sha(u.bytes(u.encoded(imports))),initial_mask_pool_size:masks.size,reply_candidates:109,first_priorities:hints.ranking.slice(0,4).map(r=>r.reply),native_or_public_certificate_replay:false};
}