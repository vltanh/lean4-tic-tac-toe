function forced52Geometry(seeds){
"use strict";const B=Array.from({length:125},(_,i)=>i),lines=[];
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const x=[a/25|0,(a/5|0)%5,a%5],y=[b/25|0,(b/5|0)%5,b%5],v=y.map((p,i)=>(p-x[i])/4);if(v.some(p=>!Number.isInteger(p)||Math.abs(p)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(x[0]+k*v[0])+5*(x[1]+k*v[1])+x[2]+k*v[2]));}
if(lines.length!==109)throw Error("lines");
function status(x,o){const X=new Set(x),O=new Set(o),tails=[],holes=[];let max=0;for(const l of lines){if(l.some(p=>O.has(p)))continue;const n=l.filter(p=>X.has(p)).length;max=Math.max(max,n);if(n===4)holes.push(l.find(p=>!X.has(p)));if(n===3)tails.push(l.filter(p=>!X.has(p)));}return {max,holes:[...new Set(holes)].sort((a,b)=>a-b),fork:tails.some((t,i)=>tails.slice(0,i).some(u=>t.some(p=>u.includes(p))&&JSON.stringify(t)!==JSON.stringify(u))),tails};}
return {B,lines,status,seeds};}
