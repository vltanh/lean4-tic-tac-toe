function auditHard22And41And61And81And102Candidate(u,git,raws){
"use strict";const eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)});
const expected={seed:"9e6639c0f1908b787fe4ca9eec7d2cc337e37749",triple:"9c0a02f1f3c2b61ef766f12acfdf555a11fabd19",residual:"1ade2ad81b6865bb99e905f557c346d0a2d09607",geometry:"20def01e310a5aff3fe19f0a6732c07dcebe3518",engine:"f56f949ece5a9609cf895aa75a89b1ae846c8fb8",literal:"3d89cc6aacf47f89797af3d08f1ccb3b23ce4e62"};
for(const k of Object.keys(expected))u.ok(git.gitBlob(raws[k])===expected[k],"Frozen candidate audit input "+k);
const S=u.parse(raws.seed),R=u.parse(raws.residual),g=eval("("+raws.geometry+")")(),engineFactory=eval("("+raws.engine+")"),literalFactory=eval("("+raws.literal+")"),sort=g.sort,B=g.B,free=(x,o)=>B.filter(p=>!x.includes(p)&&!o.includes(p)),X4=[0,1,60,120],O4=[4,31,33,62],O6=[4,30,31,33,62,91],O7=sort([...O6,32]),V7=free(X4,O6),V8=free([...X4,34],O7),mask=u.b64decode(R.target_mask.base64);
u.ok(mask.length===R.target_mask.bytes&&u.sha(mask)===R.target_mask.sha256,"Exact current residual bits");
function choose(n,k){if(n<k)return 0;let z=1;for(let i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
const rank=(v,V)=>sort(v).reduce((z,p,i)=>z+choose(V.indexOf(p),i+1),0),pc=n=>{let z=0;for(;n;n&=n-1)z++;return z;};
eq(S.H7,[121673,122097,122933,124130,133878],"Literal five H7 roots");eq(S.H8,[113752,114109,114907,116066,125418],"Literal five H8 roots");eq(S.O8,[24,24,24,104,104],"Literal O8 replies");u.ok(S.roots.length===5&&S.support_rows.length===126,"Five roots126 actual supports");eq(S.roots.map(r=>r.root),[0,1,2,3,4],"Exact root ordinals");
const histories=[],initial=[],leafChecks=[],supportChecks=new Map(),stats=[];let largestLocal=0,largestSupport=0;
for(const r of S.roots){
 const extra=sort([20,100,r.v]),x7=sort([...X4,...extra]),x8=sort([...x7,34]),o8=sort([...O7,r.O8]);
 eq(r.X7,x7,"Literal X7");eq(r.before_O7,O6,"Literal O6");eq(r.frame,{x:x8,o:o8},"Literal H8 frame");u.ok(r.O7===32&&r.forced_X8===34&&r.H7===rank(extra,V7)&&r.H8===rank(extra,V8),"Exact original colex roots");
 u.ok(mask[r.H8>>3]&(1<<(r.H8&7)),"Root still in residual and excludes every accepted root");
 for(const a of extra)for(const b of extra.filter(p=>p!==a)){const c=extra.find(p=>p!==a&&p!==b),x5=sort([...X4,a]),x6=sort([...x5,b]),o5=sort([...O4,91]);u.ok(!g.won(x5)&&!g.won(o5)&&!g.won(x6)&&!g.won(O6)&&!g.won(x7)&&!g.won(O7),"Six original live histories");histories.push({H7:r.H7,order:[a,b,c]});}
 for(const p of free(x7,O7)){const x=sort([...x7,p]);u.ok(!g.won(x),"Original X8 never wins before response");if(p===34){u.ok(!x.includes(r.O8)&&!g.won(o8),"Live selected O8");initial.push([r.H7,p,r.O8,"NODE"]);}else{u.ok(!x.includes(34)&&g.won([...O7,34]),"Original off-hole immediate OWIN");initial.push([r.H7,p,34,"OWIN"]);}}
 eq(r.selectors.map(s=>s[0]),free(x8,o8),"All109 legal X9 inputs exactly once");
 const engine=engineFactory(u,literalFactory,{maxNodes:80000000,maxMillis:45000});
 for(const [xp,id,op]of r.selectors){const row=S.support_rows[id];u.ok(row!==undefined&&row[0].includes(op),"Support index and response");const x=sort([...x8,xp]),o=sort([...o8,op]);eq(row[0],o,"Actual support O9");u.ok(x.length===9&&o.length===9&&new Set([...x,...o]).size===18&&!engine.won(x)&&!engine.won(o),"Original nonterminal9X9O leaf");const cert=[row[1],row[2]],checked=engine.checkCert(x,o,cert);u.ok(checked.pairs.length===checked.cross.length,"Every live crossing paired");
 let maxLocal=0;for(const es of checked.localEdges){let active=0;for(const e of es)active|=e;maxLocal=Math.max(maxLocal,pc(active));}
 largestLocal=Math.max(largestLocal,maxLocal);largestSupport=Math.max(largestSupport,...row[2].map(pc));
 leafChecks.push({H7:r.H7,X9:xp,O9:op,support:id,crossing_pairs:checked.pairs.length,max_local_cells:maxLocal,physical_free_cells:107});
 if(!supportChecks.has(id))supportChecks.set(id,{id,row,local_edges:checked.localEdges,local_nonloss:true,max_local_cells:maxLocal,first_fixture:{H7:r.H7,X9:xp,x,o}});
 }
 stats.push({H7:r.H7,engine:engine.stats()});
}
eq(sort(Array.from(supportChecks.keys())),Array.from({length:126},(_,i)=>i),"All126 supports used and freshly checked");
for(const [i,j]of [[0,4],[1,3]]){const a=S.roots[i],b=S.roots[j],transformed=a.selectors.map(([xp,id,op])=>[g.xy(xp),g.transform(S.support_rows[id]),g.xy(op)]).sort((a,b)=>a[0]-b[0]);eq(transformed,b.selectors.map(([xp,id,op])=>[xp,S.support_rows[id],op]),"Exact XY book transport");}
const T=u.parse(raws.triple);for(const old of T.roots){const r=S.roots.find(r=>r.H7===old.H7);u.ok(r!==undefined,"Preserved triple root");eq(old.selectors.map(([xp,id,op])=>[xp,T.support_rows[id],op]),r.selectors.map(([xp,id,op])=>[xp,S.support_rows[id],op]),"Exact unchanged triple selector certificates");}
u.ok(histories.length===30&&initial.length===555&&initial.filter(r=>r[3]==="OWIN").length===550&&leafChecks.length===545,"Original timing census");
return{format:"HARD22-41-61-81-102-INDEPENDENT-CANDIDATE-AUDIT-V1",status:"PASS_CANDIDATE_ONLY",inputs:Object.fromEntries(Object.keys(expected).map(k=>[k,pin(raws[k])])),H7:S.H7,H8:S.H8,O8:S.O8,history_count:30,original_X8_callbacks:555,original_X9_callbacks:545,all_original_callbacks:1100,immediate_OWIN:550,finite_nodes:10,unchanged_triple_bindings:327,XY_pairs:[[22,102],[41,81]],rank_levels:[2,1,0],physical_free_counts:[111,109,107],actual_support_rows:126,max_local_cells:largestLocal,max_reserved_mask_cells:largestSupport,histories,initial,leaf_checks:leafChecks,support_checks:Array.from(supportChecks.values()),engine_stats:stats,candidate_only:true,native_source_execution:false,source_admission:false,concrete_Lean_instance:false,ordinary_opening_complete:false,original_endpoints_read:0};
}