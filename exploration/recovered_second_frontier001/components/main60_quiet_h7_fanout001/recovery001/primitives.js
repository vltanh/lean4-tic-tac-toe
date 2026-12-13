(()=>{
"use strict";
// Pure read-only recovery and independent semantic comparison. No proof execution.
const C={
  "PUBLIC": "185ce4579e28b6cdbc4bf6e2bf839867ec5c86c8",
  "RESEARCH": "b5c03c4f1aad3e6718495e8f2fff075bdd5720c2",
  "PREFIX": "ordinary-5x5x5/recovered_third_1_33_63",
  "HELPER": "exploration/recovery_checkpoint/third633_canonical",
  "AUTHORITY": {
    "git_blob": "4ef11906d9289278e70c18126d78657648f81cf2",
    "bytes": 4504,
    "sha256": "71f2c8d116f98890a6cfeacdae692a6462e6d93a82204856ea6c49c8887445c7"
  },
  "PLAN": {
    "git_blob": "f7c14e2939694b70589a69856f3e844c39229541",
    "bytes": 28341,
    "sha256": "eef6a02ccdfc3d17fae1a7faf7e1bf462bf570ca8f96713b4f0e43eb4a3f7f0e"
  },
  "PROTECTED": {
    "bytes": 366379,
    "sha256": "a8c390d262615c2ac50a7663e9ba0bed4f6f0821e9a6fc60cab5c23f7c5d4902",
    "git_blob": "363e128aff0e139160c0d32629331b1744eec317"
  },
  "RECEIPTS": {
    "early120": {
      "path": "exploration/recovered_second_frontier001/components/remaining_fourth124_001/source_proof/complete/early120/verified.json",
      "bytes": 5093,
      "sha256": "390c2e2e17c3f00e2a64638ef862ec293a088570151d501d159fd8cd2247703e",
      "git_blob": "cf4377412c512601529b4dd93ca7c8830d93d80c"
    },
    "fourth124": {
      "path": "exploration/recovered_second_frontier001/components/remaining_fourth124_001/controller_proof/verified.json",
      "git_blob": "1734c99a36edaf3eee45d8412976a905492fcd2d",
      "bytes": 145877,
      "sha256": "82220e759b0bab410e29f4d66eb93610d1fd69e0007b9335c5de59a7ff139909"
    },
    "third633": {
      "path": "exploration/recovered_second_frontier001/components/third_1_33_63_001/verified.json",
      "git_blob": "d2e3483a4e685fed39d504d6d6034de20535dedc",
      "bytes": 154691,
      "sha256": "8650eb75ff88cc6a1029b3685c78cd8f61e9a47253895fd7484060dad72e9fca"
    }
  },
  "MIDPOINT": {
    "module": "shared_early33_ordinary.midpoint117.source",
    "receipt_path": "ordinary-5x5x5/shared_early33_ordinary/midpoint117/verified.json",
    "receipt_pin": {
      "git_blob": "2bde4490d6b02c04d05b35ca3dac6f7cb55eeab4",
      "bytes": 16570,
      "sha256": "34b17e3386ad539718536aec66cbe86cb42e1192a606548085b2ae2c653d1c13"
    },
    "default_input_count": 63,
    "release_path": "ordinary-5x5x5/shared_early33_ordinary/release.json",
    "release_git_blob": "615a07cc2569e76ea5095cd99e4c0bf69230e7e5",
    "rehash_default_contract_and_all_transitive_inputs": true,
    "replay_source_archives": false
  },
  "FILES": {
    "exploration/recovery_checkpoint/third633_canonical/driver.py": {
      "git_blob": "53cc4f6ded57022b18b29c2c197ee60b62f8deb0",
      "bytes": 37016,
      "sha256": "b6b118529699685c90208cd4cd07a549da81b94042e8de10fb4bda936739cb01"
    },
    "exploration/recovery_checkpoint/third633_canonical/default_check.py": {
      "git_blob": "ed852d441062bac2de4b0d286d42b331dbe83339",
      "bytes": 5057,
      "sha256": "54b8b829e30de2c7ffe9d30b1c1ee22f4389d84e5fe1bbf2bf0bb181e29e1ad5"
    },
    "exploration/recovery_checkpoint/third633_canonical/ci.py": {
      "git_blob": "1ecf6e9cf3d9cd139187469a3d87d518ac42c057",
      "bytes": 4253,
      "sha256": "73fe422b7b2bda3026a3f47562dc5c7efbcc32140427c2281d83ef9a706d4459"
    },
    "exploration/recovery_checkpoint/third633_canonical/public_workflow.yml": {
      "git_blob": "8f699eea16950d532b3d725c641dcbe8ad26deff",
      "bytes": 1197,
      "sha256": "b8d7afc5b1baafd9ed878604fe8ea86c7c743ad2d056ad92094bd6d184b12ff8"
    },
    "exploration/recovery_checkpoint/third633_canonical/public_readme.md": {
      "git_blob": "3864a4cef74af3e7b12e7b305b61df6115b6a7d8",
      "bytes": 4441,
      "sha256": "b78ac74ccffb9011968b6612cfb7fbd7f250a667b3384b3b31b62eb4bb270dc1"
    },
    "exploration/recovery_checkpoint/third633_canonical/plan_draft001.json": {
      "git_blob": "f7c14e2939694b70589a69856f3e844c39229541",
      "bytes": 28341,
      "sha256": "eef6a02ccdfc3d17fae1a7faf7e1bf462bf570ca8f96713b4f0e43eb4a3f7f0e"
    }
  },
  "COUNTS": {
    "early120": [
      23,
      24
    ],
    "fourth124": [
      936,
      937
    ],
    "third633": [
      988,
      989
    ]
  }
};
const RUN={id:48997856085,head:"16b5c9a82541c7310fcc44d7f90e6461433bb8dc",attempt:1,job:150707254847};
const codec=(()=>{
// Pure JavaScript recovery helpers. No file, network, Node or native dependencies.
// eval(source) returns {sha256Bytes, utf8Bytes, gunzip64}. gunzip64 checks gzip CRC and ISIZE.
function sha256Bytes(input) {
 const n=input.length, bitlo=(n*8)>>>0, bithi=Math.floor(n/0x20000000)>>>0;
 const a=new Uint8Array(Math.ceil((n+9)/64)*64);a.set(input);a[n]=128;
 for(let i=3;i>=0;i--){a[a.length-8+(3-i)]=(bithi>>>(8*i))&255;a[a.length-4+(3-i)]=(bitlo>>>(8*i))&255;}
 const K=[0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2];
 let H=[0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a,0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19];const ro=(x,n)=>(x>>>n)|(x<<(32-n));
 for(let z=0;z<a.length;z+=64){
  const w=new Int32Array(64);
  for(let i=0;i<16;i++)w[i]=(a[z+i*4]<<24)|(a[z+i*4+1]<<16)|(a[z+i*4+2]<<8)|a[z+i*4+3];
  for(let i=16;i<64;i++){const p=w[i-15],q=w[i-2];w[i]=(w[i-16]+(ro(p,7)^ro(p,18)^(p>>>3))+w[i-7]+(ro(q,17)^ro(q,19)^(q>>>10)))|0;}
  let [v0,v1,v2,v3,v4,v5,v6,v7]=H;
  for(let i=0;i<64;i++){const t1=(v7+(ro(v4,6)^ro(v4,11)^ro(v4,25))+((v4&v5)^(~v4&v6))+K[i]+w[i])|0;const t2=((ro(v0,2)^ro(v0,13)^ro(v0,22))+((v0&v1)^(v0&v2)^(v1&v2)))|0;v7=v6;v6=v5;v5=v4;v4=(v3+t1)|0;v3=v2;v2=v1;v1=v0;v0=(t1+t2)|0;}
  const v=[v0,v1,v2,v3,v4,v5,v6,v7];H=H.map((x,i)=>(x+v[i])|0);
 }
 return H.map(x=>(x>>>0).toString(16).padStart(8,"0")).join("");
}
function utf8Bytes(s){const raw=unescape(encodeURIComponent(s)),out=new Uint8Array(raw.length);for(let i=0;i<raw.length;i++)out[i]=raw.charCodeAt(i);return out;}
function gunzip64(s) {
 const abc="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
 const data=[];let buf=0,bits=0;
 for(const c of s){if(c==="=")break;const v=abc.indexOf(c);if(v<0)continue;buf=(buf<<6)|v;bits+=6;if(bits>=8){bits-=8;data.push((buf>>>bits)&255);}}
 if(data[0]!==31||data[1]!==139||data[2]!==8)throw Error("gzip header");
 let pos=10,flags=data[3];
 if(flags&4){const n=data[pos]|(data[pos+1]<<8);pos+=n+2;}
 if(flags&8){while(data[pos++]);}if(flags&16){while(data[pos++]);}if(flags&2)pos+=2;
 let bp=pos*8;
 const read=n=>{let v=0;for(let i=0;i<n;i++){if(bp>=data.length*8)throw Error("truncated");v|=((data[bp>>3]>>(bp&7))&1)<<i;bp++;}return v;};
 const huff=lens=>{const max=Math.max(...lens),cnt=Array(max+1).fill(0),next=Array(max+1).fill(0),maps=Array.from({length:max+1},()=>new Map());for(const x of lens)if(x)cnt[x]++;let code=0;for(let n=1;n<=max;n++){code=(code+(cnt[n-1]||0))<<1;next[n]=code;}for(let i=0;i<lens.length;i++){const n=lens[i];if(!n)continue;let c=next[n]++,r=0;for(let k=0;k<n;k++){r=(r<<1)|(c&1);c>>>=1;}maps[n].set(r,i);}return{max,maps};};
 const decode=t=>{let code=0;for(let n=1;n<=t.max;n++){code|=read(1)<<(n-1);const v=t.maps[n].get(code);if(v!==undefined)return v;}throw Error("invalid Huffman");};
 const LB=[3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258],LE=[0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0],DB=[1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577],DE=[0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13];
 const expected=(data[data.length-4]|data[data.length-3]<<8|data[data.length-2]<<16|data[data.length-1]<<24)>>>0;
 if(expected>268435456)throw Error("gzip exceeds 256 MiB cap");
 const out=new Uint8Array(expected);let used=0;
 const append=value=>{if(used>=expected)throw Error("gzip output overflow");out[used++]=value;};
 let last=0;do{
  last=read(1);const type=read(2);
  if(type===0){bp=(bp+7)&~7;const n=read(16),nn=read(16);if((n^nn)!==65535)throw Error("stored lengths");for(let i=0;i<n;i++)append(read(8));continue;}
  let lt,dt;
  if(type===1){lt=huff(Array.from({length:288},(_,i)=>i<144?8:i<256?9:i<280?7:8));dt=huff(Array(32).fill(5));}
  else if(type===2){const nl=read(5)+257,nd=read(5)+1,nc=read(4)+4,order=[16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15],cl=Array(19).fill(0);for(let i=0;i<nc;i++)cl[order[i]]=read(3);const ct=huff(cl),ls=[];while(ls.length<nl+nd){const v=decode(ct);if(v<16)ls.push(v);else{let n,x=0;if(v===16){if(!ls.length)throw Error("repeat");n=read(2)+3;x=ls[ls.length-1];}else if(v===17)n=read(3)+3;else if(v===18)n=read(7)+11;else throw Error("code");for(let k=0;k<n;k++)ls.push(x);}}if(ls.length!==nl+nd)throw Error("length excess");lt=huff(ls.slice(0,nl));dt=huff(ls.slice(nl));}
  else throw Error("block type");
  while(true){const v=decode(lt);if(v<256)append(v);else if(v===256)break;else{const i=v-257;if(i>=LB.length)throw Error("length code");const n=LB[i]+read(LE[i]),di=decode(dt);if(di>=DB.length)throw Error("distance code");const dist=DB[di]+read(DE[di]);if(dist>used)throw Error("distance");for(let k=0;k<n;k++)append(out[used-dist]);}}
 }while(!last);
 const trailer=(bp+7)>>3,read32=p=>(data[p]|data[p+1]<<8|data[p+2]<<16|data[p+3]<<24)>>>0;
 if(trailer+8!==data.length||used!==expected||read32(trailer+4)!==(out.length>>>0))throw Error("gzip size or trailing data");
 let crc=0xffffffff;for(const byte of out){crc^=byte;for(let k=0;k<8;k++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;if(crc!==read32(trailer))throw Error("gzip crc");
 return out;
}
return {sha256Bytes,utf8Bytes,gunzip64};
})();

function need(value,message){if(!value)throw Error(message);}
function stable(value){
 if(Array.isArray(value))return value.map(stable);
 if(value&&typeof value==="object")return Object.fromEntries(Object.keys(value).sort().map(k=>[k,stable(value[k])]));
 return value;
}
function equal(a,b){return JSON.stringify(stable(a))===JSON.stringify(stable(b));}
function clone(value){return JSON.parse(JSON.stringify(value));}
function part(pin){need(pin&&Number.isSafeInteger(pin.bytes)&&pin.bytes>=0&&/^[0-9a-f]{64}$/.test(pin.sha256),"Invalid pin");return {bytes:pin.bytes,sha256:pin.sha256};}
function path(name){
 need(typeof name==="string"&&name.length>0&&!name.startsWith("/")&&!name.includes("\\")&&
  name.split("/").every(p=>p&&p!=="."&&p!==".."),"Unsafe relative path");
 return name;
}
function sha1(bytes){
 const n=bytes.length, padded=Math.ceil((n+9)/64)*64, data=new Uint8Array(padded);data.set(bytes);data[n]=128;
 const bits=n*8;for(let j=0;j<8;j++)data[padded-1-j]=Math.floor(bits/2**(8*j))&255;
 let h0=0x67452301,h1=0xefcdab89,h2=0x98badcfe,h3=0x10325476,h4=0xc3d2e1f0;
 const w=new Uint32Array(80),rot=(v,n)=>(v<<n)|(v>>>(32-n));
 for(let off=0;off<padded;off+=64){
  for(let i=0;i<16;i++){const p=off+4*i;w[i]=((data[p]<<24)|(data[p+1]<<16)|(data[p+2]<<8)|data[p+3])>>>0;}
  for(let i=16;i<80;i++)w[i]=rot(w[i-3]^w[i-8]^w[i-14]^w[i-16],1)>>>0;
  let a=h0,b=h1,c=h2,d=h3,e=h4;
  for(let i=0;i<80;i++){
   const f=i<20?(b&c)|((~b)&d):i<40?b^c^d:i<60?(b&c)|(b&d)|(c&d):b^c^d;
   const k=i<20?0x5a827999:i<40?0x6ed9eba1:i<60?0x8f1bbcdc:0xca62c1d6;
   const t=(rot(a,5)+f+e+k+w[i])>>>0;e=d;d=c;c=rot(b,30)>>>0;b=a;a=t;
  }
  h0=(h0+a)>>>0;h1=(h1+b)>>>0;h2=(h2+c)>>>0;h3=(h3+d)>>>0;h4=(h4+e)>>>0;
 }
 return [h0,h1,h2,h3,h4].map(n=>n.toString(16).padStart(8,"0")).join("");
}
function gitBlob(bytes){
 const prefix=codec.utf8Bytes("blob "+bytes.length+"\0"),joined=new Uint8Array(prefix.length+bytes.length);
 joined.set(prefix);joined.set(bytes,prefix.length);return sha1(joined);
}
function checked(bytes,pin){
 const p=part(pin);need(bytes.length===p.bytes&&codec.sha256Bytes(bytes)===p.sha256,"Byte or SHA256 mismatch");
 if(pin.git_blob!==undefined)need(gitBlob(bytes)===pin.git_blob,"Git blob mismatch");
 return bytes;
}
function meta(bytes){return {bytes:bytes.length,sha256:codec.sha256Bytes(bytes)};}
function base64Bytes(s){
 need(typeof s==="string"&&s.length%4===0&&/^[A-Za-z0-9+/]*={0,2}$/.test(s),"Invalid base64");
 const pad=s.endsWith("==")?2:s.endsWith("=")?1:0,abc="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
 const out=new Uint8Array(s.length/4*3-pad);let buffer=0,bits=0,used=0;
 for(let i=0;i<s.length-pad;i++){buffer=(buffer<<6)|abc.indexOf(s[i]);bits+=6;if(bits>=8){bits-=8;out[used++]=(buffer>>>bits)&255;}}
 need(used===out.length&&(!bits||(buffer&((1<<bits)-1))===0),"Noncanonical base64");return out;
}
function bytes64(data){
 const abc="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/",chunks=[];let current="";
 for(let i=0;i<data.length;i+=3){const a=data[i],b=i+1<data.length?data[i+1]:0,c=i+2<data.length?data[i+2]:0;
  current+=abc[a>>2]+abc[((a&3)<<4)|(b>>4)]+(i+1<data.length?abc[((b&15)<<2)|(c>>6)]:"=")+(i+2<data.length?abc[c&63]:"=");
  if(current.length>=16384){chunks.push(current);current="";}
 }
 if(current)chunks.push(current);return chunks.join("");
}
function utf8(data){
 const chunks=[];for(let i=0;i<data.length;i+=8192)chunks.push(String.fromCharCode(...data.subarray(i,i+8192)));
 return decodeURIComponent(escape(chunks.join("")));
}
function parseUnique(text){
 need(typeof text==="string"&&text.length<=24*1024*1024,"JSON size");
 let at=0,nodes=0;
 function ws(){while(at<text.length&&/[\x20\t\r\n]/.test(text[at]))at++;}
 function string(){
  const start=at;need(text[at++]==='"',"Expected string");
  while(at<text.length){const ch=text[at++];if(ch==='"')return JSON.parse(text.slice(start,at));if(ch==="\\"){need(at<text.length,"Escape");at++;}}
  throw Error("Unterminated string");
 }
 function value(depth){
  need(depth<=128&&++nodes<=300000,"JSON structural limit");ws();const ch=text[at];
  if(ch==='"')return string();
  if(ch==="{"){
   at++;ws();const out=Object.create(null),seen=new Set();if(text[at]==="}"){at++;return out;}
   while(true){ws();const key=string();need(!seen.has(key),"Duplicate JSON key");seen.add(key);ws();need(text[at++]===":","Expected colon");out[key]=value(depth+1);ws();
    if(text[at]==="}"){at++;return out;}need(text[at++]===",","Expected comma");}
  }
  if(ch==="["){
   at++;ws();const out=[];if(text[at]==="]"){at++;return out;}
   while(true){out.push(value(depth+1));ws();if(text[at]==="]"){at++;return out;}need(text[at++]===",","Expected array comma");}
  }
  for(const [token,v] of [["true",true],["false",false],["null",null]])if(text.slice(at,at+token.length)===token){at+=token.length;return v;}
  const m=/^-?(?:0|[1-9][0-9]*)(?:\.[0-9]+)?(?:[eE][+-]?[0-9]+)?/.exec(text.slice(at));
  need(m,"Expected JSON value");at+=m[0].length;const n=Number(m[0]);need(Number.isFinite(n)&&(!Number.isInteger(n)||Number.isSafeInteger(n)),"Unsafe JSON number");return n;
 }
 const out=value(0);ws();need(at===text.length,"Trailing JSON bytes");return out;
}
function record(bytes){return parseUnique(utf8(bytes));}
function merged(...maps){
 const out=Object.create(null);
 for(const map of maps){need(map&&typeof map==="object"&&!Array.isArray(map),"Input map");for(const [name,pin] of Object.entries(map)){path(name);const value=part(pin);need(!(name in out)||equal(out[name],value),"Conflicting input");out[name]=value;}}
 return stable(out);
}
function count(map,n,label){need(Object.keys(map).length===n,label+" count");}
function normalizeLog(log){
 need(typeof log==="string"&&log.length<=80*1024*1024,"Log size");
 return log.split(/\r?\n/).map(s=>s.replace(/^\uFEFF/,"").replace(/^\d{4}-\d{2}-\d{2}T\S+\s/,"").trim());
}
function headerCheck(h){
 need(h.format==="THIRD633-CANONICAL-RECOVERY-HEADER-V1","Header format");
 need(Number.isSafeInteger(h.gzip_bytes)&&h.gzip_bytes>0&&h.gzip_bytes<=24*1024*1024,"Gzip size");
 need(Number.isSafeInteger(h.raw_bytes)&&h.raw_bytes>0&&h.raw_bytes<=24*1024*1024,"Raw size");
 need(/^[0-9a-f]{64}$/.test(h.gzip_sha256)&&/^[0-9a-f]{64}$/.test(h.raw_sha256),"Envelope hashes");
 need(h.chunks===Math.ceil(h.gzip_bytes/49152)&&h.chunks>=1&&h.chunks<=512,"Chunk count");
 need(h.old_receipts_adopted===0&&typeof h.complete_canonical_third==="boolean"&&typeof h.all_three_fresh==="boolean"&&h.complete_canonical_third===h.all_three_fresh,"Envelope status");
 for(const k of ["files","recovery_files","diagnostics"])need(Number.isSafeInteger(h[k])&&h[k]>=0&&h[k]<=128,"Member count");
}
function decodePacked(header,gzipBase64){
 headerCheck(header);const packed=base64Bytes(gzipBase64);checked(packed,{bytes:header.gzip_bytes,sha256:header.gzip_sha256});
 need(packed.length>=18,"Gzip member length");
 const n=packed.length,isize=(packed[n-4]|packed[n-3]<<8|packed[n-2]<<16|packed[n-1]<<24)>>>0;
 need(isize===header.raw_bytes,"Bounded gzip output length");
 const raw=codec.gunzip64(gzipBase64);checked(raw,{bytes:header.raw_bytes,sha256:header.raw_sha256});
 const bundle=record(raw);need(bundle.format==="THIRD633-CANONICAL-TEXT-BUNDLE-V1","Bundle format");
 need(bundle.complete_canonical_third===header.complete_canonical_third&&bundle.all_three_fresh_canonical_gates===header.all_three_fresh,"Bundle/header status");
 count(bundle.files,header.files,"Files");count(bundle.recovery_files,header.recovery_files,"Recovery");count(bundle.diagnostics,header.diagnostics,"Diagnostics");
 return {header,gzip_base64:gzipBase64,bundle};
}
function decodeLog(log){
 let active=null,last=null;const complete=[],torn=[];
 for(const line of normalizeLog(log)){
  if(line.startsWith("THIRD633_CANONICAL_BEGIN ")){
   if(active)torn.push({header:active.header,received_chunks:active.parts.length,ended:active.ended});
   const h=parseUnique(line.slice("THIRD633_CANONICAL_BEGIN ".length));headerCheck(h);
   active={header:h,parts:[],ended:false};continue;
  }
  if(line.startsWith("THIRD633_CANONICAL_CHUNK ")){
   need(active&&!active.ended,"Chunk outside active envelope");
   const m=/^THIRD633_CANONICAL_CHUNK ([0-9]+) ([A-Za-z0-9+/]+={0,2})$/.exec(line);need(m,"Malformed chunk");
   const i=Number(m[1]);need(i===active.parts.length&&i<active.header.chunks,"Chunk order");
   const b=base64Bytes(m[2]),want=Math.min(49152,active.header.gzip_bytes-49152*i);need(b.length===want,"Chunk size");
   active.parts.push(m[2]);continue;
  }
  if(line.startsWith("THIRD633_CANONICAL_END ")){
   need(active&&!active.ended&&line.slice("THIRD633_CANONICAL_END ".length)===active.header.gzip_sha256,"END hash");
   need(active.parts.length===active.header.chunks,"Incomplete chunk list");active.ended=true;continue;
  }
  if(line.startsWith("THIRD633_CANONICAL_EXPORTED ")){
   need(active&&active.ended,"Missing END before export marker");
   need(equal(parseUnique(line.slice("THIRD633_CANONICAL_EXPORTED ".length)),active.header),"Post-END header mismatch");
   last=decodePacked(active.header,active.parts.join(""));complete.push(active.header);active=null;
  }
 }
 if(active)torn.push({header:active.header,received_chunks:active.parts.length,ended:active.ended});
 need(last,"No complete post-END recovery envelope");
 return {...last,complete_envelopes:complete,torn_envelopes:torn};
}

function verifyRecovered(envelope,references,observed){
 need(observed&&observed.run_id===RUN.id&&observed.head_sha===RUN.head&&observed.attempt===RUN.attempt&&observed.job_id===RUN.job,"Observed run identity");
 need(observed.conclusion==="success"&&observed.job_conclusion==="success","Successful run and job observations required");
 const b=envelope.bundle,h=envelope.header;headerCheck(h);
 need(h.complete_canonical_third===true&&h.all_three_fresh===true,"Incomplete canonical envelope");
 need(b.format==="THIRD633-CANONICAL-TEXT-BUNDLE-V1"&&b.complete_canonical_third===true&&b.all_three_fresh_canonical_gates===true,"Incomplete bundle");
 need(b.public_base===C.PUBLIC&&b.completed_research_checkpoint===C.RESEARCH,"Immutable source/base mismatch");
 need(b.source_head===RUN.head&&String(b.source_run)===String(RUN.id)&&String(b.source_attempt)===String(RUN.attempt),"Bundle run identity");
 need(b.old_receipts_adopted===0&&b.complete_second_orbit===false&&b.complete_first_class===false&&b.empty_board_solved===false,"Scope violation");
 const decoded={files:Object.create(null),recovery_files:Object.create(null),diagnostics:Object.create(null)};
 let expanded=0;
 for(const group of Object.keys(decoded)){
  for(const [name,item] of Object.entries(b[group])){
   path(name);need(equal(Object.keys(item).sort(),["bytes","content","encoding","git_blob","sha256"]),"Unexpected member schema");
   need(item.encoding==="base64"&&/^[0-9a-f]{40}$/.test(item.git_blob),"Member encoding/blob");
   need(item.bytes<=8*1024*1024,"Member size");
   const raw=checked(base64Bytes(item.content),item);expanded+=raw.length;need(expanded<=16*1024*1024,"Expanded member budget");
   decoded[group][name]=raw;
  }
 }
 need(expanded===b.expanded_member_bytes,"Expanded total");
 const get=(group,name)=>{need(Object.prototype.hasOwnProperty.call(decoded[group],name),"Missing member "+name);return decoded[group][name];};
 const rec=name=>record(get("recovery_files",name));
 const file=name=>record(get("files",name));
 const fileMeta=name=>part(b.files[name]);
 const recMeta=name=>part(b.recovery_files[name]);
 const auth=record(checked(get("recovery_files","helper/authority.json"),C.AUTHORITY));
 need(auth.format==="THIRD633-CANONICAL-REPLAY-AUTHORITY-V1"&&auth.public_base===C.PUBLIC&&auth.completed_research_checkpoint===C.RESEARCH,"Authority identity");
 need(equal(auth.files,C.FILES)&&equal(auth.research_receipts,C.RECEIPTS),"Authority pin sets");
 need(auth.fresh_canonical_gates===3&&auth.old_receipts_to_install===0&&auth.source_bytes_changed_beyond_plan===false,"Authority scope");
 for(const [name,pin] of Object.entries(C.FILES)){
  need(name.startsWith(C.HELPER+"/"),"Helper prefix");checked(get("recovery_files","helper/"+name.slice(C.HELPER.length+1)),pin);
 }
 const plan=record(checked(get("recovery_files","helper/plan_draft001.json"),C.PLAN));
 need(plan.format==="THIRD633-CANONICAL-RELOCATION-PLAN-V1"&&plan.public_base===C.PUBLIC&&plan.public_prefix===C.PREFIX,"Plan identity");
 need(plan.copy_files.length===19&&plan.copy_summary.exact_executable_string_replacements===3,"Relocation count");
 need(equal(plan.completed_public_premise,C.MIDPOINT),"Public midpoint authority");
 const protectedRecord=record(checked(get("recovery_files","protected_inputs.json"),C.PROTECTED));
 need(protectedRecord.format==="PUBLIC185-PROTECTED-PROOF-INPUTS-V1"&&protectedRecord.public_head===C.PUBLIC,"Protected base");
 const prior=merged(protectedRecord.files);count(prior,1978,"Protected inputs");
 const own={early120:Object.create(null),fourth124:Object.create(null),third633:Object.create(null)},copied=Object.create(null);
 for(const item of plan.copy_files){
  path(item.source_path);path(item.target_path);need(item.target_path.startsWith(C.PREFIX+"/")&&!prior[item.target_path],"New copied target");
  checked(get("files",item.target_path),item.target_pin);need(!copied[item.target_path],"Duplicate copied target");
  copied[item.target_path]=part(item.target_pin);
  const stage=item.target_path.startsWith(C.PREFIX+"/early120/")?"early120":item.target_path.startsWith(C.PREFIX+"/fourth124/")?"fourth124":item.target_path.startsWith(C.PREFIX+"/opening/")?"third633":null;
  need(stage,"Unknown copied namespace");own[stage][item.target_path]=part(item.target_pin);
 }
 count(own.early120,8,"Early own files");count(own.fourth124,6,"Fourth own files");count(own.third633,5,"Third own files");
 const refs=Object.create(null);
 need(references&&equal(Object.keys(references).sort(),["early120","fourth124","public_midpoint","third633"]),"Reference text set");
 for(const stage of Object.keys(C.COUNTS)){
  need(typeof references[stage]==="string","Raw reference text required");
  refs[stage]=record(checked(codec.utf8Bytes(references[stage]),C.RECEIPTS[stage]));
 }
 const mid=record(checked(codec.utf8Bytes(references.public_midpoint),C.MIDPOINT.receipt_pin));
 need(mid.format==="MIDPOINT117-ORDINARY-FOURTH-COMPLETE-V1"&&mid.complete_ordinary_fourth===true,"Completed public midpoint");
 need(equal(mid.midpoint,{provider:"canonical",root:null}),"Canonical midpoint provider");
 count(mid.proof_inputs,62,"Midpoint proof inputs");
 const midpointInputs=merged(mid.proof_inputs,{[C.MIDPOINT.receipt_path]:part(C.MIDPOINT.receipt_pin)});
 count(midpointInputs,63,"Midpoint default inputs");
 for(const [name,pin] of Object.entries(midpointInputs))need(equal(prior[name],pin),"Protected midpoint mismatch");
 const legacy=file(C.PREFIX+"/fourth124/legacy_premises.json");
 need(legacy.format==="OWNED124-LIFT-LEGACY-PREMISES-V1","Legacy format");count(legacy.proof_inputs,921,"Legacy files");
 const legacyInputs=Object.fromEntries(Object.entries(legacy.proof_inputs).map(([name,pin])=>["ordinary-5x5x5/"+path(name),part(pin)]));
 for(const [name,pin] of Object.entries(legacyInputs))need(equal(prior[name],pin),"Legacy public pin");
 const earlySourceNames=new Set(plan.copy_files.filter(x=>x.target_path.startsWith(C.PREFIX+"/early120/")).map(x=>x.source_path));
 const earlyExternal=Object.fromEntries(Object.entries(refs.early120.proof_inputs).filter(([name])=>!earlySourceNames.has(name)));
 count(earlyExternal,15,"Early public inputs");
 for(const [name,pin] of Object.entries(earlyExternal))need(name.startsWith("ordinary-5x5x5/")&&equal(prior[name],pin),"Unprotected source premise");
 const gates=plan.gates;
 need(equal(gates.map(g=>g.id),["early120","fourth124","third633"]),"Gate order");
 for(const g of gates)need(g.mode==="file"&&g.proof_input_count===C.COUNTS[g.id][0]&&g.default_input_count===C.COUNTS[g.id][1],"Gate mode/count");
 const receiptPaths=Object.fromEntries(gates.map(g=>[g.id,path(g.receipt)]));
 const current=Object.fromEntries(Object.entries(receiptPaths).map(([stage,name])=>[stage,file(name)]));
 const wanted=Object.create(null);
 wanted.early120=merged(earlyExternal,own.early120);
 wanted.fourth124=merged(legacyInputs,wanted.early120,{[receiptPaths.early120]:fileMeta(receiptPaths.early120)},own.fourth124);
 wanted.third633=merged(wanted.fourth124,{[receiptPaths.fourth124]:fileMeta(receiptPaths.fourth124)},midpointInputs,own.third633);
 function translate(name){
  path(name);const matches=plan.receipt_path_transport.filter(x=>name.startsWith(x.source_prefix));need(matches.length<=1,"Ambiguous transport");
  if(matches.length)return matches[0].target_prefix+name.slice(matches[0].source_prefix.length);
  need(name.startsWith("ordinary-5x5x5/"),"Unmapped research input");return name;
 }
 const comparisons=Object.create(null),defaultChecks=Object.create(null),semantic=Object.create(null);
 for(const stage of Object.keys(C.COUNTS)){
  const r=current[stage],old=refs[stage],expected=wanted[stage],gate=gates.find(g=>g.id===stage);
  count(expected,C.COUNTS[stage][0],"Fresh proof inputs");
  need(equal(r.proof_inputs,expected),"Fresh exact proof map "+stage);
  for(const [name,pin] of Object.entries(expected)){
   const actual=b.files[name]?fileMeta(name):prior[name];need(equal(actual,pin),"Unbound fresh proof input "+name);
  }
  const mapped=Object.keys(old.proof_inputs).map(translate);
  need(new Set(mapped).size===mapped.length&&equal(mapped.sort(),Object.keys(expected).sort()),"Exact reference input transport");
  const a=clone(old),z=clone(r);delete a.proof_inputs;delete z.proof_inputs;
  if(Object.prototype.hasOwnProperty.call(a,"loaded_repository_python_modules")){
   const oldList=a.loaded_repository_python_modules;
   need(Array.isArray(oldList)&&Array.isArray(z.loaded_repository_python_modules),"Module lists");
   const next=oldList.map(translate);
   need(new Set(next).size===next.length&&equal([...next].sort(),z.loaded_repository_python_modules),"Exact module transport");
   need(z.loaded_repository_python_modules.every(n=>Object.prototype.hasOwnProperty.call(expected,n)),"Unbound loaded module");
   a.loaded_repository_python_modules=next.sort();
  }
  need(equal(a,z),"Strict nonpath receipt mismatch "+stage);
  if(stage==="early120"){
   need(r.format==="REMAINING-FOURTH124-VERIFIED-V1"&&r.complete_source===true,"Early completion");
   need(r.positions===6441&&r.direct_positions===6441&&r.runtime_replies===6441&&r.finite_positions===0&&r.max_reply_remaining===0,"Early domain");
   need(r.initial_forced_replies_checked===3&&equal(r.excluded_positions,[])&&r.runtime_restored_after_normal_and_nested_exception===true,"Early checks");
  }else{
   need(r.loaded_repository_inputs_bound===true&&r.runtime_restored===true&&r.source_archives_replayed_here===false&&r.opaque_child_payloads_preserved===true,"Ordinary boundary");
   need(r.complete_second_claimed===false&&r.first_class_claimed===false&&r.empty_board_claimed===false&&r.concrete_Lean_instance_claimed===false,"Ordinary claim scope");
   need(r.actual_only_OWIN===true&&r.full_board_DRAW_only===true,"Actual ordinary terminals");
   if(stage==="fourth124")need(r.format==="REMAINING-FOURTH124-ORDINARY-COMPLETE-V1"&&r.complete_ordinary_fourth===true&&r.fifth_roots===117&&r.sixth_histories===13455&&r.seventh_histories===1520415&&r.actual_setup_H7_callbacks===753710&&r.actual_legacy_H7_callbacks===25990&&r.ordinary_fullplays.length===11,"Fourth exact census");
   else need(r.format==="THIRD-1-33-63-ORDINARY-COMPLETE-V1"&&r.complete_ordinary_third===true&&r.fourth_roots===119&&r.fifth_histories===13923&&r.actual_O5_wins===13572&&r.midpoint_fifth_bindings===234&&r.remaining_fifth_bindings===117&&r.ordinary_fullplays.length===9,"Third exact census");
  }
  const comparison={
   format:"THIRD633-CANONICAL-SEMANTIC-COMPARISON-V1",gate:stage,
   strict_nonpath_semantics_equal:true,numeric_counts_equal:true,runtime_binding_equal:true,
   exact_input_path_transport:true,current_inputs_rehashed:C.COUNTS[stage][0],
   repository_module_paths_transported_and_sorted:true,research_receipt:part(C.RECEIPTS[stage]),
   canonical_receipt:fileMeta(receiptPaths[stage])
  };
  need(equal(rec(stage+"_comparison.json"),comparison),"Producer comparison differs from independent result");
  comparisons[stage]=comparison;
  const def=rec(stage+"_default.json"),defaultInputs=merged(expected,{[receiptPaths[stage]]:fileMeta(receiptPaths[stage])});
  count(defaultInputs,C.COUNTS[stage][1],"Default inputs");
  need(def.format==="THIRD633-CANONICAL-DEFAULT-CHECK-V1"&&def.stage===stage&&def.complete_default_contract===true&&def.runtime_restored===true,"Fresh default completion");
  need(equal(def.receipt,fileMeta(receiptPaths[stage]))&&equal(def.proof_inputs,defaultInputs),"Default current input closure");
  need(def.first_callbacks===({early120:4,fourth124:117,third633:119})[stage],"Default callback count");
  need(def.root_reply===({early120:null,fourth124:93,third633:0})[stage],"Default root reply");
  need(/^[0-9a-f]{64}$/.test(def.binding_sha256),"Default binding hash");
  need(equal(def.validation_helper,part(C.FILES[C.HELPER+"/default_check.py"])),"Default helper pin");
  need(Array.isArray(def.loaded_repository_python_modules)&&equal(def.loaded_repository_python_modules,[...new Set(def.loaded_repository_python_modules)].sort())&&def.loaded_repository_python_modules.every(n=>Object.prototype.hasOwnProperty.call(defaultInputs,n)),"Default loaded modules");
  defaultChecks[stage]={receipt:fileMeta(receiptPaths[stage]),default:recMeta(stage+"_default.json"),proof_inputs:C.COUNTS[stage][0],default_inputs:C.COUNTS[stage][1]};
  semantic[stage]={proof_inputs:C.COUNTS[stage][0],default_inputs:C.COUNTS[stage][1],all_nonpath_fields_exact:true,runtime_binding:r.runtime_binding_sha256??r.binding_sha256??null,ordinary_fullplays:r.ordinary_fullplays??null};
 }

 const newProof=merged(copied,Object.fromEntries(Object.values(receiptPaths).map(name=>[name,fileMeta(name)])));
 count(newProof,22,"New proof files");need(Object.keys(newProof).every(n=>!Object.prototype.hasOwnProperty.call(prior,n)),"Prior proof overlap");
 const external=Object.fromEntries(Object.entries(wanted.third633).filter(([name])=>!Object.prototype.hasOwnProperty.call(newProof,name)));
 count(external,967,"External proof closure");for(const [name,pin] of Object.entries(external))need(equal(prior[name],pin),"External protected file");
 const tooling={
  [C.PREFIX+"/README.md"]:part(C.FILES[C.HELPER+"/public_readme.md"]),
  [C.PREFIX+"/ci.py"]:part(C.FILES[C.HELPER+"/ci.py"]),
  [".github/workflows/third633_composition.yml"]:part(C.FILES[C.HELPER+"/public_workflow.yml"])
 };
 for(const [name,pin] of Object.entries(tooling))need(equal(fileMeta(name),pin),"Exact public tooling bytes");
 const releasePath=C.PREFIX+"/release.json",release=file(releasePath);
 const expectedRelease={
  format:"THIRD633-PUBLIC-RELEASE-V1",public_base:C.PUBLIC,completed_research_checkpoint:C.RESEARCH,
  canonical_replay_head:RUN.head,canonical_replay_run:String(RUN.id),canonical_replay_attempt:String(RUN.attempt),
  authority:part(C.AUTHORITY),relocation_plan:part(C.PLAN),protected_input_record:C.PROTECTED,
  prior_public_proof_inputs_rehashed:1978,prior_public_proof_inputs_unchanged:true,new_proof_files:22,
  protected_proof_union_count:2000,all_three_fresh_canonical_gates_passed:true,
  all_fresh_default_contracts_passed:true,all_numeric_semantics_preserved:true,
  repository_module_paths_transported_exactly:true,historical_receipts_installed:false,
  exact_executable_import_replacements:3,proof_files:newProof,external_proof_inputs:external,tooling_files:tooling,
  gate_receipts:Object.fromEntries(gates.map(g=>[g.id,{path:g.receipt,...fileMeta(g.receipt)}])),
  comparisons,
  scope:{X3:[1,33,63],before_O2:[31,62],actual_O3:0,fourth_roots:119,fifth_histories:13923,
   actual_O5_wins:13572,midpoint_fifth_bindings:234,remaining_fifth_bindings:117},
  complete_early120_source:true,complete_ordinary_fourth:true,complete_ordinary_third:true,
  complete_second_orbit:false,complete_first_class:false,ordinary_empty_board_solved:false,
  new_concrete_Lean_instance:false,fixed_O2_33_62_inventory_changed:false,
  old_public_source_theorems_are_explicit_premises:true,old_source_archives_replayed_here:false,
  proof_boundary:"External Python/C++ certificates and fresh ordinary transport/composition replay."
 };
 need(equal(release,expectedRelease),"Exact release differs from independently reconstructed evidence");
 const selected=merged(newProof,tooling,{[releasePath]:fileMeta(releasePath)});
 count(selected,26,"Publication paths");need(equal(Object.keys(selected).sort(),Object.keys(b.files).sort()),"Unexpected publication path");
 need(equal(rec("selected_files.json"),selected),"Selected map mismatch");
 const expectedStatus={
  format:"THIRD633-CANONICAL-RUN-V1",passed:defaultChecks,failed:false,complete_canonical_third:true,
  all_three_fresh:true,old_receipts_adopted:0,public_base:C.PUBLIC,research_checkpoint:C.RESEARCH,
  prepared:true,release:fileMeta(releasePath)
 };
 need(equal(rec("status.json"),expectedStatus)&&equal(b.status,expectedStatus),"Run status mismatch");
 need(equal(rec("authority_snapshot.json"),auth),"Authority snapshot mismatch");
 const admitted=merged(prior,copied),initializer=Object.create(null);
 for(const name of Object.keys(admitted)){
  const segments=name.split("/");
  for(let i=1;i<segments.length;i++){const init=segments.slice(0,i).join("/")+"/__init__.py";initializer[init]=admitted[init]??null;}
 }
 need(equal(rec("initializers.json"),initializer),"Initializer parity");
 for(const name of plan.initializer_policy.absent)need(initializer[name]===null,"Unexpected new initializer");
 const preparation={
  format:"THIRD633-CANONICAL-PREPARATION-V1",public_base:C.PUBLIC,source_checkpoint:C.RESEARCH,
  prior_proof_inputs_rehashed:1978,new_input_files:19,historical_receipts_installed:false,
  plan:part(C.PLAN),authority:part(C.AUTHORITY),new_files:copied,initializer_states:initializer
 };
 need(equal(rec("preparation.json"),preparation),"Preparation input closure");
 const report={
  format:"THIRD633-INDEPENDENT-RECOVERY-SEMANTICS-V1",status:"PASS",read_only:true,
  observed_run:observed,envelope:{...h},completed_research_checkpoint:C.RESEARCH,public_base:C.PUBLIC,
  authenticated_file_members:Object.keys(b.files).length,authenticated_recovery_members:Object.keys(b.recovery_files).length,
  authenticated_diagnostic_members:Object.keys(b.diagnostics).length,expanded_member_bytes:expanded,
  research_receipt_pins:C.RECEIPTS,public_midpoint_receipt:C.MIDPOINT.receipt_pin,
  authority:C.AUTHORITY,plan:C.PLAN,protected_record:C.PROTECTED,
  exact_publication_paths:26,exact_new_proof_files:22,prior_protected_pin_count:1978,protected_union_count:2000,
  all_three_fresh_gate_receipts_bound:true,all_default_contracts_bound:true,
  all_nonpath_receipt_fields_equal:true,strict_numeric_and_fullplay_trace_equality:true,
  exact_injective_loaded_module_path_transport:true,all_new_member_bytes_rehashed:true,
  prior_input_pins_matched_to_immutable_public_map:true,prior_input_bytes_rehashed_by_this_reader:false,
  proposed_overlay_touches_no_prior_proof_path:true,
  immutable_prior_byte_rehashes_are_bound_to_reviewed_successful_runner:true,
  initializer_presence_preserved:true,old_receipts_adopted:0,
  gates:semantic,publication_files:Object.fromEntries(Object.entries(b.files).map(([name,item])=>[name,{bytes:item.bytes,sha256:item.sha256,git_blob:item.git_blob}])),
  release:{path:releasePath,bytes:b.files[releasePath].bytes,sha256:b.files[releasePath].sha256,git_blob:b.files[releasePath].git_blob},
  scope:expectedRelease.scope,complete_second_orbit:false,complete_first_class:false,empty_board:false,new_concrete_Lean_instance:false,
  source_proofs_replayed_by_this_reader:false,python_or_native_execution:false,git_ref_changes:false
 };
 return {report,selected_files:selected,publication_files:b.files};
}
function recover(log,{references,observed}){
 const envelope=decodeLog(log),verified=verifyRecovered(envelope,references,observed);
 return {...envelope,verification:verified.report,selected_files:verified.selected_files};
}
return {recover,decodeLog,decodePacked,verifyRecovered,
 primitives:{parseUnique,base64Bytes,bytes64,utf8,sha1,gitBlob,meta,checked},
 authority:{public_base:C.PUBLIC,research_checkpoint:C.RESEARCH,run:RUN,helper_authority:C.AUTHORITY,plan:C.PLAN,protected_inputs:C.PROTECTED,reference_receipts:C.RECEIPTS,public_midpoint:C.MIDPOINT.receipt_pin}};
})()
