function auditH64Independent(u,git,refs,pins){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),asc=a=>a.slice().sort((x,y)=>x-y);
function bind(a,p,path=""){eq(Object.keys(a).sort(),Object.keys(p).sort(),"Exact peer input roster "+path);for(const k of Object.keys(p)){if(p[k]&&Number.isInteger(p[k].bytes)){const b=k==="direct_coverage"?u.b64decode(a[k]):u.bytes(a[k]);u.checked(b,p[k]);ok(git.gitBlob(b)===p[k].git_blob,"Peer Git "+path+k);}else bind(a[k],p[k],path+k+"/");}}
bind(refs,pins);
const enc=eval("("+refs.serializer+")"),P=u.parse,hash=x=>u.sha(u.bytes(x)),stream=rows=>hash(rows.map(enc).join(""));
const B=Array.from({length:125},(_,i)=>i),base=[0,1,60,120],before=[4,31,33,62,91],after=asc([...before,30]),globalBase=[0,1,120];
const free=(x,o)=>B.filter(p=>!x.includes(p)&&!o.includes(p)),vars=free(base,after),globalVars=free(globalBase,before);
const c2=n=>n*(n-1)/2,c3=n=>n*(n-1)*(n-2)/6;
function colex(x,base,vs){const r=asc(x.filter(p=>!base.includes(p)).map(p=>vs.indexOf(p)));ok(r.length===3&&r[0]>=0&&r[0]<r[1]&&r[1]<r[2],"Three-cell colex");return r[0]+c2(r[1])+c3(r[2]);}
const globalIndex=x=>colex(x,globalBase,globalVars),h7Index=x=>colex(x,base,vars);
const roots=P(refs.roots).roots,prior=P(refs.prior_routing),routing=P(refs.routing),old=u.b64decode(prior.base64),flags=u.b64decode(routing.base64),roles=routing.role_names;
eq(roots,[[27198,20,49],[131295,49,100],[173202,20,109],[176033,100,109]],"Literal four roots");
eq(vars.length,115,"Local variable count");eq(globalVars.length,117,"Global variable count");
eq(roles,["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004","primary005","primary006","primary007","primary008","primary009","primary010","primary011"],"16 exact providers");
eq(roles.slice(0,15),prior.role_names,"Old code meanings");
u.checked(old,{bytes:246905,sha256:prior.sha256});u.checked(flags,{bytes:246905,sha256:routing.sha256});
const changed=[];for(let i=0;i<flags.length;i++){ok(flags[i]>=0&&flags[i]<=16,"Role range");if(flags[i]!==old[i]){eq([old[i],flags[i]],[0,16],"Only newly covered role");changed.push(i);}}
eq(changed,[122405,165812],"Only the two accepted Source011 leaves");
const populations=Object.fromEntries(roles.map((r,i)=>[r,flags.filter(x=>x===i+1).length]));
eq(populations,routing.provider_domains,"Full H7 provider populations");eq(flags.filter(x=>x===0).length,158,"Residual158");
const oldBad=new Set(),newBad=new Set();let allTriples=0;
for(let k=2;k<vars.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){
 const ix=i+c2(j)+c3(k);eq(ix,allTriples,"Contiguous independent triple order");allTriples++;
 if(old[ix]===0){oldBad.add(i+","+j);oldBad.add(i+","+k);oldBad.add(j+","+k);}
 if(flags[ix]===0){newBad.add(i+","+j);newBad.add(i+","+k);newBad.add(j+","+k);}
}
eq(allTriples,246905,"Whole triple census");
const oldClosed=[],newClosed=[];let pairCount=0;
for(let j=1;j<vars.length;j++)for(let i=0;i<j;i++){pairCount++;const row=[globalIndex(asc([...base,vars[i],vars[j]])),vars[i],vars[j]],key=i+","+j;if(!oldBad.has(key))oldClosed.push(row);if(!newBad.has(key))newClosed.push(row);}
oldClosed.sort((a,b)=>a[0]-b[0]);newClosed.sort((a,b)=>a[0]-b[0]);
eq(pairCount,6555,"Whole pair census");eq(oldClosed,P(refs.prior_roots).rows,"All accepted6304 preserved");
eq(newClosed.length,6308,"Conditional6308 total");const oldSet=new Set(oldClosed.map(r=>r[0]));
eq(newClosed.filter(r=>!oldSet.has(r[0])),roots,"Exactly four new closed roots");
const lines=[],lineSet=new Set();
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const d=[dx,dy,dz];if(!d.some(v=>v!==0)||d.find(v=>v!==0)!==1)continue;
 for(let a=0;a<5;a++)for(let b=0;b<5;b++)for(let c=0;c<5;c++){
  const end=[a+4*dx,b+4*dy,c+4*dz];if(end.some(v=>v<0||v>4))continue;
  const l=asc(Array.from({length:5},(_,k)=>25*(a+k*dx)+5*(b+k*dy)+(c+k*dz))),key=l.join(",");
  ok(!lineSet.has(key),"Distinct direction line");lineSet.add(key);lines.push(l);
 }
}
eq(lines.length,109,"Independent direction-generated lines");
const won=x=>{const s=new Set(x);return lines.some(l=>l.every(p=>s.has(p)));};
function status(x,o){const xs=new Set(x),os=new Set(o);let max=0;const hs=new Set();for(const l of lines){if(l.some(p=>os.has(p)))continue;const n=l.filter(p=>xs.has(p)).length;max=Math.max(max,n);if(n===4)hs.add(l.find(p=>!xs.has(p)));}return {max,holes:asc([...hs])};}
const geometry=P(refs.geometry),expected=P(refs.interfaces),plan=P(refs.fixtures),source=P(refs.direct_source).supports,coverage=u.b64decode(refs.direct_coverage);
eq(source.length,1651,"Accepted direct support count");eq(coverage.length,4*246905,"Direct selector size");
const rootRows=[],interfaceRows=[],handoffs=[],assessment=[],counterRows=[],newForcedRows=[],first={},last={},counts=Object.fromEntries(roles.map(r=>[r,0])),distinct=Object.fromEntries(roles.map(r=>[r,new Set()])),hist6=[0,0,0,0,0],hist7=[0,0,0,0,0];
let earlier=0,forced6=0,forced7=0,counterContexts=0,terminalCallbacks=0,forcedCallbacks=0,directInitialOWIN=0;
for(const [ri,a,z]of roots){
 const x=asc([...base,a,z]);eq(globalIndex(x),ri,"Global H6 address");
 ok(!won(x)&&!won(before)&&!won(after)&&!x.some(p=>before.includes(p))&&!x.includes(30),"Legal nonterminal root");
 for(const v of[a,z]){const x5=asc([...base,v]);ok(!won(x5)&&!won([4,31,33,62])&&!won(before),"Earlier X-before-O5 timing");eq(status(x5,before).holes,[],"No X5 threat after O5");earlier++;}
 const pre=status(x,before),post=status(x,after);ok(pre.holes.every(p=>p===30),"O6 blocks any immediate X threat");eq(post.holes,[],"No unblocked post-O6 threat");hist6[post.max]++;forced6+=Number(pre.holes.length>0);rootRows.push([ri,x,30]);
 const choices=free(x,after);eq(choices.length,113,"Literal complete X7 roster");let needs=0;
 for(const xp of choices){
  const xx=asc([...x,xp]),ix=h7Index(xx),code=flags[ix],role=roles[code-1];ok(code>0&&!won(xx),"X7 nonwinning before any O7");const st=status(xx,after);ok(st.holes.length<=1,"At most one X7 threat");hist7[st.max]++;forced7+=Number(st.holes.length>0);counts[role]++;distinct[role].add(ix);
  let q,remaining,kind;if(role==="direct"){const p=4*ix,t=coverage[p]+256*coverage[p+1]+65536*coverage[p+2]+16777216*coverage[p+3];ok(t>=1&&t<=source.length,"Authenticated direct token");const delta=source[t-1][0].filter(v=>!after.includes(v));eq(delta.length,1,"Single actual direct O7");q=delta[0];remaining=0;kind="pure";}else{ok(["primary","primary002","primary006","primary011"].includes(role),"Only reached primary roles");q=32;remaining=1;kind="counter";}
  ok(!xx.includes(q)&&!after.includes(q),"Reply is actually free");const oo=asc([...after,q]);if(role==="direct")directInitialOWIN+=Number(won(oo));else{ok(!won(oo),"Counter starts before O win");eq(status(oo,xx).holes,[34],"Actual single-hole O threat");}
  const rec={H6_index:ri,x6:x,X7_move:xp,role,H7_index:ix,provider_H7_index:ix,expected_O7:q,expected_remaining:remaining,expected_kind:kind};if(!first[role])first[role]=rec;last[role]=rec;
  interfaceRows.push([ri,xp,role,ix,ix]);assessment.push([ri,xp,role,ix]);handoffs.push([ri,xp,role,ix,ix,q,remaining,kind]);
  if(kind==="counter"){counterContexts++;const xs=free(xx,oo);eq(xs.length,111,"Full actual counter X8 roster");for(const x8 of xs){const xxx=asc([...xx,x8]);ok(!won(xxx),"Every counter X8 checked before any O8");if(x8!==34){ok(!xxx.includes(34)&&!oo.includes(34)&&won([...oo,34]),"Actual immediate OWIN at34");terminalCallbacks++;counterRows.push([ri,xp,role,ix,x8,34,"OWIN",0]);}else{ok(!won(oo),"Forced continuation is nonterminal before O8");forcedCallbacks++;counterRows.push([ri,xp,role,ix,x8,null,"accepted-pure-handoff",0]);if(role==="primary011"){const future=ix===122405?104:24;ok(!xxx.includes(future)&&!oo.includes(future)&&!won([...oo,future]),"Literal Source011 O8 handoff");newForcedRows.push([ri,xp,ix,34,future]);}}}}
  if(role==="primary011")needs++;
 }
 eq(needs,1,"Exactly one Source011 leaf per root");
}
const wantedCounts={direct:288,primary:136,alternate:0,finite26:0,finite22:0,finite4:0,narrow:0,primary002:20,primary004:0,primary005:0,primary006:4,primary007:0,primary008:0,primary009:0,primary010:0,primary011:4};
eq(counts,wantedCounts,"Independent exact role counts");eq(counts,geometry.role_handoffs,"Frozen geometry counts");eq(counts,expected.role_handoffs,"Frozen interface counts");
eq(Object.fromEntries(roles.map(r=>[r,distinct[r].size])),geometry.distinct_H7_children,"Distinct child domains");
eq(hist6,geometry.H6_after_O6_live_max,"H6 threat histogram");eq(hist7,geometry.H7_live_max,"H7 threat histogram");eq([earlier,forced6,forced7],[8,0,0],"Earlier histories and actual forced threat counts");
eq(stream(rootRows),geometry.root_transcript_sha256,"Independent root transcript");eq(stream(interfaceRows),geometry.interface_transcript_sha256,"Independent first-interface transcript");eq(stream(handoffs),expected.handoff_sha256,"Independent actual reply transcript");eq(hash(enc(assessment)),geometry.assessment_sha256,"Independent assessment");
eq(counterContexts,164,"Counter contexts");eq([terminalCallbacks,forcedCallbacks,counterRows.length],[18040,164,18204],"All111 actual X8 per counter context");
const fixtures=[];for(const role of roles){if(!first[role])continue;const forced_prefix=role==="direct"?[]:[34];fixtures.push({id:fixtures.length,...first[role],style:"lowest",forced_prefix});fixtures.push({id:fixtures.length,...last[role],style:"highest",forced_prefix});}
eq(fixtures,plan.fixtures,"Independent lowest/highest fixture plan");eq(fixtures.length,10,"Ten original fullplays retained");
const A=P(refs.authority),union={},boundaryCounts={};
eq(Object.keys(refs.dependencies).sort(),roles.slice().sort(),"Sixteen explicit dependency maps");
for(const role of roles){const dep=P(refs.dependencies[role]);ok(dep.accepted_completed_source===true,"Actually accepted dependency "+role);const pin=A.providers[role].dependency;eq(u.rawMeta(u.bytes(refs.dependencies[role])),{bytes:pin.bytes,sha256:pin.sha256},"Authority dependency bytes "+role);boundaryCounts[role]=Object.keys(dep.proof_inputs).length;for(const[path,p]of Object.entries(dep.proof_inputs)){if(union[path])eq(union[path],p,"Shared child path conflict");else union[path]=p;}}
eq(boundaryCounts,A.expected_child_boundary_counts,"Exact child boundary sizes");
eq(P(refs.dependencies.primary011).proof_inputs,P(refs.source011_defaults),"Actual Source011 bare45");
eq(Object.keys(union).length,543,"543 child union");
for(const[path,p]of Object.entries(union)){const a=A.files[path];ok(a,"Child path retained "+path);eq({bytes:a.bytes,sha256:a.sha256},p,"Child path metadata "+path);}
const staticCount=Object.keys(A.files).length;eq(staticCount,571,"Static closure");const countsInputs={static:staticCount,initial:staticCount+1,receipt:staticCount+5,explicit:staticCount+6,default:staticCount+7};
eq(countsInputs,A.expected_input_counts,"572/576/577/578 closure");eq(A.projected_input_counts,countsInputs,"Projected closure");
eq(A.resource_plan.rss_admission_kib,245760,"Unchanged RSS cap");eq(A.resource_plan.managed_phases,5,"All five managed phases");eq(A.resource_plan.complete_export_files,15,"Fifteen complete exports");
return {format:"H64-INDEPENDENT-SEMANTIC-CENSUS-V1",status:"PASS",production_freeze:"ae00f89194386aeba91a8961e7bcf45ac425c729",independent_geometry:"109 direction-generated lines; missing-triple pair incidence",lines:109,all_H7_positions:246905,all_H6_pairs:6555,previous_closed_H6:6304,conditional_closed_H6:6308,selected_roots:roots,new_H7_role_codes:changed.map(i=>[i,0,16]),remaining_H7:158,earlier_X5_histories:earlier,first_interfaces:interfaceRows.length,role_handoffs:counts,distinct_H7_children:Object.fromEntries(roles.map(r=>[r,distinct[r].size])),H6_live_max:hist6,H7_live_max:hist7,root_transcript_sha256:stream(rootRows),interface_transcript_sha256:stream(interfaceRows),handoff_sha256:stream(handoffs),counter_contexts:counterContexts,all_counter_callbacks:counterRows.length,immediate_OWIN_callbacks:terminalCallbacks,forced_handoffs:forcedCallbacks,all_counter_prefix_sha256:stream(counterRows),source011_forced_prefixes:newForcedRows,direct_initial_OWIN:directInitialOWIN,fixture_count:fixtures.length,fixture_plan_sha256:hash(enc(plan)),child_boundaries:boundaryCounts,child_input_union:543,closure:countsInputs,resource_caps:{rss_admission_kib:245760,overall_seconds:A.resource_plan.overall_seconds,internal_phase_seconds:A.resource_plan.internal_phase_seconds,managed_phase_seconds:A.resource_plan.managed_phase_seconds},full_ordinary_tails_replayed:false,child_certificates_replayed:false,native_or_Python_execution:false,source_completion_claimed:false,actual_runtime_fit_claimed:false,original_endpoints_read:0};
}
