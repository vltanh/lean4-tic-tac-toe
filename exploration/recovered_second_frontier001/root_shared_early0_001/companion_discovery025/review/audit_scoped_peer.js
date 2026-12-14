function auditDiscovery025ScopedPeer(u,git,refs){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),ledger=u.parse(refs.ledger);
const pairs=[["worker024","worker025"],["driver024","driver025"],["workflow024","workflow025"]],ports=[];
u.ok(ledger.baseline_producer==="1b03f6fce5012b4b9ec0241c58c97a05c39a5e54","Exact024 baseline");
for(let i=0;i<3;i++){const [before,after]=pairs[i],f=ledger.files[i];eq(pin(refs[before]),{git_blob:f.old.git_blob,...u.pin(f.old)},"Old full pin");eq(pin(refs[after]),{git_blob:f.new.git_blob,...u.pin(f.new)},"New full pin");let raw=refs[before];for(const e of f.edits){u.ok(raw.split(e.from).length-1===e.count,"Exact literal multiplicity");raw=raw.split(e.from).join(e.to);}u.ok(raw===refs[after],"Exact full-file reconstruction");ports.push({file:after,groups:f.edits.length,replacements:f.edits.reduce((n,e)=>n+e.count,0),pin:pin(raw)});}
eq(ports.map(p=>[p.groups,p.replacements]),[[39,44],[1,1],[1,9]],"39/44 worker plus namespace-only launcher");
function block(raw,start,end){const a=raw.indexOf(start),b=raw.indexOf(end,a);u.ok(a>=0&&b>a,"Exact source section");return raw.slice(a,b);}
const scopes=[["public_timer","class PublicCheckUnknown","def main(a):"],["fresh_admission","    def admit(name, row","    with ExitStack()"],["search_and_process_context","    with ExitStack()","    assert r.runtime.state()"]],unchanged={};
for(const[name,start,end]of scopes){const old=block(refs.worker024,start,end),now=block(refs.worker025,start,end);u.ok(old===now,"Unchanged "+name);unchanged[name]=pin(now);}
const targets=u.parse(refs.targets),hints=u.parse(refs.hints),schedule=u.parse(refs.schedule),audit=u.parse(refs.author_audit);
u.ok(targets.target_count===204&&targets.regular_query_count===104&&targets.hard_pair_count===100,"204/104/100 scope");
u.ok(targets.accepted_primary_positions===60191&&targets.unaccepted_prior_candidate_positions===0&&targets.current_Coverage_prior_imports===0,"Accepted metadata separate from zero imported coverage");
u.ok(hints.masks.length===1934&&new Set(hints.masks).size===1934&&hints.masks.every(n=>Number.isInteger(n)&&n>=0&&n<33554432),"1934 bounded untrusted masks");
u.ok(u.bytes(refs.hints).length===18664&&u.bytes(refs.hints).length<=32768&&hints.hints_only===true&&hints.native_or_public_validity_inherited===false,"Hint cap and no validity import");
const attempts=schedule.entries.reduce((n,e)=>n+e.completed_attempts,0),distinct=schedule.entries.reduce((n,e)=>n+e.tried_replies.length,0),repeat=schedule.entries.reduce((n,e)=>n+e.repeated_attempts,0);
eq([schedule.entries.length,attempts,distinct,repeat],[104,1478,1086,392],"Attempt and distinct histories remain separate");
u.ok(schedule.entries.every(e=>e.repeated_attempts===e.completed_attempts-e.tried_replies.length&&e.growth8_endpoint_debt.length===0),"Exact repeated-attempt/debt accounting");
u.ok(audit.maximum_rows===2052&&audit.imports===0&&audit.queries_per_pass===512&&audit.passes===2&&audit.hard_queries_per_pass===0&&audit.current_journal_limit===1024,"Unchanged current-run limits");
eq(audit.finder_seeds_by_pass,[8360,9171],"Fresh Finder seeds");
u.ok(audit.original024_journal_records_replayed===733&&audit.public_timer_atomic_admission_and_search_loop_unchanged===true&&audit.source_validity_inherited===false,"Exact author audit boundary");
return{format:"DISCOVERY025-SCOPED-PEER-REPLAY-V1",status:"PASS",ports,unchanged_sections:unchanged,targets:204,regular_query_targets:104,hard_holdout:100,hints:1934,hint_bytes:18664,hint_cap:32768,historical_attempts:attempts,historical_distinct_replies:distinct,historical_repeated_attempts:repeat,imports:0,queries_per_pass:512,passes:2,maximum_current_rows:2052,current_journal_limit:1024,source_outputs_read:false,Python_or_native_execution:false};
}