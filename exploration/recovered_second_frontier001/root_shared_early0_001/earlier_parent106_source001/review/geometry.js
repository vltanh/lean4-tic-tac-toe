function remainingBroadGeometry(){
const B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[p/25|0,(p/5|0)%5,p%5]),L=[],sort=a=>a.slice().sort((a,b)=>a-b);
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const v=C[b].map((c,i)=>(c-C[a][i])/4);if(v.some(c=>!Number.isInteger(c)||Math.abs(c)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[a][0]+k*v[0])+5*(C[a][1]+k*v[1])+C[a][2]+k*v[2]));}
if(L.length!==109)throw Error("Geometry");
const won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));},status=(x,o)=>{const xs=new Set(x),os=new Set(o),live=L.filter(l=>!l.some(p=>os.has(p))),counts=live.map(l=>l.filter(p=>xs.has(p)).length),holes=sort([...new Set(live.filter((l,i)=>counts[i]===4).map(l=>l.find(p=>!xs.has(p))))]),tails=live.filter((l,i)=>counts[i]===3).map(l=>l.filter(p=>!xs.has(p)));return{live_max:Math.max(...counts),holes,fork:tails.some((t,i)=>tails.slice(0,i).some(s=>t.some(p=>s.includes(p))&&t.join(",")!==s.join(",")))};};
const xy=p=>25*C[p][1]+5*C[p][0]+C[p][2];
function transform(row){const[o,axis,m]=row,a=axis===0?1:axis===1?0:2,ms=[0,0,0,0,0];for(const p of B){const ij=C[p].filter((_,k)=>k!==axis);if(m[C[p][axis]]&(1<<(5*ij[0]+ij[1]))){const q=xy(p),uv=C[q].filter((_,k)=>k!==a);ms[C[q][a]]|=1<<(5*uv[0]+uv[1]);}}return[sort(o.map(xy)),a,ms];}
function prepare(row,base,before){if(!Array.isArray(row)||row.length!==3)return null;const[o,a,m]=row;if(![0,1,2].includes(a)||m.length!==5||o.length!==before.length+1||new Set(o).size!==o.length||!before.every(p=>o.includes(p))||base.some(p=>o.includes(p)))return null;
const layer=C.map(c=>c[a]),excluded=B.map(p=>{const ij=C[p].filter((_,k)=>k!==a);return o.includes(p)||!!(m[layer[p]]&(1<<(5*ij[0]+ij[1])));});
if(base.some(p=>excluded[p]))return null;for(const p of o){const ij=C[p].filter((_,k)=>k!==a);if(m[layer[p]]&(1<<(5*ij[0]+ij[1])))return null;}
const slots=L.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>layer[p]===layer[l[0]])).map(l=>l.filter(p=>!base.includes(p)&&!excluded[p])).sort((a,b)=>a.length-b.length).flatMap(l=>[l,l]);return{row,excluded,slots};}
function match(prep,x){if(!prep||x.some(p=>prep.excluded[p])||won(x))return false;const xs=new Set(x),slots=prep.slots;if(slots.some(s=>s.filter(p=>!xs.has(p)).length<2))return false;
const own=new Int16Array(125);own.fill(-1);const seen=new Int16Array(125);let stamp=0;function aug(i){for(const p of slots[i])if(!xs.has(p)&&seen[p]!==stamp){seen[p]=stamp;if(own[p]<0||aug(own[p])){own[p]=i;return true;}}return false;}for(let i=0;i<slots.length;i++){stamp++;if(!aug(i))return false;}
const assigned=new Uint8Array(slots.length);for(const p of B)if(own[p]>=0){const i=own[p];if(xs.has(p)||prep.excluded[p]||!slots[i].includes(p))throw Error("Matching witness");assigned[i]++;}if(!assigned.every(n=>n===1))throw Error("Matching slot");return true;}
return{B,C,L,sort,won,status,xy,transform,prepare,match};
}