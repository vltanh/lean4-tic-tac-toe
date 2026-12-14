function deriveExceptional6PeerIndex(u,g,candidates){
"use strict";
candidates={...candidates,frames:Object.values(candidates.frames)};
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=g.sort,X5=[0,1,60,91,120],O5=[4,30,31,33,62],O6=[4,20,30,31,33,62],rootCells=[109],counterDefs=[[0,27,1],[0,53,2],[0,93,3],[0,105,4],[0,106,5],[0,108,6]],bases=rootCells.map(a=>sort([...X5,a]));
for(const[r,a]of counterDefs)bases.push(sort([...bases[r],a]));
const before=bases.map((_,f)=>f<1?O6:sort([...O6,32])),variables=bases.map((x,f)=>g.B.filter(p=>!x.includes(p)&&!before[f].includes(p))),selected=variables.map((vs,f)=>vs.map((p,i)=>i).filter(i=>f<1?!counterDefs.some(([r,a])=>r===f&&a===vs[i]):vs[i]===34));
ok(!g.won(X5)&&!g.won(O5)&&!X5.includes(30),"Canonical O5=30 prefix");
for(let r=0;r<1;r++){ok(!g.won(bases[r])&&!g.won(O6)&&!bases[r].includes(20)&&!g.status(bases[r],O5).holes.length,"Canonical X6/O6=20 prefix");for(const p of variables[r])ok(!g.won(sort([...bases[r],p])),"Every actual X7 before O7");}
eq(candidates.frames.map(f=>f.supports.length),[31,1,1,1,1,1,1],"Framed support counts");
for(let f=0;f<7;f++){const c=candidates.frames[f];eq(c.frame.base_x,bases[f],"Literal frame base");eq(c.frame.before_o,before[f],"Literal frame O");eq(c.frame.variables,variables[f],"Exact variables");eq(c.selected_indices,selected[f],"Exact selected callback domain");ok(c.frame.degree===1&&c.frame.raw===variables[f].length,"Degree/raw");}
function matching(row,x){
 const[o,axis,masks]=row;
 if(x.some(p=>o.includes(p))||g.won(x))return false;
 const support=new Set(g.B.filter(p=>{const c=g.C[p],ij=c.filter((_,i)=>i!==axis);return!!(masks[c[axis]]&(1<<(5*ij[0]+ij[1])));}));
 if(x.some(p=>support.has(p))||o.some(p=>support.has(p)))return false;
 const live=g.L.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>g.C[p][axis]===g.C[l[0]][axis]));
 const slots=live.flatMap(l=>{const a=l.filter(p=>!x.includes(p)&&!support.has(p));return[a,a];}).sort((a,b)=>a.length-b.length);
 if(slots.some(s=>s.length<2))return false;
 const owner=new Int16Array(125),matched=new Int16Array(slots.length);owner.fill(-1);matched.fill(-1);
 for(let root=0;root<slots.length;root++){const seen=new Uint8Array(125),seenS=new Uint8Array(slots.length),parent=new Int16Array(125),queue=[root];seenS[root]=1;let end=-1;
 for(let qi=0;qi<queue.length&&end<0;qi++){const s=queue[qi];for(const p of slots[s]){if(seen[p])continue;seen[p]=1;parent[p]=s;if(owner[p]<0){end=p;break;}if(!seenS[owner[p]]){seenS[owner[p]]=1;queue.push(owner[p]);}}}
 if(end<0)return false;while(end>=0){const s=parent[end],old=matched[s];matched[s]=end;owner[end]=s;end=old;}}
 return true;
}

const rows=[],bindings=[],witnesses=[],coverage=[],offsets=[];let checks=0;
for(let f=0;f<7;f++){const offset=rows.length;offsets.push(offset);const supports=candidates.frames[f].supports,hit=[];
for(let j=0;j<supports.length;j++){const row=supports[j];ok(row[0].length===before[f].length+1&&before[f].every(p=>row[0].includes(p)),"Exact added O cell");rows.push([f,row]);const cells=[];for(const i of selected[f]){checks++;const x=sort([...bases[f],variables[f][i]]);if(matching(row,x))cells.push(variables[f][i]);}hit.push(new Set(cells));coverage.push({frame:f,row_index:j,token:offset+j+1,selected_cells:cells});}
for(const i of selected[f]){const cell=variables[f][i],j=hit.findIndex(s=>s.has(cell));ok(j>=0,"Complete fresh selected matrix");const row=supports[j],reply=row[0].find(p=>!before[f].includes(p));ok(!bases[f].includes(reply)&&reply!==cell&&!g.won(row[0]),"Legal nonterminal pure handoff");bindings.push({frame:f,index:i,cell,reply,token:offset+j+1});}}
for(let token=1;token<=rows.length;token++){ok(bindings.some(b=>b.token===token),"Every framed support is first-fit used");const f=rows[token-1][0],cell=coverage[token-1].selected_cells[0],i=variables[f].indexOf(cell);ok(i>=0&&selected[f].includes(i),"Every row first-compatible selected-domain witness");witnesses.push({token,frame:f,index:i,cell});}
ok(rows.length===37&&bindings.length===113&&checks===3323,"Exact selected matrix totals");
const counterTiming=[];for(const[root,first,f]of counterDefs){const x7=bases[f],o7=before[f];ok(!g.won(x7)&&!g.won(o7),"Nonterminal pending prefix");for(const p of variables[f]){const x=sort([...x7,p]),q=p===34?(f===2?43:41):34,oo=sort([...o7,q]);ok(!g.won(x)&&!x.includes(q)&&!o7.includes(q)&&g.won(oo)===(p!==34),"Counter X-before-O and exact terminal");counterTiming.push([root,first,p,q,p===34?"single":"OWIN",p===34?109:0,p===34?31+f:0]);}}
return{rows,index:{format:"EXCEPTIONAL6-INDEPENDENT-PEER-INDEX-V1",candidate_only:true,complete_source:false,original_endpoint_reads:0,rows:37,selected_row_board_checks:checks,bindings,row_witnesses:witnesses,coverage,frame_offsets:offsets,counter_timing:counterTiming,canonical_prefix_checked:true}};
}
