function repairHard24Masks(u,g,makeLocal,refs,replay,screen){
"use strict";
const verifier=makeLocal(g,{maxStates:2000000,maxMillis:30000}),accepted=[],audit=[];
const B=g.B;let matching=0,unknown=false,totalTrials=0;
function crop(row,x){const m=row[2].slice(),a=row[1];for(const p of x){const uv=g.C[p].filter((_,k)=>k!==a);m[g.C[p][a]]&=~(1<<(5*uv[0]+uv[1]));}return[row[0],a,m];}
function change(row,p,on){const a=row[1],m=row[2].slice(),uv=g.C[p].filter((_,k)=>k!==a),bit=1<<(5*uv[0]+uv[1]);if(on)m[g.C[p][a]]|=bit;else m[g.C[p][a]]&=~bit;return[row[0],a,m];}
function has(row,p){const a=row[1],uv=g.C[p].filter((_,k)=>k!==a);return !!(row[2][g.C[p][a]]&(1<<(5*uv[0]+uv[1])));}
function match(row,f,x){matching++;const p=g.prepare(row,f.base_x,f.before_o);return !!p&&g.match(p,x);}
function hall(row,x){
const[a,m]=row.slice(1),o=row[0],os=new Set(o),xs=new Set(x);
const lines=g.L.filter(l=>!l.some(p=>os.has(p))&&!l.every(p=>g.C[p][a]===g.C[l[0]][a]));
const slots=lines.flatMap((line,j)=>[{line,j,cells:line.filter(p=>!xs.has(p)&&!has(row,p))},{line,j,cells:line.filter(p=>!xs.has(p)&&!has(row,p))}]).sort((s,t)=>s.cells.length-t.cells.length);
const owner=new Int16Array(125);owner.fill(-1);let first=null,deficit=0;
for(let i=0;i<slots.length;i++){
const seen=new Set(),left=new Set();
function aug(k){if(left.has(k))return false;left.add(k);for(const p of slots[k].cells)if(!seen.has(p)){seen.add(p);if(owner[p]<0||aug(owner[p])){owner[p]=k;return true;}}return false;}
if(!aug(i)){deficit++;if(!first)first={left:[...left],cells:[...seen]};}
}
if(!deficit)return {deficit:0,remove:[]};
const reachable=first.left.flatMap(i=>slots[i].line);
return{deficit,remove:g.sort([...new Set(reachable.filter(p=>!xs.has(p)&&!os.has(p)&&has(row,p)))]),hall_cells:g.sort(first.cells)};
}
const names=["h7","virtual_x32"];
for(const name of names){
const f=replay.frames[name].frame,remaining=screen.statistics[name].remaining_indices;
const base=screen.catalogs[name].filter(z=>z.origin.cropped_target_cell===null);
base.sort((a,b)=>(a.origin.pool==="current"?0:1)-(b.origin.pool==="current"?0:1)||(a.origin.frame===name?0:1)-(b.origin.frame===name?0:1)||Number(a.origin.XY)-Number(b.origin.XY)||a.origin.index-b.origin.index);
for(const index of remaining){
const cell=f.variables[index],x=g.sort([...f.base_x,cell]),tested=new Set();let trials=0,donors=0,solved=false,localChecks=0;
function test(row,origin,edits,kind){
if(trials>=320||unknown)return false;const key=u.encoded(row);if(tested.has(key))return false;tested.add(key);trials++;totalTrials++;
if(!match(row,f,x))return false;localChecks++;const r=verifier.check(row);if(r.result==="UNKNOWN"){unknown=true;return false;}if(r.result!=="TRUE")return false;
const covers=[];for(const j of remaining)if(match(row,f,g.sort([...f.base_x,f.variables[j]])))covers.push(j);
accepted.push({frame:name,index,cell,row,origin,edits,kind,covered_indices:covers,covered_cells:covers.map(j=>f.variables[j]),five_local_games:true});solved=true;return true;
}
for(const item of base){
if(solved||trials>=320||unknown)break;if(item.row[0].includes(cell))continue;donors++;
const was=has(item.row,cell),row=crop(item.row,x),origin={...item.origin,cropped_target_cell:cell};
const initial=verifier.check(row);localChecks++;if(initial.result==="UNKNOWN"){unknown=true;break;}
if(match(row,f,x)){
if(initial.result==="TRUE"){test(row,origin,[],"cropped_positive");break;}
const layer=initial.layer;
for(const add of B.filter(p=>g.C[p][row[1]]===layer&&!x.includes(p)&&!row[0].includes(p)&&!has(row,p))){
if(test(change(row,add,true),origin,[{add}],"local_one_add"))break;
}
}else if(initial.result==="TRUE"){
const h=hall(row,x);if(h.deficit>2)continue;
for(const remove of h.remove){
if(trials>=320||unknown||solved)break;const dropped=change(row,remove,false);
if(test(dropped,origin,[{remove}],"hall_one_delete"))break;
for(const add of B.filter(p=>g.C[p][row[1]]===g.C[remove][row[1]]&&!x.includes(p)&&!row[0].includes(p)&&!has(dropped,p)&&p!==remove)){
if(test(change(dropped,add,true),origin,[{remove},{add}],"hall_same_plane_swap"))break;
}
}
}else if(was){
const layer=g.C[cell][row[1]];
for(const add of B.filter(p=>g.C[p][row[1]]===layer&&!x.includes(p)&&!row[0].includes(p)&&!has(row,p))){
if(test(change(row,add,true),origin,[{add}],"cropped_X_replacement"))break;
}
}
}
audit.push({frame:name,index,cell,donors,modified_trials:trials,local_checks:localChecks,solved,UNKNOWN:unknown});
}
}
const local=verifier.stats();delete local.elapsed_ms;
const result={format:"HARD24-BOUNDED-MASK-REPAIR-V1",candidate_only:true,complete_source:false,input_tables:refs.tablePins,per_target_modified_trial_cap:320,accepted,audit,modified_trials:totalTrials,fresh_matching_queries:matching,local,local_UNKNOWN:unknown,ordinary_opening_complete:false,concrete_Lean_instance:false};
return result;
}
