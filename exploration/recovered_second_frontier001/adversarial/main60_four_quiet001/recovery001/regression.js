function regression(decode,check,log,auth,c,g,u,decodeText){
const out=[],ok=(v,m)=>{if(!v)throw Error(m)},copy=x=>JSON.parse(JSON.stringify(x));
const canonical=v=>Array.isArray(v)?"["+v.map(canonical).join(",")+"]":v&&typeof v==="object"?"{"+Object.keys(v).sort().map(k=>JSON.stringify(k)+":"+canonical(v[k])).join(",")+"}":JSON.stringify(v);
const enc=v=>canonical(v)+"\n",meta=t=>({bytes:c.utf8Bytes(t).length,sha256:c.sha256Bytes(c.utf8Bytes(t))});
const alphabet="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
function b64(a){let s="";for(let i=0;i<a.length;i+=3){const n=(a[i]<<16)|((a[i+1]||0)<<8)|(a[i+2]||0);s+=alphabet[(n>>>18)&63]+alphabet[(n>>>12)&63]+(i+1<a.length?alphabet[(n>>>6)&63]:"=")+(i+2<a.length?alphabet[n&63]:"=");}return s;}
function test(name,fn,pass){let caught=false;try{fn();}catch(e){caught=true;}ok(caught!==pass,"unexpected "+name);out.push({name,accepted:!caught,expected_acceptance:pass});}
const r=decode(log,c,g);test("actual two envelopes and strict receipt",()=>check(r,auth,u,g),true);
test("wrong chunk ordinal",()=>decode(log.replace("MAIN60_FOUR_QUIET_CHUNK 0 ","MAIN60_FOUR_QUIET_CHUNK 1 "),c,g),false);
test("missing first END",()=>decode(log.replace(/MAIN60_FOUR_QUIET_END [0-9a-f]{64}/,"REMOVED_END"),c,g),false);
test("bad header format",()=>decode(log.replace("MAIN60-FOUR-QUIET-LOG-V1","BAD-LOG"),c,g),false);
test("extra orphan chunk",()=>decode(log+"\nMAIN60_FOUR_QUIET_CHUNK 0 AAAA\n",c,g),false);
function changed(name,change,json=true){
 const x=copy(r),original=x.members[name].text,value=json?JSON.parse(original):original;
 const next=change(value),text=json?enc(next===undefined?value:next):next,p={...meta(text),git_blob:g.gitBlob(text)};
 x.members[name]={text,pin:p};x.bundle.files[name]={...meta(text),encoding:"base64",content:b64(c.utf8Bytes(text))};
 x.raw=enc(x.bundle);x.header.json=meta(x.raw);return x;
}
for(const[name,member,fn,json]of[
 ["wrong terminal count","verified.json",x=>{x.actual_terminal_occurrences=5},true],
 ["missing proof pin","verified.json",x=>{delete x.proof_inputs[Object.keys(x.proof_inputs)[0]]},true],
 ["wrong remaining depth","verified.json",x=>{x.max_reply_remaining=1},true],
 ["non-DRAW fixture","verified.json",x=>{x.pure_continuation_fixtures[0].result="OWIN"},true],
 ["candidate differs from journal","candidate.json",x=>{x.entries["2369"].policy[1][0]^=1},true],
 ["broken positive chain","positive.jsonl",s=>s.replace('"previous_sha256":"'+ "0".repeat(64)+'"','"previous_sha256":"'+ "1".repeat(64)+'"'),false],
 ["broken START chain","attempts.jsonl",s=>s.replace('"previous_sha256":"'+ "0".repeat(64)+'"','"previous_sha256":"'+ "1".repeat(64)+'"'),false],
 ["source validity promotion","preflight.json",x=>{x.complete_source=true},true]
])test(name,()=>check(changed(member,fn,json),auth,u,g),false);
const begin=decodeText.indexOf("function ascii("),end=decodeText.indexOf("\nreturn function(log",begin);
const utf8=eval("(function(){const fail=(v,m)=>{if(!v)throw Error(m)};"+decodeText.slice(begin,end)+";return ascii;})()");
test("valid compiler Unicode quotes",()=>ok(utf8([226,128,152,226,128,153])==="‘’","UTF8"),true);
test("valid four-byte UTF8",()=>ok(utf8([240,159,152,128])==="😀","UTF8"),true);
for(const[name,seq]of [["overlong",[192,128]],["surrogate",[237,160,128]],["too large",[244,144,128,128]],["truncated",[226,128]],["bad continuation",[226,65,128]]])test("reject UTF8 "+name,()=>utf8(seq),false);
return {format:"MAIN60-FOUR-QUIET-RECOVERY-REGRESSION-V1",status:"PASS",cases:out.length,results:out,native_or_certificate_replay:false,scope:"Actual transport/metadata plus focused negative mutations; no game replay."};
}
