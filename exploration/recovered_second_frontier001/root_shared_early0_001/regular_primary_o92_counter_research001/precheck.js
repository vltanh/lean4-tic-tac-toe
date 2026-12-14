function precheckRegularO92(u,git,geometryFactory,residualRaw,options){
"use strict";options=options||{};u.ok(git.gitBlob(u.bytes(residualRaw))==="91597dd559634e4889d34fa32d66731ce16b9f94","Exact frozen158 mask");
const g=geometryFactory(),r=u.parse(residualRaw),V=r.frame.variables,mask=u.b64decode(r.target_mask.base64),Xbase=[0,1,34,60,120],O7=[4,30,31,32,33,62,91],O8=g.sort([...O7,92]),X4=[0,1,60,120],before7=[4,30,31,33,62,91],V7=g.B.filter(p=>!X4.includes(p)&&!before7.includes(p)),c2=n=>n*(n-1)/2,c3=n=>n*(n-1)*(n-2)/6,targets=[];
u.checked(mask,r.target_mask);u.ok(r.target_count===158&&r.regular_query_count===70&&u.same(r.frame.base_x,Xbase)&&u.same(r.frame.before_o,O7),"Exact regular frame");u.ok(g.L.some(l=>u.same(g.sort(l),[2,32,62,92,122])),"Literal counter line");
for(let k=2;k<V.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){const H8=i+c2(j)+c3(k);if(!(mask[H8>>>3]&(1<<(H8&7))))continue;const triple=[V[i],V[j],V[k]];if(triple.includes(20)&&triple.includes(100))continue;const a=g.sort(triple.map(p=>V7.indexOf(p)));targets.push({ordinal:targets.length,H7:a[0]+c2(a[1])+c3(a[2]),H8,variables:triple,X8:g.sort([...Xbase,...triple])});}
u.ok(targets.length===70,"All70 regular targets");const start=options.start||0,count=options.count===undefined?70-start:options.count;u.ok(Number.isSafeInteger(start)&&Number.isSafeInteger(count)&&start>=0&&count>=0&&start+count<=70,"Bounded regular range");
const results=[],stats={X9_callbacks:0,endpoint_counter_branches:0,X10_callbacks:0,X10_XWIN:0,off_hole_OWIN:0,forced_live_tails:0,safe_counter_branches:0,covered_X9:0,fallback_X9:0};
const free=(x,o)=>g.B.filter(p=>!x.includes(p)&&!o.includes(p));
for(const t of targets.slice(start,start+count)){u.ok(t.X8.length===8&&!g.won(t.X8)&&!g.won(O7)&&!t.X8.some(p=>O7.includes(p)),"Live literal H8 target");
if(t.X8.includes(92)){results.push({...t,O8:92,legal_O8:false,reason:"O8=92 already occupied by X",callbacks:[]});continue;}u.ok(!g.won(O8),"O8 remains live");
const legal9=free(t.X8,O8);u.ok(legal9.length===109,"All109 X9");const callbacks=[];
for(const xp of legal9){stats.X9_callbacks++;const x9=g.sort([...t.X8,xp]);if(g.won(x9)){callbacks.push({X9:xp,status:"XWIN_BEFORE_O9",branches:[],safe_O9:[],fallback_required:true});stats.fallback_X9++;continue;}
const branches=[];
for(const q of [2,122]){const forced=q===2?122:2;if(x9.includes(q)){branches.push({O9:q,counter_available:false,reason:"Proposed O9 occupied by X"});continue;}if(x9.includes(forced)){branches.push({O9:q,counter_available:false,reason:"Threat endpoint already occupied by X"});continue;}
const o9=g.sort([...O8,q]);u.ok(new Set(o9).size===9&&!x9.some(p=>o9.includes(p)),"Legal actual O9");if(g.won(o9)){branches.push({O9:q,counter_available:true,O9_terminal:"OWIN",safe:true});continue;}
u.ok(!o9.includes(forced)&&g.won([...o9,forced]),"Exact next OWIN at forced endpoint");const legal10=free(x9,o9);u.ok(legal10.length===107,"All107 X10");const wins=[];let terminals=0,forcedLive=false;stats.endpoint_counter_branches++;
for(const z of legal10){stats.X10_callbacks++;const x10=g.sort([...x9,z]);if(g.won(x10)){wins.push(z);stats.X10_XWIN++;continue;}if(z===forced){forcedLive=true;stats.forced_live_tails++;u.ok(free(x10,o9).length===106,"Tail before actual O10 has106 replies");}else{u.ok(!x10.includes(forced)&&g.won([...o9,forced]),"Actual off-hole O10 OWIN after X timing");terminals++;stats.off_hole_OWIN++;}}
const safe=wins.length===0&&forcedLive&&terminals===106;if(safe)stats.safe_counter_branches++;branches.push({O9:q,counter_available:true,forced_X10:forced,X10_callbacks:107,X10_XWIN:wins,off_hole_actual_OWIN:terminals,forced_tail_live:forcedLive,safe});
}
const safe=branches.filter(b=>b.safe).map(b=>b.O9),fallback=safe.length===0;if(fallback)stats.fallback_X9++;else stats.covered_X9++;callbacks.push({X9:xp,status:"LIVE_BEFORE_O9",branches,safe_O9:safe,fallback_required:fallback,preferred_O9:safe[0]??null});
}
results.push({...t,O8:92,legal_O8:true,endpoint_occupied_before_X9:[2,122].filter(p=>t.X8.includes(p)),callbacks,safe_counter_X9:callbacks.filter(c=>c.safe_O9.length).length,fallback_X9:callbacks.filter(c=>c.fallback_required).map(c=>c.X9),endpoint_fallback_X9:callbacks.filter(c=>c.fallback_required&&[2,122].includes(c.X9)).map(c=>c.X9),other_fallback_X9:callbacks.filter(c=>c.fallback_required&&![2,122].includes(c.X9)).map(c=>c.X9)});
}
return{format:"REGULAR70-O92-COUNTER-PREFLIGHT-CHUNK-V1",candidate_only:true,start,count,regular_total:70,residual_total:158,base_O7:O7,O8:92,counter_line:[2,32,62,92,122],O9_options:[2,122],results,stats,forced_tail_schema:"X10 = target.X8 + X9 + forced_X10; before O10 = base_O7 +92+O9. A new actual O10 and a validated continuation are still required.",safe_means:"Only this bounded two-callback prefix has no X-before-O win. It does not prove the forced tail or endpoint fallback.",source_admission:false,complete_regular_controller:false,original_endpoints_read:0};
}
