function regressFanoutObserverRecovery(args){
 "use strict";
 const {decode,check,log,codec,git,u,references,observed}=args,results=[];
 const must=(name,fn,accept=false)=>{let err=null,v;try{v=fn();}catch(e){err=String(e.message||e);}if(accept?err!==null:err===null)throw Error(name+" unexpected "+(err||"acceptance"));results.push({name,expected:accept?"accept":"reject",passed:true,...(err?{diagnostic:err}:{})});return v;};
 const tag="MAIN60_FANOUT_OBSERVER",ll=log.split(/\r?\n/).map(s=>s.replace(/^\uFEFF(?=\d{4}-\d\d-\d\dT)/,"").replace(/^\d{4}-\d\d-\d\dT\S+\s/,""));
 const start=ll.findIndex(s=>s.startsWith(tag+"_BEGIN ")),end=ll.findIndex((s,i)=>i>start&&s.startsWith(tag+"_END "));
 if(start<0||end<0)throw Error("Actual envelope");
 const one=ll.slice(start,end+1),header=JSON.parse(one[0].slice((tag+"_BEGIN ").length));
 const alter=fn=>{const h=JSON.parse(JSON.stringify(header));fn(h);return [tag+"_BEGIN "+JSON.stringify(h),...one.slice(1)].join("\n");};
 const decoded=must("actual_two_identical_envelopes",()=>decode(log,codec,git),true);
 if(decoded.envelopes!==2)throw Error("Actual repetition");
 must("one_complete_envelope",()=>decode(one.join("\n"),codec,git),true);
 must("wrong_source_head",()=>decode(alter(h=>h.source_head="0".repeat(40)),codec,git));
 must("scope_promotion",()=>decode(alter(h=>h.hints_only=false),codec,git));
 must("oversized_compressed_header",()=>decode(alter(h=>h.gzip.bytes=2*1024*1024+1),codec,git));
 must("misnumbered_chunk",()=>decode(one.join("\n").replace(tag+"_CHUNK 0 ",tag+"_CHUNK 1 "),codec,git));
 must("missing_end_is_not_complete",()=>decode(one.slice(0,-1).join("\n"),codec,git));
 const fresh=()=>({...decoded,bundle:JSON.parse(JSON.stringify(decoded.bundle)),members:Object.fromEntries(Object.entries(decoded.members).map(([k,v])=>[k,{text:v.text,pin:{...v.pin}}]))});
 const mutate=(d,n,fn)=>{const v=JSON.parse(d.members[n].text);fn(v);d.members[n].text=JSON.stringify(v)+"\n";};
 must("wrong_observed_job",()=>check(decoded,references,{...observed,job:1},u,git));
 let d=fresh();delete d.bundle.inputs[Object.keys(d.bundle.inputs)[0]];must("missing_current_pin",()=>check(d,references,observed,u,git));
 d=fresh();d.bundle.coverage_adopted=true;must("coverage_promotion",()=>check(d,references,observed,u,git));
 d=fresh();mutate(d,"missing_hints.json",v=>v.boards[0].missing_aliases.pop());must("lost_global_alias",()=>check(d,references,observed,u,git));
 d=fresh();mutate(d,"batch-00/hints.json",v=>v.missing_groups[0].aliases.push(v.missing_groups[0].aliases[0]));must("duplicate_batch_alias",()=>check(d,references,observed,u,git));
 d=fresh();mutate(d,"batch-00/transport.json",v=>v.download.credential_forwarded=true);must("credential_forwarding",()=>check(d,references,observed,u,git));
 d=fresh();delete d.members["batch-23/status.json"];must("lost_final_batch_status",()=>check(d,references,observed,u,git));
 return {format:"MAIN60-FANOUT-OBSERVER-RECOVERY-REGRESSION-V1",cases:results.length,all_passed:true,results,source_or_certificate_execution:false,scope:"Targeted transport and structural negative checks only; actual full structural pass is separately preserved."};
}