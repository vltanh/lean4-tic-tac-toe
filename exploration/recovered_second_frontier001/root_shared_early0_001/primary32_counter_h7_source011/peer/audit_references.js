function auditPrimary11References(u,g,seeds,publicRef,runtimeRef,ordinary){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=g.sort,add=(a,p)=>sort([...a,p]),free=(x,o)=>g.B.filter(p=>!x.includes(p)&&!o.includes(p)),sha=a=>u.sha(u.bytes(a.map(r=>u.encoded(r)).join(""))),roots=seeds.root_order,rows=seeds.rows,O7=[4,30,31,32,33,62,91];
ok(roots.length===2&&rows.length===2&&publicRef.plays.length===2&&publicRef.steps.length===110,"Exact public domain");
let at=0,after=0,opaque=0;const cert=[];
for(let token=1;token<=2;token++){
 const r=roots.find(v=>v.token===token),p=publicRef.plays[token-1];let x=add(r.x7,34),o=rows[token-1][0].slice(),terminalStep=0;
 ok(!g.won(x)&&!g.won(o)&&x.length===o.length&&x.length===8,"Live initial pure board");
 eq([p.source_index,p.token,p.initial_pure_X_marks],[r.H7_index,token,8],"Public first selected witness");cert.push([token,r.H7_index,r.H8_index,r.forced_O8]);
 for(let n=0;n<55;n++){
  const s=publicRef.steps[at++];ok(s.length===6,"Public step shape");eq(s.slice(0,3),[token,r.H7_index,n],"Public step address");
  const empty=free(x,o),xp=s[3],q=s[4];ok(Number.isInteger(xp)&&xp===((token-1)%2?empty.at(-1):empty[0]),"Public parity");
  x=add(x,xp);ok(!g.won(x),"Public actual X before O");const rem=free(x,o);
  if(q===null)ok(rem.length===0&&s[5]==="DRAW"&&n===54,"Public full-board pass");
  else{ok(Number.isInteger(q)&&rem.includes(q)&&s[5]==="pure","Public legal O");o=add(o,q);}
  if(!terminalStep&&(g.won(o)||q===null))terminalStep=n+1;
 }
 ok(x.length===63&&o.length===62&&!free(x,o).length&&!g.won(x),"Full virtual final board");
 const kind=g.won(o)?"OWIN":"DRAW";
 eq([p.virtual_steps,p.virtual_result,p.ordinary_result,p.ordinary_pure_steps,p.virtual_steps_after_ordinary_terminal],[55,"DRAW",kind,terminalStep,55-terminalStep],"Public terminal projection");
 if(kind==="OWIN")ok(terminalStep<=54,"OWIN before final X-only pass");else ok(terminalStep===55,"Full-board actual DRAW");
 after+=55-terminalStep;opaque+=1+terminalStep-(kind==="DRAW");
}
ok(at===publicRef.steps.length&&publicRef.opaque_public_payloads===opaque,"All public records/payload count");
eq(publicRef.certificate_records,cert,"Public certificate records");
ok(publicRef.fixture_step_sha256===sha(publicRef.steps)&&publicRef.certificate_transcript_sha256===sha(cert),"Public hashes");
const bindings=[],samples=[];
for(const r of roots){
 ok(!g.won(r.x7)&&!g.won(O7)&&free(r.x7,O7).length===111,"Live counter start");
 const xx=add(r.x7,34),oo=add(O7,r.forced_O8);ok(!g.won(xx)&&!g.won(oo)&&free(xx,oo).length===109,"Actual forced handoff");
 bindings.push([r.H7_index,r.H8_index,r.token,r.forced_O8]);samples.push([r.H7_index,34,r.forced_O8,"pure",0]);
 const xp=free(r.x7,O7).find(p=>p!==34);ok(!g.won(add(r.x7,xp))&&g.won(add(O7,34)),"Actual deviation terminal");samples.push([r.H7_index,xp,34,"OWIN",0]);
}
eq(runtimeRef.bindings,bindings,"Runtime bindings");eq(runtimeRef.samples,samples,"Runtime sample order");
ok(runtimeRef.binding_sha256===sha(bindings)&&runtimeRef.sample_callback_sha256===sha(samples),"Runtime hashes");
eq(runtimeRef.finite_source_rank,[1,0],"Finite source rank");eq(runtimeRef.actual_live_free_cells,[111,109],"Separate actual free cells");
ok(ordinary.plays.length===222,"Supplemental complete ordinary domain");let si=0,early=0,forced=0;const kinds={},groups=[];
for(let group=0;group<2;group++){
 const r=roots[group],variables=free(r.x7,O7);let count=0,min=Infinity,max=0;
 for(let i=0;i<111;i++){
  const ordinal=111*group+i,p=ordinary.plays[ordinal],first=variables[i];let x=r.x7.slice(),o=O7.slice(),terminal=false;
  eq([p.ordinal,p.index,p.H8_index,p.first_X8,p.token],[ordinal,r.H7_index,r.H8_index,first,r.token],"Supplemental fixture address");
  ok(Number.isInteger(p.ordinary_steps)&&p.ordinary_steps>=1&&p.ordinary_steps<=56,"Supplemental actual bound");
  for(let n=0;n<p.ordinary_steps;n++){
   ok(!terminal&&!g.won(x)&&!g.won(o),"Stop at actual terminal");const s=ordinary.steps[si++];ok(s.length===7,"Supplemental step shape");eq(s.slice(0,3),[r.H7_index,first,n],"Supplemental step address");
   const empty=free(x,o),xp=s[3],q=s[4],expected=n===0?first:i%2?empty.at(-1):empty[0];ok(Number.isInteger(xp)&&empty.includes(xp)&&xp===expected,"Supplemental X parity");
   x=add(x,xp);ok(!g.won(x),"Supplemental X before O");const rem=free(x,o);
   if(q===null)ok(!rem.length,"Actual pass only on full board");else{ok(Number.isInteger(q)&&rem.includes(q),"Supplemental legal O");o=add(o,q);}
   if(n===0)ok(q===(first===34?r.forced_O8:34),"Exact actual counter reply");
   const kind=g.won(o)?"OWIN":free(x,o).length?"pure":"DRAW",rank=["OWIN","DRAW"].includes(kind)?0:free(x,o).length;
   eq([s[5],s[6]],[kind,rank],"Actual ordinary kind/rank");terminal=["OWIN","DRAW"].includes(kind);
  }
  ok(terminal&&p.result===(g.won(o)?"OWIN":"DRAW"),"Truthful supplemental terminal");eq(p.final_x,x,"Final ordinary X");eq(p.final_o,o,"Final ordinary O");
  if(first===34){ok(p.ordinary_steps>=2,"Forced pure continuation exercised");forced++;}else{ok(p.ordinary_steps===1&&p.result==="OWIN","Immediate counter OWIN");early++;}
  kinds[p.result]=(kinds[p.result]||0)+1;count+=p.ordinary_steps;min=Math.min(min,p.ordinary_steps);max=Math.max(max,p.ordinary_steps);
 }
 groups.push({H7_index:r.H7_index,fixtures:111,steps:count,min,max});
}
ok(si===ordinary.steps.length&&early===220&&forced===2,"Complete supplemental transcript");
return{format:"PRIMARY011-INDEPENDENT-REFERENCE-AUDIT-V1",passed:true,candidate_only:true,source_admission:false,public_fixtures:2,public_virtual_steps:110,public_steps_after_actual_terminal:after,opaque_public_payloads:opaque,public_fixture_sha256:sha(publicRef.steps),public_certificate_sha256:sha(cert),binding_sha256:sha(bindings),runtime_sample_sha256:sha(samples),finite_source_rank:[1,0],actual_live_free_cells:[111,109],supplemental_ordinary_fixtures:222,supplemental_ordinary_steps:si,supplemental_terminal_counts:kinds,supplemental_ordinary_sha256:sha(ordinary.steps),supplemental_groups:groups,immediate_counter_OWIN:early,forced_pure_handoffs:forced,supplemental_ordinary_is_producer_export:false,all_addresses_parity_X_before_O_terminals_final_boards_checked:true,original_endpoint_reads:0,source_execution_claimed:false};
}
