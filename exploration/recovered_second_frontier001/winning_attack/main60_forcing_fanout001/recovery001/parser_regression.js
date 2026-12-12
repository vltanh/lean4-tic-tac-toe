function main60FanoutParserRegression(codec,helpers,commonFactory,decode){
"use strict";
const u=commonFactory(codec,helpers),results=[];
const eq=(a,b)=>{if(JSON.stringify(a)!==JSON.stringify(b))throw Error("regression equality");};
const ok=(x,m)=>{if(!x)throw Error(m);};
function crc32(a){let c=0xffffffff;for(const b of a){c^=b;for(let j=0;j<8;j++)c=(c>>>1)^((c&1)?0xedb88320:0);}return(c^0xffffffff)>>>0;}
function gzip(a){ok(a.length<65536,"small stored fixture");const out=new Uint8Array(a.length+23);out.set([31,139,8,0,0,0,0,0,0,255,1,a.length&255,a.length>>>8,(~a.length)&255,((~a.length)>>>8)&255]);out.set(a,15);const c=crc32(a);for(let i=0;i<4;i++){out[15+a.length+i]=(c>>>(8*i))&255;out[19+a.length+i]=(a.length>>>(8*i))&255;}return out;}
function envelope(batch=0,options={}){
 const rawFile=u.bytes(JSON.stringify({candidate_only:true,padding:"x".repeat(5500)})+"\n");
 const value={format:"MAIN60-FORCING-FANOUT-EXPORT-V1",candidate_only:true,complete_source:false,batch,cold_checked_indices:[],files:{"materialized/candidate.json":{...u.rawMeta(rawFile),encoding:"base64",content:u.b64encode(rawFile)}}};
 if(options.value)options.value(value);
 const raw=u.bytes(JSON.stringify(value)+"\n"),packed=gzip(raw),b64=u.b64encode(packed),parts=[];
 for(let i=0;i<b64.length;i+=4096)parts.push(b64.slice(i,i+4096));
 const header={format:"MAIN60-FORCING-FANOUT-LOG-V1",batch,candidate_only:true,complete_source:false,gzip:u.rawMeta(packed),json:u.rawMeta(raw),members:Object.keys(value.files).length,chunks:parts.length,cold_checked_roots:0,complete_exact_subset:false};
 if(options.header)options.header(header);
 const tag="MAIN60_FORCING_FANOUT_BUNDLE";
 return [tag+"_BEGIN "+JSON.stringify(header),...parts.map((p,i)=>tag+"_CHUNK "+i+" "+p),tag+"_END "+header.gzip.sha256];
}
const full=envelope(),timestamp="2026-12-12T22:15:24.1425800Z ";
function accept(name,lines,expected=1){const out=decode(lines.join("\n")+"\n",u);ok(out.authenticated_bundle&&out.complete_envelopes===expected,"accept "+name);results.push({name,accepted:true,complete_envelopes:expected});return out;}
function reject(name,lines){let failed=false;try{const out=decode(lines.join("\n")+"\n",u);failed=!out.authenticated_bundle;}catch(e){failed=true;}ok(failed,"mutation accepted "+name);results.push({name,rejected:true});}
const baseline=accept("complete",full);
accept("identical_complete_retry",[...full,...full],2);
accept("torn_then_identical_retry",[...full.slice(0,2),...full]);
accept("torn_diagnostics_then_retry",[...full.slice(0,2),"##[error]stopped","##[group]Recovery fallback",...full]);
accept("complete_then_torn_retry",[...full,...full.slice(0,2)]);
accept("single_BOM_before_timestamp",full.map((s,i)=>(i===0?"\uFEFF":"")+timestamp+s));
accept("BOM_before_later_timestamp",full.map((s,i)=>(i===2?"\uFEFF":"")+timestamp+s));
accept("last_batch_23",envelope(23));
reject("torn_only",full.slice(0,2));
reject("BOM_without_timestamp",["\uFEFF"+full[0],...full.slice(1)]);
reject("double_BOM_before_timestamp",full.map((s,i)=>(i===0?"\uFEFF\uFEFF":"")+timestamp+s));
reject("batch_negative",envelope(-1));
reject("batch_24",envelope(24));
reject("batch_fraction",envelope(.5));
reject("batch_string",envelope("0"));
reject("header_body_batch",envelope(0,{value:v=>v.batch=1}));
reject("conflicting_batch_retry",[...full,...envelope(1)]);
reject("orphan_chunk",full.slice(1));
reject("orphan_END",[full[full.length-1]]);
reject("out_of_order_chunk",[full[0],full[2],full[1],...full.slice(3)]);
reject("duplicate_chunk",[full[0],full[1],full[1],...full.slice(2)]);
reject("missing_chunk",[full[0],...full.slice(2)]);
reject("malformed_protocol",[full[0],"MAIN60_FORCING_FANOUT_BUNDLE_BAD",...full.slice(1)]);
reject("wrong_END",[...full.slice(0,-1),full[full.length-1].replace(/[a-f0-9]$/,"z")]);
reject("wrong_gzip_hash",envelope(0,{header:h=>h.gzip.sha256="0".repeat(64)}));
reject("wrong_raw_hash",envelope(0,{header:h=>h.json.sha256="0".repeat(64)}));
reject("member_hash",envelope(0,{value:v=>v.files["materialized/candidate.json"].sha256="0".repeat(64)}));
reject("unsafe_member",envelope(0,{value:v=>v.files["../bad"]=v.files["materialized/candidate.json"]}));
reject("member_count",envelope(0,{header:h=>h.members++}));
reject("cold_count",envelope(0,{header:h=>h.cold_checked_roots=1}));
reject("unknown_scope",envelope(0,{header:h=>h.complete_source=true}));
const jsonBad=['{"x":1,"x":2}','{"x":1} trailing','[1,]','{"x":NaN}','{"x":Infinity}','{"x":01}','{"x":"\\q"}','{"x":"\n"}'];
for(let i=0;i<jsonBad.length;i++){let failed=false;try{u.parse(jsonBad[i]);}catch(e){failed=true;}ok(failed,"strict JSON "+i);results.push({name:"strict_JSON_"+i,rejected:true});}
eq(baseline.header.batch,0);
return {format:"MAIN60-FORCING-FANOUT-PARSER-REGRESSION-V1",synthetic_only:true,actual_source_or_certificate_replay:false,cases:results.length,positive:results.filter(x=>x.accepted).length,negative:results.filter(x=>x.rejected).length,results};
}