function auditCompanion003Inputs(pool, targets, direct, counter, u) {
"use strict";
const ok=u.ok, same=(a,b,m)=>ok(u.same(a,b),m);
const B=[0,1,60,90,120], O=[4,30,31,33,62,91], board=Array.from({length:125},(_,i)=>i);
const xy=p=>(Math.floor(p/5)%5)*25+Math.floor(p/25)*5+p%5;
const oriented=(p,a)=>{const c=[Math.floor(p/25),Math.floor(p/5)%5,p%5],axes=[0,1,2].filter(x=>x!==a).concat(a);return c[axes[0]]*25+c[axes[1]]*5+c[axes[2]];};
const motion=row=>{const a=[1,0,2][row[1]],m=[0,0,0,0,0];for(const p of board){const old=oriented(p,row[1]);if(row[2][old%5]&(1<<Math.floor(old/5))){const q=oriented(xy(p),a);m[q%5]|=1<<Math.floor(q/5);}}return [row[0].map(xy).sort((a,b)=>a-b),a,m];};
const vars=(b,o)=>board.filter(p=>!b.includes(p)&&!o.includes(p)),v7=vars(B,O),v8=vars(B.concat(34),O.concat(32));
same(v8,vars(B.concat(32),O.concat(34)),"H8 variables");
const index=(x,b,v)=>{const a=x.filter(p=>!b.includes(p)).map(p=>v.indexOf(p)).sort((a,b)=>a-b);ok(a.length===2&&a[0]>=0&&a[1]>a[0],"Two variable cells");return a[0]+a[1]*(a[1]-1)/2;};
const lines=[];
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){const dir=[dx,dy,dz];if(dir.find(x=>x)!==1)continue;for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){const s=[x,y,z];if(s.every((n,i)=>n+4*dir[i]>=0&&n+4*dir[i]<5))lines.push(Array.from({length:5},(_,k)=>(x+k*dx)*25+(y+k*dy)*5+z+k*dz));}}
ok(lines.length===109,"Lines");
const won=x=>lines.some(l=>l.every(p=>x.includes(p))), live=(x,o)=>Math.max(...lines.filter(l=>l.every(p=>!o.includes(p))).map(l=>l.filter(p=>x.includes(p)).length));
same(pool.frame.base_x,B,"Pool base");same(pool.frame.before_o,O,"Pool O");ok(pool.supports.length===540,"Pool rows");
const keys=new Set(pool.supports.map(x=>u.encoded(x)));for(const row of pool.supports){same(motion(motion(row)),row,"XY involution");ok(keys.has(u.encoded(motion(row))),"Seed XY closure");}
same(targets.base_x,B,"Target base");same(targets.before_o6,O,"Target O");same(targets.indices,targets.targets.map(t=>t.index),"Target order");ok(targets.indices.length===198&&new Set(targets.indices).size===198,"Targets");
let wins=0,interfaces=0;const h8=[];
for(const t of targets.targets){ok(index(t.x7,B,v7)===t.index&&!t.x7.includes(32)&&!t.x7.includes(34)&&live(t.x7,O)<=3,"H7 exact target");const mapped=[];
 for(const q of [32,34]){const forced=q===32?34:32,b=B.concat(forced),o=O.concat(q),xx=t.x7.concat(forced),ch=t.counter_choices[q];same(ch.x8,xx.slice().sort((a,b)=>a-b),"H8 exact X");same(ch.before_o8,o.slice().sort((a,b)=>a-b),"H8 exact O");ok(!won(xx)&&live(xx,o)<=3,"H8 quiet");mapped.push(index(xx,b,v8));for(const p of board.filter(p=>!t.x7.includes(p)&&!o.includes(p))){ok(!won(t.x7.concat(p)),"X-before-O safety");if(p!==forced){ok(!o.includes(forced)&&p!==forced&&won(o.concat(forced)),"Actual OWIN");wins++;}interfaces++;}}
 same(mapped[0],mapped[1],"Aligned H8 index");h8.push(mapped[0]);}
same(direct.ranking.map(x=>x.reply).sort((a,b)=>a-b),[15,18,20,21,23,24,44,72,75,78,84,98,99,100,101,103,104,112,118,119,124],"Direct replies");
for(const q of [32,34]){const h=counter.orientations[q];same(h.base_x,B.concat(q===32?34:32).sort((a,b)=>a-b),"Hint base");same(h.before_o8,O.concat(q).sort((a,b)=>a-b),"Hint O");ok(h.ranking.length===(q===32?78:80),"Separate H8 ranking");}
return {candidate_only:true,complete_source:false,targets:198,xy_support_rows:540,h7_variables:v7.length,h8_variables:v8.length,distinct_h8_indices:new Set(h8).size,both_orientation_interfaces:interfaces,both_orientation_actual_OWIN_edges:wins,scope:"Static geometry and proposal transformation only; no native or Python certificate execution."};
}