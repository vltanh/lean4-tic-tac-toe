function deriveParent106ColdBindings(u,g,candidateText){
const check=(x,m)=>{if(!x)throw Error(m);};
check(u.same(u.rawMeta(u.bytes(candidateText)),{bytes:23543,sha256:"57a016c139ac8e63bf684ef0f3c64d40b481916eb0c6fa583b253a37478f8026"}),"Exact102-row input");
const s=JSON.parse(candidateText),bases=[[0,1,20,60,106,120],[0,1,20,32,60,90,106,120],[0,1,20,34,60,90,106,120]],before=[[4,31,33,62,91,104],[4,30,31,33,34,62,91,104],[4,30,31,32,33,62,91,104]],names=["h7","virtual_x32","virtual_x34"],counts=[35,31,36],out={format:"EARLIER-PARENT106-EARLY104-COLD-BINDINGS-V1",candidate_only:true,complete_source:false,concrete_Lean_instance:false,rows:[],bindings:[],row_witnesses:[],frames:[],forced:[]};
check(s.format==="EARLIER-PARENT106-EARLY104-CONTINUATION-SEEDS-V1"&&s.candidate_only===true&&s.complete_source===false&&s.frames.length===3,"Proposal scope");
let offset=0,queries=0;
for(let f=0;f<3;f++){
 const z=s.frames[f],vars=g.B.filter(p=>!bases[f].includes(p)&&!before[f].includes(p)),selected=vars.map((p,i)=>i).filter(i=>f!==0||vars[i]!==90);
 check(z.name===names[f]&&u.same(z.frame.base_x,bases[f])&&u.same(z.frame.before_o,before[f])&&z.frame.degree===1&&z.frame.raw===vars.length&&u.same(z.frame.variables,vars)&&u.same(z.selected_indices,selected)&&z.supports.length===counts[f],"Exact frame");
 const prep=z.supports.map(r=>g.prepare(r,bases[f],before[f])),w=prep.map(()=>null),used=new Set();
 check(prep.every(Boolean)&&new Set(z.supports.map(r=>u.encoded(r))).size===counts[f],"Row shapes");
 for(const i of selected){
  const xp=vars[i],x=g.sort([...bases[f],xp]);check(!g.won(x),"X win");
  let best=null;
  for(let j=0;j<prep.length;j++){queries++;if(g.match(prep[j],x)){if(w[j]===null)w[j]=i;if(best===null)best=j;}}
  check(best!==null,"Missing selected binding");
  const q=z.supports[best][0].filter(p=>!before[f].includes(p));check(q.length===1&&!x.includes(q[0])&&!g.won(z.supports[best][0]),"Actual reply");
  const record={frame:f,index:i,cell:xp,token:offset+best+1,reply:q[0]};out.bindings.push(record);used.add(record.token);
  const holes=g.status(x,before[f]).holes;
  if(holes.length){out.forced.push([f,i,xp,holes,q[0]]);check(holes.length===1&&holes[0]===q[0],"Actual forced reply");}
 }
 check(w.every(i=>i!==null),"Unused row lacks witness");
 for(let j=0;j<w.length;j++){out.rows.push([f,z.supports[j]]);out.row_witnesses.push({token:offset+j+1,frame:f,index:w[j],cell:vars[w[j]]});}
 out.frames.push({name:names[f],rows:z.supports.length,bindings:selected.length,used:used.size,variables:vars});offset+=prep.length;
}
const x7=[0,1,20,60,90,106,120],o7=[4,30,31,33,62,91,104],counter=[];let equal=0,unequal=0,safe=0;
check(u.same(g.status(x7,before[0]).holes,[30])&&!g.won(o7)&&g.won([...o7,32,34]),"Initial counter");
for(const xp of g.B.filter(p=>!x7.includes(p)&&!o7.includes(p))){
 if([32,34].includes(xp)){counter.push([xp,"endpoint",xp===32?34:32]);continue;}
 const l=out.bindings.find(b=>b.frame===1&&b.cell===xp),r=out.bindings.find(b=>b.frame===2&&b.cell===xp);check(l&&r,"Virtual book keys");
 if(l.reply===r.reply){equal++;counter.push([xp,"equal",l.reply,l.token,r.token]);}
 else{unequal++;counter.push([xp,"unequal",34,l.reply,r.reply,l.token,r.token]);for(const t of g.B.filter(p=>![...x7,xp,...o7].includes(p))){check(!g.won([...x7,xp,t]),"safeNext");safe++;}}
}
check(out.bindings.length===330&&out.rows.length===102&&queries===11223&&equal===69&&unequal===40&&safe===4400,"Exact independent census");
out.counter=counter;out.summary={row_board_pairs_examined:queries,selected_bindings:330,rows:102,used_supports:102,frame_rows:counts,frame_bindings:[112,109,109],forced_bindings:out.forced,initial_counter_cases:{endpoint:2,equal,unequal,full_pass:0},initial_safeNext_checks:safe,crossings_rechecked:true,local_games_replayed:false,ordinary_source_validity:false};
const lines=["102"];
for(const[f,row]of out.rows){const q=row[0].find(p=>!before[f].includes(p));lines.push([f,q,row[1],...row[2]].join(" "));}
lines.push("330");for(const v of out.bindings)lines.push([v.frame,v.index,v.cell,v.token,v.reply].join(" "));
lines.push("102");for(const v of out.row_witnesses)lines.push([v.token,v.frame,v.index,v.cell].join(" "));
out.normalized=lines.join("\n")+"\n";
const xy=p=>25*((p/5|0)%5)+5*(p/25|0)+p%5,sort=v=>v.slice().sort((a,b)=>a-b);
check(g.B.every(p=>xy(xy(p))===p),"XY involution");
function mirror(row){const[oo,a,m]=row,b=[1,0,2][a],other=[0,1,2].filter(v=>v!==a),next=[0,1,2].filter(v=>v!==b),mm=[0,0,0,0,0];for(const p of g.B){const c=[p/25|0,(p/5|0)%5,p%5];if(!(m[c[a]]&(1<<(5*c[other[0]]+c[other[1]]))))continue;const q=xy(p),z=[q/25|0,(q/5|0)%5,q%5];mm[z[b]]|=1<<(5*z[next[0]]+z[next[1]]);}return[sort(oo.map(xy)),b,mm];}
const mirroredRows=out.rows.map(([f,row])=>[f,mirror(row)]),mirroredPrep=mirroredRows.map(([f,row])=>g.prepare(row,sort(bases[f].map(xy)),sort(before[f].map(xy))));
check(mirroredPrep.every(Boolean)&&out.rows.every(([f,row],i)=>u.same(mirror(mirroredRows[i][1]),row)),"Mirrored exact row involution");
let mirroredChecks=0;
for(const v of [...out.bindings,...out.row_witnesses]){
 const f=v.frame,cell=xy(v.cell),x=sort([...bases[f].map(xy),cell]),oo=mirroredRows[v.token-1][1][0],bb=sort(before[f].map(xy)),reply=oo.filter(p=>!bb.includes(p));
 check(!g.won(x)&&reply.length===1&&!x.includes(reply[0])&&g.match(mirroredPrep[v.token-1],x),"Fresh mirrored witness crossing");
 const holes=g.status(x,bb).holes;check(!holes.length||(holes.length===1&&holes[0]===reply[0]),"Mirrored forced reply");mirroredChecks++;
}
check(mirroredChecks===432,"All mirrored native obligations");
out.mirrored={root_x6:sort(bases[0].map(xy)),root_o6:sort(before[0].map(xy)),rows:mirroredRows,actual_matching_checks:mirroredChecks,candidate_only:true};
return u.encoded(out);
}