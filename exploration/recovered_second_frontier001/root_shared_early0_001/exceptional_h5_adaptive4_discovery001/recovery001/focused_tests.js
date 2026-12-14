function runExceptionalAdaptive4Focused(indices,u,refs,fixtures,pack,gzip,decode,consume){
"use strict";
const clone=x=>u.parse(u.encoded(x)),A="exceptional30",B="exceptional91",NAMES=[A,B];
function metadata(f){const members={};for(const[n,x]of Object.entries(f.data)){const b=u.bytes(u.encoded(x));members[n]={...u.rawMeta(b),base64:u.b64encode(b)};}for(const[n,x]of Object.entries(f.logs)){const b=u.bytes(x);members[n]={...u.rawMeta(b),base64:u.b64encode(b)};}return{all_member_hashes_checked:true,source_completion_accepted:false,source_binding:u.rawMeta(u.bytes(f.bindingRaw)),original_log:u.rawMeta(u.bytes("synthetic consumer-only metadata\n")),bundle:{format:"COMPANION-DISCOVERY-BUNDLE-V1",candidate_only:true,complete_source:false,ordinary_opening_complete:false,output:f.binding.output,source:f.data["source.json"],members,member_bytes:Object.values(members).reduce((n,p)=>n+p.bytes,0),skipped_files:f.skipped_files,all_children_stopped:f.data["driver_report.json"].processes.every(p=>p.all_children_stopped)}};}
function protocol(bundle){const raw=u.bytes(u.encoded(bundle)),z=gzip(raw),p=u.rawMeta(z),b64=u.b64encode(z),h={format:"COMPANION-DISCOVERY-LOG-V1",candidate_only:true,complete_source:false,gzip:p,raw:u.rawMeta(raw),members:Object.keys(bundle.members).length,member_bytes:bundle.member_bytes,skipped_files:bundle.skipped_files,chunk_characters:8192};return"COMPANION_DISCOVERY_BEGIN "+u.encoded(h).trimEnd()+"\n"+Array.from({length:Math.ceil(b64.length/8192)},(_,i)=>"COMPANION_DISCOVERY_CHUNK "+i+" "+b64.slice(i*8192,(i+1)*8192)+"\n").join("")+"COMPANION_DISCOVERY_END "+p.sha256+"\n";}
const catalog=[
"complete24-file compressed pipeline","fresh seeded24-file pipeline","empty24-file pipeline","failed source retains diagnostics","absent frames retained diagnostically","first-pass final snapshot is diagnostic","torn attempt journal retained diagnostically","stopped process cannot promote completion",
"wrong observed job","wrong frozen input binding","stderr interleaving","corrupt rehashed member","raw cap before inflate","wrong raw seed reference","source promotion in current table","degree-one frame changed","degree-two frame changed","altered selected mask","unknown padding","selector out of bounds","selector names occupied O reply","reserved mask includes actual variable","retained row unjournaled","false import origin","wrong actual witness","wrong queried family","native query outside selected domain","query count cap","positive commit boundary","import cursor beyond inputs","false import_complete","false selected coverage","wrong raw win census","missing literal callback","terminal shortcut in pure entry","extra occupied callback","452 callbacks collapsed to449","449 boards inflated to452","false actual-free-cell rank","old113 alternative merged","deeper6327 alternative merged","wrong historical O5","shared child projection changed","normal frame metadata missing","normal phase log missing","wrong six-phase plan","wrong row bound","mask exceeds25bits","normal torn attempt journal","torn positive journal diagnostic","stale report contradicts current history","normal build receipt missing","undeclared output member","normal finalizer output missing","unfinished imports remain clean partial","budget stop remains clean partial","unreaped process is diagnostic","more than512 committed queries in pass","changed import order digest","wrong literal book ID","concrete controller promotion","row retargeted to wrong O frame","wrong target input pin","changed frame deadline","wrong hint roster count","empty book promoted complete","unknown bit outside selected scope","optional journals absent with zero rows"
];
const results=[];
for(const index of indices){
 u.ok(Number.isInteger(index)&&index>=0&&index<catalog.length,"Test index");
 const mode=index===1||index===55?"seeded":index===2||index===54||index===65||index===67?"empty":"complete";
 let f=clone(fixtures[mode]),r=refs,binding=f.bindingRaw,observed=f.observed,expected=index<=2||[54,55,67].includes(index)?"clean":"reject",transport=index<=2||index>=8&&index<=12,custom=null,logMutation=null;
 const before=u.encoded({f,r,binding,observed}),table=n=>f.data[n+"/candidates.json"],report=n=>f.data[n+"/report.json"],route=()=>f.data["route_candidates.json"],changeJournal=(name,fn)=>{const rows=f.logs[name].split("\n").filter(Boolean).map(s=>u.parse(s));fn(rows);f.logs[name]=rows.map(u.encoded).join("");};
 if(index===3){observed.conclusion="failure";expected="diagnostic";}
 if(index===4){for(const k of Object.keys(f.data))if(k.includes("/")||k==="route_candidates.json"||k==="build.json")delete f.data[k];f.logs={};f.data["driver_report.json"].processes=[];f.data["driver_report.json"].error="synthetic early failure";observed.conclusion="failure";expected="diagnostic";}
 if(index===5){report(A).pass=1;changeJournal(A+"/attempts.jsonl",a=>a.forEach(x=>x.pass=1));expected="diagnostic";}
 if(index===6||index===49){observed.conclusion="failure";const k=A+(index===6?"/attempts.jsonl":"/positive.jsonl");f.logs[k]=f.logs[k].trimEnd();expected="diagnostic";}
 if(index===7){f.data["driver_report.json"].processes[3].returncode=-15;f.data["driver_report.json"].processes[3].stop_reason="time_cap";expected="diagnostic";}
 if(index===8)observed.job_id++;
 if(index===9){const b=u.parse(binding);b.inputs.sha256="a".repeat(64);binding=u.encoded(b);}
 if(index===10)logMutation=s=>s.replace("COMPANION_DISCOVERY_CHUNK 1 ","Traceback synthetic\nCOMPANION_DISCOVERY_CHUNK 1 ");
 if(index===11)custom=b=>{b.members["prepare-1.log"].sha256="b".repeat(64);return b;};
 if(index===12)logMutation=s=>{const lines=s.split("\n"),prefix="COMPANION_DISCOVERY_BEGIN ",h=u.parse(lines[0].slice(prefix.length));h.raw.bytes=25*1048576;lines[0]=prefix+u.encoded(h).trimEnd();return lines.join("\n");};
 if(index===13)r={...refs,seeds:refs.seeds+" "};
 if(index===14)table(A).complete_source=true;
 if(index===15)table(A).frame.degree=2;
 if(index===16)table(B).frame.degree=1;
 if(index===17)table(B).target_selection.set_bits--;
 if(index===18){const b=table(A).unknown_bitset;b.base64=u.b64encode(new Uint8Array(b.bytes).fill(255));}
 if(index===19)table(A).proposal_selector[0]=99999;
 if(index===20){const t=table(A),i=t.frame.variables.indexOf(2),token=t.supports.findIndex(row=>row[0].includes(2))+1;u.ok(i>=0&&token>0,"Occupied-reply fixture");t.proposal_selector[i]=token;}
 if(index===21)table(A).supports[0][2][0]|=1<<2;
 if(index===22)f.logs[A+"/positive.jsonl"]="";
 if(index===23||index===24)changeJournal(A+"/positive.jsonl",a=>{if(index===23)a[0].origin={kind:"current_frame_proposal",index:0};else a[0].witness_x=a[0].witness_x.slice(1);});
 if(index===25)changeJournal(A+"/attempts.jsonl",a=>a[0].family_values=[]);
 if(index===26)changeJournal(B+"/attempts.jsonl",a=>{a[0].index=0;a[0].x=[...table(B).frame.base_x,...table(B).frame.variables.slice(0,2)].sort((a,b)=>a-b);a[0].family_values=[];});
 if(index===27)report(A).queries_this_pass=513;
 if(index===28)report(A).positive_queries_this_pass=report(A).queries_this_pass+1;
 if(index===29)f.data[A+"/state.json"].import_cursor=4;
 if(index===30)report(A).import_complete=false;
 if(index===31)report(A).candidate_covered_targets--;
 if(index===32)table(A).domain_coverage.required--;
 if(index===33)delete route().books[0].book[Object.keys(route().books[0].book)[0]];
 if(index===34)route().books[1].book[Object.keys(route().books[1].book)[0]]=["OWIN",34];
 if(index===35)route().books[0].book["30"]=[2,[0,[0,0,0,0,0]]];
 if(index===36)route().book_bindings=449;
 if(index===37)route().shared_target_count=452;
 if(index===38)route().start_free_cells=111;
 if(index===39)route().prior_forced_children_separate=false;
 if(index===40)route().deeper6327_alternative_separate=false;
 if(index===41)route().books[0].O5=30;
 if(index===42){const entry=route().books[1].book["34"];u.ok(entry,"Overlap callback fixture");entry[0]=entry[0]===2?3:2;}
 if(index===43)delete f.data[A+"/state.json"];
 if(index===44)delete f.logs[A+"-2.log"];
 if(index===45)f.data["driver_report.json"].plan[1][0]=B;
 if(index===46)report(A).support_cap=1028;
 if(index===47)table(A).supports[0][2][0]=33554432;
 if(index===48)f.logs[A+"/attempts.jsonl"]=f.logs[A+"/attempts.jsonl"].trimEnd();
 if(index===50)report(A).pass=1;
 if(index===51)delete f.data["build.json"];
 if(index===52)f.logs["extra.log"]="";
 if(index===53)delete f.data["route_candidates.json"];
 if(index===54)for(const name of NAMES){f.data[name+"/state.json"].import_cursor=0;report(name).import_cursor=0;report(name).import_complete=false;}
 if(index===55)for(const name of NAMES)report(name).budget_stopped=true;
 if(index===56){f.data["driver_report.json"].processes[3].all_children_stopped=false;expected="diagnostic";}
 if(index===57)changeJournal(A+"/attempts.jsonl",a=>{const first=clone(a[0]);while(a.length<513)a.push(clone(first));});
 if(index===58)f.data[A+"/inputs.json"].import_pool_sha256="a".repeat(64);
 if(index===59)route().books[0].id="H5_30_X6_90";
 if(index===60)route().complete_local_H6_controller=true;
 if(index===61)table(A).supports[0][0]=table(A).supports[0][0].map(p=>p===90?30:p).sort((a,b)=>a-b);
 if(index===62)table(A).target_file.sha256="a".repeat(64);
 if(index===63)report(A).frame_deadline_seconds=171;
 if(index===64)report(A).global_local_mask_count=1223;
 if(index===65){route().books[0].all113_selected_leaves_have_candidates=true;route().complete_book_ids=[route().books[0].id];}
 if(index===66){const b=table(B).unknown_bitset,x=new Uint8Array(b.bytes);x[0]=1;b.base64=u.b64encode(x);b.sha256=u.sha(x);b.set_bits=1;}
 if(index===67)for(const name of NAMES)for(const k of["positive.jsonl","attempts.jsonl","public_check_unknown.jsonl"])delete f.logs[name+"/"+k];
 if(index>2&&!custom&&!logMutation)u.ok(before!==u.encoded({f,r,binding,observed}),"Non-no-op mutation "+index);
 let result,error=null,accepted=false;
 try{let d;if(transport){let log=custom?protocol(custom(metadata(f).bundle)):pack(f,u,gzip).log;if(logMutation){const original=log;log=logMutation(log);u.ok(log!==original,"Non-no-op transport mutation");}d=decode(log,u,observed,binding);}else d=metadata(f);result=consume(d,observed,r,u);accepted=true;}catch(e){error=String(e.message||e);}
 if(expected==="reject")u.ok(!accepted,"Expected rejection "+index);
 else{
  u.ok(accepted,"Expected acceptance "+index+": "+error);u.ok(result.status===(expected==="clean"?"RECOVERED_CANDIDATES_ONLY":"RECOVERED_DIAGNOSTICS_ONLY"),"Status "+index);
  u.ok(result.complete_source===false&&result.matching_coverage_adopted_as_source_validity===false&&result.all_local_games_freshly_replayed_by_consumer===false&&result.journal_admissions_reexecuted_by_consumer===false,"No validity adoption "+index);
  if(expected==="diagnostic")u.ok(result.complete_candidate_books===0,"Diagnostic never credits book completion");
  if(index===0)u.ok(result.shared_candidate_covered===449&&result.callback_candidate_covered===452&&result.complete_candidate_books===4&&result.files===24,"Complete449/452 census");
  if(index===1||index===55)u.ok(result.shared_candidate_covered===147&&result.shared_unknown===302&&result.callback_candidate_covered===149&&result.callback_unknown===303&&result.retained_support_rows===14,"Fresh14-row seed census");
  if([2,4,54,67].includes(index))u.ok(result.shared_unknown===449&&result.callback_unknown===452,"Empty449/452 census");
  if(index===5)u.ok(result.all_final_frame_snapshots_from_second_pass===false&&result.all_managed_processes_normal===true,"Stale snapshot diagnostic");
  if(index===6||index===49)u.ok(result.all_present_journals_structurally_checked===false,"Torn journal labeled");
 }
 results.push({index,name:catalog[index],scope:transport?"compressed_transport_and_metadata":"consumer_metadata",expectation:expected,passed:true,rejection:error,...(accepted?{status:result.status,shared_covered:result.shared_candidate_covered,callbacks_covered:result.callback_candidate_covered,credited_complete_books:result.complete_candidate_books}:{})});
}
return{format:"EXCEPTIONAL-H5-ADAPTIVE4-RECEIVER-FOCUSED-CASES-V1",synthetic_only:true,production_execution:false,original_outputs_read:false,catalog_count:catalog.length,case_count:results.length,passed:results.length,results};
}
