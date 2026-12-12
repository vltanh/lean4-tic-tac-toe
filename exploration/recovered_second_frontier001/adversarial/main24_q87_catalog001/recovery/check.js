(function(){
"use strict";
const fail=(ok,m)=>{if(!ok)throw Error(m)},alphabet="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
const stable=v=>Array.isArray(v)?"["+v.map(stable).join(",")+"]":v&&typeof v==="object"?"{"+Object.keys(v).sort().map(k=>JSON.stringify(k)+":"+stable(v[k])).join(",")+"}":JSON.stringify(v);
const enc=v=>stable(v)+"\n";
function un64(s){fail(typeof s==="string"&&s.length%4===0&&/^[A-Za-z0-9+/]*={0,2}$/.test(s),"base64");
const out=[];for(let i=0;i<s.length;i+=4){const a=alphabet.indexOf(s[i]),b=alphabet.indexOf(s[i+1]),c=s[i+2]==="="?0:alphabet.indexOf(s[i+2]),d=s[i+3]==="="?0:alphabet.indexOf(s[i+3]);fail(a>=0&&b>=0&&c>=0&&d>=0,"alphabet");
out.push((a<<2)|(b>>4));if(s[i+2]!=="=")out.push(((b&15)<<4)|(c>>2));else fail((b&15)===0&&s[i+3]==="=","pad2");if(s[i+3]!=="=")out.push(((c&3)<<6)|d);else if(s[i+2]!=="=")fail((c&3)===0,"pad1");fail(i+4===s.length||s[i+3]!=="=","early pad");}return out}
function ascii(b){fail(b.every(x=>x<128),"ASCII payload");let out="";for(let i=0;i<b.length;i+=8192)out+=String.fromCharCode(...b.slice(i,i+8192));return out}
return function(log,authorityText,c,g){
const pin=s=>({bytes:c.utf8Bytes(s).length,sha256:c.sha256Bytes(c.utf8Bytes(s)),git_blob:g.gitBlob(s)});
const authPin=pin(authorityText);fail(authPin.git_blob==="51e512477947138491f92de3ca67b0021cb94993"&&authPin.sha256==="1335741062afc275364711d9cabc82a457c07541ff63e095892de60446d8d628","authority");
const auth=JSON.parse(authorityText),envelopes=[];let current=null;
for(const [number,raw]of log.split(/\r?\n/).entries()){const line=(number===0?raw.replace(/^\uFEFF/,""):raw).replace(/^\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d(?:\.\d+)?Z /,"");
if(line.startsWith("MAIN24_Q87_BEGIN ")){fail(!current,"nested");const h=JSON.parse(line.slice("MAIN24_Q87_BEGIN ".length));fail(h.format==="MAIN24-Q87-CATALOG-ENVELOPE-V1"&&h.candidate_only===true&&h.complete_source===false,"header");current={header:h,chunks:[]};}
else if(line.startsWith("MAIN24_Q87_CHUNK ")){fail(current,"orphan chunk");const m=/^MAIN24_Q87_CHUNK ([0-9]+) ([A-Za-z0-9+/]+={0,2})$/.exec(line);fail(m&&Number(m[1])===current.chunks.length&&m[2].length<=4096,"chunk ordinal");current.chunks.push(m[2]);}
else if(line.startsWith("MAIN24_Q87_END ")){fail(current&&line.slice("MAIN24_Q87_END ".length)===current.header.gzip.sha256,"end");envelopes.push(current);current=null;}}
fail(!current&&envelopes.length>0&&envelopes.length<=4,"complete envelope");
let prior=null,result=null,recovered=null;
for(const item of envelopes){const h=item.header,packed64=item.chunks.join(""),packed=un64(packed64);fail(packed.length===h.gzip.bytes&&c.sha256Bytes(packed)===h.gzip.sha256,"gzip pin");
const raw=ascii(c.gunzip64(packed64));fail(c.utf8Bytes(raw).length===h.json.bytes&&c.sha256Bytes(c.utf8Bytes(raw))===h.json.sha256,"raw pin");const bundle=JSON.parse(raw);fail(enc(bundle)===raw,"canonical bundle");
if(prior!==null)fail(raw===prior,"contradictory repeats");prior=raw;
fail(bundle.format==="MAIN24-Q87-CATALOG-EXPORT-V1"&&bundle.candidate_only===true&&bundle.complete_source===false,"scope");
fail(bundle.source_run==="49032714185"&&bundle.source_attempt==="1"&&bundle.source_head==="d43bbca115e90ae48fa7419bdf34301c8c9e06ad","source");
fail(bundle.output===auth.prefix+"/runs/actions-49032714185-1","output");
fail(stable(bundle.authority)===stable(authPin)&&stable(bundle.inputs)===stable(auth.files),"input pins");
fail(bundle.native_execution===false&&bundle.actual_certificate_replay===false&&bundle.new_coverage_claim===false,"transport scope");
fail(stable(Object.keys(bundle.files).sort())===stable(["catalog.json","report.json","run_result.json"])&&h.members===3,"members");
const members={},values={};
for(const[name,row]of Object.entries(bundle.files)){fail(row.encoding==="base64"&&row.bytes<=8*1024*1024,"member encoding");const text=ascii(un64(row.content)),p=pin(text);fail(p.bytes===row.bytes&&p.sha256===row.sha256,"member pin "+name);const value=JSON.parse(text);fail(enc(value)===text,"canonical member "+name);members[name]={pin:p,text};values[name]=value;}
const cat=values["catalog.json"],report=values["report.json"],status=values["run_result.json"];
fail(cat.format==="MAIN24-Q87-ORDERED-CATALOG-V1"&&report.format==="MAIN24-Q87-CATALOG-EXTRACTION-V1"&&status.format==="MAIN24-Q87-EXTRACTION-RUN-V1","formats");
for(const v of[cat,report,status])fail(v.candidate_only===true&&v.complete_source===false,"scope flags");
const closure={...auth.files,[auth.prefix+"/authority.json"]:authPin};fail(Object.keys(closure).length===8,"closure8");
fail(stable(cat.inputs)===stable(closure)&&stable(report.inputs)===stable(closure),"closure");
fail(stable(cat.base_x)==="[1,91,93]"&&stable(cat.before_o6)==="[0,24,31,33,62,124]"&&cat.reply===87,"frame");
fail(cat.frame_sha256==="e278f73476f432d708c948d1b33772a37ff96e585672c65baaadc56df8b9fb2c","frame hash");
fail(stable(cat.source_counts)==="[17283,16005,3051]"&&stable(report.source_counts)===stable(cat.source_counts),"piece counts");
fail(cat.input_records===36339&&report.input_records===36339,"input count");
fail(Number.isInteger(cat.distinct_originals)&&Number.isInteger(cat.duplicate_records)&&cat.distinct_originals+cat.duplicate_records===36339,"dedup");
fail(report.distinct_originals===cat.distinct_originals&&report.duplicate_records===cat.duplicate_records,"report dedup");
fail(Array.isArray(cat.rows)&&cat.row_count===cat.rows.length&&cat.provenance.length===cat.rows.length&&report.q87_rows===cat.row_count,"row count");
const seen=new Set();let last=-1;
for(let n=0;n<cat.rows.length;n++){const row=cat.rows[n],origin=cat.provenance[n];fail(Array.isArray(row)&&row.length===3,"row shape");
fail(stable(row[0])==="[0,24,31,33,62,87,124]"&&Number.isInteger(row[1])&&row[1]>=0&&row[1]<3,"O/axis");
fail(Array.isArray(row[2])&&row[2].length===5&&row[2].every(x=>Number.isInteger(x)&&x>=0&&x<33554432),"masks");
const k=stable(row);fail(!seen.has(k),"duplicate");seen.add(k);
fail(stable(Object.keys(origin).sort())===stable(["kind","piece","record"])&&origin.kind==="immutable_baseline_original"&&origin.piece===0&&Number.isInteger(origin.record)&&origin.record>last&&origin.record<17283,"ordered first origin");last=origin.record;}
fail(c.sha256Bytes(c.utf8Bytes(enc(cat.rows)))===cat.ordered_rows_sha256&&report.ordered_rows_sha256===cat.ordered_rows_sha256,"row hash");
fail(stable(report.table_pin)===stable(auth.table_pin)&&stable(report.catalog)===stable(members["catalog.json"].pin),"table/catalog pins");
fail(report.reply_counts.length===3,"frequency shape");
for(let i=0;i<3;i++){let total=0;for(const[q,n]of Object.entries(report.reply_counts[i])){fail(String(Number(q))===q&&Number.isInteger(Number(q))&&Number(q)>=0&&Number(q)<125&&Number.isInteger(n)&&n>0,"frequency");total+=n}fail(total===cat.source_counts[i],"frequency sum");}
fail(!report.reply_counts[1]["87"]&&!report.reply_counts[2]["87"]&&report.reply_counts[0]["87"]>=cat.row_count,"q87 origins");
fail(cat.actual_certificate_replay===false&&cat.native_execution===false&&cat.new_coverage_claim===false&&cat.source_or_opening_completion_claim===false,"catalog scope");
fail(report.actual_certificate_replay===false&&report.native_execution===false&&report.native_queries===0&&report.new_coverage_claim===false&&status.native_queries===0,"report scope");
fail(report.rss_ceiling_kib===245760&&report.live_rss_samples_kib.every(x=>Number.isInteger(x)&&x>0&&x<=245760),"memory");
fail(bundle.complete_catalog===true&&bundle.validation_error===null&&h.complete_catalog===true&&report.complete_catalog===true&&status.complete_catalog===true&&status.error===null,"complete catalog");
result={format:"MAIN24-Q87-RECOVERY-CHECK-V1",complete_catalog:true,candidate_only:true,complete_source:false,run:49032714185,job:150820259832,head:bundle.source_head,envelopes:envelopes.length,log:pin(log),authority:authPin,gzip:h.gzip,json:pin(raw),members:Object.fromEntries(Object.entries(members).map(([n,m])=>[n,m.pin])),q87_rows:cat.row_count,input_records:cat.input_records,distinct_originals:cat.distinct_originals,duplicate_records:cat.duplicate_records,ordered_rows_sha256:cat.ordered_rows_sha256,static_inputs:8,native_or_certificate_replay:false,new_coverage_claim:false};
recovered={result,members,raw,packed64,header:h};}
return recovered;
};
})()
