function additional341Geometry(u,maskText){
"use strict";
const eq=(a,b,s)=>u.ok(u.same(a,b),s),B=[0,1,60,120],O5=[4,31,33,62,91],O6=[4,30,31,33,62,91],Q=Array.from({length:125},(_,i)=>i);
u.checked(u.bytes(maskText),{bytes:41351,sha256:"ce5ef2f3527ad026750a73cbe8973869f44282c5aeb688f9b8eb022a899be7d7"},65536);
const doc=u.parse(maskText),MASK={bytes:30864,sha256:"78fb1f5ffe15a4130014c201d246cef9fa1aafb2b05f8d8269f95ae514d2ee36"},mask=u.b64decode(doc.base64);
eq(Object.keys(doc).sort(),["base64","bytes","encoding","set_bits","sha256","universe"],"Exact literal-mask fields");
eq([doc.encoding,doc.universe,doc.bytes,doc.sha256,doc.set_bits],["LSB0-COLEX-BITSET-V1",246905,30864,MASK.sha256,186095],"Literal-mask scope");
eq(u.rawMeta(mask),MASK,"Exact mask bytes");eq(u.b64encode(mask),doc.base64,"Canonical mask");u.ok(mask[mask.length-1]>>>1===0,"Mask padding");
const selected=i=>!!(mask[i>>>3]&(1<<(i&7))),V=Q.filter(p=>!B.includes(p)&&!O6.includes(p)),rank=new Map(V.map((p,i)=>[p,i])),L=[];
const C2=n=>n*(n-1)/2,C3=n=>n*(n-1)*(n-2)/6,sort=x=>x.slice().sort((a,b)=>a-b),xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const x=xyz(a),y=xyz(z),d=y.map((v,j)=>v-x[j]);if(d.some(v=>v%4))continue;const step=d.map(v=>v/4);if(step.some(v=>Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(x[0]+k*step[0])+5*(x[1]+k*step[1])+x[2]+k*step[2]));}
u.ok(L.length===109&&V.length===115&&C2(115)===6555&&C3(115)===246905,"Independent geometry");
const won=x=>L.some(l=>l.every(p=>x.includes(p))),holes=(x,o)=>sort([...new Set(L.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))))]);
u.ok(!won(O5)&&!won(O6),"No previous O win");
eq(Math.max(...L.filter(l=>!l.some(p=>O6.includes(p))).map(l=>l.filter(p=>B.includes(p)).length)),1,"Fixed X live-line maximum");
u.ok(Math.max(...L.filter(l=>!l.some(p=>B.includes(p))).map(l=>l.filter(p=>O6.includes(p)).length))<=3,"No initial O7 win");
const roots=[],edges=[],forced=[],counts=new Uint8Array(246905),ci=(i,j,p)=>{const a=sort([i,j,rank.get(p)]);return a[0]+C2(a[1])+C3(a[2]);};
for(let j=1;j<115;j++)for(let i=0;i<j;i++){
 const index=i+C2(j),x=sort(B.concat(V[i],V[j]));if(x.includes(90))continue;
 const moves=Q.filter(p=>!x.includes(p)&&!O6.includes(p));u.ok(moves.length===113,"113 legal X7 moves");
 if(moves.some(p=>!selected(ci(i,j,p))))continue;
 u.ok(!won(x)&&holes(x,O5).length===0&&!x.includes(30),"Actual O6 guard");roots.push([index,x]);
 for(const p of moves){
  const xx=sort(x.concat(p)),child=ci(i,j,p),hs=holes(xx,O6);
  u.ok(!won(xx)&&hs.length<=1,"Every actual X7 nonwinning with at most one hole");
  if(hs.length)forced.push([index,p,child,hs[0]]);
  edges.push([index,p,child]);counts[child]++;
 }
}
eq([roots.length,edges.length],[341,38533],"Exact additional341 domain");
const hist={"0":0,"1":0,"2":0,"3":0};for(const n of counts){u.ok(n<=3,"Predecessor bound");hist[n]++;}
eq(hist,{"0":222588,"1":10540,"2":13338,"3":439},"Exact child multiplicities");
const transcript=u.rawMeta(u.bytes(u.encoded(edges)));
eq(transcript,{bytes:623758,sha256:"f85ae6c64df534bb821a3a49c15339b1379395cfa36d560725c6a661242f926f"},"Frozen whole interface transcript");
return {roots,admitted_indices:roots.map(r=>r[0]),forced_interfaces:forced,child_multiplicity:hist,interface_transcript:transcript};
}
