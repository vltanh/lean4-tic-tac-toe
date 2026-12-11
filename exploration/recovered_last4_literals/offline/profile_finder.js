// Candidate discovery only. Independent full-source validation remains required.
function OfflineSliceFinder(pool, seed, deadlineMs) {
  const now=()=>Date.now(), end=now()+deadlineMs, FULL=(1<<25)-1;
  const pc=(x)=>{x-=x>>>1&0x55555555;x=(x&0x33333333)+(x>>>2&0x33333333);return ((x+(x>>>4)&0x0f0f0f0f)*0x01010101)>>>24;};
  const bitIndex=x=>31-Math.clz32(x);
  let random=seed|0;
  const rnd=()=>{random^=random<<13;random^=random>>>17;random^=random<<5;return random>>>0;};
  class Budget extends Error {}
  const tick=()=>{if(now()>end)throw new Budget("time budget");};
  const coords=Array.from({length:125},(_,p)=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]);
  const layer=Array.from({length:3},(_,a)=>coords.map(c=>c[a]));
  const local=Array.from({length:3},(_,a)=>coords.map(c=>c.filter((_,i)=>i!==a).reduce((x,y)=>5*x+y,0)));
  const inverse=Array.from({length:3},(_,a)=>Array.from({length:5},(_,z)=>Array.from({length:25},(_,b)=>coords.findIndex((c,p)=>layer[a][p]===z&&local[a][p]===b))));
  const lines=[], seen=new Set();
  for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
    const ds=[dx,dy,dz];if(ds.every(v=>!v))continue;
    for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
      const c=[x,y,z];if(c.some((v,j)=>v+4*ds[j]<0||v+4*ds[j]>=5))continue;
      const e=Array.from({length:5},(_,t)=>(x+t*dx)*25+(y+t*dy)*5+z+t*dz).sort((a,b)=>a-b),key=e.join(",");
      if(!seen.has(key)){seen.add(key);lines.push(e);}
    }
  }
  if(lines.length!==109)throw Error("geometry");
  const planar=[];for(let i=0;i<5;i++){let a=0,b=0;for(let j=0;j<5;j++){a|=1<<(5*i+j);b|=1<<(5*j+i);}planar.push(a,b);}planar.push(0x1041041,0x111110);
  if(planar.some(e=>pc(e)!==5))throw Error("planar geometry");
  function reduce(edges){const v=[...new Set(edges)].sort((a,b)=>pc(a)-pc(b)||a-b),out=[];for(const e of v)if(!out.some(t=>(e&t)===t))out.push(e);return out.sort((a,b)=>a-b);}
  function reps(active,edges){const sigs=new Set(),out=[];while(active){let p=active&-active;active-=p;let signature=0;for(let i=0;i<edges.length;i++)if(edges[i]&p)signature|=1<<i;if(!sigs.has(signature)){sigs.add(signature);out.push([pc(signature),p]);}}return out.sort((a,b)=>b[0]-a[0]||a[1]-b[1]).map(x=>x[1]);}
  function pairable(edges){let active=0;for(const e of edges)active|=e;if(2*edges.length>pc(active))return false;const slots=edges.flatMap(e=>[e,e]).sort((a,b)=>pc(a)-pc(b)),owner=new Int16Array(25).fill(-1);
    function place(i,used){let available=slots[i];while(available){const p=available&-available;available-=p;const k=bitIndex(p);if(used[k])continue;used[k]=1;if(owner[k]<0||place(owner[k],used)){owner[k]=i;return true;}}return false;}
    for(let i=0;i<slots.length;i++)if(!place(i,new Uint8Array(25)))return false;return true;
  }
  let calls=0,cap=200000;const memo=new Map(),completed=new Map(),candidateCache=new Map();let solved=0;
  function defend(edges){if(++calls>cap)throw new Budget("local calls");if((calls&1023)===0)tick();edges=reduce(edges);if(!edges.length)return true;if(edges.some(e=>pc(e)<2))return false;let active=0;for(const e of edges)active|=e;const key=edges.join(",");if(memo.has(key))return memo.get(key);
    let answer=true;
    if(!pairable(edges)){for(const xp of reps(active,edges)){const short=edges.map(e=>e&~xp);let forced=0;for(const e of short)if(pc(e)===1){if(forced&&forced!==e){answer=false;break;}forced=e;}if(!answer)break;
      let found=false;for(const yp of forced?[forced]:reps(active&~xp,short)){if(defend(short.filter(e=>!(e&yp)))){found=true;break;}}if(!found){answer=false;break;}}}
    if(memo.size<100000)memo.set(key,answer);return answer;
  }
  function valid(mask,live){const es=reduce(live.map(e=>e&mask));if(es.some(e=>pc(e)<2))return false;const key=es.join(",");if(completed.has(key))return completed.get(key);const yes=defend(es);completed.set(key,yes);solved++;return yes;}
  function candidates(x,o,grow){const live=planar.filter(e=>!(e&o));if(!live.length)return[0];let active=0,flags=0;for(let i=0;i<planar.length;i++)if(!(planar[i]&o)){active|=planar[i];flags|=1<<i;}x&=active;const key=x+":"+flags;const old=candidateCache.get(key);if(old&&!grow)return old;
    const free=active&~(x|o),good=old?[...old]:[],opts=new Set([free]);
    for(const h of pool){const m=h&free;if(live.every(e=>pc(e&m)>=2))opts.add(m);}
    calls=0;for(const h of [...opts].sort((a,b)=>pc(a)-pc(b)||a-b)){tick();if(good.length>=128)break;if(good.some(a=>(a&h)===a))continue;try{if(valid(h,live))good.push(h);}catch(e){if(e instanceof Budget){if(now()>end)throw e;break;}throw e;}}
    for(let t=0;t<grow;t++){calls=0;try{let h=free;if(!valid(h,live))break;let bits=[];for(let b=h;b;){const p=b&-b;b-=p;bits.push([rnd(),p]);}bits.sort((a,b)=>a[0]-b[0]);for(const [,p] of bits)if(valid(h&~p,live))h&=~p;if(!good.includes(h))good.push(h);}catch(e){if(!(e instanceof Budget))throw e;if(now()>end)throw e;}}
    const minimal=[];for(const h of good.sort((a,b)=>pc(a)-pc(b)||a-b))if(!minimal.some(a=>(a&h)===a))minimal.push(h);candidateCache.set(key,minimal);return minimal;
  }
  function match(edges,blocked){const slots=edges.map(e=>e.filter(p=>!blocked[p])).flatMap(e=>[e,e]).sort((a,b)=>a.length-b.length);if(slots.some(e=>e.length<2))return false;const owner=new Int16Array(125).fill(-1);
    function augment(i,used){for(const p of slots[i]){if(used[p])continue;used[p]=1;if(owner[p]<0||augment(owner[p],used)){owner[p]=i;return true;}}return false;}
    for(let i=0;i<slots.length;i++)if(!augment(i,new Uint8Array(125)))return false;return true;
  }
  function fixed(xx,oo,growth=0,nodes=30000,axes=[0,1,2]){
    tick();const x=new Set(xx),o=new Set(oo);if(x.size!==xx.length||o.size!==oo.length||xx.some(p=>o.has(p)))throw Error("occupied sets");
    if(lines.some(e=>e.every(p=>x.has(p))))return {status:"XWIN"};
    if(lines.some(e=>e.every(p=>o.has(p))))return {status:"OWIN"};
    const live=lines.filter(e=>!e.some(p=>o.has(p)));
    for(const axis of axes){tick();const cross=live.filter(e=>e.some(p=>layer[axis][p]!==layer[axis][e[0]])),budget=125-x.size-o.size-2*cross.length;
      const opts=[],minimum=[];let viable=true;
      for(let z=0;z<5;z++){let xm=0,om=0;for(const p of xx)if(layer[axis][p]===z)xm|=1<<local[axis][p];for(const p of oo)if(layer[axis][p]===z)om|=1<<local[axis][p];const masks=candidates(xm,om,growth);
        if(!masks.length){viable=false;break;}opts[z]=masks.map(m=>({mask:m,weight:pc(m),tie:rnd(),cells:Array.from({length:25},(_,b)=>b).filter(b=>m>>b&1).map(b=>inverse[axis][z][b])})).sort((a,b)=>a.weight-b.weight||a.tie-b.tie);minimum[z]=opts[z][0].weight;}
      if(!viable||minimum.reduce((a,b)=>a+b,0)>budget)continue;
      const order=[0,1,2,3,4].sort((a,b)=>opts[a].length-opts[b].length),blocked=new Uint8Array(125);for(const p of [...xx,...oo])blocked[p]=1;const chosen=[];let visits=0,scans=0;
      function dfs(depth,cost){if(++visits>nodes||scans>nodes*50+10000)return false;if((visits&511)===0)tick();let bound=cost;for(let k=depth;k<5;k++)bound+=minimum[order[k]];if(bound>budget)return false;if(depth===5)return match(cross,blocked);
        const z=order[depth];for(const option of opts[z]){if(++scans>nodes*50+10000)return false;const next=cost+option.weight;let lower=next;for(let k=depth+1;k<5;k++)lower+=minimum[order[k]];if(lower>budget)continue;for(const p of option.cells)blocked[p]=1;
          let ok=cross.every(e=>{let n=0;for(const p of e)n+=!blocked[p];return n>=2;});if(ok&&depth===2)ok=match(cross,blocked);chosen[z]=option.mask;if(ok&&dfs(depth+1,next))return true;for(const p of option.cells)blocked[p]=0;}
        return false;
      }
      if(dfs(0,0))return{status:"positive",certificate:[axis,[...chosen]],statistics:{solved_local_roots:solved,memo_states:memo.size,packing_nodes:visits}};
    }
    return{status:"UNKNOWN",statistics:{solved_local_roots:solved,memo_states:memo.size}};
  }
  return {fixed,candidates,valid,layer,local,inverse,lines,planar,match,defend,resetCalls:(n=200000)=>{calls=0;cap=n;},statistics:()=>({solved_local_roots:solved,memo_states:memo.size,candidate_profiles:candidateCache.size}),Budget};
}
