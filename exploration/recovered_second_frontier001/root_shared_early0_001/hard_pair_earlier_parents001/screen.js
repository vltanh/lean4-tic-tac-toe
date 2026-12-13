function screenHard24EarlierParents(u,refs){
"use strict";const g=eval("("+refs.geometry+")")({}),M=eval("("+refs.matching+")")(g.lines),xy=eval("("+refs.XY+")"),source=u.parse(refs.candidates),mapping=u.parse(refs.mapping);
const hard=mapping.residual_rows.filter(r=>r.slice(2,5).includes(20)&&r.slice(2,5).includes(100));
u.ok(hard.length===100&&source.frames.length===3,"fixed inputs");
const B=[0,1,60,120],O5=[4,31,33,62,91],prepared={};
for(const q of[24,104]){prepared[q]={};for(const f of source.frames)prepared[q][f.name]=f.supports.map(row=>{const r=q===104?xy(row):row;return {row:r,prepared:M.prepare(r)};});}
const cases=[];let targets=0,matched=0;
for(const hr of hard){
 const v=hr.slice(2,5).find(p=>p!==20&&p!==100),X6=[...B,20,v].sort((a,b)=>a-b);
 for(const q of[24,104]){
  if(X6.includes(q))continue;
  const O6=[...O5,q].sort((a,b)=>a-b),frames=[];
  for(const name of["h7","virtual_x32","virtual_x34"]){
   const endpoint=name==="h7"?null:name==="virtual_x32"?32:34,other=endpoint===32?34:32;
   const X=name==="h7"?X6:[...X6,90,endpoint].sort((a,b)=>a-b),O=name==="h7"?O6:[...O6,30,other].sort((a,b)=>a-b);
   u.ok(new Set(X).size===X.length&&new Set(O).size===O.length&&!X.some(p=>O.includes(p)),"actual frame");
   const variables=g.B.filter(p=>!X.includes(p)&&!O.includes(p)&&(name!=="h7"||p!==90));
   u.ok(variables.length===(name==="h7"?112:109),"finite book domain");
   const selections=[],unknown=[];
   for(const cell of variables){
    const x=[...X,cell].sort((a,b)=>a-b);let found=-1;
    for(let i=0;i<prepared[q][name].length;i++){const row=prepared[q][name][i];u.ok(O.every(p=>row.row[0].includes(p))&&row.row[0].length===O.length+1,"exact current final O");if(M.match(row.prepared,x)){found=i;break;}}
    targets++;if(found>=0)matched++;else unknown.push(cell);selections.push([cell,found]);
   }
   frames.push({name,base_x:X,before_o:O,required:variables.length,covered:variables.length-unknown.length,unknown_cells:unknown,selector:selections});
  }
  const counterX=[...X6,90].sort((a,b)=>a-b),counterO=[...O6,30].sort((a,b)=>a-b);
  cases.push({variable:v,H8_parent_index:hr[0],H7_index:hr[1],H6_X:X6,early_O6:q,mirrored_H6_X:X6.map(p=>(p/5|0)%5*25+(p/25|0)*5+p%5).sort((a,b)=>a-b),mirrored_early_O6:q===24?104:24,
   candidate_covered:frames.reduce((s,f)=>s+f.covered,0),unknown:frames.reduce((s,f)=>s+f.unknown_cells.length,0),all330_have_candidates:frames.every(f=>!f.unknown_cells.length),counter_X7:counterX,counter_O7:counterO,counter_live_X_max:g.status(counterX,counterO).max,frames});
 }
}
const best=cases.slice().sort((a,b)=>a.unknown-b.unknown||a.variable-b.variable||a.early_O6-b.early_O6);
return u.encoded({format:"HARD24-EARLIER-PARENT-TRANSPLANT-SCREEN-V1",candidate_only:true,complete_source:false,input_pins:Object.fromEntries(Object.entries(refs).map(([k,s])=>[k,u.rawMeta(u.bytes(s))])),hard_triples:100,unmirrored_H6_parents:100,mirrored_other_H6_parents:100,early_choices_checked:cases.length,actual_matchings:M.attempts(),required_bindings:targets,candidate_matched_bindings:matched,complete_candidates:cases.filter(c=>c.all330_have_candidates).map(c=>({variable:c.variable,early_O6:c.early_O6,H6_X:c.H6_X})),best:best.slice(0,20).map(c=>({variable:c.variable,early_O6:c.early_O6,unknown:c.unknown,frame_unknowns:c.frames.map(f=>[f.name,f.unknown_cells.length]),counter_live_X_max:c.counter_live_X_max})),cases,all_rows_unchanged_except_exact_XY:true,local_games_replayed:false,native_or_public_admission:false,ordinary_controller_validated:false,original_output_accesses:0,frozen019_scope_changed:false});
}
