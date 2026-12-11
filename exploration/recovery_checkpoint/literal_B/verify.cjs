'use strict';
function makeGeometry(){
const board=Array.from({length:125},(_,i)=>i),lines=[];
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
const u=[a/25|0,(a/5|0)%5,a%5],v=[b/25|0,(b/5|0)%5,b%5],delta=v.map((z,i)=>z-u[i]);
if(delta.every(z=>[-4,0,4].includes(z)))lines.push(Array.from({length:5},(_,t)=>25*(u[0]+t*delta[0]/4)+5*(u[1]+t*delta[1]/4)+u[2]+t*delta[2]/4));}
if(lines.length!==109)throw Error("lines");
const state=(xs,os)=>{const x=new Set(xs),o=new Set(os),holes=new Set(),triples=[],wins=[];let max=0;
for(const e of lines){if(e.some(p=>o.has(p)))continue;const n=e.filter(p=>x.has(p)).length;max=Math.max(max,n);if(n===5)wins.push(e);else if(n===4)holes.add(e.find(p=>!x.has(p)));else if(n===3)triples.push({line:e,tail:e.filter(p=>!x.has(p))});}
const forks=board.filter(p=>!x.has(p)&&!o.has(p)&&new Set(triples.filter(t=>t.tail.includes(p)).map(t=>t.tail.find(a=>a!==p))).size>=2);
return {wins,holes:[...holes].sort((a,b)=>a-b),triples,forks,max};};
return {board,lines,state};}
function checkFlat(h,xs,os,cert){
const x=new Set(xs),o=new Set(os),axis=cert[0],axes=[0,1,2].filter(a=>a!==axis).concat(axis);
const tr=p=>{const z=[p/25|0,(p/5|0)%5,p%5];return 25*z[axes[0]]+5*z[axes[1]]+z[axes[2]];};
const H=new Set(h.board.filter(p=>{const q=tr(p);return !!(cert[1][q%5]&(1<<(q/5|0)));}));
if([...H].some(p=>x.has(p)||o.has(p)))return{passed:false,reason:"occupied_support"};
const planar=Array.from({length:5},()=>[]),cross=[];
for(const e of h.lines){if(e.some(p=>o.has(p)))continue;const z=e.map(p=>tr(p)%5);if(z.every(a=>a===z[0]))planar[z[0]].push(e.reduce((m,p)=>m|(1<<(tr(p)/5|0)),0)&cert[1][z[0]]);else cross.push(e);}
const available=new Set(h.board.filter(p=>!x.has(p)&&!o.has(p)&&!H.has(p)));
const edges=cross.flatMap(e=>[e.filter(p=>available.has(p)),e.filter(p=>available.has(p))]);
const mate=new Map();let matched=0;
function augment(i,seen){for(const p of edges[i]){if(seen.has(p))continue;seen.add(p);if(!mate.has(p)||augment(mate.get(p),seen)){mate.set(p,i);return true;}}return false;}
for(let i=0;i<edges.length;i++)if(augment(i,new Set()))matched++;
let calls=0;const start=Date.now(),memo=new Map();
const pts=m=>{const a=[];while(m){const b=m&-m;m^=b;a.push(b);}return a;};
function solve(es){calls++;if(calls>2000000||Date.now()-start>6000)throw Error("UNKNOWN_BUDGET");es=[...new Set(es)].sort((a,b)=>a-b);const key=es.join(",");if(memo.has(key))return memo.get(key);if(!es.length)return true;if(es.some(e=>!e||(e&(e-1))===0))return false;
let active=es.reduce((a,b)=>a|b,0);for(const xp of pts(active)){const short=es.map(e=>e&~xp),holes=[...new Set(short.filter(e=>e&&(e&(e-1))===0))];if(holes.length>1){memo.set(key,false);return false;}let okay=false;for(const yp of holes.length?holes:pts(active&~xp)){if(solve(short.filter(e=>!(e&yp)))){okay=true;break;}}if(!okay){memo.set(key,false);return false;}}memo.set(key,true);return true;}
const local=[];let status="checked";
try{for(const es of planar)local.push(solve(es));}catch(e){status=String(e.message);}
return{candidate:cert,matching:{matched,required:edges.length,available:available.size},local,solver_calls:calls,seconds:(Date.now()-start)/1000,status,passed:status==="checked"&&local.every(Boolean)&&matched===edges.length,public_replay_still_required:true};
}

function verifyBook(data){
 const expectedX=[0,1,4,63,104,123],before=[3,20,33,62,93],expectedO=[...before,124];
 const same=(a,b)=>JSON.stringify(a)===JSON.stringify(b),need=(v,m)=>{if(!v)throw Error(m);};
 need(data&&same(Object.keys(data).sort(),["book","o","unknown","x"]),"node schema");
 need(same(data.x,expectedX)&&same(data.o,expectedO),"exact X6/O6");
 need(Array.isArray(data.unknown)&&data.unknown.length===0,"unresolved replies");
 const g=makeGeometry(),occupied=new Set([...expectedX,...expectedO]);
 need(occupied.size===12&&!g.state(expectedX,expectedO).wins.length,"start");
 const children=g.board.filter(p=>!occupied.has(p));
 need(children.length===113,"child count");
 need(same(Object.keys(data.book).sort(),children.map(String).sort()),"exact legal domain");
 const checks=[],replyCounts={};
 for(const p of children){
  const entry=data.book[p];need(Array.isArray(entry)&&entry.length===2,"entry");
  const [q,cert]=entry;
  need(Number.isInteger(q)&&q>=0&&q<125&&!occupied.has(q)&&q!==p,"reply");
  need(Array.isArray(cert)&&cert.length===2&&Number.isInteger(cert[0])&&cert[0]>=0&&cert[0]<3,"flat certificate");
  need(Array.isArray(cert[1])&&cert[1].length===5&&cert[1].every(m=>Number.isInteger(m)&&m>=0&&m<(1<<25)),"masks");
  const x=[...expectedX,p].sort((a,b)=>a-b),o=[...expectedO,q].sort((a,b)=>a-b);
  need(g.state(x,expectedO).wins.length===0,"X wins before O7");
  const result=checkFlat(g,x,o,cert);need(result.passed,"actual leaf "+p+": "+JSON.stringify(result));
  checks.push({x7:p,o7:q,axis:cert[0],local:result.local,matching:result.matching,solver_calls:result.solver_calls});
  replyCounts[q]=(replyCounts[q]||0)+1;
 }
 return {format:"LAST4-LITERAL-B-INDEPENDENT-JS-VERIFIED-V1",
  complete_book:true,complete_last4_prefix:false,initial_x6:expectedX,before_o5:before,reply6:124,
  actual_o6:expectedO,required_children:113,actual_leaves_checked:checks.length,
  pure_flat_H7_leaves:checks.length,maximum_source_handoff_round:7,
  all_local_games_fresh:true,all_actual_crossing_matchings_fresh:true,
  pure_virtual_OWIN_shortcut:false,reply_counts:replyCounts,checks,
  public_python_replay_still_required:true};
}
if(typeof module!=="undefined"){
 module.exports={makeGeometry,checkFlat,verifyBook};
 if(require.main===module){
  const fs=require("fs"),data=JSON.parse(fs.readFileSync(process.argv[2]||__dirname+"/book.json","utf8"));
  process.stdout.write(JSON.stringify(verifyBook(data),null,2)+"\n");
 }
}
