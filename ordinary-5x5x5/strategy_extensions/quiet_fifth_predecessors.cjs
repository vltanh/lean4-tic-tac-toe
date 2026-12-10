/*
 * Complete fifth-move predecessors of the published quiet-setup controller.
 * Cells are 25*x + 5*y + z. This is a finite logical census, not a source
 * certificate replay or an empty-board theorem. See quiet_fifth_predecessors.md
 * and quiet_fifth_predecessors.cjson for the immutable source premises.
 *
 * Run: node ordinary-5x5x5/strategy_extensions/quiet_fifth_predecessors.js
 * No packages, filesystem access, saved coverage, or network are used.
 */

function completeQuietPredecessorCensus() {
  const assert = (v,m) => { if (!v) throw new Error(m); };
  const board = Array.from({length:125},(_,i)=>i);
  const A = new Set([1,120]), K = new Set([4,33,62,91]);
  const O5 = new Set([0,...K]), C = new Set([124,...O5]);
  const linesMap=new Map();
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)
    for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
      if(!(dx||dy||dz))continue;
      const end=[x+4*dx,y+4*dy,z+4*dz];
      if(end.some(t=>t<0||t>4))continue;
      const e=Array.from({length:5},(_,t)=>25*(x+t*dx)+5*(y+t*dy)+z+t*dz).sort((a,b)=>a-b);
      linesMap.set(e.join(","),e);
    }
  const lines=[...linesMap.values()].sort((a,b)=>{for(let i=0;i<5;i++)if(a[i]!==b[i])return a[i]-b[i];return 0;});
  assert(lines.length===109,"line census");
  const live=o=>lines.filter(e=>!e.some(p=>o.has(p)));
  const L4=live(K), L5=live(O5), LC=live(C);
  const initialStars=L4.filter(e=>e.some(p=>A.has(p)));
  assert(initialStars.length===8,"initial star count");
  assert(LC.filter(e=>e.some(p=>A.has(p))).length===6 && LC.filter(e=>!e.some(p=>A.has(p))).length===62,"live delayed carriers");
  for(let i=0;i<lines.length;i++)for(let j=i+1;j<lines.length;j++)
    assert(lines[i].filter(p=>lines[j].includes(p)).length<=1,"linearity");
  const x=new Uint8Array(125);x[1]=x[120]=1;
  const count=e=>e.reduce((n,p)=>n+x[p],0);
  const key=points=>[...points].filter(p=>!A.has(p)).sort((a,b)=>a-b).join(",");
  const xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5;
  const prior=new Set();
  const available=[19,31,41,43];
  for(let a=0;a<4;a++)for(let b=a+1;b<4;b++)for(let c=b+1;c<4;c++){
    const values=[available[a],available[b],available[c]];
    prior.add(values.join(","));prior.add(values.map(xy).sort((a,b)=>a-b).join(","));
  }
  prior.add("41,81,93");assert(prior.size===9,"prior nine");
  // Enumerate the complete initial domain and classify its early X6=124 path.
  const variables=board.filter(p=>!A.has(p)&&!C.has(p));
  const earlyGood=new Set(), earlyKinds={row:0,nonstar:0,prior:0,reuse:0};
  let initial=0,earlyBad=0;
  for(let i=0;i<variables.length;i++)for(let j=i+1;j<variables.length;j++)for(let k=j+1;k<variables.length;k++){
    const a=variables[i],b=variables[j],c=variables[k];x[a]=x[b]=x[c]=1;
    if(initialStars.some(e=>count(e)===4)){x[a]=x[b]=x[c]=0;continue;}
    assert(L4.every(e=>count(e)<4),"initial quiet implication");
    initial++;const root=a+","+b+","+c;
    x[124]=1;
    const current=L5.filter(e=>count(e)===4);
    assert(current.length<=1&&!L5.some(e=>count(e)===5),"early position safety");
    if(current.length){
      const e=current[0];const h=e.find(p=>!x[p]);
      if(e.some(p=>A.has(p))){assert([121,122,123].includes(h),"row hole");earlyKinds.row++;}
      else earlyKinds.nonstar++;
      earlyGood.add(root);
    }else if(prior.has(root)){earlyKinds.prior++;earlyGood.add(root);}
    else if((x[100]&&!x[24])||(x[20]&&!x[104])||(x[24]&&x[104])){
      earlyKinds.reuse++;earlyGood.add(root);
    }else earlyBad++;
    x[124]=0;x[a]=x[b]=x[c]=0;
  }
  assert(initial===260104&&earlyBad===246643,"initial/early residual");
  assert(earlyKinds.row===342&&earlyKinds.nonstar===16&&earlyKinds.prior===9&&earlyKinds.reuse===13094,"closed early classes");
  assert(earlyGood.size===13461,"closed early union");
  // Regenerate both formerly pending delayed families, then apply precisely
  // the published outer predicates and twelve literal collision guards.
  const starRows=[], nonstarRows=[];
  const literal=new Set();
  for(const a of [24,100])for(const b of [20,104]){
    const matches=lines.filter(e=>e.includes(a)&&e.includes(b));assert(matches.length===1,"cross-pair line");
    for(const h of matches[0].filter(p=>p!==a&&p!==b)){
      const points=[1,120,...matches[0].filter(p=>p!==h)].sort((a,b)=>a-b);
      literal.add(points.join(",")+"|"+h);
    }
  }
  assert(literal.size===12,"literal census");
  for(const e of LC){
    const star=e.some(p=>A.has(p));
    for(const h of e.filter(p=>!A.has(p))){
      if(star&&![20,24,100,104].includes(h))continue;
      const core=[...new Set([1,120,...e.filter(p=>p!==h)])].sort((a,b)=>a-b);
      const extras=star?board.filter(p=>!core.includes(p)&&!C.has(p)&&p!==h):[null];
      for(const extra of extras){
        const points=extra===null?core:[...core,extra].sort((a,b)=>a-b);
        assert(points.length===6,"forced parent size");
        const owned=new Set(points);
        const broad=(owned.has(100)&&!owned.has(24))||(owned.has(20)&&!owned.has(104));
        const lit=literal.has(points.join(",")+"|"+h);
        (star?starRows:nonstarRows).push({points,h,closed:broad||lit});
      }
    }
  }
  assert(starRows.length===452&&nonstarRows.length===310,"prior delayed residual");
  const delayed=[...starRows,...nonstarRows].filter(r=>!r.closed);
  assert(delayed.length===740&&starRows.filter(r=>!r.closed).length===446&&nonstarRows.filter(r=>!r.closed).length===294,"new delayed residual");
  // A delayed state can be reached only from one of these quiet X5 subsets.
  const badPred=new Set(), multiplicity=new Map();let incidences=0,overlap=0;
  for(const {points,h} of delayed){
    x.fill(0);for(const p of points)x[p]=1;
    assert(L5.filter(e=>count(e)===4).length===1,"unique delayed four");
    assert(L5.find(e=>count(e)===4).find(p=>!x[p])===h,"actual hole");
    for(const p of points.filter(p=>!A.has(p))){
      x[p]=0;
      if(L4.every(e=>count(e)<4)){
        const predecessor=points.filter(q=>q!==p),root=key(predecessor);
        assert(predecessor.length===5&&!predecessor.some(q=>C.has(q)),"guarded predecessor");
        incidences++;badPred.add(root);multiplicity.set(root,(multiplicity.get(root)||0)+1);if(earlyGood.has(root))overlap++;
      }
      x[p]=1;
    }
  }
  assert(incidences===2514,"delayed predecessor incidence");
  assert(badPred.size===1933,"distinct delayed predecessors");
  const multiplicityCounts={};
  for(const n of multiplicity.values())multiplicityCounts[n]=(multiplicityCounts[n]||0)+1;
  assert(multiplicityCounts[1]===1352 && multiplicityCounts[2]===581 && Object.keys(multiplicityCounts).length===2,"predecessor multiplicities");
  assert(overlap===0,"a pending delayed path reaches an early-complete fifth root");
  return {
    initial_quiet_roots:initial,closed_whole_fifth_roots:earlyGood.size,
    prior_whole_fifth_roots:9,new_whole_fifth_roots:earlyGood.size-9,
    closed_by_early_class:earlyKinds,unclosed_whole_fifth_roots:earlyBad,
    pending_delayed_states:delayed.length,ordered_delayed_predecessors:incidences,
    distinct_delayed_predecessors:badPred.size,
    delayed_predecessor_multiplicities:multiplicityCounts,
    delayed_predecessors_outside_early_residual:overlap,
    maximum_ordinary_round:10,
    logical_dependency:"Published quiet_setup dispatcher and its complete source theorems",
    source_tables_replayed:false,empty_board_solution_claimed:false,
    pending_delayed:delayed.map(({points,h})=>({x6:points,hole:h})),
    closed_roots:[...earlyGood].map(t=>[1,120,...t.split(",").map(Number)].sort((a,b)=>a-b)).sort((a,b)=>{for(let i=0;i<5;i++)if(a[i]!==b[i])return a[i]-b[i];return 0;})
  };
}

module.exports = {completeQuietPredecessorCensus};
if (require.main === module) {
  const {closed_roots, pending_delayed, ...report} = completeQuietPredecessorCensus();
  console.log(JSON.stringify(report, null, 2));
}
