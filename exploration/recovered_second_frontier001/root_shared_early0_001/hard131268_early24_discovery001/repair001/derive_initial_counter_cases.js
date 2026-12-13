function deriveHard24InitialCounterCases(u,g,refs){
"use strict";
u.checked(u.bytes(refs.union),{bytes:17062,sha256:"86f7c1140359a89b3cf57f2bf36ac252d5e28883345fb93c303c002c137f81a0"},1<<20);
const pool=u.parse(refs.union),by=Object.fromEntries(pool.frames.map(f=>[f.name,f])),x=[0,1,20,60,90,100,120],o=[4,24,30,31,33,62,91],a=32,b=34,free=g.B.filter(p=>!x.includes(p)&&!o.includes(p));
u.ok(free.length===111&&!g.won(x)&&!g.won(o)&&g.won(g.sort([...o,a,b])),"actual counter invariant");
const L=by.virtual_x32,R=by.virtual_x34;u.ok(u.same(L.frame.base_x,g.sort([...x,a]))&&u.same(L.frame.before_o,g.sort([...o,b])),"left exact virtual board");u.ok(u.same(R.frame.base_x,g.sort([...x,b]))&&u.same(R.frame.before_o,g.sort([...o,a])),"right exact virtual board");
const rows=[],same=[],different=[],forced=[],endpoint=[a,b];let safeNextChecks=0,actualOwin=0;
for(const p of free){
if(p===a||p===b){rows.push([p,"endpoint",p===a?b:a,p===a?"left":"right"]);continue;}
const i=L.frame.variables.indexOf(p),j=R.frame.variables.indexOf(p);u.ok(i>=0&&j>=0,"both previews legal");const lr=L.supports[L.proposal_selector[i]-1],rr=R.supports[R.proposal_selector[j]-1],ql=lr[0].filter(q=>!L.frame.before_o.includes(q)),qr=rr[0].filter(q=>!R.frame.before_o.includes(q));u.ok(ql.length===1&&qr.length===1,"one preview reply");const qL=ql[0],qR=qr[0],xx=g.sort([...x,p]);u.ok(!g.won(xx),"actual immediate X safe");for(const q of[qL,qR])u.ok(!xx.includes(q)&&!o.includes(q)&&q!==a&&q!==b,"actual legal preview");
const holes=g.status(xx,o).holes;u.ok(holes.length<=1&&(!holes.length||holes[0]===qL&&holes[0]===qR),"both block any current X four");if(holes.length)forced.push([p,holes[0]]);
if(qL===qR){same.push(p);if(g.won([...o,qL]))actualOwin++;rows.push([p,"same",qL]);}
else{different.push(p);for(const t of g.B)if(!xx.includes(t)&&!o.includes(t)){u.ok(!g.won([...xx,t]),"unequal preview safeNext");safeNextChecks++;}u.ok(!g.won([...o,b]),"initial pending is nonterminal");rows.push([p,"different",qL,qR]);}
}
u.ok(rows.length===111&&same.length+different.length===109,"exact counter first level");
return{format:"HARD131268-EARLY24-INITIAL-COUNTER-CASES-V1",candidate_only:true,complete_source:false,union:u.rawMeta(u.bytes(refs.union)),actual_x:x,actual_o:o,endpoints:[a,b],actual_first_X_interfaces:111,endpoint_adoptions:2,same_preview_count:same.length,same_preview_cells:same,different_preview_count:different.length,different_preview_cells:different,full_virtual_passes_initially:0,actual_OWIN_from_initial_common_reply:actualOwin,forced_X8_replies:forced,safeNext_geometry_checks:safeNextChecks,transcript:rows,transcript_sha256:u.sha(u.bytes(u.encoded(rows))),later_common_histories_exhausted:false,ordinary_runtime_execution:false,concrete_Lean_instance:false};
}
