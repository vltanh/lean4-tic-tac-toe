function deriveExceptionalForcedAdaptive(u,g,capacity,checkTemplates,refs){
"use strict";
const table=u.parse(refs.table),templates=u.parse(refs.templates).templates,I=u.parse(refs.interfaces),prior=I.H5_91_candidate_counter.rows;
u.ok(prior.length===113,"prior domain");const base=[0,1,34,60,91,120],before=[4,30,31,32,33,62],cap=capacity(table,base,before,7);
u.ok(cap.replies.length===113&&cap.available_free_cells===111&&cap.allowed_reply_count===0,"all fixed-O7 flat cases excluded");
u.ok(Math.min(...cap.replies.map(r=>r.min_total))===112,"sharp generic minimum");
for(const r of cap.replies)u.ok(!g.won([...before,r.reply]),"no legal immediate O7 win");
let forcedCallbacks=0,offWins=0;const byV=new Map(),bookScopes=[];
for(const r of prior){
 u.ok(!byV.has(r.X6)&&u.same(r.after_O6,before)&&u.same(r.forced_board,g.sort([...base,r.X6])),"exact forced child");
 u.ok(u.same(r.x6,g.sort([...base.filter(p=>p!==34),r.X6])),"exact X6 prefix");u.ok(r.forced_X7===34&&!g.won(r.x6)&&!g.won(before),"legal forced prefix");const cells=g.B.filter(p=>!r.x6.includes(p)&&!before.includes(p));u.ok(cells.length===113&&cells.includes(34),"113 actual X7");
 for(const p of cells){const xx=g.sort([...r.x6,p]);u.ok(!g.won(xx),"X-before-O");forcedCallbacks++;if(p!==34){u.ok(g.won([...before,34]),"actual OWIN deviation");offWins++;}}
 const q=r.X6===20?24:20;u.ok(!r.forced_board.includes(q)&&!before.includes(q),"legal O7");const o=g.sort([...before,q]);u.ok(!g.won(o),"O7 nonterminal");bookScopes.push({X6:r.X6,O7:q,x:r.forced_board,o});byV.set(r.X6,r);
}
u.ok(forcedCallbacks===12769&&offWins===12656,"forced timing counts");u.ok(u.same([...byV.keys()].sort((a,b)=>a-b),g.B.filter(p=>!base.includes(p)&&!before.includes(p))),"entire prior113 roster");
const specs=[{name:"forced91_main",base_x:base,before_o:g.sort([...before,20]),degree:2},{name:"forced91_v20",base_x:g.sort([...base,20]),before_o:g.sort([...before,24]),degree:1}];
const frames=[],usedPatterns=new Set(cap.replies.flatMap(r=>r.axes.flatMap(a=>a.blocked)));
for(const f of specs){
 const variables=g.B.filter(p=>!f.base_x.includes(p)&&!f.before_o.includes(p)),rows=[];
 if(f.degree===1)for(let i=0;i<variables.length;i++)rows.push({index:i,x:g.sort([...f.base_x,variables[i]])});
 else for(let j=1;j<variables.length;j++)for(let i=0;i<j;i++)rows.push({index:j*(j-1)/2+i,x:g.sort([...f.base_x,variables[i],variables[j]])});
 const replyCapacity=capacity(table,f.base_x,f.before_o,8);for(const r of replyCapacity.replies)for(const a of r.axes)for(const p of a.blocked)usedPatterns.add(p);
 const histogram=[0,0,0,0,0,0];for(const r of rows){u.ok(r.x.length===8&&!g.won(r.x)&&!g.won(f.before_o),"actual X8 before O8");const st=g.status(r.x,f.before_o);u.ok(st.live_max<=3&&st.holes.length===0,"quiet actual X8");histogram[st.live_max]++;r.status="UNKNOWN";}
 const n=rows.length,bits=new Uint8Array(Math.ceil(n/8));for(let i=0;i<n;i++)bits[i>>3]|=1<<(i&7);
 frames.push({...f,variables,raw:n,selected:{encoding:"LSB0-COLEX-BITSET-V1",universe:n,...u.rawMeta(bits),base64:u.b64encode(bits),set_bits:n},targets:rows,X_live_max_histogram:histogram,flat_O8_capacity:replyCapacity});
}
u.ok(frames[0].raw===6216&&frames[1].raw===111,"shared domains");const books=[];
for(const b of bookScopes){
 const f=frames[b.X6===20?1:0],lookup=new Map(f.targets.map(r=>[r.x.join(","),r.index])),children=[];
 for(const p of g.B)if(!b.x.includes(p)&&!b.o.includes(p)){const x=g.sort([...b.x,p]),index=lookup.get(x.join(","));u.ok(index!==undefined,"shared target");children.push({X8:p,frame:f.name,index});}
 u.ok(children.length===111,"111 actual X8 children");books.push({...b,children,status:"UNKNOWN",source_validity_inherited:false});
}
const witnesses=checkTemplates(table,templates,[...usedPatterns].sort((a,b)=>a-b));
return{format:"EXCEPTIONAL-PRIOR113-ADAPTIVE-DESIGN-V1",candidate_only:true,complete_source:false,source_validity_inherited:false,ordinary_impossibility_claimed:false,prior113_flat_class:{actual_X7_children:113,legal_O7_per_actual_child:112,generic_reply_count:113,axes_each:3,free_cells:111,minimum_required:112,all_fixed_O7_flat_cases_excluded:true,capacity:cap},forced_timing:{callbacks:forcedCallbacks,actual_OWIN_deviations:offWins,forced_continuations:113},ordinary_prefixes_checked:true,all_generic_O7_replies_nonwinning:true,frames,books,book_bindings:12543,unique_boards:6327,template_witnesses:witnesses,interpretation:"The fixed-O7 flat certificate class is excluded. These deeper reply-dependent books remain proposals; their local games, crossings and fresh runtime admission are still required.",original_endpoint_reads:0,ref_changes:0};
}
