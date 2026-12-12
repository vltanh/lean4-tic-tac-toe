function checkFourQuiet(r,authorityText,u,git){
"use strict";
const {ok,parse,same,bytes,sha}=u;
const eq=(a,b,m)=>ok(same(a,b),m);
const part=p=>({bytes:p.bytes,sha256:p.sha256});
const mpText=t=>({bytes:bytes(t).length,sha256:sha(bytes(t))});
const canon=v=>Array.isArray(v)?"["+v.map(canon).join(",")+"]":v&&typeof v==="object"?"{"+Object.keys(v).sort().map(k=>JSON.stringify(k)+":"+canon(v[k])).join(",")+"}":JSON.stringify(v);
const enc=v=>canon(v)+"\n";
const integer=Number.isSafeInteger;
const sort=a=>a.slice().sort((a,b)=>a-b);
const union=(a,b)=>sort([...new Set([...a,...b])]);
const B=[0,1,120],D=[4,31,33,60,62,91],ALL=Array.from({length:125},(_,i)=>i);
const PREFIX="exploration/recovered_second_frontier001/adversarial/main60_four_quiet001";
const OUT=PREFIX+"/runs/actions-49037176327-1",AUTH={bytes:18411,sha256:"bb31d0a11100b0c28b2e731953d442ce81141d60d1232a10272a33f72188cc0d"};
eq(mpText(authorityText),AUTH,"exact authority");ok(git.gitBlob(authorityText)==="dc359499ab2bd74696cf4f49a55b8e632790d126","authority Git");
const a=parse(authorityText);ok(a.prefix===PREFIX&&a.candidate_only===true&&a.complete_source===false,"authority scope");
const v=parse(r.raw);eq(v,r.bundle,"bundle identity");eq(mpText(r.raw),r.header.json,"bundle pin");
ok(r.envelopes===2&&r.identical_complete_envelopes===true,"exact two complete repeats");
const m=r.members,keys=Object.keys(m).sort();
eq(keys,["attempts.jsonl","candidate.json","diagnostics/cold.log.tail","diagnostics/prepare.log.tail","diagnostics/profile0.log.tail","inputs.json","mask_hints.json","phase0.json","positive.jsonl","preflight.json","report.json","run_result.json","verification_performance.json","verified.json"],"exact14 members");
for(const n of keys){eq(mpText(m[n].text),part(v.files[n]),"member "+n);eq(mpText(m[n].text),part(m[n].pin),"member pin");ok(git.gitBlob(m[n].text)===m[n].pin.git_blob,"member Git");}
const mp=n=>mpText(m[n].text),get=n=>parse(m[n].text);
const fixed=Object.fromEntries(Object.entries(a.files).map(([n,p])=>[n,part(p)]));fixed[PREFIX+"/authority.json"]=AUTH;
ok(Object.keys(fixed).length===44,"static44");eq(v.inputs,fixed,"export44");eq(v.authority,AUTH,"export authority");
ok(v.source_run==="49037176327"&&v.source_attempt==="1"&&v.source_head==="77793006a9698dbc460dd60ff3b80d42b0f5f417"&&v.output===OUT,"source identity");
ok(v.candidate_only===true&&v.complete_source===false&&v.whole_main60_complete===false,"scope");
const expectedX=[[2369,[0,1,6,17,18,19,120]],[2373,[0,1,10,17,18,19,120]],[1088383,[0,1,26,77,78,79,120]],[1088405,[0,1,50,77,78,79,120]]],tasks=new Map(a.targets.map(t=>[t.index,t])),ids=expectedX.map(t=>t[0]);
eq(a.targets.map(t=>[t.index,t.x7]),expectedX,"literal four boards");eq(v.targets,a.targets,"export tasks");
const lines=[];for(let aa=0;aa<125;aa++)for(let bb=aa+1;bb<125;bb++){const p=[Math.floor(aa/25),Math.floor(aa/5)%5,aa%5],q=[Math.floor(bb/25),Math.floor(bb/5)%5,bb%5],d=q.map((x,j)=>x-p[j]);if(d.some(x=>x%4))continue;const st=d.map(x=>x/4);if(st.some(x=>x< -1||x>1))continue;lines.push(Array.from({length:5},(_,i)=>25*(p[0]+i*st[0])+5*(p[1]+i*st[1])+p[2]+i*st[2]));}ok(lines.length===109,"109 lines");
const won=x=>lines.some(l=>l.every(p=>x.includes(p)));
const choose=(n,k)=>{if(n<k)return 0;let x=1;for(let j=1;j<=k;j++)x=x*(n-j+1)/j;return Math.round(x);};
const vars=ALL.filter(p=>!B.includes(p)&&!D.includes(p));
for(const[index,x]of expectedX){ok(!won(x)&&x.filter(p=>!B.includes(p)).reduce((s,p,j)=>s+choose(vars.indexOf(p),j+1),0)===index,"colex/nowin");eq(tasks.get(index).before_o6,D,"before");}
const flat=x=>Array.isArray(x)&&x.length===2&&integer(x[0])&&x[0]>=0&&x[0]<3&&Array.isArray(x[1])&&x[1].length===5&&x[1].every(n=>integer(n)&&n>=0&&n<33554432);
const mem=x=>ok(x&&integer(x.current_rss_kib)&&x.current_rss_kib>0&&x.current_rss_kib<=245760&&integer(x.cyclic_objects_collected)&&x.cyclic_objects_collected>=0,"RSS");
const loaded=(x,p)=>{eq(x,[...new Set(x)].sort(),"loaded sorted");for(const n of x)ok(n.endsWith(".py")&&Object.hasOwn(p,n),"loaded current pin");};
const pre=get("preflight.json"),hints=get("mask_hints.json");
ok(pre.format==="MAIN60-FOUR-QUIET-PREFLIGHT-V1"&&hints.format==="MAIN60-FOUR-QUIET-MASK-HINTS-V1","prepare formats");
for(const x of[pre,hints])ok(x.candidate_only===true&&x.complete_source===false,"prepare scope");
eq(pre.inputs,fixed,"preflight44");eq(hints.inputs,fixed,"hints44");eq(pre.targets,a.targets,"preflight targets");
ok(pre.complete_preflight===true&&pre.runtime_restored===true&&pre.native_queries===0&&pre.native_library_compiled===true&&pre.fresh_public_positive_smoke===true&&pre.occupied_support_negative_rejected===true&&pre.strict_cell_negatives_rejected===3,"preflight checks");
ok(pre.saved_selector_used===false&&pre.coverage_reconstructed===false&&hints.validity_adopted===false&&hints.coverage_reconstructed===false&&hints.native_queries===0,"hint-only");eq(pre.mask_hints,mp("mask_hints.json"),"hint hash");
eq(hints.masks,sort([...new Set(hints.masks)]),"mask set");ok(hints.masks.length===13034&&hints.masks.every(n=>integer(n)&&n>=0&&n<33554432),"mask count");
const transpose=x=>{let y=0;for(let rr=0;rr<5;rr++)for(let cc=0;cc<5;cc++)if(x&(1<<(5*rr+cc)))y|=1<<(5*cc+rr);return y;};
const maskset=new Set(hints.masks);ok(hints.masks.every(x=>maskset.has(transpose(x))),"transpose closure");
const origin=hints.source;ok(origin.records===35137&&origin.distinct_rows===35137&&origin.bytes===11242455&&origin.ordered_journal_sha256===a.positive_sha256&&origin.source_masks===6732&&origin.masks===13034&&origin.transpose_hints_added===6302&&origin.transpose_hints_only===true,"mask origin");
eq(origin.pieces.map(p=>p.path),a.positive_pieces,"13 pieces");let count=0,total=0;for(const p of origin.pieces){eq(p.pin,fixed[p.path],"source pin");ok(integer(p.records)&&p.records>=0,"source count");count+=p.records;total+=p.pin.bytes;}ok(count===35137&&total===11242455,"source sums");
ok(pre.source_records===35137&&pre.source_mask_count===6732&&pre.proposal_mask_count===13034&&pre.transpose_hints_added===6302,"preflight source counts");loaded(pre.loaded_repository_python,fixed);mem(pre.memory);
const pins={...fixed,[OUT+"/preflight.json"]:mp("preflight.json"),[OUT+"/mask_hints.json"]:mp("mask_hints.json")};ok(Object.keys(pins).length===46,"search46");
const lease=get("inputs.json");eq(lease,{format:"MAIN60-FOUR-QUIET-LEASE-V1",candidate_only:true,complete_source:false,inputs:pins,targets:a.targets,profiles:a.profiles,limits:a.limits,saved_selector_used:false,historical_validity_adopted:false},"exact lease");
const leaseHash=mp("inputs.json").sha256;

function journal(name,format){
 const text=m[name].text;ok(text.endsWith("\n"),"complete journal");
 let previous="0".repeat(64);const rows=text.slice(0,-1).split("\n").map((line,i)=>{const r=parse(line);
  ok(r.format===format&&r.candidate_only===true&&r.sequence===i&&r.previous_sha256===previous&&r.lease_sha256===leaseHash,"chain");
  const task=tasks.get(r.index);ok(task&&integer(r.index),"literal journal root");eq(r.x7,task.x7,"journal X");eq(r.before_o6,D,"journal O");
  ok(integer(r.reply)&&task.reply_order.includes(r.reply)&&!task.x7.includes(r.reply)&&!D.includes(r.reply),"legal reply");
  const digest=sha(bytes(line+"\n"));previous=digest;return {row:r,digest};
 });return rows;
}
const attempts=journal("attempts.jsonl","MAIN60-FOUR-QUIET-QUERY-V1"),positives=journal("positive.jsonl","MAIN60-FOUR-QUIET-ACTUAL-V1");
ok(attempts.length===24&&positives.length===4,"exact journal counts");
const starts=new Map(),done=new Map(),tags=new Set(),counts={},rootCounts={};
for(const{row:r,digest}of attempts){
 ok(integer(r.profile)&&r.profile>=0&&r.profile<3,"profile");eq(r.parameters,a.profiles[r.profile],"parameters");
 if(r.kind==="START"){
  const tag=[r.index,r.profile,r.reply].join(":");ok(!tags.has(tag),"unique durable start");tags.add(tag);
  counts[r.profile]=(counts[r.profile]||0)+1;const key=r.index+":"+r.profile;rootCounts[key]=(rootCounts[key]||0)+1;
  ok(counts[r.profile]<=32&&rootCounts[key]<=8&&starts.size<96,"durable caps");starts.set(r.sequence,{r,digest});
 }else{
  ok(r.kind==="DONE"&&integer(r.start_sequence)&&starts.has(r.start_sequence)&&!done.has(r.start_sequence),"DONE");
  const start=starts.get(r.start_sequence);eq([r.index,r.reply,r.profile],[start.r.index,start.r.reply,start.r.profile],"exact START");
  ok(r.start_sha256===start.digest&&["POSITIVE","UNKNOWN"].includes(r.result),"result/reference");
  ok(r.native_statistics.status===(r.result==="POSITIVE"?1:0),"native status");done.set(r.start_sequence,r.result);
 }
}
ok(starts.size===12&&done.size===12,"complete twelve starts");eq(counts,{"0":12},"one profile");
const installed={},positiveStarts=new Set();
for(const{row:r}of positives){
 ok(r.public_checked===true&&flat(r.certificate)&&!Object.hasOwn(installed,r.index),"fresh flat actual admission");
 const start=starts.get(r.query_start_sequence);ok(start&&!positiveStarts.has(r.query_start_sequence)&&r.query_start_sha256===start.digest,"positive START");
 eq([r.index,r.reply],[start.r.index,start.r.reply],"positive actual board");ok(done.get(r.query_start_sequence)==="POSITIVE","positive DONE");
 installed[r.index]={reply:r.reply,policy:r.certificate};positiveStarts.add(r.query_start_sequence);
}
for(const[sid,result]of done)ok((result==="POSITIVE")===positiveStarts.has(sid),"journal positive bijection");
const candidate=get("candidate.json"),report=get("report.json");
ok(report.format==="MAIN60-FOUR-QUIET-SEARCH-REPORT-V1"&&report.candidate_only===true&&report.complete_source===false,"report scope");
ok(candidate.format==="MAIN60-FOUR-QUIET-CANDIDATE-V1"&&candidate.candidate_only===true&&candidate.complete_source===false&&candidate.complete_candidate===true,"candidate scope");
eq(candidate.entries,installed,"journal-derived entries");eq(candidate.target_indices,ids,"candidate domain");eq(candidate.unknown_indices,[],"no unknown");eq(candidate.base_x,B,"B");eq(candidate.before_o6,D,"D");
eq(report.inputs,pins,"report46");eq(report.complete_indices,ids,"report complete");eq(report.unknown_indices,[],"report unknown");
ok(report.complete_roots===4&&report.targets===4&&report.profile===0&&report.resume_complete===true&&report.runtime_restored===true&&report.error===null&&report.budget_stopped===false&&report.requested_stop===false&&report.whole_main60_complete===false,"report state");
eq(report.attempts,mp("attempts.jsonl"),"attempt hash");eq(report.positive,mp("positive.jsonl"),"positive hash");ok(report.lease_sha256===leaseHash&&report.native_query_budget_charged_at_durable_START===true,"lease/budget");
eq(report.statistics,{new_actual_checks:4,new_native_positives:4,new_native_queries:12,resumed_actual_checks:0,saved_pending_queries:0,total_saved_starts:12},"stats");
ok(report.attempt_records===24&&report.positive_records===4&&report.new_profile_queries===12&&report.new_profile_positives===4,"report counts");eq(report.profile_started_counts,{"0":12},"profile starts");
eq(m["phase0.json"].text,m["report.json"].text,"exact final phase");loaded(report.loaded_repository_python,pins);mem(report.memory);
const coldPins={[PREFIX+"/authority.json"]:AUTH};
for(const[n,p]of Object.entries(a.files))if(n.startsWith("ordinary-5x5x5/")||[PREFIX+"/cold.py",PREFIX+"/geometry.py"].includes(n))coldPins[n]=part(p);
for(const n of["candidate.json","report.json","inputs.json","positive.jsonl","attempts.jsonl"])coldPins[OUT+"/"+n]=mp(n);
ok(Object.keys(coldPins).length===25,"cold25");
const cold=get("verified.json");eq(cold.proof_inputs,coldPins,"cold exact closure");eq(cold.complete_indices,ids,"cold domain");eq(cold.unknown_indices,[],"cold no unknown");eq(cold.base_x,B,"cold B");eq(cold.before_o6,D,"cold D");
ok(cold.format==="MAIN60-FOUR-QUIET-COLD-SUBSET-V1"&&cold.complete_exact_subset===true&&cold.all_four_literal_roots_complete===true&&cold.root_count===4&&cold.target_count===4,"cold scope/count");
for(const name of["fresh_every_actual_terminal","all_legal_X_children_checked","no_OWIN_shortcut","full_board_DRAW_only","runtime_restored"])ok(cold[name]===true,"cold "+name);
ok(cold.whole_main60_complete===false&&cold.new_opening_claimed===false,"cold limited scope");eq(cold.remaining_by_root,Object.fromEntries(ids.map(i=>[i,0])),"flat depths");
ok(cold.actual_terminal_occurrences===4&&cold.actual_callbacks===0&&cold.finite_nodes===0&&cold.max_reply_remaining===0,"cold counts/depth");
const transcript=ids.map(i=>enc([tasks.get(i).x7,union(D,[installed[i].reply]),installed[i].policy])).join("");
const digest=sha(bytes(transcript));ok(cold.terminal_signature_sha256===digest,"actual terminal digest");
eq(cold.pure_continuation_fixtures.map(p=>p.index),ids,"fixture roots");
cold.pure_continuation_fixtures.forEach((p,i)=>ok(p.reverse===Boolean(i%2)&&p.steps===56&&p.result==="DRAW"&&p.continued_checks===55&&integer(p.continued_after_O_wins)&&p.continued_after_O_wins>=0&&p.continued_after_O_wins<=55,"full-board pure fixture"));
loaded(cold.loaded_repository_python,coldPins);mem(get("verification_performance.json").performance);
eq(v.cold_checked_indices,ids,"export cold");ok(v.complete_exact_subset===true&&v.all_four_literal_roots_complete===true&&v.candidate_validation_error===null,"export subset");
eq(v.candidate_status,{present:true,complete_indices:ids,unknown_indices:[],complete_candidate:true,journal_matches:true,ready_for_cold:true,requested_stop:false,resume_complete:true,runtime_restored:true,error:null,native_query_starts:12},"export exact status");
ok(r.header.complete_exact_subset===true&&r.header.all_four_literal_roots_complete===true&&r.header.members===14,"header cold");
const run=get("run_result.json");ok(run.format==="MAIN60-FOUR-QUIET-RUN-V1"&&run.completed_bounded_run===true&&run.error===null&&run.complete_exact_subset===true&&run.all_four_literal_roots_complete===true&&run.whole_main60_complete===false,"run");
ok(run.candidate_only===true&&run.complete_source===false,"run scope");
eq(run.stages.map(s=>s.stage),["prepare","profile0","cold"],"exact stages");eq(run.child_caps,{prepare:660,profile:360,cold:660},"child caps");
ok(run.run_budget_seconds===2700&&run.native_query_budget===96&&run.profile_query_seconds===170&&run.rss_kib===245760,"run limits");
for(const st of run.stages){ok(st.returncode===0&&st.seconds>=0&&st.seconds<=st.timeout_seconds+20,"child bound");const diag=v.diagnostics[st.stage+".log"];eq(st.log,diag.full,"child log");eq(diag.tail,mp("diagnostics/"+st.stage+".log.tail"),"tail hash");ok(diag.full_in_artifact===true&&diag.truncated===false,"complete diagnostic");eq(diag.full,diag.tail,"entire child log");}
return {format:"MAIN60-FOUR-QUIET-STRICT-RECOVERY-V1",status:"PASS",source:{run:49037176327,job:150834697981,head:"77793006a9698dbc460dd60ff3b80d42b0f5f417",attempt:1},
 all_four_literal_roots_complete:true,whole_main60_complete:false,native_or_certificate_replay_performed:false,
 complete_indices:ids,replies:Object.fromEntries(ids.map(i=>[i,installed[i].reply])),actual_terminal_occurrences:4,max_reply_remaining:0,
 full_board_DRAW_fixture_records:4,terminal_signature_sha256:digest,closures:{static:44,search:46,cold:25},
 journal:{starts:12,DONE:24-starts.size,positives:4,UNKNOWN:8,profile:0},members:Object.fromEntries(keys.map(n=>[n,m[n].pin])),
 source_log:r.source_log,gzip:r.header.gzip,json:r.header.json,complete_envelopes:r.envelopes,identical_complete_envelopes:true,
 masks:{source:6732,with_transposes:13034},observed_rss_kib:{prepare:pre.memory.current_rss_kib,search:report.memory.current_rss_kib,cold:get("verification_performance.json").performance.current_rss_kib},
 scope:"Exact recovered four-root cold subset only; structural receipt/journal/digest authentication, with no repeated native or public certificate execution."};
}
