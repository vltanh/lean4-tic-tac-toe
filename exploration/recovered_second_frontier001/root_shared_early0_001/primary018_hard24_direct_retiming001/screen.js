function screenHard24DirectRetiming(u,refs){
"use strict";
const expected={"candidates":{"bytes":21659,"sha256":"dce25a5f41fb6a496930d4776446a232eaf6eb0460e0c76d67f0e88fbd533d33","git_blob":"4a8ace7bc29c28cc92e6439fe17b4ac41df4b4aa"},"mapping":{"bytes":244040,"sha256":"f4122b2aefab75a04fd601f6d5e85782448f134e13211c903370613025f85e82","git_blob":"d5af83f92546698e398957cb911ce525f7711c25"},"geometry":{"bytes":910,"sha256":"354e1afebfe52c44a043cff113d519cafc90616cb01517880a5b6229209e4b60","git_blob":"a0923d67b2b00840ccdebccf6af46f66c9bff266"},"matching":{"bytes":1533,"sha256":"5b865ed6e0a1c40d710f78e882f3914fcbbd7c62c87102b3fd28ca88e2f78f82","git_blob":"647b1495a6075256a43ad8c6b07eb58896decd25"},"XY":{"bytes":365,"sha256":"60bc7a8dd03c04aafb701a0e18debfd72dffeb28f98409d6a153c4618267f9be","git_blob":"02c4db71aba2c2e244d4420f97b60374228d6b9f"}};
u.ok(u.same(Object.keys(refs).sort(),Object.keys(expected).sort()),"exact references");
for(const[k,p]of Object.entries(expected))u.checked(u.bytes(refs[k]),p);
const candidates=u.parse(refs.candidates),mapping=u.parse(refs.mapping),source=candidates.frames.find(f=>f.name==="h7");
u.ok(source&&source.supports.length===34&&mapping.residual_rows.length===1670,"input domains");
const g=eval("("+refs.geometry+")")({}),match=eval("("+refs.matching+")")(g.lines),XY=eval("("+refs.XY+")");
const B=[0,1,60,120],O=[4,30,31,33,62,91],rows=[],origins=[],seen=new Set();
for(let i=0;i<source.supports.length;i++)for(const flip of[false,true]){
 const row=flip?XY(source.supports[i]):source.supports[i],key=u.encoded(row);
 if(row[0].length!==7||!O.every(p=>row[0].includes(p))||B.some(p=>row[0].includes(p))||seen.has(key))continue;
 seen.add(key);rows.push(row);origins.push({frame:"h7",row:i,XY:flip});
}
u.ok(rows.length===2,"two exact-final-O retimings");
u.ok(u.same(rows[0],[[4,24,30,31,33,62,91],0,[768480,22704148,27623802,29644501,27615100]]),"root-selected token");
const prepared=rows.map(match.prepare),hits=[],hardIndices=[],checked=[];
for(const r of mapping.residual_rows){
 const triple=r.slice(2,5),x=[...B,...triple].sort((a,b)=>a-b);
 u.ok(x.length===7&&new Set(x).size===7&&!x.some(p=>O.includes(p)),"actual H7 board");
 if(triple.includes(20)&&triple.includes(100))hardIndices.push(r[0]);
 const accepted=[];for(let j=0;j<rows.length;j++)if(match.match(prepared[j],x))accepted.push(j);
 if(accepted.length)hits.push({H8_index:r[0],H7_index:r[1],x,rows:accepted});
 checked.push(r[0]);
}
u.ok(hardIndices.length===100&&new Set(checked).size===1670,"literal pending scope");
const pendingMatchingQueries=match.attempts(),originalWitnesses=[];
for(const v of source.frame.variables)if(match.match(prepared[0],[...source.frame.base_x,v]))originalWitnesses.push(v);
u.ok(u.same(originalWitnesses,[9,32,34,57,59,107]),"full original direct-frame witness set");
const witnesses=[{variable:59,row:0},{variable:39,row:1}].map(({variable,row})=>{
 const x=[...B,20,100,variable].sort((a,b)=>a-b);
 u.ok(match.match(prepared[row],x),"explicit selected/XY witness");
 return {variable,row,x,reply:rows[row][0].find(p=>!O.includes(p)),pending: mapping.residual_rows.some(r=>u.same(r.slice(2,5).slice().sort((a,b)=>a-b),[20,100,variable].sort((a,b)=>a-b)))};
});
u.ok(hits.length===0&&witnesses.every(w=>!w.pending),"observed no incremental coverage");
return u.encoded({format:"HARD24-DIRECT-RETIMING-PENDING-SCREEN-V1",candidate_only:true,complete_source:false,input_pins:expected,
domain:{pending_primary_H7_boards:1670,hard_pair20_100_boards:100},eligible_rows:rows,origins,matching_queries:match.attempts(),
pending_matching_queries:pendingMatchingQueries,incremental_covered:0,hard_pair_incremental_covered:0,hits,
known_witnesses:witnesses,original_direct_row_witness_variables:originalWitnesses,
ordinary_timing:"Broad O6=30 then O7=24 has the same actual board as early O6=24 then O7=30; XY uses O7=104.",
negative_scope:"Only these two unchanged exact-final-O support rows were screened. Zero hits is not a game or certificate impossibility result.",
local_games_replayed:false,native_or_public_replay:false,source_validity_adopted:false,original_output_accesses:0,frozen019_target_changed:false});
}
