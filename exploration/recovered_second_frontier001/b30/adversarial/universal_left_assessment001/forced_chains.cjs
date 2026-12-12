'use strict';
const store=()=>{};
const yield_control=async()=>{};
(async function calculate() {
  const started=Date.now(), BOARD=Array.from({length:125},(_,i)=>i), B=[1,4,93], O=[0,31,33,62,91,120,124];
  const bit=p=>1n<<BigInt(p), bits=a=>a.reduce((x,p)=>x|bit(p),0n);
  const cells=x=>BOARD.filter(p=>(x&bit(p))!==0n);
  const pc=x=>{let n=0;for(;x;x&=x-1n)n++;return n};
  const lineMap=new Map();
  for(let ax=0;ax<5;ax++)for(let ay=0;ay<5;ay++)for(let az=0;az<5;az++)
    for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
      if(!(dx||dy||dz))continue;
      if([ax+4*dx,ay+4*dy,az+4*dz].some(x=>x<0||x>4))continue;
      let row=Array.from({length:5},(_,k)=>25*(ax+k*dx)+5*(ay+k*dy)+az+k*dz).sort((a,b)=>a-b);
      lineMap.set(row.join(","),row);
    }
  const lines=[...lineMap.values()].sort((a,b)=>{for(let j=0;j<5;j++)if(a[j]!==b[j])return a[j]-b[j];return 0});
  if(lines.length!==109)throw Error("line count");
  const BM=bits(B),OM=bits(O),variable=BOARD.filter(p=>!B.includes(p)&&!O.includes(p));
  const live=lines.filter(e=>e.every(p=>!O.includes(p))),lm=live.map(bits);
  if(live.length!==64)throw Error("live count");
  const winning=new Set();
  for(let e of live){
    let need=e.filter(p=>!B.includes(p)),s=BM|bits(need);
    if(need.length===5)winning.add(s);
    else {if(need.length!==4)throw Error("base incidence");for(let p of variable)if(!need.includes(p))winning.add(s|bit(p))}
  }
  if(winning.size!==1164)throw Error("win count");
  const forced=new Map();
  for(let e of live)for(let h of e.filter(p=>!B.includes(p))){
    let seed=BM|bits(e.filter(p=>p!==h)),need=8-pc(seed),vars=variable.filter(p=>!(seed&bit(p))&&p!==h);
    const admit=x=>{if(!winning.has(x))forced.set(x,(forced.get(x)||0n)|bit(h))};
    if(need===1)for(let p of vars)admit(seed|bit(p));
    else if(need===2)for(let i=0;i<vars.length;i++)for(let j=0;j<i;j++)admit(seed|bit(vars[i])|bit(vars[j]));
    else throw Error("need");
  }
  const doubles=[...forced].filter(([x,h])=>pc(h)>1);
  if(forced.size!==273882||doubles.length!==18)throw Error("forced counts");
  const memo=new Map(), stats={distinct_equal_turn_nodes:0,forced_chain_leaves:0,forced_X_arrivals:0};
  let maximum=0;
  function visit(x,o){
    let key=x.toString(16)+"/"+o.toString(16);
    if(memo.has(key))return memo.get(key);
    stats.distinct_equal_turn_nodes++;maximum=Math.max(maximum,pc(x));
    const ll=lm.filter(e=>!(e&o));let options=0n;
    for(let e of ll){let n=pc(e&x);if(n>3)throw Error("quiet equal-turn expected");if(n===3)options|=e&~x}
    if(!options)stats.forced_chain_leaves++;
    while(options){
      let p=options&-options;options^=p;let xx=x|p,hs=0n;
      for(let e of ll)if(pc(e&xx)===4)hs|=e&~xx;
      if(!hs||(hs&(xx|o)))throw Error("invalid threat");stats.forced_X_arrivals++;
      if(pc(hs)>1){let r=[{X:cells(p)[0],distinct_holes:cells(hs)}];memo.set(key,r);return r}
      let result=visit(xx,o|hs);
      if(result.length){let r=[{X:cells(p)[0],forced_O:cells(hs)[0]},...result];memo.set(key,r);return r}
    }
    memo.set(key,[]);return [];
  }
  const counts={},failures=[];let i=0,screened=0;
  for(let [x,h]of forced){
    if(pc(h)!==1)continue;
    let oo=OM|h,n=0;
    for(let e of lm)if(!(e&oo))n=Math.max(n,pc(e&x));
    counts[n]=(counts[n]||0)+1;screened++;
    if(n===3){
      let chain=visit(x,oo);
      if(chain.length){
        let xx=x,ob=oo;
        for(let step of chain){
          let p=bit(step.X);if(p&(xx|ob))throw Error("occupied X");xx|=p;
          let hs=0n;
          for(let e of lm)if(!(e&ob)){
            let k=pc(e&xx);if(k===5)throw Error("unanticipated win");if(k===4)hs|=e&~xx;
          }
          if(step.forced_O!==undefined){
            if(hs!==bit(step.forced_O))throw Error("not unique forced reply");ob|=hs;
          } else if(cells(hs).join(",")!==step.distinct_holes.join(",")||pc(hs)<2)throw Error("not fork");
        }
        failures.push({x8:cells(x),forced_O8:cells(h)[0],chain});
      }
    }
    if(++i%20000===0){store("forced_chain_progress",{screened,obstructions:failures.length,seconds:(Date.now()-started)/1000});await yield_control()}
  }
  if(screened!==273864)throw Error("screen count");
  const report={format:"PROPOSED-UNIVERSAL-LEFT-FORCED-CHAIN-SCREEN-JS-V1",geometry_only:true,new_source_claim:false,new_opening_claim:false,
    base_x:B,before_o7:O,raw_H8:153476148,X_wins:winning.size,single_four_H8_roots:screened,double_four_H8_roots:doubles.length,
    initial_post_block_incidence:counts,statistics:stats,maximum_equal_turn_round_reached:maximum,memoized_nodes:memo.size,
    forced_chain_obstruction_count:failures.length,forced_chain_obstructions:failures,
    interpretation:"All immediate-four chains after mandatory O8 were screened. Quiet X choices and freely chosen O replies are outside this screen. No universal feasibility or game-outcome claim follows.",
    seconds:(Date.now()-started)/1000};
  store("forced_chain_report",report);
  return report;
})().then(r=>process.stdout.write(JSON.stringify(r)+'\n')).catch(e=>{console.error(e);process.exitCode=1});

