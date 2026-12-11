// Candidate discovery only; every positive requires independent actual replay.
function learnedPack(args) {
 const {x:xx,o:oo,axis}=args, start=Date.now(), end=start+(args.milliseconds||1500), nodeLimit=args.nodes||30000;
 const pc=m=>{m-=m>>>1&0x55555555;m=(m&0x33333333)+(m>>>2&0x33333333);return ((m+(m>>>4)&0x0f0f0f0f)*0x01010101)>>>24;};
 let seed=args.seed||1;const rnd=()=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return seed>>>0;};
 const coord=Array.from({length:125},(_,p)=>[p/25|0,(p/5|0)%5,p%5]), layer=coord.map(c=>c[axis]), other=[0,1,2].filter(a=>a!==axis), bit=coord.map(c=>5*c[other[0]]+c[other[1]]);
 const x=new Set(xx),o=new Set(oo);if(x.size!==xx.length||o.size!==oo.length||xx.some(p=>o.has(p)))throw Error("occupied sets");
 const lines=[];for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const delta=coord[b].map((v,i)=>v-coord[a][i]);if(delta.every(v=>v===-4||v===0||v===4))lines.push(Array.from({length:5},(_,t)=>coord[a].map((v,i)=>v+t*delta[i]/4).reduce((s,v)=>s*5+v,0)));}
 if(lines.length!==109)throw Error("geometry");
 if(lines.some(e=>e.every(p=>x.has(p))))return {status:"XWIN"};
 const cross=lines.filter(e=>!e.some(p=>o.has(p))&&e.some(p=>layer[p]!==layer[e[0]])).map(e=>e.filter(p=>!x.has(p)));
 const options=args.profiles.map((arr,z)=>[...new Set(arr)].filter(m=>!xx.some(p=>layer[p]===z&&(m>>bit[p]&1))&&!oo.some(p=>layer[p]===z&&(m>>bit[p]&1))).map(m=>({mask:m,weight:pc(m),tie:rnd()})).sort((a,b)=>a.weight-b.weight||a.tie-b.tie));
 if(options.some(a=>!a.length))return {status:"UNKNOWN",reason:"empty profile",options:options.map(a=>a.length)};
 const cuts=[],keys=new Set();let nodes=0,matchings=0,operations=0;
 class Budget extends Error{}
 function tick(){if(Date.now()>=end)throw new Budget();}
 function addCut(lineIndices,all=false) {
  const masks=[0,0,0,0,0];let required;
  if(all){required=2*cross.length;for(let p=0;p<125;p++)if(!x.has(p)&&!o.has(p))masks[layer[p]]|=1<<bit[p];}
  else {const ids=[...new Set(lineIndices)];required=2*ids.length;for(const i of ids)for(const p of cross[i])masks[layer[p]]|=1<<bit[p];}
  const limit=masks.reduce((s,m)=>s+pc(m),0)-required,key=masks.join(":")+":"+limit;
  if(keys.has(key)||cuts.length>=1024)return false;keys.add(key);
  cuts.push({limit,masks,cost:options.map((opts,z)=>Uint8Array.from(opts,a=>pc(a.mask&masks[z])))});return true;
 }
 addCut([],true);for(let i=0;i<cross.length;i++)addCut([i]);addCut(cross.map((_,i)=>i));
 function matching(domains) {
  matchings++;const chosen=[0,0,0,0,0];for(let z=0;z<5;z++)if(domains[z].length===1)chosen[z]=options[z][domains[z][0]].mask;
  const edges=cross.map(e=>e.filter(p=>!(chosen[layer[p]]>>bit[p]&1)));
  const slots=Array.from({length:2*cross.length},(_,i)=>i).sort((a,b)=>edges[a>>1].length-edges[b>>1].length),owner=new Int16Array(125).fill(-1);
  for(const slot of slots){
   const seenCells=new Uint8Array(125),seenSlots=new Uint8Array(slots.length);
   function aug(s){seenSlots[s]=1;for(const p of edges[s>>1]){if(seenCells[p])continue;seenCells[p]=1;if(owner[p]<0||(!seenSlots[owner[p]]&&aug(owner[p]))){owner[p]=s;return true;}}return false;}
   if(!aug(slot)){const ids=[];for(let j=0;j<seenSlots.length;j++)if(seenSlots[j])ids.push(j>>1);addCut(ids);return false;}
  }
  return true;
 }
 function propagate(d){
  let changed=true;
  while(changed){
   changed=false;
   for(const cut of cuts){
    if((++operations&2047)===0)tick();
    const mn=new Int16Array(5);let sum=0;
    for(let z=0;z<5;z++){let lo=128;for(const k of d[z])if(cut.cost[z][k]<lo)lo=cut.cost[z][k];mn[z]=lo;sum+=lo;}
    if(sum>cut.limit)return false;
    for(let z=0;z<5;z++){
     const max=cut.limit-sum+mn[z],a=d[z],b=a.filter(k=>cut.cost[z][k]<=max);if(!b.length)return false;
     if(b.length!==a.length){d[z]=b;changed=true;}
    }
   }
  }
  return true;
 }
 function dfs(d){
  if(++nodes>nodeLimit)throw new Budget();tick();
  if(!propagate(d))return null;
  const fixed=d.filter(a=>a.length===1).length;
  if(fixed>=2&&!matching(d))return null;
  if(fixed===5)return d.map((a,z)=>options[z][a[0]].mask);
  let z=-1;for(let k=0;k<5;k++)if(d[k].length>1&&(z<0||d[k].length<d[z].length))z=k;
  for(const k of d[z]){
   const child=d.map(a=>a.slice());child[z]=[k];const found=dfs(child);if(found)return found;
   // Newly learned valid Hall cuts also constrain remaining sibling choices.
   if(!propagate(d))return null;
  }
  return null;
 }
 let result;
 try{const found=dfs(options.map(a=>a.map((_,i)=>i)));result=found?{status:"positive",certificate:[axis,found]}:{status:"UNKNOWN",reason:"finite option exhaustion"};}
 catch(e){if(!(e instanceof Budget))throw e;result={status:"UNKNOWN",reason:"bounded budget"};}
 return {...result,statistics:{nodes,matchings,cuts:cuts.length,options:options.map(a=>a.length),seconds:(Date.now()-start)/1000}};
}
