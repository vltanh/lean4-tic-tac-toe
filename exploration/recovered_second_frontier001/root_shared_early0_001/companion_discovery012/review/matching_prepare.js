function prepareCompanion012Matching(seedRaw,targetRaw,u){
"use strict";
u.checked(u.bytes(seedRaw),{bytes:221849,sha256:"8f2e3fb7c0b3499704d7dcb6225cad069a0fea8aa298d22b1cf985c5e7946f1e"},1048576);
u.checked(u.bytes(targetRaw),{bytes:81589,sha256:"1116e34ddf267d54c7226ed4b1f2e69641c79b2dd91d726dc330935899bc8b6e"},131072);
const S=u.parse(seedRaw),T=u.parse(targetRaw),B=Array.from({length:125},(_,i)=>i),f=T.frame,eq=(a,b,m)=>u.ok(u.same(a,b),m);
u.ok(S.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&S.candidate_only===true&&S.complete_source===false&&S.saved_selectors_used===false&&S.finite_books_materialized===false&&S.fixed_reply===null,"Candidate-only source");
eq(S.frame,f,"Exact source frame");u.ok(S.supports.length===2456&&S.target_count===60395,"Source row and target counts");eq(S.target_selection,T.selection,"Same selected scope");
eq(f.base_x,[0,1,34,60,120],"Fixed X");eq(f.before_o,[4,30,31,32,33,62,91],"Fixed O7");u.ok(f.degree===3&&f.raw===234136&&f.variables.length===113,"Colex domain");eq(f.variables,B.filter(p=>!f.base_x.includes(p)&&!f.before_o.includes(p)),"Actual variables");
const mask=u.b64decode(T.target_mask.base64);u.checked(mask,T.target_mask,29267);u.ok(u.b64encode(mask)===T.target_mask.base64,"Canonical selected mask");
const lines=[];for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const x=[a/25|0,(a/5|0)%5,a%5],y=[b/25|0,(b/5|0)%5,b%5],v=y.map((p,i)=>(p-x[i])/4);if(v.some(p=>!Number.isInteger(p)||Math.abs(p)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(x[0]+k*v[0])+5*(x[1]+k*v[1])+x[2]+k*v[2]));}
u.ok(lines.length===109,"Geometry");u.ok(Math.max(...lines.filter(l=>!l.some(p=>f.before_o.includes(p))).map(l=>l.filter(p=>f.base_x.includes(p)).length))===1,"No raw X win with three variables");
const rows=S.supports.map((row,index)=>{u.ok(Array.isArray(row)&&row.length===3,"Row");const[o,axis,masks]=row;
u.ok(Array.isArray(o)&&o.length===8&&o.every((p,i)=>Number.isInteger(p)&&p>=0&&p<125&&(!i||o[i-1]<p))&&f.before_o.every(p=>o.includes(p))&&!f.base_x.some(p=>o.includes(p)),"Actual O8 set");
u.ok(Number.isInteger(axis)&&axis>=0&&axis<3&&Array.isArray(masks)&&masks.length===5&&masks.every(m=>Number.isInteger(m)&&m>=0&&m<33554432),"Flat row");
const excluded=new Uint8Array(125),layer=new Uint8Array(125);for(const p of B){const xyz=[p/25|0,(p/5|0)%5,p%5],ij=xyz.filter((_,a)=>a!==axis);layer[p]=xyz[axis];const allocated=!!(masks[xyz[axis]]&(1<<(5*ij[0]+ij[1])));u.ok(!allocated||(!f.base_x.includes(p)&&!o.includes(p)),"Occupied-mask exclusion");excluded[p]=+(o.includes(p)||allocated);}
const slots=lines.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>layer[p]===layer[l[0]])).map(l=>l.filter(p=>!f.base_x.includes(p)&&!excluded[p])).sort((a,b)=>a.length-b.length).flatMap(l=>[l,l]);return{ordinal:index+1,reply:o.find(p=>!f.before_o.includes(p)),excluded:[...excluded],slots};
});
u.ok(new Set(S.supports.map(r=>u.encoded(r))).size===2456,"Distinct rows");
const targets=Array(234136).fill(null),listedIndices=[];for(let c=2;c<113;c++)for(let b=1;b<c;b++)for(let a=0;a<b;a++){const i=a+b*(b-1)/2+c*(c-1)*(c-2)/6;if(mask[i>>3]&(1<<(i&7))){targets[i]=[f.variables[a],f.variables[b],f.variables[c]];listedIndices.push(i);}}
u.ok(listedIndices.length===60395,"Exact selected count");
return{rows,targets,listedIndices,frame:f,input_seed:u.rawMeta(u.bytes(seedRaw)),input_targets:u.rawMeta(u.bytes(targetRaw)),candidate_only:true,complete_source:false};
}
