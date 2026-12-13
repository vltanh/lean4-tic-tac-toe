(()=>{const screen=(()=>{
function permutations(a){if(a.length===0)return [[]];return a.flatMap((v,i)=>permutations(a.filter((_,j)=>j!==i)).map(t=>[v,...t]));}
const motions=new Map();
for(const low of permutations([0,1,3,4]).map(v=>v.slice(0,2))){if(low[0]===4-low[1])continue;const rank=[low[0],low[1],2,4-low[1],4-low[0]];
for(const axes of permutations([0,1,2]))for(let bits=0;bits<8;bits++){const m=Array.from({length:125},(_,p)=>{const c=[Math.floor(p/25),Math.floor(p/5)%5,p%5];const v=axes.map((a,j)=>(bits&(1<<j))?4-rank[c[a]]:rank[c[a]]);return 25*v[0]+5*v[1]+v[2];});motions.set(m.join(","),{rank,axes,bits,map:m});}}
function sorted(a){return [...a].sort((a,b)=>a-b);}
function image(a,m){return sorted(a.map(p=>m[p]));}
function same(a,b){return JSON.stringify(sorted(a))===JSON.stringify(sorted(b));}
const frames=[
 {name:"force90_vs_shared_early33_midpoint",actual:{x:[0,1,60,120],o:[4,31,33,62,90,91]},source:{x:[1,33,63,93],o:[0,3,24,31,62,124]}},
 {name:"force30_vs_third633_early120",actual:{x:[0,1,60,90,120],o:[4,30,31,33,62,91]},source:{x:[1,33,63,120,124],o:[0,4,20,31,62,93]}}
];
return {format:"MAIN60-COMPANION-MOTION-SCREEN-V1",motions:motions.size,results:frames.map(f=>{const xs=[...motions.values()].filter(m=>same(image(f.actual.x,m.map),f.source.x));const both=xs.filter(m=>same(image(f.actual.o,m.map),f.source.o));return {...f,fixed_X_matches:xs.length,exact_X_O_matches:both.length,fixed_X_motions:xs.map(({rank,axes,bits,map})=>({rank,axes,bits,mapped_O:image(f.actual.o,map),source_only_O:f.source.o.filter(p=>!image(f.actual.o,map).includes(p)),actual_only_O:image(f.actual.o,map).filter(p=>!f.source.o.includes(p))}))};})};
})();

const lines=new Map();
for(let p=0;p<125;p++)for(let q=p+1;q<125;q++){
 const x=[Math.floor(p/25),Math.floor(p/5)%5,p%5],y=[Math.floor(q/25),Math.floor(q/5)%5,q%5],s=y.map((a,j)=>(a-x[j])/4);
 if(s.some(a=>!Number.isInteger(a)||Math.abs(a)>1))continue;
 const l=Array.from({length:5},(_,k)=>25*(x[0]+k*s[0])+5*(x[1]+k*s[1])+x[2]+k*s[2]);lines.set(l.join(","),l);
}
if(lines.size!==109||screen.motions!==192)throw Error("geometry");
for(const r of screen.results){
 r.line_intersection_histograms={};
 for(const side of["actual","source"]){const hist={};for(const l of lines.values()){const k=l.filter(p=>r[side].x.includes(p)).length;hist[k]=(hist[k]||0)+1;}r.line_intersection_histograms[side]=hist;}
 r.arbitrary_line_isometry_ruled_out=JSON.stringify(r.line_intersection_histograms.actual)!==JSON.stringify(r.line_intersection_histograms.source);
 if(!r.arbitrary_line_isometry_ruled_out||r.fixed_X_matches!==0)throw Error("unexpected reusable frame");
}
return screen;
})()

