(() => {
const geometry=(function independentC124Geometry(){
  const req=(c,m)=>{if(!c)throw Error(m)}, key=a=>[...a].sort((a,b)=>a-b).join(",");
  const board=Array.from({length:125},(_,i)=>i), lines=new Map();
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)
    for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
      if(!(dx||dy||dz))continue;
      const xx=x+4*dx,yy=y+4*dy,zz=z+4*dz;
      if([xx,yy,zz].some(t=>t<0||t>4))continue;
      const row=Array.from({length:5},(_,t)=>25*(x+t*dx)+5*(y+t*dy)+z+t*dz).sort((a,b)=>a-b);
      lines.set(key(row),row);
    }
  req(lines.size===109,"109 lines");
  const R=[4,1,2,3,0],M=board.map(p=>25*(4-R[Math.floor(p/25)])+5*(4-R[Math.floor(p/5)%5])+R[p%5]);
  req(new Set(M).size===125&&board.every(p=>M[M[p]]===p),"involution");
  req([...lines.values()].every(l=>lines.has(key(l.map(p=>M[p])))),"lines preserved");
  const sx=[1,63,120],so=[33,62,91],tx=[1,63,124],to=[31,62,93];
  req(key(sx.map(p=>M[p]))===key(tx),"X image");req(key(so.map(p=>M[p]))===key(to),"O image");
  req(M[91]===31&&M[33]===93&&M[62]===62&&M[0]===4&&M[4]===0,"O exchange");
  req(!tx.includes(93)&&![31,62].includes(93),"actual O3 legal");
  const rows=[],counts={},forced=[];
  const won=x=>[...lines.values()].some(l=>l.every(p=>x.includes(p)));
  const holes=(x,o)=>[...new Set([...lines.values()].filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))))].sort((a,b)=>a-b);
  for(const xp of board.filter(p=>!tx.includes(p)&&!to.includes(p))){
    const sourceXp=M[xp],sourceQ=sourceXp===0?4:0,q=M[sourceQ],xx=[...tx,xp].sort((a,b)=>a-b),oo=[...to,q].sort((a,b)=>a-b);
    req(![...sx,...so].includes(sourceXp),"source X4 legal");req(![...sx,...so,sourceXp].includes(sourceQ),"source O4 legal");
    req(![...tx,...to,xp].includes(q),"actual O4 legal");
    req(key([...sx,sourceXp].map(p=>M[p]))===key(xx)&&key([...so,sourceQ].map(p=>M[p]))===key(oo),"post O4 equality");
    req(!won(xx),"actual X4 not win");
    const hh=holes(xx,to);req(hh.length<=1&&(!hh.length||hh[0]===q||won(oo)),"actual forced reply");
    if(hh.length)forced.push({xp,hole:hh[0],reply:q});
    counts[q]=(counts[q]||0)+1;rows.push({xp,source_xp:sourceXp,source_q:sourceQ,q,x:xx,o:oo});
  }
  req(rows.length===119&&counts[4]===118&&counts[0]===1,"119 routing");
  req(rows.filter(r=>r.q===0).map(r=>r.xp).join(",")==="4","single zero");
  return {complete_geometry:true,source_policy_assumption:"Public owned124 Family returns O4=0 unless X4=0, then O4=4; source theorem remains an explicit completed premise.",lines:109,involution:true,source_x3:sx,source_o3:so,actual_x3:tx,actual_before_o2:[31,62],actual_O3:93,actual_o3:to,motion:M,actual_X4_bindings:119,fourth_reply_counts:counts,zero_fourth_arrivals:[4],forced_X4:forced,rows};
});
const parentRouting=(function independentC124ParentRouting(legacyRow){
  const req=(c,m)=>{if(!c)throw Error(m)},key=a=>a.slice().sort((a,b)=>a-b).join(",");
  function perms(xs){if(!xs.length)return [[]];return xs.flatMap((x,i)=>perms(xs.filter((_,j)=>i!==j)).map(y=>[x,...y]));}
  const board=Array.from({length:125},(_,i)=>i), motions=new Map();
  for(const r of perms([0,1,2,3,4]).filter(r=>r.every((v,i)=>r[4-i]===4-v)))
    for(const ax of perms([0,1,2]))for(let bits=0;bits<8;bits++){
      const m=board.map(p=>{const c=[Math.floor(p/25),Math.floor(p/5)%5,p%5];return ax.reduce((a,j,i)=>a+((bits&(1<<i))?4-r[c[j]]:r[c[j]])*[25,5,1][i],0);});
      motions.set(m.join(","),m);
    }
  const group=[...motions.values()].sort((a,b)=>{for(let i=0;i<125;i++)if(a[i]!==b[i])return a[i]-b[i];return 0;});
  req(group.length===192&&group[0].every((p,i)=>p===i),"192 sorted motions");
  const O3=[33,62,91],A=[0,...O3],C=[1,120],stabilizer=group.map((m,i)=>({m,i})).filter(({m})=>key(O3.map(p=>m[p]))===key(O3));
  req(stabilizer.length===24,"24 O3 stabilizer");
  const available=board.filter(p=>![...A,...C].includes(p)),canonical=[];
  for(let i=0;i<available.length;i++)for(let j=i+1;j<available.length;j++)canonical.push([...C,available[i],available[j]].sort((a,b)=>a-b));
  canonical.sort((a,b)=>{for(let i=0;i<4;i++)if(a[i]!==b[i])return a[i]-b[i];return 0;});req(canonical.length===7021,"7021 canonical");
  const fourth=new Map();for(const {m,i}of stabilizer)for(const x of canonical){
    const xx=x.map(p=>m[p]).sort((a,b)=>a-b);if(!xx.includes(1))continue;
    if(!fourth.has(key(xx)))fourth.set(key(xx),{motion:i,source_x4:x,reply:m[0]});
  }
  req(fourth.size===7712,"7712 physical fourths");
  const sx=[1,63,120],row=[],counts={};
  for(const xp of board.filter(p=>![...sx,...O3].includes(p))){
    const x=[...sx,xp].sort((a,b)=>a-b),r=fourth.get(key(x));if(!r){
      req(legacyRow && key(legacyRow.x4)===key(x) && legacyRow.source==="baseline" && legacyRow.reply===4 && legacyRow.motion===0,"exact pinned legacy fourth");
      const lm=group[legacyRow.motion],K=[4,...O3];
      req(key(legacyRow.source_x4.map(p=>lm[p]))===key(x)&&key(K.map(p=>lm[p]))===key([...O3,legacyRow.reply]),"legacy source sets");
      row.push({xp,x,...legacyRow,legacy:true});counts[legacyRow.reply]=(counts[legacyRow.reply]||0)+1;continue;
    }
    req(r.reply===(xp===0?4:0),"exact O4 expected");row.push({xp,x,...r});counts[r.reply]=(counts[r.reply]||0)+1;
  }
  req(row.length===119&&counts[0]===118&&counts[4]===1&&row.filter(r=>r.legacy).map(r=>r.xp).join(",")==="0","118 source + one legacy");
  return {motions:192,source_O3_stabilizer:24,canonical_fourths:7021,physical_fourths:7712,source_third:sx,source_children:119,physical_children:118,legacy_children:1,source_reply_counts:counts,source_reply4_arrivals:[0],rows:row};
});
return { geometry: geometry(), parent: parentRouting({"motion":0,"reply":4,"source":"baseline","source_x4":[0,1,63,120],"x4":[0,1,63,120]}) };
})
