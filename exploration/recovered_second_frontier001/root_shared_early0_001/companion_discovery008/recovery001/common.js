function main60FanoutRecoveryCommon(codec,helpers){
 "use strict";
 const fail=message=>{throw Error(message)},ok=(value,message)=>{if(!value)fail(message)};
 const bytes=s=>codec.utf8Bytes(s),sha=b=>codec.sha256Bytes(b);
 function parse(text){
  ok(typeof text==="string"&&text.length<=136*1024*1024,"JSON size/type");
  let at=0,nodes=0;
  const space=()=>{while(at<text.length&&/[\t\n\r ]/.test(text[at]))at++;};
  function string(){
   const begin=at;ok(text[at++]==='"',"String expected");
   while(at<text.length){
    const c=text[at++];if(c==='"')return JSON.parse(text.slice(begin,at));
    if(c==="\\"){ok(at<text.length,"Torn string");at++;}
    else ok(c.charCodeAt(0)>=32,"Control in JSON string");
   }fail("Unterminated string");
  }
  function value(depth){
   ok(depth<=128&&++nodes<=4000000,"JSON nesting/node bound");space();
   const c=text[at];
   if(c==='"')return string();
   if(c==="{"){
    at++;space();const out=Object.create(null);
    if(text[at]==="}"){at++;return out;}
    while(true){
     space();const key=string();ok(!Object.hasOwn(out,key),"Duplicate JSON key");space();
     ok(text[at++]===":","Missing colon");out[key]=value(depth+1);space();
     const next=text[at++];if(next==="}")return out;ok(next===",","Object separator");
    }
   }
   if(c==="["){
    at++;space();const out=[];if(text[at]==="]"){at++;return out;}
    while(true){out.push(value(depth+1));space();const next=text[at++];if(next==="]")return out;ok(next===",","Array separator");}
   }
   for(const [word,result]of[["true",true],["false",false],["null",null]])if(text.startsWith(word,at)){at+=word.length;return result;}
   const m=/^-?(?:0|[1-9][0-9]*)(?:\.[0-9]+)?(?:[eE][+-]?[0-9]+)?/.exec(text.slice(at));
   ok(m,"JSON value");at+=m[0].length;const n=Number(m[0]);ok(Number.isFinite(n),"Nonfinite JSON");return n;
  }
  const result=value(0);space();ok(at===text.length,"Trailing JSON");return result;
 }
 const sortedKeys=o=>Object.keys(o).sort((a,b)=>a<b?-1:a>b?1:0);
 function norm(value){
  if(Array.isArray(value))return value.map(norm);
  if(value&&typeof value==="object")return Object.fromEntries(sortedKeys(value).map(k=>[k,norm(value[k])]));
  return value;
 }
 const same=(a,b)=>JSON.stringify(norm(a))===JSON.stringify(norm(b));
 const encoded=value=>JSON.stringify(norm(value))+"\n";
 const pin=p=>({bytes:p.bytes,sha256:p.sha256});
 function pinShape(p,limit){
  ok(p&&Number.isSafeInteger(p.bytes)&&p.bytes>=0&&p.bytes<=limit&&typeof p.sha256==="string"&&/^[a-f0-9]{64}$/.test(p.sha256),"Pin shape");
 }
 function checked(data,p,limit=136*1024*1024){
  pinShape(p,limit);ok(data.length===p.bytes&&sha(data)===p.sha256,"Exact byte/hash mismatch");return data;
 }
 function rawMeta(raw){return{bytes:raw.length,sha256:sha(raw)};}
 function fileBytes(file){
  ok(file&&file.encoding==="base64"&&typeof file.content==="string","Export encoding");
  const raw=file.content===""?new Uint8Array(0):helpers.base64Bytes(file.content);
  return checked(raw,file,32*1024*1024);
 }
 const plain=file=>helpers.decodeUtf8(fileBytes(file));
 const object=value=>value!==null&&typeof value==="object"&&!Array.isArray(value);
 return{ok,fail,bytes,sha,parse,same,encoded,pin,pinShape,checked,rawMeta,fileBytes,plain,object,sortedKeys,
   b64decode:helpers.base64Bytes,b64encode:helpers.bytes64,utf8decode:helpers.decodeUtf8,
   gunzip64:codec.gunzip64,logLines:log=>{
    ok(typeof log==="string","Log text");
    return log.split(/\r?\n/).map(line=>line.replace(/^\uFEFF(?=\d{4}-\d{2}-\d{2}T)/,"").replace(/^\d{4}-\d{2}-\d{2}T\S+\s/,"").replace(/^[\t ]+|[\t ]+$/g,""));
   }};
}
