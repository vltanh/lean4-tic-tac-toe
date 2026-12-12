(function(){
"use strict";const ok=(v,m)=>{if(!v)throw Error(m)},B=[0,1,120],O=[4,31,33,60,62,91],tasks=[
{index:2369,x:[0,1,6,17,18,19,120]},{index:2373,x:[0,1,10,17,18,19,120]},
{index:1088383,x:[0,1,26,77,78,79,120]},{index:1088405,x:[0,1,50,77,78,79,120]}];
const cell=([x,y,z])=>x+5*y+25*z,lines=[];
for(let a=0;a<125;a++){const s=[a%5,Math.floor(a/5)%5,Math.floor(a/25)];for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){const d=[dx,dy,dz];if(d.find(x=>x)!==1)continue;const e=s.map((x,i)=>x+4*d[i]);if(e.some(x=>x<0||x>4))continue;lines.push(Array.from({length:5},(_,k)=>cell(s.map((x,i)=>x+k*d[i]))));}}
ok(lines.length===109,"lines");
function tactical(x,o){const holes=new Set(),tails=[];let won=false;for(const l of lines){if(l.some(v=>o.has(v)))continue;const missing=l.filter(v=>!x.has(v));if(!missing.length)won=true;else if(missing.length===1)holes.add(missing[0]);else if(missing.length===2)tails.push(missing)}
const pairs=[];for(let i=0;i<tails.length;i++)for(let j=0;j<i;j++)if(tails[i].some(v=>tails[j].includes(v)))pairs.push(new Set([...tails[i],...tails[j]]));
let safe=new Set(holes.size?[...holes]:Array.from({length:125},(_,i)=>i).filter(i=>!x.has(i)&&!o.has(i)));for(const p of pairs)safe=new Set([...safe].filter(v=>p.has(v)));
if(won||holes.size>1)safe.clear();return{won,holes:[...holes],fork:pairs.length>0,safe:[...safe],tails};}
const xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5;
const variables=Array.from({length:125},(_,i)=>i).filter(i=>!B.includes(i)&&!O.includes(i));function choose(n,k){if(n<k)return 0;let r=1;for(let j=1;j<=k;j++)r=r*(n-j+1)/j;return r}
const output=[];
for(const t of tasks){const x=new Set(t.x),o=new Set(O),initial=tactical(x,o);ok(!initial.won&&!initial.holes.length&&!initial.fork,"quiet H7");const extras=t.x.filter(i=>!B.includes(i));const rank=extras.reduce((s,v,k)=>s+choose(variables.indexOf(v),k+1),0);ok(rank===t.index,"colex");
const replies=[];for(let q=0;q<125;q++){if(x.has(q)||o.has(q))continue;const oo=new Set([...O,q]);let wins=0,fours=0,doubles=0,forks=0,unsafe=0;const dangerous=[];
for(let xp=0;xp<125;xp++){if(x.has(xp)||oo.has(xp))continue;const tt=tactical(new Set([...x,xp]),oo);wins+=tt.won;fours+=tt.holes.length===1;doubles+=tt.holes.length>1;forks+=tt.fork;unsafe+=tt.safe.length===0;if(tt.holes.length||tt.fork)dangerous.push({xp,holes:tt.holes.sort((a,b)=>a-b),fork:tt.fork,safe_replies:tt.safe.sort((a,b)=>a-b)});}
ok(125-x.size-oo.size===111,"111");replies.push({reply:q,H8_xwins:wins,H8_single_fours:fours,H8_double_fours:doubles,H8_forks:forks,H8_no_tactical_reply:unsafe,tactical_children:dangerous});}
const order=[...replies].sort((a,b)=>a.H8_no_tactical_reply-b.H8_no_tactical_reply||a.H8_forks-b.H8_forks||a.H8_single_fours-b.H8_single_fours||a.reply-b.reply);
output.push({index:t.index,x7:t.x,xy_index:tasks.find(u=>u.x.join(",")===[...x].map(xy).sort((a,b)=>a-b).join(",")).index,initial_open_threes:initial.tails,best_replies:order.slice(0,8),q24:replies.find(r=>r.reply===24),q104:replies.find(r=>r.reply===104),all_replies_summary:replies.map(({tactical_children,...r})=>r)});}
const finite_fallback=[];
for(const t of tasks){const q=t.index<1000000?15:75,x=new Set(t.x),o=new Set([...O,q]),forced=[];let quiet8=0;
for(let xp=0;xp<125;xp++){if(x.has(xp)||o.has(xp))continue;const xx=new Set([...x,xp]),z=tactical(xx,o);ok(!z.won&&z.holes.length<=1&&!z.fork,"fallback H8 safe");if(!z.holes.length){quiet8++;continue}
const h=z.holes[0],oo=new Set([...o,h]);let quiet9=0;for(let yp=0;yp<125;yp++){if(xx.has(yp)||oo.has(yp))continue;const zz=tactical(new Set([...xx,yp]),oo);ok(!zz.won&&!zz.holes.length&&!zz.fork,"fallback H9 quiet");quiet9++}ok(quiet9===109,"109");forced.push({xp,reply:h,x8:[...xx].sort((a,b)=>a-b),before_o7:[...o].sort((a,b)=>a-b),all109_H9_quiet:true})}
finite_fallback.push({index:t.index,reply:q,quiet_H8:quiet8,forced_H8:forced,H8_bindings:111,H9_bindings:forced.length*109});
}
return{format:"MAIN60-FOUR-QUIET-LITERAL-GEOMETRY-V1",geometry_only:true,complete_source:false,base:B,before_o6:O,lines:109,parents:4,legal_O7_choices_per_parent:112,H8_children_per_O7:111,all_actual_H8_bindings_checked:4*112*111,tasks:output,finite_fallback,native_or_certificate_replay:false};
})()
