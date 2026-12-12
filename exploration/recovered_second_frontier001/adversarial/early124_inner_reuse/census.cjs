"use strict";
/* Independent geometry only. No source archive, candidate bitmap, or theorem is loaded. */
function census() {
  const requireFact=(value,message)=>{if(!value)throw Error(message)};
  const order=(a,b)=>a-b, key=e=>[...e].sort(order).join(",");
  const board=Array.from({length:125},(_,p)=>p), lines=[];
  for(const a of [-1,0,1])for(const b of [-1,0,1])for(const c of [-1,0,1]){
    const delta=[a,b,c];if(delta.find(x=>x)!==1)continue;
    for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
      if([x,y,z].some((q,i)=>q+4*delta[i]<0||q+4*delta[i]>4))continue;
      lines.push(Array.from({length:5},(_,t)=>25*(x+t*a)+5*(y+t*b)+z+t*c).sort(order));
    }
  }
  const keys=new Set(lines.map(key)); requireFact(lines.length===109&&keys.size===109,"lines");
  const rank=[4,1,2,3,0],motion=board.map(p=>25*(4-rank[Math.floor(p/25)])+
    5*(4-rank[Math.floor(p/5)%5])+rank[p%5]);
  requireFact(new Set(motion).size===125&&motion.every((q,p)=>motion[q]===p),"involution");
  requireFact(lines.every(e=>keys.has(key(e.map(p=>motion[p])))),"line preservation");
  const base=[1,91,123,124],before=[0,4,31,62,93,120],oldBefore=[0,4,33,62,91,124];
  const X=new Uint8Array(125),O=new Uint8Array(125);
  base.forEach(p=>X[p]=1);before.forEach(p=>O[p]=1);
  const variables=board.filter(p=>!X[p]&&!O[p]),live=lines.filter(e=>!e.some(p=>O[p]));
  const initial=live.map(e=>e.reduce((n,p)=>n+X[p],0));
  requireFact(variables.length===115&&Math.max(...initial)===1,"fixed live capacity");
  const incident=board.map(()=>[]);live.forEach((e,i)=>e.forEach(p=>incident[p].push(i)));
  const counts={raw:0,quiet:0,four:0,win:0,double_four:0,inner:0,both:0,inner_four:0,both_four:0};
  const forced=[];
  for(let c=2;c<115;c++)for(let b=1;b<c;b++)for(let a=0;a<b;a++){
    const extra=[variables[a],variables[b],variables[c]],number=initial.slice();
    for(const p of extra){X[p]=1;for(const l of incident[p])number[l]++;}
    let win=false;const holes=[];
    for(let i=0;i<live.length;i++){
      if(number[i]===5)win=true;
      if(number[i]===4)holes.push(live[i].find(p=>!X[p]));
    }
    const hs=[...new Set(holes)],both=extra.includes(33),branch=both?"both":"inner";
    counts.raw++;counts[branch]++;
    if(win)counts.win++;
    else if(hs.length>1)counts.double_four++;
    else if(hs.length){
      counts.four++;counts[branch+"_four"]++;
      forced.push({index:a+b*(b-1)/2+c*(c-1)*(c-2)/6,
                   x7:[...base,...extra].sort(order),hole:hs[0],source:both?"both_inner":"inner_seventh"});
    } else counts.quiet++;
    const old=[...base,...extra].map(p=>motion[p]);
    requireFact([1,31,120].every(p=>old.includes(p))&&!old.some(p=>oldBefore.includes(p)),"old domain");
    requireFact(old.includes(93)===both,"old branch");
    if(both)requireFact([1,31,93,120].every(p=>old.includes(p)),"both domain");
    for(const p of extra)X[p]=0;
  }
  requireFact(counts.raw===246905&&counts.quiet===246857&&counts.four===48,"total census");
  requireFact(counts.win===0&&counts.double_four===0,"tactical safety");
  requireFact(counts.inner===240464&&counts.both===6441&&counts.both_four===0,"source partition");
  const holeSet=(x,o)=>new Set(lines.filter(e=>!e.some(p=>o.has(p))&&e.filter(p=>x.has(p)).length===4)
                                .map(e=>e.find(p=>!x.has(p))));
  let collision=0,retimed=0;
  for(const row of forced){
    const x=new Set(row.x7),o=new Set([...before,row.hole]);
    requireFact(!x.has(33)&&row.hole!==33&&holeSet(x,o).size===0,"forced start");
    for(const p of board){
      if(x.has(p)||o.has(p))continue;
      const xx=new Set([...x,p]);
      requireFact(!lines.some(e=>e.every(q=>xx.has(q))),"post-block X win");
      if(p===33)collision++;
      else {
        const h=holeSet(xx,new Set([...before,33]));
        requireFact(h.size===1&&h.has(row.hole),"forced h/33 exchange");
        retimed++;
      }
    }
  }
  requireFact(collision===48&&retimed===5280,"forced continuation census");
  return {format:"EARLY124-INNER-REUSE-INDEPENDENT-GEOMETRY-V1",
    base_x:base,before_o:before,motion,counts,forced,
    source_domain_bindings:counts.raw,forced_child_bindings:collision+retimed,
    forced_collision_bindings:collision,forced_ordinary_retimings:retimed,
    line_count:109,motion_preserves_all_lines:true,max_fixed_X_on_live_line:1,
    quiet_forks:0,
    no_quiet_fork_reason:"Each of two live lines meeting at the next mark needs three prior X. Each has at most one fixed X, their prior marks are disjoint, and four added marks are required; only three exist.",
    source_coverage_replayed:false,earlier_opening_claim:false};
}
if(typeof module!=="undefined")module.exports=census;
if(typeof require!=="undefined"&&require.main===module)process.stdout.write(JSON.stringify(census(),null,2)+"\n");

