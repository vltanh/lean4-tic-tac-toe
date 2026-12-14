function auditExceptional4ReceiverSeeds(u,git,refs){
"use strict";
const P={candidates:{bytes:8707,sha256:"9d474ea08ae818131e8df6b7319eb20c6845280a6acfa37834c602d4a9c980b1",git_blob:"f89fb25f430b7e1bb52f35e33c9be6235d705dd1"},geometry:{git_blob:"20def01e310a5aff3fe19f0a6732c07dcebe3518"},local:{git_blob:"34d8b8c2ff7754c601af9318363f8c454bf60b9f"},counter_audit:{git_blob:"cdee44407e5c18aba009545238fa8a302931d039"}};
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),digest=x=>u.sha(u.bytes(x.map(u.encoded).join("")));
eq(Object.keys(refs).sort(),Object.keys(P).sort(),"Exact independently pinned seed premises");
for(const[k,p]of Object.entries(P)){ok(typeof refs[k]==="string"&&git.gitBlob(u.bytes(refs[k]))===p.git_blob,"Git premise "+k);if(p.bytes)u.checked(u.bytes(refs[k]),p,1<<20);}
const c=u.parse(refs.candidates),rootAudit=u.parse(refs.counter_audit),G=eval("("+refs.geometry+")")(),solve=eval("("+refs.local+")"),B=G.B,C=G.C,L=G.L,sort=G.sort;
eq(c.format,"EXCEPTIONAL-H5-ADAPTIVE4-CONTINUATION-SEEDS-V1","Seed format");
ok(c.candidate_only===true&&c.complete_source===false&&c.all_old_rows_are_proposals_only===true&&c.no_original_validity_inherited===true,"No inherited validity");
const bases=[[0,1,60,90,91,120],[0,1,60,90,91,93,120]],before=[[4,20,30,31,33,62],[4,20,30,31,32,33,62]],names=["h5_90_x6_91_direct","h5_90_x6_91_forced"],rowCounts=[40,1],selected=[],frames=[],rows=[],preps=[],gameMap=new Map();
eq(c.frames.length,2,"Two mixed-source frames");eq(L.length,109,"Independent cube line census");
for(let f=0;f<2;f++){
const vars=B.filter(p=>!bases[f].includes(p)&&!before[f].includes(p)),sel=vars.flatMap((p,i)=>(f===0?p!==93:p===34)?[i]:[]),fr={name:"exceptional_adaptive4_"+names[f]+(f===0?"_h7":"_h8"),base_x:bases[f],before_o:before[f],degree:1,variables:vars,raw:vars.length},cf=c.frames[f];
selected.push(sel);frames.push(fr);eq(cf.frame,fr,"Literal frame");eq(cf.book_id,"H5_90_X6_91","One book");eq(cf.name,names[f],"Frame label");eq(cf.selected_indices,sel,"Selected exact domain");eq(cf.supports.length,rowCounts[f],"Support roster");
ok(!G.won(bases[f])&&!G.won(before[f])&&!bases[f].some(p=>before[f].includes(p)),"Actual prefixes nonterminal");
eq(new Set(cf.supports.map(u.encoded)).size,rowCounts[f],"Unique rows in each frame");
for(const row of cf.supports){ok(Array.isArray(row)&&row.length===3,"Flat row");const[o,a,ms]=row;
eq(o,sort([...new Set(o)]),"Sorted unique row marks");ok(o.length===before[f].length+1&&o.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&[0,1,2].includes(a)&&Array.isArray(ms)&&ms.length===5&&ms.every(m=>Number.isInteger(m)&&m>=0&&m<(1<<25)),"Row shape");
ok(!G.won(o),"Each pure handoff starts before an actual O win");const prep=G.prepare(row,bases[f],before[f]);ok(prep!==null,"Frame-disjoint support");rows.push([f,row]);preps.push(prep);
for(let z=0;z<5;z++){const edges=[];for(const l of L)if(l.every(p=>C[p][a]===z)&&!l.some(p=>o.includes(p))){let mask=0;for(const p of l){const ij=C[p].filter((_,k)=>k!==a);mask|=ms[z]&(1<<(5*ij[0]+ij[1]));}edges.push(mask);}const es=[...new Set(edges)].sort((a,b)=>a-b),key=es.join(",");if(!gameMap.has(key))gameMap.set(key,{edges:es,origins:[]});gameMap.get(key).origins.push([rows.length,f,z]);}
}}
eq(selected.map(s=>s.length),[112,1],"112 direct and one forced selected leaf");eq(rows.length,41,"41 supports");eq(c.frames[1].supports[0],rootAudit.row,"Exact independently reproduced forced row");
const counter=[];for(const xp of frames[1].variables){const xx=sort([...bases[1],xp]);ok(!G.won(xx),"X8 checked before O8");const q=xp===34?41:34,oo=sort([...before[1],q]);ok(!xx.includes(q)&&!before[1].includes(q),"Legal actual O8");eq(G.won(oo),xp!==34,"Exact terminal timing");counter.push([xp,q,xp===34?"pure":"OWIN",xp===34?109:0]);}
eq(counter.length,111,"All counter children");eq(counter.filter(v=>v[2]==="OWIN").length,110,"110 actual wins");
for(const xp of frames[0].variables){const xx=sort([...bases[0],xp]);ok(!G.won(xx),"X7 before O7");eq(G.status(xx,before[0]).holes,[],"No initial forced X hole");}
const bindings=[],witnesses=Array(41).fill(null),used=new Set();let queries=0;
for(let f=0;f<2;f++)for(const index of selected[f]){const cell=frames[f].variables[index],x=sort([...bases[f],cell]);let token=0,reply=-1;
for(let k=0;k<rows.length;k++)if(rows[k][0]===f){queries++;if(!G.match(preps[k],x))continue;if(!witnesses[k])witnesses[k]={token:k+1,frame:f,index,cell};if(!token){token=k+1;reply=rows[k][1][0].find(p=>!before[f].includes(p));}}
ok(token>0&&!x.includes(reply)&&!before[f].includes(reply),"Selected exact legal pure reply");eq(G.status(x,before[f]).holes,[],"No selected X forced hole");bindings.push({frame:f,index,cell,token,reply});used.add(token);}
eq(queries,4481,"Complete row-board matrix");eq(used.size,41,"Every support used");ok(witnesses.every(Boolean),"All row witnesses");for(const w of witnesses)ok(G.match(preps[w.token-1],sort([...bases[w.frame],w.cell])),"Independent witness recheck");
const games=[];let states=0;for(const[key,g]of [...gameMap.entries()].sort(([a],[b])=>a<b?-1:a>b?1:0)){const r=solve(g.edges.slice(),{nodes:1000000,memo:250000,millis:15000});ok(r.result===true,"Local game fresh or unknown");states+=r.nodes;ok(states<=20000000,"Global local bound");games.push({...g,result:true,nodes:r.nodes,memo:r.memo,pairing:r.pairing});}
const witnessRecords=witnesses.map(w=>[w.token,w.frame,w.index,w.cell,rows[w.token-1][1][0].find(p=>!before[w.frame].includes(p))]),bindingRecords=bindings.map(v=>[v.frame,v.index,v.cell,v.token,v.reply]);
const initial=frames[0].variables.map(xp=>{if(xp===93)return[0,xp,32,"pending",111,0];const v=bindings.find(b=>b.frame===0&&b.cell===xp);return[0,xp,v.reply,"single",111,v.token];});
return{format:"EXCEPTIONAL4-RECEIVER-SEED-AUDIT-V1",candidate_only:true,source_completion_claimed:false,native_source_execution:false,original_endpoint_reads:0,refs_changed:false,roots:1,H7_interfaces:113,H8_interfaces:111,direct_pure_callbacks:112,counter_callbacks:1,counter_actual_OWIN:110,forced_pure_callbacks:1,rows:41,frame_rows:rowCounts,bindings,witnesses,witness_records:witnessRecords,counter_interfaces:counter,initial_H7_records:initial,row_board_checks:queries,witness_rechecks:41,local_slices:205,distinct_local_games:games.length,local_states:states,games,prepared_rows:rows,frames,selected_indices:selected,binding_sha256:digest(bindingRecords),row_witness_sha256:digest(witnessRecords),initial_H7_sha256:digest(initial),counter_interfaces_sha256:digest(counter),runtime_fullplay_execution:false};
}
