function prepareAlternate30NoncounterScreen(candidates,census){
"use strict";const B=Array.from({length:125},(_,i)=>i),base=[0,1,60,120],before=[4,30,31,33,62,91],V=B.filter(p=>!base.includes(p)&&!before.includes(p)),choose2=n=>n*(n-1)/2,choose3=n=>n*(n-1)*(n-2)/6,lines=[];
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const x=[Math.floor(a/25),Math.floor(a/5)%5,a%5],y=[Math.floor(b/25),Math.floor(b/5)%5,b%5],ds=y.map((p,i)=>(p-x[i])/4);if(ds.some(p=>!Number.isInteger(p)||Math.abs(p)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(x[0]+k*ds[0])+5*(x[1]+k*ds[1])+x[2]+k*ds[2]));}
if(lines.length!==109||V.length!==115||(candidates.supports.length<693||candidates.supports.length>1386))throw Error("frame");
const rows=candidates.supports.map((row,index)=>{
 const o=row[0],axis=row[1],masks=row[2],q=o.filter(p=>!before.includes(p));
 if(q.length!==1||!before.every(p=>o.includes(p)))throw Error("O frame");
 const layer=[],local=new Uint8Array(125),excluded=new Uint8Array(125);
 for(let p=0;p<125;p++){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5];layer[p]=xyz[axis];const ij=xyz.filter((_,i)=>i!==axis);local[p]=!!(masks[layer[p]]&(1<<(5*ij[0]+ij[1])));excluded[p]=local[p]||o.includes(p);}
 if(base.some(p=>excluded[p]))throw Error("fixed base collision");
 const cross=lines.filter(e=>!e.some(p=>o.includes(p))&&!e.every(p=>layer[p]===layer[e[0]])).map(e=>e.filter(p=>!excluded[p]&&!base.includes(p))).sort((a,b)=>a.length-b.length);
 if(cross.some(e=>e.length<2))throw Error("row no base matching possibility");
 return {index,reply:q[0],excluded:Array.from(excluded),slots:cross.flatMap(e=>[e,e])};
});
const unsafe=new Map(census.new_H7.unsafe.map(v=>[v.index,v.holes[0]])),targets=[],counts={actual_four:0,one_endpoint:0,both_endpoints:0};
for(let k=2;k<V.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){const extra=[V[i],V[j],V[k]],index=i+choose2(j)+choose3(k),ep=Number(extra.includes(32))+Number(extra.includes(34));if(ep||unsafe.has(index)){const kind=ep===1?"one_endpoint":ep===2?"both_endpoints":"actual_four";counts[kind]++;targets.push({index,extra,kind,forced_reply:unsafe.has(index)?unsafe.get(index):null});}}
if(targets.length!==12825||counts.actual_four!==56||counts.one_endpoint!==12656||counts.both_endpoints!==113)throw Error("target count");
return {rows,targets,counts};
}

function screenAlternate30Chunk(prepared,start,stop){
"use strict";const owner=new Int16Array(125),seen=new Uint32Array(125),mark=new Uint8Array(125);let stamp=0,attempts=0,eligible=0;const picks=[],unknown=[],covered={actual_four:0,one_endpoint:0,both_endpoints:0};
function matching(slots){owner.fill(-1);for(const e of slots){let n=0;for(const p of e)if(!mark[p])n++;if(!n)return false;}function aug(i){for(const p of slots[i])if(!mark[p]&&seen[p]!==stamp){seen[p]=stamp;if(owner[p]<0||aug(owner[p])){owner[p]=i;return true;}}return false;}for(let i=0;i<slots.length;i++){stamp++;if(!aug(i))return false;}const counts=new Uint8Array(slots.length);for(let p=0;p<125;p++)if(owner[p]>=0){const slot=owner[p];if(mark[p]||!slots[slot].includes(p))throw Error('invalid selected matching edge');counts[slot]++;}if(counts.some(n=>n!==1))throw Error('noninjective selected matching');return true;}
for(let a=start;a<Math.min(stop,prepared.targets.length);a++){const t=prepared.targets[a];for(const p of t.extra)mark[p]=1;let selected=0;for(const row of prepared.rows){attempts++;if(t.forced_reply!==null&&row.reply!==t.forced_reply)continue;if(t.extra.some(p=>row.excluded[p]))continue;eligible++;if(matching(row.slots)){selected=row.index+1;break;}}for(const p of t.extra)mark[p]=0;if(selected){picks.push([t.index,selected]);covered[t.kind]++;}else unknown.push(t.index);}
return {start,stop:Math.min(stop,prepared.targets.length),attempts,eligible,picks,unknown,covered};
}

({prepareAlternate30NoncounterScreen,screenAlternate30Chunk});
