function auditH5Pair49109ControlEvidence(u,git,r){
"use strict";const ok=u.ok,parse=u.parse,same=u.same;
function exact(raw,p,label){ok(typeof raw==="string"&&p&&typeof p.git_blob==="string",label+" raw/pin");const m=u.rawMeta(u.bytes(raw));ok(m.bytes===p.bytes&&m.sha256===p.sha256&&git.gitBlob(raw)===p.git_blob,label+" exact bytes/SHA/Git");}
const manifest=parse(r.manifest),req=parse(r.requirements),freeze=parse(r.production_freeze),hf=parse(r.helper_freeze);
ok(manifest.format==="H5-PAIR49109-CONTROL-EVIDENCE-MANIFEST-V1","Manifest format");
for(const key of ["requirements","production_freeze","helper_freeze","raw_reference_map","numeric"])exact(r[key],manifest[key],key);
exact(r.production_freeze,req.production_freeze,"Requirement production");exact(r.helper_freeze,req.helper_freeze,"Requirement helpers");exact(r.raw_reference_map,req.raw_refs,"Requirement raw map");
ok(req.total_focused===211&&req.total_numeric===3&&req.total===214&&req.case_names.length===211&&new Set(req.case_names).size===211,"Exact frozen catalog");
ok(freeze.immutable_before_matched_tests===true&&freeze.matched_controls_run===false&&hf.matched_controls_run===false,"Pretest freezes");
for(const [name,p]of Object.entries(freeze.files))ok(same(p,req.modules[name]),"Frozen production module "+name);
for(const [name,p]of Object.entries(hf.helpers))ok(same(p,req.modules[name]),"Frozen helper module "+name);
const pins={...req.modules,...req.shared},rawPins=parse(r.raw_reference_map);
ok(Object.keys(pins).length===13&&Object.keys(r.modules).length===13&&same(Object.keys(pins).sort(),Object.keys(r.modules).sort()),"All13 modules");
for(const [name,p]of Object.entries(pins))exact(r.modules[name],p,"module "+name);
ok(Object.keys(rawPins).length===18&&Object.keys(r.raw_refs).length===18&&same(Object.keys(rawPins).sort(),Object.keys(r.raw_refs).sort()),"All18 raw refs");
for(const [name,p]of Object.entries(rawPins))exact(r.raw_refs[name],p,"reference "+name);
ok(same(Object.keys(manifest.reports).sort(),Object.keys(r.reports).sort()),"All unchanged reports supplied");
const byNumber=new Map(),reportResults=new Map();let reports=0;
for(const key of Object.keys(manifest.reports).sort()){
 const raw=r.reports[key];exact(raw,manifest.reports[key],"report "+key);const q=parse(raw);
 ok(q.format==="H5-PAIR49109-FOCUSED-TESTS-V1"&&q.total_cases===211&&Array.isArray(q.range)&&q.range.length===2,"Report schema "+key);
 const [start,end]=q.range;ok(Number.isInteger(start)&&Number.isInteger(end)&&start>=0&&end<=211&&end>start&&end-start<=5,"Bounded report "+key);
 ok(q.executed===end-start&&q.passed===end-start&&q.results.length===end-start,"Passed report "+key);
 ok(q.synthetic_metadata_only===true&&q.source_outputs_read===false&&q.source_completion_claimed===false&&q.Python_or_native_execution===false&&q.fullplay_paths_executed===false,"Synthetic report boundary "+key);
 for(let j=0;j<q.results.length;j++){const x=q.results[j],n=start+j;ok(x.number===n&&x.name===req.case_names[n]&&x.pass===true&&!byNumber.has(n),"Unique named passing case "+n);byNumber.set(n,x);}
 reportResults.set(manifest.reports[key].git_blob,q.results);reports++;
}
ok(byNumber.size===211&&Array.from({length:211},(_,i)=>i).every(i=>byNumber.has(i)),"Complete211 nonoverlapping cases");
const numeric=parse(r.numeric);ok(numeric.format==="H5-PAIR49109-SYNTHETIC-IDENTITY-TESTS-V1"&&numeric.executed===3&&numeric.passed===3&&numeric.actual_binding_owned_by_root===true,"Numeric3");
ok(same(numeric.results.map(x=>x.name),["synthetic_numeric_identity_complete","wrong_observed_job_id","wrong_observed_head_sha"])&&numeric.results.every(x=>x.pass===true),"Exact numeric names");
ok(numeric.source_outputs_read===false&&numeric.source_completion_claimed===false&&numeric.synthetic_metadata_only===true&&numeric.Python_or_native_execution===false,"Numeric synthetic boundary");
ok(same(numeric.source_binding,u.rawMeta(u.bytes(r.raw_refs.source_binding))),"Exact synthetic numeric binding");
const shards=[["own",0,71,74],["peer",71,96,25],["seven_transferred",96,121,25],["seven",121,171,50],["root",171,211,40]];
ok(same(Object.keys(manifest.shards).sort(),shards.map(x=>x[0]).sort())&&same(Object.keys(r.shards).sort(),shards.map(x=>x[0]).sort()),"Five declared shards");
for(const [name,start,end,passed]of shards){
 exact(r.shards[name],manifest.shards[name],"shard "+name);const s=parse(r.shards[name]);ok(same(s.range,[start,end])&&s.passed===passed,"Shard exact range/pass "+name);
 for(const key of ["requirements","production_freeze","helper_freeze"]){const p=s[key];ok(p&&p.git_blob===manifest[key].git_blob&&p.bytes===manifest[key].bytes&&p.sha256===manifest[key].sha256,"Shard frozen binding "+name+" "+key);}
 const list=s.returned_reports||s.chunks||s.reports;ok(Array.isArray(list),"Shard returned reports "+name);let rows=[];
 for(const p of list){ok(reportResults.has(p.git_blob),"Shard unchanged report exists "+name);const key=Object.keys(manifest.reports).find(k=>manifest.reports[k].git_blob===p.git_blob),m=manifest.reports[key];ok(m.bytes===p.bytes&&m.sha256===p.sha256,"Shard report identity "+name);rows.push(...reportResults.get(p.git_blob));}
 rows.sort((a,b)=>a.number-b.number);ok(rows.length===end-start&&rows.every((x,i)=>x.number===start+i)&&same(rows,s.results),"Exact shard reconstruction "+name);
 if(name==="own"){ok(same(s.numeric_results,numeric.results)&&s.numeric_report.git_blob===manifest.numeric.git_blob&&s.execution_hash_cache_used===false&&s.original_hash_functions_used===true,"Own numeric and original execution");}
}
return{format:"H5-PAIR49109-CONTROL-EVIDENCE-AUDIT-V1",status:"PASS_PREOUTPUT_SYNTHETIC_CONTROLS",production_freeze:manifest.production_freeze,helper_freeze:manifest.helper_freeze,requirements:manifest.requirements,focused:211,numeric:3,executed:214,passed:214,unchanged_bounded_reports:reports,shards:shards.map(([name,start,end,passed])=>({name,range:[start,end],passed})),all13_module_identities_exact:true,all18_raw_reference_identities_exact:true,all211_named_cases_exact_once:true,all_shard_results_reconstructed_exactly:true,numeric_identity:numeric.results,focused_results:Array.from({length:211},(_,i)=>byNumber.get(i)),original_outputs_read:false,Python_or_native_execution:false,source_completion_claimed:false};
}