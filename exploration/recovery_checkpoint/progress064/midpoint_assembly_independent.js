((input,c,p,g)=>{
function need(ok,msg){if(!ok)throw Error(msg);}
function canon(value){if(Array.isArray(value))return "["+value.map(canon).join(",")+"]";if(value!==null&&typeof value==="object")return "{"+Object.keys(value).sort().map(k=>JSON.stringify(k)+":"+canon(value[k])).join(",")+"}";return JSON.stringify(value);}
function pin(bytes){return {bytes:bytes.length,sha256:c.sha256Bytes(bytes),git_blob:g.gitBlobBytes(bytes,c)};}
const table=JSON.parse(input.table),forcing=JSON.parse(input.forcing),quiet=JSON.parse(input.quiet),tasks=JSON.parse(input.tasks);
const bytes=p.base64Bytes(input.coverage),flags=p.base64Bytes(input.flags),dv=new DataView(bytes.buffer,bytes.byteOffset,bytes.byteLength);
need(bytes.length===987620&&flags.length===246905,"binary sizes");
need(c.sha256Bytes(flags)==="d11fb5df9d6767a4e2fb3bf659075db8aa78fec15325b5b1853030953d561351","geometry hash");
const base=[1,33,63,93],before=[0,3,24,31,62,124],variables=table.frame.variables;
const QUIET=[218,335,3689,11219,24599,47885,62236,81927,154757,199084];
need(JSON.stringify(quiet.target_indices)===JSON.stringify(QUIET)&&quiet.complete_candidate===true,"quiet completion");
need(JSON.stringify(tasks.targets.map(t=>t.index))===JSON.stringify(QUIET),"quiet targets");
const rows=table.supports.slice(),tokens=Array.from({length:246905},(_,i)=>dv.getUint32(i*4,true));
need(rows.length===7890&&tokens.filter(Boolean).length===246851,"original counts");
const zero=tokens.flatMap((v,i)=>v?[]:[i]);
need(JSON.stringify(zero.filter(i=>flags[i]===0))===JSON.stringify(QUIET),"quiet complement");
need(JSON.stringify(zero.filter(i=>flags[i]===2))===JSON.stringify(Object.keys(forcing.entries).map(Number).sort((a,b)=>a-b)),"forcing complement");
const entries={...forcing.entries,...quiet.entries};
need(Object.keys(entries).length===46,"finite root count");
for(const key of Object.keys(quiet.direct).sort((a,b)=>Number(a)-Number(b))){const [q,cert]=quiet.direct[key],index=Number(key);need(tokens[index]===0&&flags[index]===0,"new direct domain");rows.push([[...before,q].sort((a,b)=>a-b),cert[0],cert[1]]);tokens[index]=rows.length;}
need(rows.length===7898,"assembled rows");
let index=0,direct=0,finite=0,children=0;
for(let k=2;k<115;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){
const x=[...base,variables[i],variables[j],variables[k]].sort((a,b)=>a-b),xs=new Set(x),token=tokens[index],entry=entries[String(index)];
need(Boolean(token)!==Boolean(entry),"partition");
if(token){need(token>0&&token<=rows.length,"token range");const oo=rows[token-1][0],extras=oo.filter(q=>!before.includes(q));need(oo.length===7&&extras.length===1&&!xs.has(extras[0])&&before.every(q=>oo.includes(q)),"legal direct reply");direct++;}
else {finite++;const q=entry.reply,o=[...before,q].sort((a,b)=>a-b),node=entry.node;
need(Number.isInteger(q)&&q>=0&&q<125&&!xs.has(q)&&!before.includes(q),"legal finite reply");
need(JSON.stringify(node.x)===JSON.stringify(x)&&JSON.stringify(node.o)===JSON.stringify(o)&&node.unknown.length===0,"node binding");
const legal=Array.from({length:125},(_,p)=>p).filter(p=>!xs.has(p)&&!o.includes(p));
need(legal.length===111&&Object.keys(node.book).length===111,"child count");
for(const xp of legal){const pair=node.book[String(xp)];need(Array.isArray(pair)&&pair.length===2,"legal child");const [op,cert]=pair;
need(Number.isInteger(op)&&op>=0&&op<125&&!xs.has(op)&&!o.includes(op)&&op!==xp,"legal O8");
need(Array.isArray(cert)&&cert.length===2&&Number.isInteger(cert[0])&&cert[0]>=0&&cert[0]<3&&Array.isArray(cert[1])&&cert[1].length===5&&cert[1].every(h=>Number.isInteger(h)&&h>=0&&h<33554432),"flat terminal");children++;}
}index++;}
need(index===246905&&direct===246859&&finite===46&&children===5106,"domain census");
const used=[...new Set(tokens)].filter(Boolean).sort((a,b)=>a-b),normalized=[],remap=new Map(),seen=new Map();
for(const token of used){const row=rows[token-1],key=canon(row);if(!seen.has(key)){normalized.push(row);seen.set(key,normalized.length);}remap.set(token,seen.get(key));}
const out=new Uint8Array(987620),view=new DataView(out.buffer);tokens.forEach((token,i)=>view.setUint32(i*4,token?remap.get(token):0,true));
const sourceRaw=canon({format:"SHARED-EARLY33-MIDPOINT-SOURCE-V1",frame:table.frame,supports:normalized})+"\n",lateRaw=canon({format:"SHARED-EARLY33-MIDPOINT-FINITE-V1",entries})+"\n";
return {format:"MIDPOINT-ASSEMBLY-INDEPENDENT-STRUCTURAL-EXPECTATION-V1",candidate_only:true,complete_source:false,ordinary_empty_board_solved:false,positions:index,direct,finite,finite_H8_bindings:children,retained_originals:normalized.length,
expected_normalized_files:{"source.json":pin(c.utf8Bytes(sourceRaw)),"source.coverage":pin(out),"late.json":pin(c.utf8Bytes(lateRaw))},
checks:["Independently merged the exact zero-token complement.","Bound every direct reply to its actual H7 board.","Bound all46 finite roots and5106 legal H8 child replies.","Independently canonicalized and deduplicated originals and remapped selectors."],
certificate_matching_or_local_games_replayed:false,fresh_full_source_gate_required:true};})