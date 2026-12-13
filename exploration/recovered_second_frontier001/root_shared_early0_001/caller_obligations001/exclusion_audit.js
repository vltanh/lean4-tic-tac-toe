(()=>{
function C(n,k){if(k<0||n<k)return 0;let v=1;for(let i=1;i<=k;i++)v=v*(n-k+i)/i;return v;}
const base=[0,1,120],before=[4,31,33,62,91],o6=[...before,60];
const sets=new Map();
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const p=[Math.floor(a/25),Math.floor(a/5)%5,a%5],q=[Math.floor(b/25),Math.floor(b/5)%5,b%5],s=q.map((v,j)=>(v-p[j])/4);
 if(s.some(v=>!Number.isInteger(v)||v<-1||v>1))continue;
 const line=Array.from({length:5},(_,i)=>25*(p[0]+i*s[0])+5*(p[1]+i*s[1])+p[2]+i*s[2]);
 sets.set(line.join(","),line);
}
const lines=[...sets.values()],vars=Array.from({length:125},(_,i)=>i).filter(i=>!base.includes(i)&&!o6.includes(i));
if(lines.length!==109||vars.length!==116)throw Error("geometry");
function decode(index){let n=index,max=115,e=[];for(let k=4;k>=1;k--){let p=max;while(C(p,k)>n)p--;e.push(vars[p]);n-=C(p,k);max=p-1;}if(n!==0)throw Error("decode");return [...base,...e].sort((a,b)=>a-b);}
function won(x){return lines.some(l=>l.every(p=>x.includes(p)));}
function holes(x,o){return [...new Set(lines.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))))].sort((a,b)=>a-b);}
const exclusions=[2623,3377,6479,2266403,2376494,2845283,2973187,3380219,5337058,5546245,7160244], rows=[],preds=new Set();
for(const index of exclusions){const x7=decode(index);if(!won(x7))throw Error("notwin");for(const xp of x7.filter(p=>!base.includes(p))){const x6=x7.filter(p=>p!==xp),h=holes(x6,before);if(won(x6)||h.length!==1||h[0]!==xp||[30,60,90].includes(xp)||x6.includes(60)||x6.includes(90))throw Error("predecessor");preds.add(x6.join(","));rows.push({index,x7,x6,xp,required_O6:xp,router:"retime"});}}
if(rows.length!==44||preds.size!==44)throw Error("predcount");
return {format:"MAIN60-H6-XWIN-EXCLUSION-AUDIT-V1",independent_lines:109,source_frame:{base_x:base,before_o6:o6.sort((a,b)=>a-b)},source_win_indices:exclusions,predecessors:rows,distinct_predecessors:44,all_predecessors_forced_retime:true,reachable_from_main60_H6_route:0,main60_H6_roots:253416,ordered_legal_X7_interfaces:253416*113};
})()
