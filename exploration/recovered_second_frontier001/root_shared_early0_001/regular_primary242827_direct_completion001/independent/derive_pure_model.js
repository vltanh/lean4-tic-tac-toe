async function deriveRegular242827PureModel(u,git,inputs,progress){
"use strict";const eq=(a,b,m)=>u.ok(u.same(a,b),m),sort=a=>a.slice().sort((a,b)=>a-b),B=Array.from({length:125},(_,p)=>p),C=B.map(p=>[p/25|0,(p/5|0)%5,p%5]),L=[];
function lex(a,b){for(let i=0;i<Math.min(a.length,b.length);i++)if(a[i]!==b[i])return a[i]-b[i];return a.length-b.length;}
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const d=[dx,dy,dz];if(d.find(v=>v)!==1)continue;for(const p of B){const c=C[p],end=c.map((v,k)=>v+4*d[k]);if(end.some(v=>v<0||v>4))continue;L.push(Array.from({length:5},(_,k)=>25*(c[0]+k*dx)+5*(c[1]+k*dy)+c[2]+k*dz));}
}
L.sort(lex);u.ok(L.length===109&&new Set(L.map(l=>l.join(","))).size===109,"Independent109 directions");
const won=x=>L.some(l=>l.every(p=>x.includes(p))),free=(x,o)=>B.filter(p=>!x.includes(p)&&!o.includes(p)),xy=p=>25*C[p][1]+5*C[p][0]+C[p][2],pin=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)});
function choose(n,k){if(n<k)return 0;let v=1;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return v;}
const rank=(v,V)=>sort(v).reduce((s,p,k)=>{const i=V.indexOf(p);u.ok(i>=0,"Colex variable");return s+choose(i,k+1);},0);
const S=u.parse(inputs.seed);u.ok(git.gitBlob(inputs.seed)==="2d4e7621a9d2db5cab90c363b5edda560e1e1fc9","Frozen complete pure seed");
for(const [key,meta]of [["residual",S.current_residual],["optimized",S.optimized_local],["literal",S.literal_local]]){u.checked(u.bytes(inputs[key]),meta);u.ok(git.gitBlob(inputs[key])===meta.git_blob,"Exact premise "+key);}
const R=u.parse(inputs.residual),mask=u.b64decode(R.target_mask.base64),X4=[0,1,60,120],O4=[4,31,33,62],O6=[4,30,31,33,62,91],O7=sort([...O6,32]),O8=sort([...O7,2]),V7=free(X4,O6),V8=free([...X4,34],O7);
eq(R.frame.variables,V8,"Full residual colex frame");u.ok(mask.length===R.target_mask.bytes&&u.sha(mask)===R.target_mask.sha256,"Current mask identity");
let targets=0;for(const b of mask){let n=b;for(;n;n&=n-1)targets++;}u.ok(targets===141&&R.target_count===141&&R.regular_query_count===68,"Exact current141/regular68");
u.ok(S.canonical_rows.length===51&&S.roots.length===2&&S.initial_O7===32&&S.forced_X8===34&&S.selected_O8===2,"Two-root pure scope");eq(S.before_X9_O,O8,"Literal O8 board");
eq(S.roots,[{H7:242827,H8:230148,variables:[20,77,124],orientation:"canonical"},{H7:244573,H8:231850,variables:[17,100,124],orientation:"xy"}],"Exact scope and orientation");
for(const e of S.canonical_rows){const raw=u.encoded(e.proof);u.checked(u.bytes(raw),e.evidence);u.ok(git.gitBlob(raw)===e.evidence.git_blob,"Immutable canonical proof");}
function transform(row){const[o,axis,m]=row,a=axis===0?1:axis===1?0:2,ms=[0,0,0,0,0];for(const p of B){const ij=C[p].filter((_,k)=>k!==axis);if(m[C[p][axis]]&(1<<(5*ij[0]+ij[1]))){const q=xy(p),uv=C[q].filter((_,k)=>k!==a);ms[C[q][a]]|=1<<(5*uv[0]+uv[1]);}}return[sort(o.map(xy)),a,ms];}
const optimized=eval("("+inputs.optimized+")"),literalFactory=eval("("+inputs.literal+")"),localGames=new Map(),freshRows=[];let optimizedStates=0,literalCalls=0,matchingChecks=0;
function certify(row,original,root){
 const[o,a,m]=row,bit=p=>{const c=C[p].filter((_,k)=>k!==a);return 1<<(5*c[0]+c[1]);};
 u.ok(o.length===9&&new Set(o).size===9&&O8.every(p=>o.includes(p))&&!won(o)&&[0,1,2].includes(a)&&m.length===5&&m.every(v=>Number.isInteger(v)&&v>=0&&v<33554432),"Live9-O pure row");eq(o,sort(o),"Sorted row O");for(const p of o)u.ok(!(m[C[p][a]]&bit(p)),"O outside masks");
 const literal=literalFactory(32768,30000000,45000),games=[];
 for(let h=0;h<5;h++){const edges=sort([...new Set(L.filter(l=>!l.some(p=>o.includes(p))&&l.every(p=>C[p][a]===h)).map(l=>l.reduce((n,p)=>n|bit(p),0)&m[h]))]),key=edges.join(",");
 if(!localGames.has(key)){const r=optimized(edges.slice(),{nodes:250000,memo:250000,millis:1000000000});u.ok(r.result===true,"Fresh optimized local recurrence");localGames.set(key,{edges,nodes:r.nodes,nonloss:true});optimizedStates+=r.nodes;}
 u.ok(literal.solve(edges.slice()),"Fresh literal local recurrence");games.push({layer:h,mask:m[h],edges,nonloss:true});}
 const stats=literal.stats();delete stats.millis;literalCalls+=stats.calls;
 if(root===0&&Array.isArray(original.games)){eq(games,original.games,"Recomputed literal game evidence");eq(stats,original.fresh_literal,"Fresh canonical literal replay exact");}
 return{games,fresh_literal:stats};
}
function match(row,x){matchingChecks++;const[o,a,m]=row;if(won(x)||x.some(p=>o.includes(p)))return null;const bit=p=>{const c=C[p].filter((_,k)=>k!==a);return 1<<(5*c[0]+c[1]);},excluded=p=>o.includes(p)||!!(m[C[p][a]]&bit(p));if(x.some(excluded))return null;
 const cross=L.map((l,i)=>({l,i})).filter(z=>!z.l.some(p=>o.includes(p))&&!z.l.every(p=>C[p][a]===C[z.l[0]][a])),adj=cross.flatMap(z=>{const c=z.l.filter(p=>!x.includes(p)&&!excluded(p));return[c,c];});if(adj.some(c=>c.length<2))return null;
 const own=new Int16Array(125),assigned=new Int16Array(adj.length);own.fill(-1);assigned.fill(-1);
 for(let start=0;start<adj.length;start++){const queue=[start],ss=new Set([start]),sc=new Set(),parent=new Int16Array(125);parent.fill(-1);let end=-1;
 for(let h=0;h<queue.length&&end<0;h++)for(const p of adj[queue[h]]){if(sc.has(p))continue;sc.add(p);parent[p]=queue[h];if(own[p]<0){end=p;break;}if(!ss.has(own[p])){ss.add(own[p]);queue.push(own[p]);}}
 if(end<0)return null;while(end>=0){const s=parent[end],old=assigned[s];assigned[s]=end;own[end]=s;end=old;}}
 const cells=Array.from(assigned);u.ok(new Set(cells).size===cells.length&&cells.every((p,i)=>adj[i].includes(p)),"Exact BFS crossing matching");return cross.map((z,k)=>[z.i,cells[2*k],cells[2*k+1]]);
}
const roots=[],library=[],witnesses=[],initialRecords=[],selectedRecords=[];let historiesChecked=0;
for(let root=0;root<2;root++){
 const spec=S.roots[root],v=spec.variables,X7=sort([...X4,...v]),X8=sort([...X7,34]),domain=free(X8,O8),initial=free(X7,O7);
 u.ok(rank(v,V7)===spec.H7&&rank(v,V8)===spec.H8&&!!(mask[spec.H8>>3]&(1<<(spec.H8&7))),"Current literal H7/H8 identity");
 u.ok(domain.length===109&&initial.length===111&&!X8.some(p=>O8.includes(p)),"Literal two-node domains");
 const histories=[];for(const a of v)for(const b of v.filter(q=>q!==a)){const c=v.find(q=>q!==a&&q!==b),x5=sort([...X4,a]),o5=sort([...O4,91]),x6=sort([...x5,b]),o6=sort([...o5,30]);u.ok(!won(x5)&&!won(o5)&&!won(x6)&&!won(o6)&&!won([...x6,c])&&!won(O7),"Original earlier timing");histories.push([a,b,c]);historiesChecked++;}
 const initialBindings=initial.map(p=>{const x=sort([...X7,p]);u.ok(!won(x),"Actual X8-before-O8");if(p===34){u.ok(!x.includes(2)&&!won(O8),"Actual live O8=2");return{X8:p,O8:2,kind:"NODE",remaining:1,actual_remaining:109};}u.ok(won([...O7,34]),"Actual deviation O8=34 OWIN");return{X8:p,O8:34,kind:"OWIN",remaining:0,actual_remaining:109};});
 initialRecords.push(...initialBindings.map(x=>[root,x.X8,x.O8,x.kind,x.remaining]));
 const rows=S.canonical_rows.map(e=>root?transform(e.proof.row):e.proof.row),matrix=[];
 for(let i=0;i<rows.length;i++){const row=rows[i];const cert=certify(row,S.canonical_rows[i].proof,root),matches=domain.map(p=>match(row,sort([...X8,p]))),covered=domain.filter((_,j)=>matches[j]!==null),origin=S.canonical_rows[i].proof,expected=root?sort(origin.covered_X9.map(xy)):origin.covered_X9;
 eq(covered,expected,"Independent row coverage and XY");const selectedWitness=origin.selected_X9===undefined?origin.covered_X9[0]:origin.selected_X9;u.ok(covered.length>0&&covered.includes(root?xy(selectedWitness):selectedWitness),"Original selected or transferred coverage witness survives");
 matrix.push(matches);library.push({root,row:i,token:root*51+i+1,certificate:row,covered_X9:covered,origin:S.canonical_rows[i].evidence});
 freshRows.push({root,row:i,token:root*51+i+1,certificate:row,covered_X9:covered,...cert});
 if(progress)await progress({root,row:i+1,rows:rows.length,literal_calls:literalCalls,matching_checks:matchingChecks});
 }
 const bindings=domain.map((p,k)=>{const i=matrix.findIndex(row=>row[k]!==null);u.ok(i>=0,"All109 have direct pure certificates");const q=rows[i][0].find(q=>!O8.includes(q)),x=sort([...X8,p]);u.ok(!won(x)&&!x.includes(q)&&!O8.includes(q)&&!won(rows[i][0]),"Literal X9 then pure O9 timing");return{X9:p,O9:q,kind:"PURE",remaining:0,actual_remaining:107,row:i,token:root*51+i+1};});
 const used=sort([...new Set(bindings.map(b=>b.row))]);eq(used,Array.from({length:51},(_,i)=>i).filter(i=>i!==17),"Exactly50 selected rows; donor17 unused");
 const rowWitnesses=rows.map((row,i)=>{const compatible=domain.findIndex((p,k)=>matrix[i][k]!==null),selected=bindings.findIndex(b=>b.row===i);u.ok(compatible>=0&&((i===17&&selected===-1)||(i!==17&&selected>=0)),"All compatible witnesses and exactly50 selected witnesses");const w={root,row:i,token:root*51+i+1,first_compatible_X9:domain[compatible],first_selected_X9:selected<0?null:domain[selected],first_compatible_pairs:matrix[i][compatible],first_selected_pairs:selected<0?null:matrix[i][selected]};witnesses.push(w);return{row:i,token:w.token,first_compatible_X9:w.first_compatible_X9,first_selected_X9:w.first_selected_X9};});
 roots.push({...spec,root,X7,O6,O7:32,forced_X8:34,O8:2,X8,before_X9_O:O8,initial_X8_domain:initial,initial_X9_domain:domain,initial_bindings:initialBindings,bindings,row_witnesses:rowWitnesses,earlier_histories:histories,rank_before_X8:2,rank_before_X9:1,rank_after_pure_handoff:0,actual_free_cells_after_O7:111,actual_free_cells_after_O8:109,actual_free_cells_after_O9:107,controller_nodes:2,OWIN_callbacks:110,pure_handoffs:109,node_handoffs:1,total_callbacks:220});
 selectedRecords.push(...bindings.map(b=>[root,b.X9,b.O9,b.row,b.token,b.remaining]));
}
for(const b of roots[0].bindings){const p=xy(b.X9),other=roots[1].bindings.find(c=>c.X9===p);u.ok(other.O9===xy(b.O9)&&other.row===b.row&&other.token===b.token+51,"Exact XY first-fit selectors");}
const model={format:"REGULAR242827-XY-TWO-NODE-PURE-CANDIDATE-V1",roots,library,selection_order:S.selection_order,counts:{roots:2,raw_rows:102,selected_rows:100,unselected_rows:2,initial_X8_callbacks:222,selected_X9_callbacks:218,controller_nodes:4,total_callbacks:440,OWIN_callbacks:220,pure_handoffs:218,node_handoffs:2},candidate_only:true,source_admission:false,source_executed:false,Lean_executed:false,ordinary_opening_complete:false},raw=u.encoded(model);
const audit={format:"REGULAR242827-XY-FRESH-PURE-AUDIT-V1",inputs:{seed:pin(inputs.seed),residual:pin(inputs.residual),optimized:pin(inputs.optimized),literal:pin(inputs.literal)},model:pin(raw),independent_lines:109,matching_algorithm:"Breadth-first augmenting paths",raw_row_board_checks:matchingChecks,earlier_histories_checked:historiesChecked,fresh_planar_slice_instances:510,fresh_unique_optimized_games:localGames.size,fresh_optimized_states:optimizedStates,fresh_literal_games:510,fresh_literal_calls:literalCalls,all20_prior_literal_stats_exact:true,all31_transferred_rows_freshly_literal_checked:true,all102_first_compatible_and100_first_selected_witnesses_checked:true,unselected_canonical_rows:[17],unselected_oriented_tokens:[18,69],initial_X8_sha256:u.sha(u.bytes(initialRecords.map(r=>u.encoded(r)).join(""))),selected_X9_sha256:u.sha(u.bytes(selectedRecords.map(r=>u.encoded(r)).join(""))),witness_sha256:u.sha(u.bytes(u.encoded(witnesses))),row_evidence_sha256:u.sha(u.bytes(u.encoded(freshRows))),counts:model.counts,candidate_only:true,source_admission:false,source_executed:false,Lean_executed:false,original_endpoints_read:0};
return{model,audit,row_witnesses:witnesses,row_evidence:freshRows};
}
