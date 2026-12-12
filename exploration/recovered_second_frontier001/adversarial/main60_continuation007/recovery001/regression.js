// Pure-V8 recovery-parser regression only; no source, coverage or certificate replay.
// eval(source) returns regression(makeConsumer, codec, gitSha1, exact007AuthorityRaw).
(function regression(makeConsumer,codec,gitSha1,authorityRaw) {
"use strict";
const c=makeConsumer(codec,gitSha1),spec=c.strictJson(authorityRaw),K=c.constants;
const canonical=x=>Array.isArray(x)?x.map(canonical):x!==null&&typeof x==="object"?Object.fromEntries(Object.keys(x).sort().map(k=>[k,canonical(x[k])])):x;
const text=x=>JSON.stringify(canonical(x))+"\n",pin=raw=>({bytes:codec.utf8Bytes(raw).length,sha256:codec.sha256Bytes(codec.utf8Bytes(raw))});
const part=x=>({bytes:x.bytes,sha256:x.sha256}),clone=x=>JSON.parse(JSON.stringify(x));
const out=K.prefix+"/runs/actions-"+K.run.run+"-"+K.run.attempt;
const expected={...K.run,authorityRaw,requireSuccessful:true,expectedCompleteEnvelopes:2,requireIdentical:true};
const fixed={...Object.fromEntries(Object.entries(spec.files).map(([n,p])=>[n,part(p)])),[K.prefix+"/authority.json"]:part(K.authority)};
const frame={base_x:[0,1,120],before_o6:[4,31,33,60,62,91],variables:Array.from({length:125},(_,i)=>i).filter(i=>![0,1,120,4,31,33,60,62,91].includes(i)),degree:4,raw_positions:7160245,nonwinning_positions:7160234,quiet_positions:7154957,single_four_positions:5223,X_win_positions:11,quiet_fork_positions:54};
const dummy=n=>({bytes:n,sha256:"0".repeat(64)});
function fixture() {
 const files={},add=(name,value)=>{const raw=typeof value==="string"?value:text(value);files[name]={...pin(raw),encoding:"base64",content:c.b64encode(codec.utf8Bytes(raw))};return part(files[name]);};
 const copies=Object.fromEntries(Object.entries(spec.runtime_copies).map(([n,s])=>[out+"/runtime/"+n,part(spec.files[s])]));
 copies[out+"/runtime/copied_inputs.json"]=pin(text({format:"MAIN60-CONTINUATION007-PRIVATE-COPIES-V1",candidate_only:true,complete_source:false,mapping:spec.runtime_copies,source_inputs:fixed,old_runtime_or_lease_reused:false}));
 const p=spec.prior_006,prior={run_id:p.run_id,head:p.head,reports:Object.fromEntries(["authority","preparation","seed","union","zero","worker_inputs","result"].map(k=>[k,part(spec.files[p[k]])])),source_originals:31921,new_actual_originals:361,new_attempt_occurrences:384,final_originals:32282,final_covered:7090261,final_retained_originals:32087,max_reported_completed_round_rss_kib:211316,rss_ceiling_kib:245760,elapsed_driver_seconds:154.54292621900004,old_runtime_or_selector_or_lease_reused:false};
 const prep={format:"MAIN60-CONTINUATION007-PREPARATION-V1",candidate_only:true,complete_source:false,inputs:fixed,copies,operational_premise:{receipt:part(spec.files[spec.operational_receipt]),historical_runtime_equivalence:true,historical_smoke_originals:31,no_historical_generated_path_or_lease_reused:true},prior_candidate_run:prior};
 const prepPin=add("preparation.json",prep),prepared={...fixed,[out+"/preparation.json"]:prepPin,...copies};
 const seed={format:"MAIN60-CONTINUATION007-SEED-V1",candidate_only:true,complete_source:false,inputs:prepared,original_records:32282,duplicate_originals:0,positive_prefix:K.seed_positive,positive_checkpoints:spec.positive_checkpoints,attempt_records:29435,attempt_prefix:K.seed_attempts,raw_attempt_bytes:12356000,raw_attempt_sha256:"fb03d10f3de817643fcc703d4d0b69c5b033cf3c4a6e3e018f6ee4d602edd9a1",attempt_checkpoints:spec.attempt_checkpoints,attempt_target_count:28358,attempt_counts_sha256:"2905e1bac47deee51a8a30da25c65ba2fc41faa0bdefff0035bee76b747c09d6",attempts_are_scheduling_only:true,compact_hints_preserve_all_occurrences:true,worker_lease_or_selector_seeded:false,union_coverage_claim:false};
 const seedPin=add("seed.json",seed),gaps={"0":66665,"1":11,"2":3299,"3":9};
 const union={format:"MAIN60-CONTINUATION007-FRESH-UNION-V1",candidate_only:true,complete_source:false,inputs:prepared,seed:seedPin,input_originals:32282,smoke_prefix:spec.expected_smoke_prefix,previous_union_prefix:spec.expected_prior_union,covered:7090261,retained_originals:32087,remaining_by_flag:gaps,statistics:{probes:32282},before_clear:{current_rss_kib:210000},after_clear:{current_rss_kib:203000},final_rss:{current_rss_kib:210000},rss_ceiling_kib:245760,runtime_restored:true,no_old_selector_or_source_validity_premise:true,files:{"selector.bin":dummy(28640980),"flags.bin":dummy(7160245),"retained.json":dummy(100)},loaded_repository_files:[]};
 const unionPin=add("union/report.json",union),leasePin=add("work/inputs.json",{format:"SHARED-EARLY0-MAIN60-DISCOVERY-INPUTS-V1",frame,inputs:{[out+"/runtime/domains.py"]:copies[out+"/runtime/domains.py"]}});
 add("zero_query.json",{format:"MAIN60-CONTINUATION007-ZERO-QUERY-PASS-V1",candidate_only:true,complete_source:false,inputs:prepared,union_report:unionPin,worker_lease:leasePin,covered:7090261,retained_originals:32087,all_selector_flags_and_rows_equal:true,original_seed_unchanged:true,snapshot:out+"/work/snapshots/pass001",snapshot_manifest:dummy(100)});
 add("run_plan.json",{format:"MAIN60-CONTINUATION007-RUN-PLAN-V1",candidate_only:true,complete_source:false,inputs:prepared,seed:seedPin,limits:spec.limits,profile:spec.profile});
 const rounds=spec.profile.seeds.map((s,i)=>({round:i+1,covered:7090261,retained_originals:32087,remaining_by_flag:gaps,queries:0,positive_queries:0,rss:210000,parameters:{seed:s,axes:spec.profile.axes,growth:0,options:256,local_calls:300000,per_query:1,search_budget_seconds:170,reconstruction_budget_seconds:600}}));
 add("run_result.json",{format:"MAIN60-CONTINUATION007-RUN-RESULT-V1",candidate_only:true,complete_source:false,rounds_requested:3,rounds_passed:3,rounds,profile:spec.profile,error:null});
 add("progress.json",{rounds});
 const report={candidate_only:true,complete_source:false,current_rss_kib:210000,covered:7090261,retained_originals:32087,remaining_by_flag:gaps},rp=add("latest/report.json",report);
 const mp=add("latest/manifest.json",{candidate_only:true,complete_source:false,files:{"table.json":dummy(100),"table.coverage":dummy(28640980),"classification.bin":dummy(7160245),"report.json":rp}});
 const snapshot=out+"/work/snapshots/pass004";add("work/latest.json",{snapshot,manifest:mp});add("new_positive.jsonl","");add("new_attempts.jsonl","");
 return {format:"MAIN60-CONTINUATION007-EXPORT-V1",candidate_only:true,complete_source:false,source_run:String(K.run.run),source_head:K.run.head,inputs:fixed,files,diagnostics:{"positive.jsonl":{full:K.seed_positive,seed:K.seed_positive,new_bytes:0,complete_new_records:0,partial_final_bytes:0},"attempts.jsonl":{full:K.seed_attempts,seed:K.seed_attempts,new_bytes:0,complete_new_records:0,partial_final_bytes:0}},fresh_union_available:true,fresh_union:Object.fromEntries(["input_originals","covered","retained_originals","remaining_by_flag","smoke_prefix"].map(k=>[k,union[k]])),latest_candidate_snapshot:{snapshot,manifest:mp,covered:report.covered,retained_originals:report.retained_originals,remaining_by_flag:gaps},source_or_opening_completion_claim:false};
}
function gzip(raw) {
 const a=codec.utf8Bytes(raw),blocks=Math.max(1,Math.ceil(a.length/65535)),b=new Uint8Array(10+blocks*5+a.length+8);b.set([31,139,8,0,0,0,0,0,0,255]);
 let p=10,o=0;
 for(let n=0;n<blocks;n++){const len=Math.min(65535,a.length-o);b[p++]=n===blocks-1?1:0;b[p++]=len&255;b[p++]=len>>>8;b[p++]=(~len)&255;b[p++]=((~len)>>>8)&255;b.set(a.slice(o,o+len),p);p+=len;o+=len;}
 let crc=0xffffffff;for(const x of a){crc^=x;for(let j=0;j<8;j++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
 for(const v of [crc,a.length>>>0])for(let j=0;j<4;j++)b[p++]=(v>>>(8*j))&255;
 return b;
}
function envelope(v) {
 const raw=text(v),packed=gzip(raw),header={json:pin(raw),gzip:{bytes:packed.length,sha256:codec.sha256Bytes(packed)},members:Object.keys(v.files).length,candidate_only:true,complete_source:false},base64=c.b64encode(packed);
 return "MAIN60_CONTINUATION007_BEGIN "+text(header).trim()+"\n"+base64.match(/.{1,4096}/g).join("\n")+"\nMAIN60_CONTINUATION007_END\n";
}
function setJson(v,name,fn) {const j=c.strictJson(c.utf8(c.b64decode(v.files[name].content,4<<20)));fn(j);const raw=text(j);v.files[name]={...pin(raw),encoding:"base64",content:c.b64encode(codec.utf8Bytes(raw))};}
const base=fixture(),one=envelope(base),accepted=c.decode(one+one,expected),negative=[];
if(accepted.complete_envelopes!==2||!accepted.envelope_comparisons[0].identical_json||accepted.summary.seed_originals!==32282||accepted.summary.prepared_inputs!==77||accepted.summary.measured_search_gain!==0)throw Error("positive fixture");
function reject(name,fn){let fail=false;try{fn();}catch(_){fail=true;}if(!fail)throw Error("accepted mutation "+name);negative.push(name);}
function changed(name,edit){reject(name,()=>{const x=clone(base);edit(x);c.decode(envelope(x)+envelope(x),expected);});}
const torn=one.slice(0,one.indexOf("\n")+1)+"QUJD\n";
const partial=c.decode(torn+one,{...expected,expectedCompleteEnvelopes:1});
if(partial.incomplete_envelopes.length!==1)throw Error("partial prefix not recorded");
reject("wrong run",()=>c.decode(one+one,{...expected,run:K.run.run+1}));
reject("wrong source head",()=>c.decode(one+one,{...expected,head:"0".repeat(40)}));
reject("wrong job",()=>c.decode(one+one,{...expected,job:K.run.job+1}));
reject("wrong authority bytes",()=>c.decode(one+one,{...expected,authorityRaw:authorityRaw+" "}));
reject("old protocol",()=>c.decode((one+one).replaceAll("MAIN60_CONTINUATION007","MAIN60_CONTINUATION006"),expected));
changed("source-completion escalation",v=>v.complete_source=true);
changed("missing immutable input",v=>delete v.inputs[Object.keys(v.inputs)[0]]);
changed("prior runtime lease reused",v=>setJson(v,"preparation.json",j=>j.prior_candidate_run.old_runtime_or_selector_or_lease_reused=true));
changed("old seed count",v=>setJson(v,"seed.json",j=>j.original_records=31921));
changed("wrong compact attempt pin",v=>setJson(v,"seed.json",j=>j.attempt_prefix.sha256="0".repeat(64)));
changed("lost attempt occurrence",v=>setJson(v,"seed.json",j=>j.attempt_records--));
changed("changed scheduling histogram",v=>setJson(v,"seed.json",j=>j.attempt_counts_sha256="0".repeat(64)));
changed("wrong raw attempt hash",v=>setJson(v,"seed.json",j=>j.raw_attempt_sha256="0".repeat(64)));
changed("old union count",v=>setJson(v,"union/report.json",j=>j.input_originals=31921));
changed("wrong exact union coverage",v=>setJson(v,"union/report.json",j=>{j.covered--;j.remaining_by_flag["0"]++;}));
changed("wrong retained union rows",v=>setJson(v,"union/report.json",j=>j.retained_originals--));
changed("wrong prior prefix boundary",v=>setJson(v,"union/report.json",j=>j.previous_union_prefix.covered++));
changed("wrong fresh probe count",v=>setJson(v,"union/report.json",j=>j.statistics.probes--));
changed("live RSS cap exceeded",v=>setJson(v,"union/report.json",j=>j.before_clear.current_rss_kib=245761));
changed("missing zero-query equality",v=>setJson(v,"zero_query.json",j=>j.all_selector_flags_and_rows_equal=false));
changed("per-round query cap exceeded",v=>setJson(v,"run_result.json",j=>j.rounds[0].queries=513));
changed("reported round RSS cap exceeded",v=>setJson(v,"run_result.json",j=>j.rounds[0].rss=245761));
changed("suffix record cap exceeded",v=>{const raw="{}\n".repeat(1537);v.files["new_positive.jsonl"]={...pin(raw),encoding:"base64",content:c.b64encode(codec.utf8Bytes(raw))};});
changed("unexpected member path",v=>v.files["../outside"]={...pin(""),encoding:"base64",content:""});
changed("member digest mismatch",v=>v.files["seed.json"].sha256="0".repeat(64));
reject("duplicate JSON keys",()=>c.strictJson('{"a":1,"a":2}'));
reject("nonfinite JSON",()=>c.strictJson("1e309"));
reject("invalid UTF8",()=>c.utf8(new Uint8Array([0xc0,0x80])));
reject("noncanonical base64",()=>c.b64decode("AB==",10));
const changedValid=clone(base),raw="diagnostic\n";changedValid.files["logs/extra.log.tail"]={...pin(raw),encoding:"base64",content:c.b64encode(codec.utf8Bytes(raw))};
const different=envelope(changedValid),comparison=c.decode(one+different,{...expected,requireIdentical:false});
if(comparison.envelope_comparisons[0].identical_json||comparison.envelope_comparisons[0].changed_members.join()!=="logs/extra.log.tail")throw Error("independent comparison");
reject("different envelopes rejected when identity required",()=>c.decode(one+different,expected));
const query512=clone(base);setJson(query512,"run_result.json",j=>j.rounds[0].queries=512);setJson(query512,"progress.json",j=>j.rounds[0].queries=512);
const boundary=c.decode(envelope(query512)+envelope(query512),expected);
if(boundary.summary.queries_in_completed_rounds!==512)throw Error("512 boundary");
return {format:"MAIN60-CONTINUATION007-CONSUMER-REGRESSION-V1",synthetic_only:true,actual_run_decoded:false,valid_identical_full_envelopes:2,independent_different_envelope_comparison:true,partial_then_complete_recovery:true,full_closure:{static:64,prepared:77,seed_originals:32282},query512_accepted:true,independent_lines:c.independent_lines.length,negative_mutations_rejected:negative.length,negative_cases:negative,source_or_certificate_replay:false};
})