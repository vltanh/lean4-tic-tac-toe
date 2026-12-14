function auditPublicLeanFiveFamilyCensus(u,git,raws){
"use strict";
const pins={primary006:"2bcc47a6cbf929163698c5cd84f6034c184094f7",primary009010:"20e53b37517844a7ee61d7b50162866705f2b8c3",adaptiveFive:"a6f87dcee731770ce6e0694a36153514c202c85a",adaptiveTen:"5178385c40a987ffa991fbe8cb7ffd274056faa8",regularTwo:"a92c67cccf11ecd3d337eb9ae42361cd05a15e01"},sizes={primary006:150,primary009010:10,adaptiveFive:5,adaptiveTen:10,regularTwo:2},B=Array.from({length:125},(_,i)=>i),base=[0,1,60,120],o=[4,30,31,33,62,91],vars=B.filter(p=>!base.includes(p)&&!o.includes(p)),rows={},ok=u.ok;
const cells=n=>B.filter(p=>(n>>BigInt(p))&1n),bits=a=>a.reduce((n,p)=>n|(1n<<BigInt(p)),0n),colex=x=>{const r=x.filter(p=>!base.includes(p)).map(p=>vars.indexOf(p)).sort((a,b)=>a-b);ok(r.length===3&&r.every(n=>n>=0),"Colex triple");return r[0]+r[1]*(r[1]-1)/2+r[2]*(r[2]-1)*(r[2]-2)/6;};
for(const[k,sha]of Object.entries(pins)){
 const raw=raws[k];ok(git.gitBlob(raw)===sha,"Immutable Positions "+k);
 const om=raw.match(/^def o6 : Nat := (0x[0-9a-f]+)$/m);ok(om&&BigInt(om[1])===bits(o),"Common literal O6 "+k);
 const defs=[...raw.matchAll(/^def x7_(\d+) : Nat := (0x[0-9a-f]+)$/gm)].map(m=>({index:Number(m[1]),mask:m[2],x:cells(BigInt(m[2]))}));
 ok(defs.length===sizes[k]&&new Set(defs.map(d=>d.index)).size===defs.length&&new Set(defs.map(d=>d.mask)).size===defs.length,"Exact literal definitions "+k);
 for(const d of defs){ok(d.x.length===7&&base.every(p=>d.x.includes(p))&&!o.some(p=>d.x.includes(p)),"Actual seven-X board "+k);ok(bits(d.x)===BigInt(d.mask),"All mask bits within125");ok(colex(d.x)===d.index,"Literal label equals colex");}
 const at=raw.indexOf("def admitted : List (Nat × Nat) :="),end=raw.indexOf("\ntheorem",at);ok(at>=0&&end>at,"Bounded admitted declaration");
 const listed=[...raw.slice(at,end).matchAll(/\((\d+), x7_(\d+)\)/g)].map(m=>{ok(m[1]===m[2],"Admitted label/value identity");return Number(m[1]);});
 ok(u.same(listed,defs.map(d=>d.index)),"Exact admitted literal definition roster "+k);
 ok(raw.includes("theorem scope_size : admitted.length = "+sizes[k]),"Declared scope count "+k);
 rows[k]=defs;
}
const intersections=[];for(const[a,ra]of Object.entries(rows))for(const[b,rb]of Object.entries(rows))if(a<b){const index=ra.filter(x=>rb.some(y=>y.index===x.index)).map(x=>x.index),boards=ra.filter(x=>rb.some(y=>y.mask===x.mask)).map(x=>x.index);ok(index.length===0&&boards.length===0,"Disjoint literal families "+a+"/"+b);intersections.push({families:[a,b],index_intersection:index,literal_board_intersection:boards});}
const all=Object.values(rows).flat(),unique=new Set(all.map(r=>r.mask));ok(all.length===177&&unique.size===177,"177 distinct actual literal boards");
return{format:"PUBLIC-LEAN-FIVE-FAMILY-LITERAL-CENSUS-V1",status:"PASS_EXACT_177_DISJOINT_LITERAL_BOARDS",inputs:Object.fromEntries(Object.entries(raws).map(([k,r])=>[k,{...u.rawMeta(u.bytes(r)),git_blob:git.gitBlob(r)}])),counts:sizes,total:177,common_O6:o,rows,pairwise_intersections:intersections,public_parent:"5f6d651e533919a5211c7e12a5342cb3c76c57c7",public_tree_membership_revalidated_here:false,accepted_regular_two_gate_revalidated_here:false,kernel_or_native_execution:false,source_admission:false,original_endpoints_read:0};
}