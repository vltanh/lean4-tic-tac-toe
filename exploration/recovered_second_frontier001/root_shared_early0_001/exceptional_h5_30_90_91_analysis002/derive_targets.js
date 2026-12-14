function makeExceptionalAdaptiveTargets(u,g,derivation){
"use strict";const r=derivation,eq=(a,b,m)=>u.ok(u.same(a,b),m),frames=[
{name:"exceptional30",base_x:[0,1,30,60,91,120],before_o:[4,20,31,33,62,90],degree:1},
{name:"exceptional91",base_x:[0,1,60,91,120],before_o:[4,20,30,31,33,62],degree:2}];
const choose2=n=>n*(n-1)/2;
for(const f of frames){f.variables=g.B.filter(p=>!f.base_x.includes(p)&&!f.before_o.includes(p));f.raw=f.degree===1?f.variables.length:choose2(f.variables.length);f.targets=[];}
const lookup=new Map(),books=[];
for(const b of r.books){const f=frames[b.H5===30?0:1],book={id:b.id,x6:b.x6,before_O6:b.before_O6,O6:20,after_O6:b.after_O6,children:[]};
for(const child of b.children){eq(child.before_o,f.before_o,"Actual O6 equals frame");
const residual=child.x.filter(p=>!f.base_x.includes(p)),indices=residual.map(p=>f.variables.indexOf(p)).sort((a,b)=>a-b);
u.ok(indices.length===f.degree&&indices.every(x=>x>=0),"Actual selected residual");
const index=f.degree===1?indices[0]:choose2(indices[1])+indices[0],key=f.name+"/"+index;
if(!lookup.has(key)){const row={index,x:child.x,status:"UNKNOWN",priority_O7:child.best_capacity_replies.map(v=>v.reply)};f.targets.push(row);lookup.set(key,row);}
else eq(lookup.get(key).x,child.x,"Shared actual board");
book.children.push({X7:child.X7,frame:f.name,index});}
u.ok(book.children.length===113,"Every legal X7 child retained");books.push(book);}
for(const f of frames){f.targets.sort((a,b)=>a.index-b.index);const bytes=new Uint8Array(Math.ceil(f.raw/8));for(const t of f.targets)bytes[t.index>>3]|=1<<(t.index&7);
f.selected={encoding:"LSB0-COLEX-BITSET-V1",universe:f.raw,bytes:bytes.length,sha256:u.sha(bytes),set_bits:f.targets.length,base64:u.b64encode(bytes)};}
eq(frames.map(f=>[f.raw,f.targets.length]),[[113,113],[6441,225]],"Exact raw/selected frames");
u.ok(books.reduce((n,b)=>n+b.children.length,0)===339&&lookup.size===338,"Unique versus history-bound targets");
return{format:"EXCEPTIONAL-H5-ADAPTIVE-TARGETS-V1",candidate_only:true,complete_source:false,source_validity_inherited:false,
O6_choice:20,frames,books,selected_unique_boards:338,book_bindings:339,prior_forced_children:r.prior_forced_children,
prior_forced_child_count:113,prior_forced_children_not_in_current_query_domain:true,ordinary_impossibility_claimed:false,original_endpoint_reads:0,ref_changes:0};}
