function runSharedEarly104ReceiverTests(indices,u,refs,fixtures,pack,gzip,decode,consume){
"use strict";
const clone=x=>u.parse(u.encoded(x)),names=["h7","virtual_x32","virtual_x34"];
function metadata(f){const members={};for(const[n,x]of Object.entries(f.data)){const b=u.bytes(u.encoded(x));members[n]={...u.rawMeta(b),base64:u.b64encode(b)};}for(const[n,x]of Object.entries(f.logs)){const b=u.bytes(x);members[n]={...u.rawMeta(b),base64:u.b64encode(b)};}return{all_member_hashes_checked:true,source_completion_accepted:false,source_binding:u.rawMeta(u.bytes(f.bindingRaw)),original_log:u.rawMeta(u.bytes("synthetic consumer-only metadata\n")),bundle:{format:"COMPANION-DISCOVERY-BUNDLE-V1",candidate_only:true,complete_source:false,ordinary_opening_complete:false,output:f.binding.output,source:f.data["source.json"],members,member_bytes:Object.values(members).reduce((n,p)=>n+p.bytes,0),skipped_files:f.skipped_files,all_children_stopped:f.data["driver_report.json"].processes.every(p=>p.all_children_stopped)}};}
function protocol(bundle){const raw=u.bytes(u.encoded(bundle)),z=gzip(raw),p=u.rawMeta(z),b64=u.b64encode(z),h={format:"COMPANION-DISCOVERY-LOG-V1",candidate_only:true,complete_source:false,gzip:p,raw:u.rawMeta(raw),members:Object.keys(bundle.members).length,member_bytes:bundle.member_bytes,skipped_files:bundle.skipped_files,chunk_characters:8192};return"COMPANION_DISCOVERY_BEGIN "+u.encoded(h).trimEnd()+"\n"+Array.from({length:Math.ceil(b64.length/8192)},(_,i)=>"COMPANION_DISCOVERY_CHUNK "+i+" "+b64.slice(i*8192,(i+1)*8192)+"\n").join("")+"COMPANION_DISCOVERY_END "+p.sha256+"\n";}
const catalog=[
"complete33-file compressed pipeline","fresh seeded33-file pipeline","empty33-file pipeline","failed source retains candidate diagnostics","missing frames retained diagnostically","first-pass final snapshot is diagnostics only","torn attempt journal retained diagnostically","stopped process cannot promote completion",
"wrong observed job","wrong observed attempt","wrong frozen binding input","stderr interleaving","missing envelope end","wrong chunk ordinal","duplicate envelope begin","oversized raw envelope before inflate","unsafe member path","corrupt member hash","noncanonical member base64",
"wrong raw input reference","source-validity promotion","wrong degree-two frame","altered selected mask","wrong unknown padding","selector token out of bounds","selector on actual prior X win","wrong forced reply","reserved mask covers variable cell","retained row lacks positive journal","false import origin","wrong actual witness board","wrong attempted family pair","wrong attempted actual board","per-pass query cap","positive count beyond committed boundary","import cursor beyond inputs","false selected coverage","wrong raw winning exclusion","missing literal direct child","OWIN in pure virtual book","incomplete book mislabeled complete","special90 inserted into direct book","finite depth claim","wrong assembled family count","normal missing frame metadata","normal missing process log","wrong process plan","changed support cap","mask exceeds25bits","normal torn attempt journal","torn positive journal diagnostic","stale pass1 report contradicts history","wrong attempted forced reply","binding already read premise","normal missing build receipt","undeclared output member","normal missing finalizer output"];
const results=[];
for(const index of indices){
 u.ok(Number.isInteger(index)&&index>=0&&index<catalog.length,"Test index");
 let f=clone(fixtures[index===1?"seeded":index===2?"empty":"complete"]),r=refs,binding=f.bindingRaw,observed=f.observed,expected="reject",transport=index<=2||index>=8&&index<=18||index===53,custom=null,logMutation=null;
 if(index<=2)expected="clean";
 if(index===3){observed.conclusion="failure";expected="diagnostic";}
 if(index===4){for(const k of Object.keys(f.data))if(k.includes("/")||k==="route_candidates.json"||k==="build.json")delete f.data[k];f.logs={};f.data["driver_report.json"].processes=[];f.data["driver_report.json"].error="synthetic early failure";observed.conclusion="failure";expected="diagnostic";}
 if(index===5){f.data["h7/report.json"].pass=1;f.logs["h7/attempts.jsonl"]=f.logs["h7/attempts.jsonl"].split("\n").filter(Boolean).map(s=>{const a=u.parse(s);a.pass=1;return u.encoded(a);}).join("");expected="diagnostic";}
 if(index===6||index===50){observed.conclusion="failure";const k=index===6?"h7/attempts.jsonl":"h7/positive.jsonl";f.logs[k]=f.logs[k].trimEnd();expected="diagnostic";}
 if(index===7){f.data["driver_report.json"].processes[4].returncode=-15;f.data["driver_report.json"].processes[4].stop_reason="time_cap";expected="diagnostic";}
 if(index===8)observed.job_id++;
 if(index===9)observed.run_attempt++;
 if(index===10){const b=u.parse(binding);b.inputs.sha256="a".repeat(64);binding=u.encoded(b);}
 if(index===11)logMutation=s=>s.replace("COMPANION_DISCOVERY_CHUNK 1 ","Traceback synthetic\nCOMPANION_DISCOVERY_CHUNK 1 ");
 if(index===12)logMutation=s=>s.slice(0,s.lastIndexOf("COMPANION_DISCOVERY_END"));
 if(index===13)logMutation=s=>s.replace("COMPANION_DISCOVERY_CHUNK 0 ","COMPANION_DISCOVERY_CHUNK 1 ");
 if(index===14)logMutation=s=>s.split("\n")[0]+"\n"+s;
 if(index===15)logMutation=s=>{const lines=s.split("\n"),h=u.parse(lines[0].slice(26));h.raw.bytes=25*1048576;lines[0]="COMPANION_DISCOVERY_BEGIN "+u.encoded(h).trimEnd();return lines.join("\n");};
 if(index===16)f.logs["../escape.log"]="x";
 if(index===17)custom=b=>{b.members["prepare-1.log"].sha256="b".repeat(64);return b;};
 if(index===18)custom=b=>{b.members["prepare-1.log"]={...u.rawMeta(u.bytes("x")),base64:"eB=="};b.member_bytes++;return b;};
 if(index===19)r={...refs,seeds:refs.seeds+" "};
 if(index===20)f.data["h7/candidates.json"].complete_source=true;
 if(index===21)f.data["h7/candidates.json"].frame.degree=1;
 if(index===22)f.data["h7/candidates.json"].target_selection.set_bits--;
 if(index===23){const b=f.data["h7/candidates.json"].unknown_bitset;b.base64=u.b64encode(new Uint8Array(b.bytes).fill(255));}
 if(index===24)f.data["h7/candidates.json"].proposal_selector[0]=99999;
 if(index===25){const t=f.data["h7/candidates.json"],vs=t.frame.variables,[a,b]=[vs.indexOf(30),vs.indexOf(90)].sort((a,b)=>a-b);t.proposal_selector[a+b*(b-1)/2]=1;}
 if(index===26){const t=f.data["h7/candidates.json"],vs=t.frame.variables,[a,b]=[vs.indexOf(45),vs.indexOf(95)].sort((a,b)=>a-b);t.proposal_selector[a+b*(b-1)/2]=1;}
 if(index===27)f.data["h7/candidates.json"].supports[0][2][0]|=1<<2;
 if(index===28)f.logs["h7/positive.jsonl"]="";
 if(index===29||index===30){const a=f.logs["h7/positive.jsonl"].split("\n").filter(Boolean).map(s=>u.parse(s));if(index===29)a[0].origin={kind:"current_frame_proposal",index:0};else a[0].witness_x=a[0].witness_x.slice(1);f.logs["h7/positive.jsonl"]=a.map(u.encoded).join("");}
 if(index===31||index===32||index===52){const a=f.logs["h7/attempts.jsonl"].split("\n").filter(Boolean).map(s=>u.parse(s));if(index===31)a[0].family_values=a[0].family_values.slice(1);if(index===32)a[0].x=a[0].x.slice(1);if(index===52){const v=a.find(x=>x.x.includes(45)&&x.x.includes(95));u.ok(v,"Forced fixture event");v.reply=2;}f.logs["h7/attempts.jsonl"]=a.map(u.encoded).join("");}
 if(index===33)f.data["h7/report.json"].queries_this_pass=513;
 if(index===34)f.data["h7/report.json"].positive_queries_this_pass=8;
 if(index===35)f.data["h7/state.json"].import_cursor=109;
 if(index===36)f.data["h7/report.json"].candidate_covered_targets--;
 if(index===37)f.data["h7/candidates.json"].domain_coverage.required++;
 if(index===38)delete f.data["route_candidates.json"].families[0].direct_partial_book.book["3"];
 if(index===39)f.data["route_candidates.json"].families[0].pure_virtual_books.virtual_x32.book["3"]=["OWIN",30];
 if(index===40)f.data["route_candidates.json"].families[0].pure_virtual_books.virtual_x32.unknown.push(3);
 if(index===41)f.data["route_candidates.json"].families[0].direct_partial_book.book["90"]=[30,[0,[0,0,0,0,0]]];
 if(index===42)f.data["route_candidates.json"].maximum_handoff_round_claimed=2;
 if(index===43)f.data["route_candidates.json"].family_candidate_covered--;
 if(index===44)delete f.data["h7/state.json"];
 if(index===45)delete f.logs["h7-2.log"];
 if(index===46)f.data["driver_report.json"].plan[1][0]="virtual_x32";
 if(index===47)f.data["h7/report.json"].support_cap=1133;
 if(index===48)f.data["h7/candidates.json"].supports[0][2][0]=33554432;
 if(index===49)f.logs["h7/attempts.jsonl"]=f.logs["h7/attempts.jsonl"].trimEnd();
 if(index===51)f.data["h7/report.json"].pass=1;
 if(index===53){const b=u.parse(binding);b.original_outputs_read=true;binding=u.encoded(b);}
 if(index===54)delete f.data["build.json"];
 if(index===55)f.logs["extra.log"]="";
 if(index===56)delete f.data["route_candidates.json"];
 let result,error=null,accepted=false;
 try{
  let d;
  if(transport){let log=custom?protocol(custom(metadata(f).bundle)):pack(f,u,gzip).log;if(logMutation)log=logMutation(log);d=decode(log,u,observed,binding);}
  else d=metadata(f);
  result=consume(d,observed,r,u);accepted=true;
 }catch(e){error=String(e.message||e);}
 if(expected==="reject")u.ok(!accepted,"Expected rejection "+index);
 else{
  u.ok(accepted,"Expected acceptance "+index+": "+error);
  u.ok(result.status===(expected==="clean"?"RECOVERED_CANDIDATES_ONLY":"RECOVERED_DIAGNOSTICS_ONLY"),"Status "+index);
  u.ok(result.complete_source===false&&result.matching_coverage_adopted_as_source_validity===false&&result.all_local_games_freshly_replayed_by_consumer===false&&result.journal_admissions_reexecuted_by_consumer===false,"No validity adoption "+index);
  if(expected==="diagnostic")u.ok(result.complete_candidate_families===0,"Diagnostic never credits family completion");
  if(index===0)u.ok(result.shared_candidate_covered===11682&&result.family_candidate_covered===14520&&result.complete_candidate_families===44&&result.files===33,"Complete census");
  if(index===1)u.ok(result.shared_candidate_covered===6933&&result.shared_unknown===4749,"Seeded fresh matching census");
  if(index===2||index===4)u.ok(result.shared_unknown===11682&&result.family_unknown===14520,"Empty census");
  if(index===5)u.ok(result.all_final_frame_snapshots_from_second_pass===false&&result.all_managed_processes_normal===true,"Stale snapshot diagnostics");
  if(index===6||index===50)u.ok(result.all_present_journals_structurally_checked===false,"Torn journal labeled");
 }
 results.push({index,name:catalog[index],scope:transport?"compressed_transport_and_metadata":"consumer_metadata",expectation:expected,passed:true,rejection:error,...(accepted?{status:result.status,shared_covered:result.shared_candidate_covered,credited_complete_families:result.complete_candidate_families}:{})});
}
return{format:"EARLY104-SHARED44-RECEIVER-SYNTHETIC-CASES-V1",synthetic_only:true,production_execution:false,original_outputs_read:false,case_count:results.length,passed:results.length,results};
}