function deriveTargeted119Variants(u,h9Raw){
"use strict";u.checked(u.bytes(h9Raw),{bytes:33422,sha256:"b8423744832f221fd2fd6671a67deb0baf15d2f084792a6ce4a547e563e8b7df"},1<<16);
const e=u.parse(h9Raw).entries.find(e=>e.H7_index===753),X=[...e.frame.base_x,119].sort((a,b)=>a-b),coord=p=>[p/25|0,(p/5|0)%5,p%5],donors=[];
for(let ri=0;ri<e.supports.length;ri++){const row=e.supports[ri],axis=row[1],co=coord(119),layer=co[axis],uv=co.filter((_,i)=>i!==axis),mask=row[2][layer]&~(1<<(5*uv[0]+uv[1])),free=Array.from({length:125},(_,i)=>i).filter(p=>{const c=coord(p),ij=c.filter((_,i)=>i!==axis);return c[axis]===layer&&!X.includes(p)&&!row[0].includes(p)&&!(mask&(1<<(5*ij[0]+ij[1])));}),q=row[0].find(p=>!e.frame.before_o.includes(p));
function add(cells){const r=JSON.parse(JSON.stringify(row));r[2][layer]=mask;for(const p of cells){const c=coord(p),ij=c.filter((_,i)=>i!==axis);r[2][layer]|=1<<(5*ij[0]+ij[1]);}donors.push({row:r,reply:q,origin:{source:"current015/h9_753",row:ri,removed:119,added:cells,operation:"crop_occupied119_then_add_at_most_two_cells_in_its_plane"}});}
add([]);for(let i=0;i<free.length;i++){add([free[i]]);for(let j=i+1;j<free.length;j++)add([free[i],free[j]]);}}
u.ok(donors.length===1146,"Exact bounded variant count");u.ok(u.same(donors[802].row,[[4,5,30,31,32,33,62,91,100],1,[473568,5429276,10322802,13924028,23805432]]),"Exact successful candidate");
return{frame:{name:"direct_H9_753_119_targeted119",base:X,before:e.frame.before_o,targets:[null]},donors,successful_corpus_row:802};
}
