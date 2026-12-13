function screenDirect008(prepared,mode,start,stop){
"use strict";const ids=mode==="residual"?prepared.residual.map(r=>r[0]):mode==="fours"?prepared.fours.map(r=>r[0]):mode==="owned90"?prepared.owner90:mode==="listed"?prepared.listedIndices:null,total=ids?ids.length:prepared.targets.length;
if(!["residual","fours","owned90","listed","all"].includes(mode))throw Error("mode");if(start<0||stop<start||stop>total||stop-start>8192)throw Error("chunk");
const owner=new Int16Array(125),seen=new Uint32Array(125),mark=new Uint8Array(125);let stamp=0,attempts=0,eligible=0,witnesses=0;const picks=[],unknown=[];
function match(slots){owner.fill(-1);for(let i=0;i<slots.length;i+=2){let n=0;for(const p of slots[i])if(!mark[p])n++;if(n<2)return false;}
function aug(i){for(const p of slots[i])if(!mark[p]&&seen[p]!==stamp){seen[p]=stamp;if(owner[p]<0||aug(owner[p])){owner[p]=i;return true;}}return false;}
for(let i=0;i<slots.length;i++){stamp++;if(!aug(i))return false;}
const counts=new Uint8Array(slots.length);for(let p=0;p<125;p++)if(owner[p]>=0){const i=owner[p];if(mark[p]||!slots[i].includes(p))throw Error("edge");counts[i]++;}if(counts.some(n=>n!==1))throw Error("witness");witnesses++;return true;}
for(let j=start;j<stop;j++){const index=ids?ids[j]:j,extra=prepared.targets[index];for(const p of extra)mark[p]=1;let token=0;for(const r of prepared.rows){attempts++;if(extra.some(p=>r.excluded[p]))continue;eligible++;if(match(r.slots)){token=r.ordinal;break;}}for(const p of extra)mark[p]=0;if(token)picks.push([index,token]);else unknown.push(index);}
return{mode,start,stop,picks,unknown,attempts,eligible,witnesses,candidate_only:true,complete_source:false};
}
