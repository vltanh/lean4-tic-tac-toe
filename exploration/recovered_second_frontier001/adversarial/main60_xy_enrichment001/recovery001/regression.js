// Pure-V8 recovery tests. Synthetic fixtures are not game/source certificates.
(function regression(makeConsumer,codec,git,authorityRaw,prior008Raw,baselineRows){
"use strict";
const c=makeConsumer(codec,git),K=c.constants,spec=c.strictJson(authorityRaw),part=p=>({bytes:p.bytes,sha256:p.sha256}),pin=s=>({bytes:codec.utf8Bytes(s).length,sha256:codec.sha256Bytes(codec.utf8Bytes(s))}),copy=x=>JSON.parse(JSON.stringify(x));
const results=[];function reject(name,fn){let message=null;try{fn();}catch(e){message=String(e.message||e);}if(message===null)throw Error("Mutation accepted: "+name);results.push({name,rejected:true,message});}
function gzip(raw){
 const a=codec.utf8Bytes(raw),blocks=Math.max(1,Math.ceil(a.length/65535)),b=new Uint8Array(10+blocks*5+a.length+8);b.set([31,139,8,0,0,0,0,0,0,255]);
 let p=10,o=0;for(let n=0;n<blocks;n++){const len=Math.min(65535,a.length-o);b[p++]=n===blocks-1?1:0;b[p++]=len&255;b[p++]=len>>>8;b[p++]=(~len)&255;b[p++]=((~len)>>>8)&255;b.set(a.slice(o,o+len),p);p+=len;o+=len;}
 let crc=0xffffffff;for(const x of a){crc^=x;for(let j=0;j<8;j++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
 for(const v of [crc,a.length>>>0])for(let j=0;j<4;j++)b[p++]=(v>>>(8*j))&255;return b;
}
function envelope(v){
 const raw=c.pyencode(v),packed=gzip(raw),header={format:"MAIN60-XY-LOG-ENVELOPE-V1",json:pin(raw),gzip:{bytes:packed.length,sha256:codec.sha256Bytes(packed)},members:Object.keys(v.files).length,candidate_only:true,complete_source:false},b64=c.b64encode(packed);
 return "MAIN60_XY_ENRICHMENT001_BEGIN "+c.pyencode(header).trim()+"\n"+b64.match(/.{1,4096}/g).join("\n")+"\nMAIN60_XY_ENRICHMENT001_END\n";
}
const fixed={...Object.fromEntries(Object.entries(spec.files).map(([n,p])=>[n,part(p)])),[K.prefix+"/authority.json"]:part(K.authority)};
const fixture={format:"MAIN60-XY-EXPORT-V1",candidate_only:true,complete_source:false,source_run:String(K.run.run),source_attempt:"1",source_head:K.run.head,output:K.prefix+"/runs/actions-"+K.run.run+"-1",inputs:fixed,files:{},diagnostics:{stopped_before_preparation:true},latest_fresh_candidate:null,native_queries:0,all_partial_new_journals_included:true,large_selectors_and_retained_tables_in_artifact:true,source_or_opening_completion_claim:false};
const expected={...K.run,authorityRaw,prior008Raw,baselineRows,requireSuccessful:false,expectedCompleteEnvelopes:2,requireIdentical:true};
const one=envelope(fixture),answer=c.decode(one+one,expected);
if(answer.complete_envelopes!==2||!answer.envelope_comparisons[0].identical_gzip||answer.summary.latest_fresh_candidate!==null)throw Error("synthetic partial fixture");
const torn=one.slice(0,one.indexOf("\n")+1)+"QUJD\n";
const partial=c.decode(torn+one,{...expected,expectedCompleteEnvelopes:1});
if(partial.incomplete_envelopes.length!==1)throw Error("incomplete prefix diagnosis");
reject("partial cannot become successful",()=>c.decode(one+one,{...expected,requireSuccessful:true}));
reject("trusted run identity",()=>c.decode(one+one,{...expected,run:1}));
reject("trusted job identity",()=>c.decode(one+one,{...expected,job:1}));
reject("external authority byte pin",()=>c.decode(one+one,{...expected,authorityRaw:authorityRaw+" "}));
reject("prior exact reference pin",()=>c.decode(one+one,{...expected,prior008Raw:{...prior008Raw,report:prior008Raw.report+" "}}));
reject("normalized baseline exactness",()=>c.decode(one+one,{...expected,baselineRows:baselineRows.slice(1)}));
function mutated(name,fn){const v=copy(fixture);fn(v);const e=envelope(v);reject(name,()=>c.decode(e+e,expected));}
mutated("source completion forbidden",v=>v.complete_source=true);
mutated("native Finder query count must zero",v=>v.native_queries=1);
mutated("source attempt binding",v=>v.source_attempt="2");
mutated("source head binding",v=>v.source_head="0".repeat(40));
mutated("immutable input closure",v=>delete v.inputs[Object.keys(v.inputs)[0]]);
mutated("member path traversal",v=>v.files["../x"]={bytes:0,sha256:pin("").sha256,encoding:"base64",content:""});
mutated("member SHA authentication",v=>v.files["logs/x.log.tail"]={bytes:0,sha256:"0".repeat(64),encoding:"base64",content:""});
const binary=copy(fixture),binaryBytes=[255,254,0,128];binary.files["logs/x.log.tail"]={bytes:4,sha256:codec.sha256Bytes(binaryBytes),encoding:"base64",content:c.b64encode(binaryBytes)};
if(c.decode(envelope(binary)+envelope(binary),expected).envelopes[0].files["logs/x.log.tail"].git_blob!==git.gitBlob(binaryBytes))throw Error("binary diagnostic loss");
reject("duplicate JSON key",()=>c.strictJson('{"a":1,"a":2}'));
reject("JSON trailing bytes",()=>c.strictJson("{}x"));
reject("JSON nonfinite",()=>c.strictJson("1e999"));
reject("overlong UTF8",()=>c.utf8([192,128]));
reject("noncanonical base64",()=>c.b64decode("Zh==",10));
reject("colex boolean",()=>c.decodeIndex(true));
reject("colex bound",()=>c.decodeIndex(7160245));
const before=new Set(baselineRows.map(JSON.stringify)),old=baselineRows.find(r=>!before.has(JSON.stringify(c.image(r)))),row=c.image(old);
let witness=null;
for(let i=0;i<7160245;i++){
 const x=c.decodeIndex(i);if(row[0].some(q=>x.includes(q)))continue;
 const z={candidate_only:true,public_checked:true,frame_sha256:K.frame,row,witness:i,witness_x:x};
 try{c.actualWitness(z);witness=i;break;}catch(_){}
 if(i>100000)throw Error("no small structural witness fixture");
}
if(witness===null)throw Error("no fixture witness");
const lease="a".repeat(64),donorHash=pin(c.pyencode(old)).sha256,rowHash=pin(c.pyencode(row)).sha256;
const start={kind:"START",phase:1,donor_token:1,row_sha256:rowHash,selected_gap:witness,native_queries:0};
const done={kind:"DONE",start:0,donor_token:1,row_sha256:rowHash,selected_gap:witness,status:"ACCEPTED"};
const z={frame_sha256:K.frame,row,witness,witness_x:c.decodeIndex(witness),candidate_gain:1,public_checked:true,origin:{kind:"xy_image",start:0,donor_token:1,selected_gap:witness,donor_row_sha256:donorHash}};
function journal(role,records){let previous="0".repeat(64),raw="";for(let i=0;i<records.length;i++){const value={format:"MAIN60-XY-"+role.toUpperCase()+"-V1",candidate_only:true,sequence:i,previous_sha256:previous,lease_sha256:lease,...records[i]},line=c.pyencode(value);raw+=line;previous=pin(line).sha256;}return raw;}
const census={U:new Set([witness]),I:[],donors:new Map([[1,[1,1,witness]]])};
function check(p=[z],e=[start,done]){return c.validateJournals(c.readJournal(journal("positive",p),"positive",lease),c.readJournal(journal("event",e),"event",lease),census,before);}
const good=check();if(good.gains!==1||good.accepted.size!==1||good.resolved.size!==1)throw Error("journal fixture");
const recover=check([z],[start]);if(recover.accepted.size!==1||recover.pending_starts.length!==0)throw Error("positive without DONE recovery");
const pending=check([],[start]);if(pending.pending_starts.length!==1||pending.resolved.size!==0)throw Error("dangling START");
const zero=check([],[start,{...done,status:"ZERO_GAIN"}]);if(zero.zeroDone!==1||zero.resolved.size!==1)throw Error("zero-gain resolution");
reject("chain predecessor",()=>c.readJournal(journal("positive",[z]).replace('"previous_sha256":"'+"0".repeat(64)+'"','"previous_sha256":"'+"b".repeat(64)+'"'),"positive",lease));
reject("lease mismatch",()=>c.readJournal(journal("event",[start]),"event","b".repeat(64)));
reject("noncanonical journal line",()=>c.readJournal(" "+journal("event",[start]),"event",lease));
reject("unselected donor",()=>check([z],[{...start,donor_token:2},done]));
reject("out of range phase",()=>check([z],[{...start,phase:4},done]));
reject("nonzero Finder",()=>check([z],[{...start,native_queries:1},done]));
reject("positive without START",()=>check([z],[]));
reject("false check claim",()=>check([{...z,public_checked:false}]));
reject("wrong colex board",()=>check([{...z,witness_x:z.witness_x.slice(1)}]));
reject("boolean gain",()=>check([{...z,candidate_gain:true}]));
reject("wrong donor digest",()=>check([{...z,origin:{...z.origin,donor_row_sha256:"0".repeat(64)}}]));
reject("accepted plus zero-gain",()=>check([z],[start,{...done,status:"ZERO_GAIN"}]));
reject("accepted DONE without positive",()=>check([],[start,done]));
reject("duplicate DONE",()=>check([z],[start,done,done]));
reject("proposal bound across resume",()=>check([],Array.from({length:4097},()=>start)));
const tornJournal=journal("positive",[z])+'{"unfinished":';
const jr=c.readJournal(tornJournal,"positive",lease);if(jr.complete_records!==1||jr.torn_final_bytes!==14)throw Error("journal torn-tail accounting");

const dummyPin={bytes:0,sha256:pin("").sha256},dummyHeader={gzip:dummyPin,json:dummyPin};
for(const name of ["preparation.json","seed.json","geometry.json","census.json","work/inputs.json","work/positive.jsonl","work/events.jsonl"]){
 reject("later envelope deleted "+name,()=>c.compareEnvelopes({header:dummyHeader,files:{[name]:{pin:dummyPin,bytes:[]}}},{header:dummyHeader,files:{}},0));
}
reject("later journal deleted complete line",()=>c.compareEnvelopes({header:dummyHeader,files:{"work/positive.jsonl":{pin:pin("a\n"),bytes:codec.utf8Bytes("a\n")}}},{header:dummyHeader,files:{"work/positive.jsonl":{pin:dummyPin,bytes:[]}}},0));

let colexSamples=0;for(let i=0;i<7160245;i+=7919){if(c.indexOf(c.decodeIndex(i))!==i||c.mirrorIndex(c.mirrorIndex(i))!==i)throw Error("colex/mirror roundtrip");colexSamples++;}
return {format:"MAIN60-XY-RECOVERY-REGRESSION-V1",passed:true,synthetic_partial_envelopes:2,repeated_envelopes_authenticated_separately:true,incomplete_prefix_preserved:true,binary_diagnostic_preserved:true,journal_fixtures:["accepted","positive without DONE","dangling START","zero-gain DONE","torn final bytes"],colex_samples:colexSamples,negative_cases:results.length,mutations:results,fixture_witness:witness,candidate_only:true,complete_source:false,native_or_certificate_replay:false,synthetic_game_validity_claim:false};
})
