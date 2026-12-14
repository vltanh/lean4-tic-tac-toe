function auditTinyLeafCandidate(u,g,local,plan,hints,pool,search){
"use strict";
u.ok(plan.candidate_only===true&&hints.masks.length===1934,"bounded candidate inputs");
const target=plan.targets.frames[0],entry=search.state.rows[0];
u.ok(search.state.rows.length===1&&Object.keys(search.state.gains).length===1,"one discovered row");
u.ok(entry.frame===target.name&&target.family===44&&target.original_frame===0&&u.same(target.original_pair,[40,44]),"literal missing shared leaf");
const [o,axis,masks]=entry.row;u.ok(axis===2&&u.same(o,[4,24,31,33,62,91,104]),"literal proposed response");
u.ok(!g.won(target.base_x)&&!g.won(target.before_o)&&!g.won(o),"actual nonterminal timing");
u.ok(!target.base_x.includes(24)&&!target.before_o.includes(24)&&!target.base_x.some(x=>o.includes(x)),"legal response");
const projection=p=>{const c=g.C[p],z=c.filter((_,k)=>k!==axis);return[c[axis],1<<(5*z[0]+z[1])];};
const forbidden=[0,0,0,0,0],live=[0,0,0,0,0],edges=Array.from({length:5},()=>[]);
for(const p of [...target.base_x,...o]){const[h,b]=projection(p);forbidden[h]|=b;}
for(const line of g.L){if(line.some(p=>o.includes(p)))continue;const h=g.C[line[0]][axis];if(!line.every(p=>g.C[p][axis]===h))continue;let e=0;for(const p of line)e|=projection(p)[1];edges[h].push(e);live[h]|=e;}
let nodes=0;const games=[];
for(let h=0;h<5;h++){const origin=entry.origin.plane_pool[h];u.ok(origin.plane===h&&origin.mask===masks[h],"origin plane");const original=hints.masks[origin.hint],t=origin.symmetry;u.ok(Number.isSafeInteger(original)&&t>=0&&t<8,"hint bounds");let transformed=0;for(let p=0;p<25;p++)if(original&(1<<p)){let r=p/5|0,c=p%5;if(t&4)[r,c]=[c,r];if(t&1)r=4-r;if(t&2)c=4-c;transformed|=1<<(5*r+c);}
u.ok((transformed&~forbidden[h]&live[h])===masks[h],"fresh actual crop from untrusted hint");u.ok(u.same(pool.pools[h][origin.index],{mask:origin.mask,hint:origin.hint,symmetry:origin.symmetry}),"exact recorded pool entry");const es=[...new Set(edges[h].map(e=>e&masks[h]))].sort((a,b)=>a-b);const r=local(es,{nodes:249999,memo:250000,millis:1000000000});u.ok(r.result===true,"fresh local game");nodes+=r.nodes;u.ok(nodes<=1000000,"audit local cap");games.push({plane:h,nodes:r.nodes,memo:r.memo,pairing:r.pairing,result:true});}
const prep=g.prepare(entry.row,[0,1,20,60,120],[4,31,33,62,91,104]);u.ok(prep&&g.match(prep,target.base_x),"fresh original-frame complete crossing matching");
const xm=g.sort(target.base_x.map(g.xy)),om=g.sort(o.map(g.xy));u.ok(!g.won(xm)&&!g.won(om),"mirrored actual timing");
u.ok(g.L.every(l=>g.L.some(m=>u.same(g.sort(l.map(g.xy)),m))),"XY preserves all109lines");
return{format:"SHARED44-TINY-LEAF-CANDIDATE-AUDIT-V1",candidate_only:true,complete_source:false,family_value:44,original_frame:0,original_pair:[40,44],actual_x:target.base_x,before_o:target.before_o,row:entry.row,origin:entry.origin,local_games:5,local_nodes:nodes,local_results:games,fresh_crossing_queries:1,original_frame_retargeted:true,XY_line_automorphism_checked:true,mirrored_actual_x:xm,mirrored_after_o:om,source_validity_inherited:false,ordinary_source_accepted:false,family2_closed:false};
}