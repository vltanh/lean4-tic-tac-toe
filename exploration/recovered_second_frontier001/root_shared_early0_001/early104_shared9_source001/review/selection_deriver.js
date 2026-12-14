function deriveShared9Selection(u,git,refs,frame){
const meta=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
u.ok(meta(refs.candidates).git_blob==="f101461528e2bc687bacf0cbbb0b512b1506b43d","Candidates");
const c=JSON.parse(refs.candidates),g=eval("("+refs.geometry+")")(),q=c.frames[String(frame)],offset=[0,188,383][frame];
u.ok(Number.isInteger(frame)&&frame>=0&&frame<3,"Frame");
const pairs=[];for(let b=1;b<q.frame.variables.length;b++)for(let a=0;a<b;a++)pairs.push([q.frame.variables[a],q.frame.variables[b]]);
const indices=[...new Set(q.bindings.map(v=>v[2]))].sort((a,b)=>a-b),rows=q.supports,pre=rows.map(r=>g.prepare(r,q.frame.base_x,q.frame.before_o));
u.ok(pre.every(Boolean),"Prepared");
const old=new Map();for(const [v,p,i,t]of q.bindings){if(old.has(i))u.ok(old.get(i)===t,"Shared agreement");old.set(i,t);}
const bindings=[],witnesses=rows.map(()=>null),used=new Set();let examined=0,checks=0,forced=0;
for(const index of indices){
 const cells=pairs[index],x=g.sort([...q.frame.base_x,...cells]);let token=0,reply=-1;
 for(let r=0;r<rows.length;r++){examined++;if(!g.match(pre[r],x))continue;
  if(witnesses[r]===null)witnesses[r]={token:offset+r+1,frame,index,cells};
  if(!token){token=offset+r+1;const extra=rows[r][0].filter(v=>!q.frame.before_o.includes(v));u.ok(extra.length===1,"Reply");reply=extra[0];}
 }
 u.ok(token>0&&token-offset===old.get(index),"Fresh compact first fit equals pinned family selector");
 const holes=g.status(x,q.frame.before_o).holes;u.ok(!holes.length||u.same(holes,[reply]),"Forced reply");if(holes.length)forced++;
 bindings.push({frame,index,cells,token,reply});used.add(token);
}
u.ok(used.size===rows.length&&witnesses.every(Boolean),"Every compact row selected and witnessed");
const mirror=rows.map(r=>g.prepare(g.transform(r),g.sort(q.frame.base_x.map(g.xy)),g.sort(q.frame.before_o.map(g.xy))));
for(const item of [...bindings,...witnesses]){
 const x=g.sort([...q.frame.base_x,...item.cells].map(g.xy));
 u.ok(g.match(mirror[item.token-offset-1],x),"Fresh XY matching");checks++;
}
return {format:"SHARED9-FRESH-COMPACT-SELECTION-FRAME-V1",candidate:meta(refs.candidates),frame,rows:rows.length,bindings,witnesses,used:used.size,
 support_selected_board_pairs:examined,mirrored_actual_matching_checks:checks,forced};
}