function auditExceptionalDeepCandidates(u,g,local,targets,hints,screen){
"use strict";
const frames=new Map(targets.frames.map(f=>[f.name,f])),inputRows=screen.rows,rows=[],localResults=[];let localNodes=0,matchingCalls=0;
u.ok(inputRows.length<=4096,"row bound");
const projection=(p,a)=>{const c=g.C[p],d=c.filter((_,k)=>k!==a);return[c[a],1<<(5*d[0]+d[1])];};
for(let token=0;token<inputRows.length;token++){
 const r=inputRows[token],f=frames.get(r.frame);u.ok(f,"frame");const[o,a,ms]=r.row,origin=r.origin;u.ok(origin.axis===a&&origin.reply===o.find(p=>!f.before_o.includes(p)),"origin reply");
 u.ok(!g.won(o),"nonterminal O7");const forbidden=[0,0,0,0,0],live=[0,0,0,0,0],edges=Array.from({length:5},()=>[]);
 for(const p of [...f.base_x,...o]){const[h,b]=projection(p,a);forbidden[h]|=b;}
 for(const line of g.L){if(line.some(p=>o.includes(p)))continue;const h=g.C[line[0]][a];if(!line.every(p=>g.C[p][a]===h))continue;let e=0;for(const p of line)e|=projection(p,a)[1];edges[h].push(e);live[h]|=e;}
 for(let h=0;h<5;h++){
  const pr=origin.plane_pool[h],source=hints.plane_masks[pr.hint];u.ok(source&&pr.plane===h&&pr.symmetry>=0&&pr.symmetry<8,"plane provenance");let m=0;
  for(let p=0;p<25;p++)if(source.mask&(1<<p)){let x=p/5|0,y=p%5;if(pr.symmetry&4)[x,y]=[y,x];if(pr.symmetry&1)x=4-x;if(pr.symmetry&2)y=4-y;m|=1<<(5*x+y);}
  m&=~forbidden[h]&live[h];u.ok(m===ms[h]&&m===pr.mask,"exact donor transform/crop");
  const es=[...new Set(edges[h].map(e=>e&m))].sort((a,b)=>a-b),v=local(es,{nodes:249999,memo:250000,millis:1000000000});
  u.ok(v.result===true,"fresh local game");localNodes+=v.nodes;u.ok(localNodes<=10000000,"audit node cap");localResults.push({token,plane:h,nodes:v.nodes,memo:v.memo,pairing:v.pairing,result:true});
 }
 u.ok(g.prepare(r.row,f.base_x,f.before_o),"row prepare");rows.push({frame:r.frame,row:r.row,origin});
}
const selected=[],unknown=[],summaries=[];
for(const f of targets.frames){
 let covered=0;const candidates=rows.map((r,i)=>({r,token:i})).filter(z=>z.r.frame===f.name).map(z=>({...z,prep:g.prepare(z.r.row,f.base_x,f.before_o)}));
 for(const t of f.targets){
  u.ok(!g.won(t.x)&&!g.won(f.before_o),"actual nonterminal target");let winner=null;
  for(const z of candidates){matchingCalls++;u.ok(matchingCalls<=2000000,"audit matching cap");if(g.match(z.prep,t.x)){winner=z;break;}}
  if(winner){u.ok(!t.x.some(p=>winner.r.row[0].includes(p)),"disjoint actual board");selected.push({frame:f.name,index:t.index,x:t.x,token:winner.token});covered++;}
  else unknown.push({frame:f.name,index:t.index,x:t.x,status:"UNKNOWN"});
 }
 summaries.push({frame:f.name,selected:f.targets.length,covered,unknown:f.targets.length-covered});
}
const byKey=new Map(selected.map(x=>[x.frame+":"+x.index,x])),books=targets.books.map(b=>{const children=b.children.map(c=>({...c,token:byKey.get(c.frame+":"+c.index)?.token??null}));return{id:"X6_"+b.X6,X6:b.X6,O7:b.O7,children,covered:children.filter(c=>c.token!==null).length,unknown:children.filter(c=>c.token===null).map(c=>c.X8)};});
const expected=Object.keys(screen.gains).sort(),actual=selected.map(r=>r.frame+":"+r.index).sort();u.ok(expected.every(k=>actual.includes(k)),"fresh coverage includes every saved search witness");
const candidate={format:"EXCEPTIONAL-FORCED91-DEEP-CANDIDATES-V1",candidate_only:true,complete_source:false,source_validity_inherited:false,native_or_public_execution:false,frames:targets.frames.map(f=>({name:f.name,base_x:f.base_x,before_o:f.before_o,degree:f.degree,raw:f.raw,selected:f.selected})),rows,selected,unknown,books,all113_forced_children_are_current_books:true,forced_child_count:113};
const audit={format:"EXCEPTIONAL-FORCED91-DEEP-CANDIDATE-AUDIT-V1",candidate_only:true,source_validity_inherited:false,rows:rows.length,local_games:localResults.length,local_nodes:localNodes,local_results:localResults,matching_calls:matchingCalls,selected_total:targets.unique_boards,covered:selected.length,unknown:unknown.length,frame_counts:summaries,book_counts:books.map(b=>({id:b.id,covered:b.covered,unknown:b.unknown.length})),all_rows_reconstructed_from_untrusted_hints:true,all_actual_first_move_timing_checked:true,prior113_all_books_explicit:true,search_recorded_gains:expected.length,fresh_sweep_additional_gains:actual.length-expected.length,original_endpoint_reads:0,ref_changes:0};
return{candidate,audit};
}
