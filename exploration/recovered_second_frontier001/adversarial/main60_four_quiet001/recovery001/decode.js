(function(){
"use strict";
const fail=(ok,m)=>{if(!ok)throw Error(m)},alphabet="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
const stable=v=>Array.isArray(v)?"["+v.map(stable).join(",")+"]":v&&typeof v==="object"?"{"+Object.keys(v).sort().map(k=>JSON.stringify(k)+":"+stable(v[k])).join(",")+"}":JSON.stringify(v);
const enc=v=>stable(v)+"\n";
function un64(s){fail(typeof s==="string"&&s.length%4===0&&/^[A-Za-z0-9+/]*={0,2}$/.test(s),"base64");
const out=[];for(let i=0;i<s.length;i+=4){const a=alphabet.indexOf(s[i]),b=alphabet.indexOf(s[i+1]),c=s[i+2]==="="?0:alphabet.indexOf(s[i+2]),d=s[i+3]==="="?0:alphabet.indexOf(s[i+3]);fail(a>=0&&b>=0&&c>=0&&d>=0,"alphabet");
out.push((a<<2)|(b>>4));if(s[i+2]!=="=")out.push(((b&15)<<4)|(c>>2));else fail((b&15)===0&&s[i+3]==="=","pad2");if(s[i+3]!=="=")out.push(((c&3)<<6)|d);else if(s[i+2]!=="=")fail((c&3)===0,"pad1");fail(i+4===s.length||s[i+3]!=="=","early pad");}return out}
function ascii(data){
 const units=[];let out="";
 function push(n){if(n<=65535)units.push(n);else{n-=65536;units.push(55296+(n>>10),56320+(n&1023));}if(units.length>=8192){out+=String.fromCharCode(...units);units.length=0;}}
 for(let i=0;i<data.length;){const a=data[i++];if(a<128){push(a);continue;}let n,need,min;
  if(a>=194&&a<=223){n=a&31;need=1;min=128;}
  else if(a>=224&&a<=239){n=a&15;need=2;min=2048;}
  else if(a>=240&&a<=244){n=a&7;need=3;min=65536;}
  else fail(false,"UTF8 leading byte");
  fail(i+need<=data.length,"UTF8 truncated");
  for(let k=0;k<need;k++){const b=data[i++];fail(b>=128&&b<=191,"UTF8 continuation");n=n*64+(b&63);}
  fail(n>=min&&n<=1114111&&!(n>=55296&&n<=57343),"UTF8 scalar");push(n);
 }
 return out+String.fromCharCode(...units);
}
return function(log,c,g){
const pin=s=>({bytes:c.utf8Bytes(s).length,sha256:c.sha256Bytes(c.utf8Bytes(s)),git_blob:g.gitBlob(s)});
const tag="MAIN60_FOUR_QUIET",envelopes=[];let current=null;
for(const raw of log.split(/\r?\n/)){
 const line=raw.replace(/^\uFEFF(?=\d{4}-\d\d-\d\dT)/,"").replace(/^\d{4}-\d\d-\d\dT\S+\s/,"");
 if(line.startsWith(tag+"_BEGIN ")){
  fail(!current,"nested");const h=JSON.parse(line.slice((tag+"_BEGIN ").length));
  fail(h.format==="MAIN60-FOUR-QUIET-LOG-V1"&&h.candidate_only===true&&h.complete_source===false,"header");
  fail(Number.isInteger(h.chunks)&&h.chunks>0&&h.chunks<=4096&&h.gzip.bytes<=8*1024*1024&&h.json.bytes<=48*1024*1024,"bounds");
  current={header:h,chunks:[]};
 }else if(line.startsWith(tag+"_CHUNK ")){
  fail(current,"orphan chunk");const body=line.slice((tag+"_CHUNK ").length),split=body.indexOf(" ");
  fail(split>0&&body.slice(0,split)===String(current.chunks.length),"ordinal");
  const part=body.slice(split+1);fail(part.length>0&&part.length<=4096&&part.length%4===0,"chunk size");
  fail(/^[A-Za-z0-9+/]+={0,2}$/.test(part),"chunk alphabet");
  if(current.chunks.length<current.header.chunks-1)fail(part.length===4096&&!part.includes("="),"intermediate");
  current.chunks.push(part);
 }else if(line.startsWith(tag+"_END")){
  fail(current&&line===tag+"_END "+current.header.gzip.sha256&&current.chunks.length===current.header.chunks,"end");
  envelopes.push(current);current=null;
 }else if(line.startsWith(tag+"_DIAGNOSTIC_BEGIN ")||line.startsWith(tag+"_DIAGNOSTIC_END "))fail(!current,"diagnostic inside envelope");
 else if(line.startsWith(tag+"_"))fail(false,"malformed protocol");
}
fail(!current&&envelopes.length>0&&envelopes.length<=4,"complete envelopes");
let prior=null,recovered=null;
for(const e of envelopes){
 const h=e.header,packed64=e.chunks.join(""),packed=un64(packed64);
 fail(packed.length===h.gzip.bytes&&c.sha256Bytes(packed)===h.gzip.sha256,"gzip");
 const raw=ascii(c.gunzip64(packed64));fail(pin(raw).bytes===h.json.bytes&&pin(raw).sha256===h.json.sha256,"raw");
 const bundle=JSON.parse(raw);fail(enc(bundle)===raw,"canonical bundle");
 if(prior!==null)fail(raw===prior,"contradictory repeats");prior=raw;
 fail(bundle.format==="MAIN60-FOUR-QUIET-EXPORT-V1"&&bundle.candidate_only===true&&bundle.complete_source===false&&bundle.whole_main60_complete===false,"scope");
 fail(bundle.source_run==="49037176327"&&bundle.source_attempt==="1"&&bundle.source_head==="77793006a9698dbc460dd60ff3b80d42b0f5f417","source");
 const members={};let total=0;
 for(const[name,file]of Object.entries(bundle.files)){
  fail(name&&!name.startsWith("/")&&!name.split("/").some(p=>!p||p==="."||p==="..")&&!name.includes("\\"),"member name");
  fail(file.encoding==="base64"&&file.bytes<=16*1024*1024,"encoding/bound");
  const text=ascii(un64(file.content)),p=pin(text);
  fail(p.bytes===file.bytes&&p.sha256===file.sha256,"member hash "+name);
  total+=p.bytes;fail(total<=32*1024*1024,"total");
  members[name]={text,pin:p};
 }
 fail(Object.keys(members).length===h.members,"member count");
 recovered={raw,raw_pin:pin(raw),packed64,header:h,bundle,members};
}
return {...recovered,envelopes:envelopes.length,identical_complete_envelopes:true,source_log:pin(log)};
};})()
