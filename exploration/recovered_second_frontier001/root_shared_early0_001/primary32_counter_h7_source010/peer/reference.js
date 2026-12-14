function primary10PeerReference(u,seeds,engineFactory,literalFactory,opts){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=a=>a.slice().sort((a,b)=>a-b),add=(a,p)=>sort([...a,p]),rows=seeds.rows,roots=seeds.root_order,O7=[4,30,31,32,33,62,91],api=engineFactory(u,literalFactory,opts||{}),sha=a=>u.sha(u.bytes(a.map(r=>u.encoded(r)).join("")));
ok(rows.length===2&&roots.length===5,"Exact five roots/two supports");eq(roots.map(r=>r.H7_index),[121632,122630,123042,123647,191572],"Exact H7 order");
const fixtures=[];for(const r of roots){const free=api.free(r.x7,O7);ok(free.length===111,"Root actual free cells");for(let i=0;i<free.length;i++)fixtures.push({ordinal:fixtures.length,index:r.H7_index,H8_index:r.H8_index,token:r.token,first_X8:free[i],parity:i%2});}
ok(fixtures.length===555,"Supplemental ordinary domain");
function leaf(r){const row=rows[r.token-1],x=add(r.x7,34),o=row[0];eq(o,add(O7,r.forced_O8),"Exact selected O8");ok(!api.won(x)&&!api.won(o),"Live forced handoff");const v=api.pure(x,o,row.slice(1));api.checkCert(x,o,v.certificate);return v;}
function publicFixtures(firstToken,lastToken){
 const plays=[],steps=[],certificate_records=[];let opaque=0;
 for(let token=firstToken;token<=lastToken;token++){
  const r=roots.find(v=>v.token===token);ok(r,"First selected witness");let virtual=leaf(r),current=api.ordinary(virtual),count=0,real=0,after=0;
  certificate_records.push([token,r.H7_index,r.H8_index,r.forced_O8]);
  while(virtual.kind!=="DRAW"){
   const free=api.free(virtual.x,virtual.o),xp=(token-1)%2?free.at(-1):free[0];let q;
   if(current.kind==="single"){[q,current]=api.ordinaryStep(current,xp);virtual=current.policy;real++;}
   else{ok(current.kind==="OWIN"&&api.won(current.o),"Actual O terminal before virtual suffix");[q,virtual]=api.virtualStep(virtual,xp);after++;}
   steps.push([token,r.H7_index,count,xp,q,virtual.kind]);count++;ok(count<=55,"Pure full-board bound");
  }
  ok(count===55&&real+after===55&&["OWIN","DRAW"].includes(current.kind),"Complete virtual/ordinary projection");
  if(current.kind==="OWIN")ok(real<=54&&api.won(current.o),"Actual OWIN timing");else ok(real===55&&!api.won(current.o)&&!api.free(current.x,current.o).length,"Actual full draw");
  const p={source_index:r.H7_index,token,initial_pure_X_marks:8,virtual_steps:55,virtual_result:"DRAW",ordinary_result:current.kind,ordinary_pure_steps:real,virtual_steps_after_ordinary_terminal:after};
  plays.push(p);opaque+=1+real-(p.ordinary_result==="DRAW");
 }
 return{format:"PRIMARY010-INDEPENDENT-PUBLIC-REFERENCE-V1",plays,steps,certificate_records,fixture_step_sha256:sha(steps),certificate_transcript_sha256:sha(certificate_records),opaque_public_payloads:opaque,source_admission:false};
}
function runtimeSamples(){
 const bindings=[],samples=[];
 for(const r of roots){
  const x=r.x7;ok(!api.won(x)&&!api.won(O7)&&!x.includes(32),"Live counter source");
  const v=leaf(r);ok(v.kind==="pure"&&api.free(v.x,v.o).length===109,"Forced pure actual cells");
  bindings.push([r.H7_index,r.H8_index,r.token,r.forced_O8]);samples.push([r.H7_index,34,r.forced_O8,"pure",0]);
  const xp=api.free(x,O7).find(p=>p!==34),xx=add(x,xp),oo=add(O7,34);
  ok(!api.won(xx)&&api.won(oo),"Actual immediate OWIN sample");samples.push([r.H7_index,xp,34,"OWIN",0]);
 }
 return{format:"PRIMARY010-INDEPENDENT-RUNTIME-REFERENCE-V1",bindings,samples,binding_sha256:sha(bindings),sample_callback_sha256:sha(samples),finite_source_rank:[1,0],actual_live_free_cells:[111,109],source_admission:false};
}
function run(from,to){
 ok(Number.isInteger(from)&&Number.isInteger(to)&&0<=from&&from<=to&&to<=555,"Bounded ordinary range");
 const plays=[],steps=[];
 for(let ordinal=from;ordinal<to;ordinal++){
  const f=fixtures[ordinal],r=roots.find(r=>r.H7_index===f.index),xx=add(r.x7,f.first_X8);ok(!api.won(xx),"Actual X8 precedes O8");let s,count=1;
  if(f.first_X8!==34){const oo=add(O7,34);ok(!xx.includes(34)&&api.won(oo),"Counter immediate terminal");s={x:xx,o:oo,kind:"OWIN",remaining:0};steps.push([f.index,f.first_X8,0,f.first_X8,34,"OWIN",0]);}
  else{s=api.ordinary(leaf(r));ok(s.kind==="single"&&s.remaining===109,"Forced live actual handoff");steps.push([f.index,f.first_X8,0,34,r.forced_O8,"pure",109]);}
  while(s.kind==="single"){
   const free=api.free(s.x,s.o),xp=f.parity?free.at(-1):free[0];let q;[q,s]=api.ordinaryStep(s,xp);
   steps.push([f.index,f.first_X8,count,xp,q,s.kind==="single"?"pure":s.kind,s.remaining]);count++;ok(count<=56,"Ordinary finite board bound");
  }
  ok(["OWIN","DRAW"].includes(s.kind)&&s.remaining===0&&!api.won(s.x),"Actual ordinary terminal");
  if(s.kind==="OWIN")ok(api.won(s.o),"Actual winning O board");else ok(!api.won(s.o)&&!api.free(s.x,s.o).length,"Actual full draw");
  plays.push({ordinal,index:f.index,H8_index:f.H8_index,first_X8:f.first_X8,token:f.token,ordinary_steps:count,result:s.kind,final_x:s.x,final_o:s.o});
 }
 return{plays,steps};
}
return{publicFixtures,runtimeSamples,run,fixtures,stats:api.stats};
}
