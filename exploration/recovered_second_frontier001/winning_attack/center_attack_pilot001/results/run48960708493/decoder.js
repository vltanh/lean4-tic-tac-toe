(function(){
'use strict';
const sha=function sha256Bytes(input) {
 const a=Array.from(input), n=a.length, bitlo=(n*8)>>>0, bithi=Math.floor(n/0x20000000)>>>0;
 a.push(128);while(a.length%64!==56)a.push(0);
 for(let i=3;i>=0;i--)a.push((bithi>>>(8*i))&255);
 for(let i=3;i>=0;i--)a.push((bitlo>>>(8*i))&255);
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
};
const utf8=function utf8Bytes(s){return Array.from(unescape(encodeURIComponent(s)),x=>x.charCodeAt(0));};
const inflate=function gunzip64(s, limit) {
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
 const LB=[3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258],LE=[0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0],DB=[1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577],DE=[0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13],out=[]; const put=v=>{if(out.length>=limit)throw Error('gzip output cap');out.push(v);};
 let last=0;do{
  last=read(1);const type=read(2);
  if(type===0){bp=(bp+7)&~7;const n=read(16),nn=read(16);if((n^nn)!==65535)throw Error("stored lengths");for(let i=0;i<n;i++)put(read(8));continue;}
  let lt,dt;
  if(type===1){lt=huff(Array.from({length:288},(_,i)=>i<144?8:i<256?9:i<280?7:8));dt=huff(Array(32).fill(5));}
  else if(type===2){const nl=read(5)+257,nd=read(5)+1,nc=read(4)+4,order=[16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15],cl=Array(19).fill(0);for(let i=0;i<nc;i++)cl[order[i]]=read(3);const ct=huff(cl),ls=[];while(ls.length<nl+nd){const v=decode(ct);if(v<16)ls.push(v);else{let n,x=0;if(v===16){if(!ls.length)throw Error("repeat");n=read(2)+3;x=ls[ls.length-1];}else if(v===17)n=read(3)+3;else if(v===18)n=read(7)+11;else throw Error("code");for(let k=0;k<n;k++)ls.push(x);}}if(ls.length!==nl+nd)throw Error("length excess");lt=huff(ls.slice(0,nl));dt=huff(ls.slice(nl));}
  else throw Error("block type");
  while(true){const v=decode(lt);if(v<256)put(v);else if(v===256)break;else{const i=v-257;if(i>=LB.length)throw Error("length code");const n=LB[i]+read(LE[i]),di=decode(dt);if(di>=DB.length)throw Error("distance code");const dist=DB[di]+read(DE[di]);if(dist>out.length)throw Error("distance");for(let k=0;k<n;k++)put(out[out.length-dist]);}}
 }while(!last);
 const trailer=(bp+7)>>3,read32=p=>(data[p]|data[p+1]<<8|data[p+2]<<16|data[p+3]<<24)>>>0;
 if(trailer+8!==data.length)throw Error('gzip member or trailing data');
 if(read32(trailer+4)!==(out.length>>>0))throw Error("gzip size");
 let crc=0xffffffff;for(const byte of out){crc^=byte;for(let k=0;k<8;k++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;if(crc!==read32(trailer))throw Error("gzip crc");
 return out;
};
const EXPECTED={"exploration/recovered_second_frontier001/winning_attack/center_attack_pilot001/proposal_manifest.json":{"bytes":4413,"sha256":"174023d6e222f83fd30772b774ab46a74fba39d1c2c96754c5857d118531ff6d"},"exploration/recovered_second_frontier001/winning_attack/center_attack_pilot001/authority.py":{"bytes":1846,"sha256":"e7f12fcb4f94a7bb43239ce9cf93484830bfdfac848cca7be08d2447d2080fa7"},"exploration/recovered_second_frontier001/winning_attack/center_attack_pilot001/search.py":{"bytes":11164,"sha256":"3062b6de8678d1365f102d5f9335db28af74d48ec3531cbea7a75d6e2bb603c7"},"exploration/recovered_second_frontier001/winning_attack/center_attack_pilot001/verify.py":{"bytes":9183,"sha256":"65378bbfc16518141e3265cb2047cd519a34d86361df5bcb70a52eea1763f386"},"exploration/recovered_second_frontier001/winning_attack/center_attack_pilot001/preflight.py":{"bytes":6096,"sha256":"886683d2bb2994c7786d5ccae5a276600d9462c8c83ccb443d270c5ad794c5f8"},"exploration/recovered_second_frontier001/winning_attack/center_attack_pilot001/driver.py":{"bytes":12614,"sha256":"a960aef9e171fbea629164201940cf841ea65224cd6904b60572ae8ac4a0f85e"},"exploration/recovered_second_frontier001/winning_attack/center_attack_pilot001/geometry.json":{"bytes":115402,"sha256":"b6ca19dfd18d9437ac9a5d3b9c29ab0fa6303ba80058f41fde95b03cc2a8f24b"},"ordinary-5x5x5/FiveCube/Board.lean":{"bytes":5812,"sha256":"480929caf2492ffe73628a6e407646e7291c40e7202d4b73a24ce16202a9e9f3"},"ordinary-5x5x5/FiveCube/Openings.lean":{"bytes":5731,"sha256":"786a829f2c74b8f342c80591862eec2b17f6a1f21382820d3f9e264ed5c3468e"},"ordinary-5x5x5/FiveCube/Census.lean":{"bytes":2394,"sha256":"c09ad645317b86ea136a18a662202324fefc9fe66acb19e3e52b08117f1a3a04"},"ordinary-5x5x5/FiveCube/Greedy.lean":{"bytes":8547,"sha256":"c42bc98c1959249e8cd13f296adbef8816ec93971bc0f5cbb6c963ec41eab25a"},"TicTacToe/Common/Ordinary.lean":{"bytes":3038,"sha256":"8827d036623b19dcebdf696faff98bae0f1dc63c71db5c89d34121139e355836"},"TicTacToe/Common/OrdinaryMoves.lean":{"bytes":7880,"sha256":"0b525bb797d25d52fdf865dc35b6a25da56cf7fad1a5316847700b0946ba6160"},"TicTacToe/Common/OrdinaryAcross.lean":{"bytes":8100,"sha256":"638cbab9c2dfa1c7861d6266f1bacdc99c52f1f92a604c37c3e9f2f384dc64d0"},"TicTacToe/Common/OrdinaryNode.lean":{"bytes":9143,"sha256":"c4d52ffba6cf1d59b7503f1ea096cc2bd47a21d9b3066259ec2cb185683b65a8"},"ordinary-5x5x5/ELEVEN.md":{"bytes":12032,"sha256":"37519fe444752dda640b23f228893883514df3881f95915dc1780d38ad26df7b"},"ordinary-5x5x5/CORE-STRUCTURE.md":{"bytes":3761,"sha256":"403ca05de299c29f8c6849441c6745914be0d90c94d8df99146b82d1aff165b7"},"ordinary-5x5x5/CORE-THREAT.md":{"bytes":5332,"sha256":"32cadc2afa4a15adc89fd4e1468af4df87c5b98f55eaca1448210e29c881f561"},"ordinary-5x5x5/POTENTIAL.md":{"bytes":2883,"sha256":"80d8bfa3e1e8b48f402bba8d1886d13940c3474a46fcb39479083cdc1a5f17b6"}};
const MANIFEST_SHA='174023d6e222f83fd30772b774ab46a74fba39d1c2c96754c5857d118531ff6d';


const LIMIT_RAW=64*1024*1024, LIMIT_GZIP=16*1024*1024;
const ok=(v,m)=>{if(!v)throw Error(m);};
const integer=(n,a,b)=>Number.isSafeInteger(n)&&n>=a&&n<=b;
const hex64=s=>typeof s==="string"&&/^[0-9a-f]{64}$/.test(s);
function ordered(v){if(Array.isArray(v))return v.map(ordered);if(v&&typeof v==="object")return Object.fromEntries(Object.keys(v).sort().map(k=>[k,ordered(v[k])]));return v;}
const canonical=v=>JSON.stringify(ordered(v));
const equal=(a,b)=>canonical(a)===canonical(b);
function b64(s){
 ok(typeof s==="string"&&s.length%4===0&&/^[A-Za-z0-9+/]*={0,2}$/.test(s),"invalid base64");
 const abc="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/",out=[];
 for(let i=0;i<s.length;i+=4){
  const a=abc.indexOf(s[i]),b=abc.indexOf(s[i+1]),c=abc.indexOf(s[i+2]),d=abc.indexOf(s[i+3]);
  ok(a>=0&&b>=0,"base64 prefix");out.push((a<<2)|(b>>4));
  if(s[i+2]==="="){ok(s[i+3]==="="&&i+4===s.length&&(b&15)===0,"base64 padding");}
  else {ok(c>=0,"base64 digit");out.push(((b&15)<<4)|(c>>2));
   if(s[i+3]==="=")ok(i+4===s.length&&(c&3)===0,"base64 padding");
   else {ok(d>=0,"base64 digit");out.push(((c&3)<<6)|d);}
  }
 }
 return out;
}
function textOf(a){
 const parts=[],chunk=[];const put=n=>{chunk.push(n);if(chunk.length>=4096){parts.push(String.fromCharCode(...chunk));chunk.length=0;}};
 for(let i=0;i<a.length;){
  const b=a[i++];let n,k,min;
  if(b<128){put(b);continue;}
  if(b>=194&&b<=223){n=b&31;k=1;min=128;}
  else if(b>=224&&b<=239){n=b&15;k=2;min=2048;}
  else if(b>=240&&b<=244){n=b&7;k=3;min=65536;}
  else throw Error("invalid UTF-8 head");
  for(let j=0;j<k;j++){ok(i<a.length&&(a[i]&192)===128,"invalid UTF-8 continuation");n=(n<<6)|(a[i++]&63);}
  ok(n>=min&&n<=0x10ffff&&!(n>=0xd800&&n<=0xdfff),"invalid UTF-8 scalar");
  if(n<65536)put(n);else {n-=65536;put(0xd800+(n>>10));put(0xdc00+(n&1023));}
 }
 if(chunk.length)parts.push(String.fromCharCode(...chunk));return parts.join("");
}
function checked(a,p,label){ok(p&&integer(p.bytes,0,LIMIT_RAW)&&hex64(p.sha256),"invalid pin "+label);ok(a.length===p.bytes&&sha(a)===p.sha256,"hash/length mismatch "+label);return a;}
function safeName(s){ok(typeof s==="string"&&s.length&&s.length<2048&&!s.startsWith("/")&&!s.includes("\\")&&s.split("/").every(x=>x&&x!=="."&&x!==".."&&x!=="__proto__"),"unsafe member name");return s;}
function checkPins(p){ok(equal(p,EXPECTED),"changed pilot input pins");}
function jsonFile(files,name,required=true){const f=files[name];if(!f){ok(!required,"missing file "+name);return null;}return JSON.parse(textOf(checked(b64(f.content),f,name)));}
function records(files,name){const f=files[name];if(!f)return{rows:[],partial_bytes:0};const raw=textOf(checked(b64(f.content),f,name));const e=raw.lastIndexOf("\n")+1;return{rows:raw.slice(0,e).split("\n").filter(Boolean).map(x=>JSON.parse(x)),partial_bytes:utf8(raw.slice(e)).length};}


const BITS=Array.from({length:125},(_,p)=>1n<<BigInt(p)),FULL=(1n<<125n)-1n;
const count=n=>{let k=0;while(n){n&=n-1n;k++;}return k;};
const cells=n=>{const out=[];for(let p=0;p<125;p++)if(n&BITS[p])out.push(p);return out;};
const LINES=[];
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const d=[dx,dy,dz];if(!d.some(Boolean)||d.find(x=>x!==0)<0)continue;
 for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
  const a=[x,y,z];if(a.some((v,i)=>v+4*d[i]<0||v+4*d[i]>=5))continue;
  let mask=0n;for(let k=0;k<5;k++)mask|=BITS[25*(x+k*dx)+5*(y+k*dy)+z+k*dz];LINES.push(mask);
 }
}
ok(LINES.length===109&&new Set(LINES.map(String)).size===109,"line geometry");
const won=x=>LINES.some(l=>(l&x)===l);
function tips(x,o){let t=0n;for(const l of LINES)if(!(l&o)){const e=l&~x;if(e&&!(e&(e-1n)))t|=e;}return t;}
function board(s){ok(typeof s==="string"&&/^0x[0-9a-f]+$/.test(s),"mask syntax");const x=BigInt(s);ok(x<=FULL&&"0x"+x.toString(16)===s,"noncanonical mask");return x;}
function verifyProof(p,oExpected){
 ok(p&&p.format==="CENTER-X-ORDINARY-WIN-DAG-V1"&&p.o_representative===oExpected,"proof root metadata");
 checkPins(p.input_pins);const nodes=p.nodes;ok(nodes&&typeof nodes==="object"&&!Array.isArray(nodes),"nodes");
 const ids=Object.keys(nodes);ok(ids.length<=2500,"pilot proof node cap");
 const depths=new Map(),active=new Set(),kinds={};
 const extras={win:[],fork:["tips"],force:["child","hole"],branch:["children"]};
 function visit(id){
  if(depths.has(id))return depths.get(id);
  ok(hex64(id)&&Object.prototype.hasOwnProperty.call(nodes,id)&&!active.has(id),"missing/cyclic node");
  const n=nodes[id];ok(n&&typeof n==="object"&&hex64(id)&&sha(utf8(canonical(n)))===id,"node hash");
  ok(Object.prototype.hasOwnProperty.call(extras,n.kind),"node kind");
  ok(equal(Object.keys(n).sort(),["x","o","kind","play",...extras[n.kind]].sort()),"node fields");
  const x=board(n.x),o=board(n.o);ok(!(x&o)&&count(x)===count(o)&&!won(x)&&!won(o),"completed/invalid board");
  ok(integer(n.play,0,124)&&!((x|o)&BITS[n.play]),"illegal X play");
  const after=x|BITS[n.play];active.add(id);let depth;
  function child(c,q){
   ok(Object.prototype.hasOwnProperty.call(nodes,c),"missing child");
   ok(nodes[c].x==="0x"+after.toString(16)&&nodes[c].o==="0x"+(o|BITS[q]).toString(16),"wrong child board");
   return visit(c);
  }
  if(n.kind==="win"){ok(won(after),"nonwinning win");depth=1;}
  else{
   const free=FULL^(after|o);ok(!won(after)&&free&&!tips(o,after),"O win precedes continuation");
   if(n.kind==="fork"){
    ok(Array.isArray(n.tips)&&n.tips.length===2&&n.tips.every(q=>integer(q,0,124))&&n.tips[0]<n.tips[1],"fork tips");
    ok(n.tips.every(q=>(free&BITS[q])&&won(after|BITS[q])),"false fork");depth=2;
   }else if(n.kind==="force"){
    ok(integer(n.hole,0,124)&&(free&BITS[n.hole])&&won(after|BITS[n.hole]),"false force");depth=1+child(n.child,n.hole);
   }else{
    ok(n.children&&typeof n.children==="object"&&!Array.isArray(n.children),"children");
    const legal=cells(free);ok(equal(Object.keys(n.children).sort(),legal.map(String).sort()),"missing O reply");
    depth=1+Math.max(...legal.map(q=>child(n.children[String(q)],q)));
   }
  }
  ok(depth<=63-count(x),"impossible proof depth");active.delete(id);depths.set(id,depth);kinds[n.kind]=(kinds[n.kind]||0)+1;return depth;
 }
 for(const id of ids)visit(id);
 let depth=null,status="UNKNOWN";
 if(p.root!==null){ok(nodes[p.root]&&nodes[p.root].x==="0x"+BITS[62].toString(16)&&nodes[p.root].o==="0x"+BITS[oExpected].toString(16),"wrong opening root");depth=visit(p.root);status="PROVED_X_WIN";}
 ok(p.status===status,"proof status mismatch");
 return{nodes:ids.length,kinds,maximum_remaining_x_moves:Math.max(0,...depths.values()),o_representative:oExpected,status,root_remaining_x_moves:depth,root_certificate:p.root,complete_center_opening_claimed:false};
}
function compareReport(r,derived){for(const key of Object.keys(derived))ok(equal(r[key],derived[key]),"report mismatch "+key);}
function inspectFiles(files,o){
 const preflight=jsonFile(files,"preflight.json",false),proof=jsonFile(files,"proof.json",false);
 if(preflight){ok(preflight.format==="CENTER-X-PILOT-PREFLIGHT-V1"&&preflight.preflight_passed===true,"preflight");checkPins(preflight.input_pins);ok(equal(preflight.geometry,{lines:109,motions:192,first_o_replies:124,first_o_orbits:5,x2_orbit_representatives:147}),"preflight geometry");}
 const out={o_representative:o,preflight_present:!!preflight,proof_present:!!proof,complete_center_opening_claimed:false};
 if(!proof)return out;
 const derived=verifyProof(proof,o);Object.assign(out,derived,{independent_v8_ordinary_dag_replay:true});
 const lease=jsonFile(files,"lease.json");ok(lease.format==="CENTER-X-PILOT-LEASE-V1"&&lease.o_representative===o&&lease.positive_only===true,"lease");checkPins(lease.input_pins);
 const verified=jsonFile(files,"verified.json");compareReport(verified,derived);checkPins(verified.input_pins);
 ok(equal(verified.proof_file,{bytes:files["proof.json"].bytes,sha256:files["proof.json"].sha256}),"proof file pin");
 const fresh=jsonFile(files,"fresh_process_verified.json",false);if(fresh)compareReport(fresh,derived);out.fresh_python_report_present=!!fresh;
 const progress=jsonFile(files,"progress.json");checkPins(progress.input_pins);
 ok(progress.o_representative===o&&progress.root_status===derived.status&&progress.root_certificate===proof.root&&progress.proof_nodes===derived.nodes&&progress.whole_opening_claimed===false,"progress proof metadata");
 out.elapsed_seconds=progress.elapsed_seconds;out.fresh_journal_replay_complete=progress.fresh_replay_complete;out.visits_this_run=progress.visits_this_run;
 const attempts=records(files,"attempts.jsonl"),reasons={},statuses={},horizons={},x2=new Set();let seconds=0,visits=0,rootAttempts=0,warmups=0,capSmall=0;
 for(const a of attempts.rows){
  if(a.phase==="known_trace_lemma"){warmups++;continue;}
  ok(a.phase==="root"&&a.task&&a.result&&hex64(a.plan_sha256),"attempt schema");
  const r=a.result;ok(["UNKNOWN","PROVED_X_WIN"].includes(r.status),"attempt result");
  if(r.status==="PROVED_X_WIN")ok(r.root===proof.root&&proof.root!==null,"positive attempt root");
  rootAttempts++;reasons[r.reason]=(reasons[r.reason]||0)+1;statuses[r.status]=(statuses[r.status]||0)+1;horizons[a.task.absolute_x_horizon]=(horizons[a.task.absolute_x_horizon]||0)+1;x2.add(a.task.x2);
  seconds+=r.seconds;visits+=r.visits;if(r.reason==="Proof-node cap reached"&&r.visits<=16)capSmall++;
 }
 out.root_attempts=rootAttempts;out.warmup_attempts=warmups;out.attempt_statuses=statuses;out.unknown_or_positive_reasons=reasons;out.horizons=horizons;out.x2_choices=[...x2].sort((a,b)=>a-b);out.recorded_attempt_seconds=seconds;out.recorded_attempt_visits=visits;out.node_cap_immediate_attempts=capSmall;out.attempt_partial_bytes=attempts.partial_bytes;
 const journal=records(files,"positive.jsonl"),journalIDs=new Set();for(const row of journal.rows){ok(hex64(row.id)&&sha(utf8(canonical(row.node)))===row.id,"journal node hash");journalIDs.add(row.id);}
 out.complete_positive_records=journal.rows.length;out.positive_partial_bytes=journal.partial_bytes;out.journal_and_proof_node_ids_equal=equal([...journalIDs].sort(),Object.keys(proof.nodes).sort());
 out.proof_pool_saturated=derived.nodes===2500||!!reasons["Proof-node cap reached"];
 return out;
}


function base64Of(a){const abc="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";let s="";for(let i=0;i<a.length;i+=3){const x=a[i],y=i+1<a.length?a[i+1]:0,z=i+2<a.length?a[i+2]:0;s+=abc[x>>2]+abc[((x&3)<<4)|(y>>4)]+(i+1<a.length?abc[((y&15)<<2)|(z>>6)]:"=")+(i+2<a.length?abc[z&63]:"=");}return s;}
function decode(log,options){
 ok(typeof log==="string"&&options&&[0,1,2,7,12].includes(options.o),"one exact first-O job required");
 const active=new Map(),complete=[],incomplete=[],orphans=[];
 const marker=/(?:^|\s)(CENTER_ATTACK_BUNDLE_BEGIN|CENTER_ATTACK_BUNDLE_CHUNK|CENTER_ATTACK_BUNDLE_END) (.*)$/;
 for(const line of log.split(/\r?\n/)){
  const match=line.match(marker);if(!match)continue;const kind=match[1],rest=match[2];
  if(kind.endsWith("_BEGIN")){
   const h=JSON.parse(rest);ok(typeof h.label==="string"&&/^[a-zA-Z0-9_]+$/.test(h.label),"bundle label");
   ok(h.source_proof_claimed===false&&integer(h.json?.bytes,1,LIMIT_RAW)&&hex64(h.json.sha256),"raw header");
   ok(integer(h.gzip?.bytes,18,LIMIT_GZIP)&&hex64(h.gzip.sha256),"gzip header");
   ok(h.base64_bytes===4*Math.ceil(h.gzip.bytes/3)&&h.chunks===Math.ceil(h.base64_bytes/6000),"chunk header");
   if(active.has(h.label))incomplete.push({label:h.label,reason:"restarted before END",received:active.get(h.label).chunks.size});
   active.set(h.label,{header:h,chunks:new Map()});
  }else if(kind.endsWith("_CHUNK")){
   const c=rest.match(/^([a-zA-Z0-9_]+) ([0-9]+) ([A-Za-z0-9+/=]+)$/);ok(c,"chunk syntax");
   const a=active.get(c[1]);if(!a){orphans.push({label:c[1],kind:"chunk",index:Number(c[2])});continue;}
   const i=Number(c[2]);ok(integer(i,0,a.header.chunks-1)&&c[3].length<=6000,"chunk range");
   if(a.chunks.has(i))ok(a.chunks.get(i)===c[3],"conflicting duplicate chunk");a.chunks.set(i,c[3]);
  }else{
   const e=rest.match(/^([a-zA-Z0-9_]+) ([0-9a-f]{64})$/);ok(e,"END syntax");
   const a=active.get(e[1]);if(!a){orphans.push({label:e[1],kind:"end"});continue;}
   ok(e[2]===a.header.json.sha256,"END digest");active.delete(e[1]);
   if(a.chunks.size!==a.header.chunks){incomplete.push({label:e[1],reason:"missing chunks",received:a.chunks.size,expected:a.header.chunks});continue;}
   const encoded=Array.from({length:a.header.chunks},(_,i)=>a.chunks.get(i)).join("");
   ok(encoded.length===a.header.base64_bytes,"base64 size");
   const compressed=checked(b64(encoded),a.header.gzip,"gzip "+e[1]);
   ok(!(compressed[3]&0xe0),"reserved gzip flags");
   const raw=checked(inflate(encoded,a.header.json.bytes),a.header.json,"raw "+e[1]);
   const p=JSON.parse(textOf(raw));ok(p.format==="CENTER-X-PILOT-RECOVERY-BUNDLE-V1"&&p.label===e[1]&&p.files&&p.metadata,"bundle payload");
   if(p.metadata.input_pins)checkPins(p.metadata.input_pins);
   else ok(p.metadata.manifest_sha256===MANIFEST_SHA,"bundle authority");
   for(const [name,f] of Object.entries(p.files)){safeName(name);ok(f.encoding==="base64","member encoding");checked(b64(f.content),f,name);}
   complete.push({header:a.header,payload:p});
  }
 }
 for(const [label,a] of active)incomplete.push({label,reason:"missing END",received:a.chunks.size,expected:a.header.chunks});
 let final=null,assembled=[],canAssemble=true;const fragments=[];
 for(const item of complete){
  const p=item.payload,m=p.metadata;
  if(m.candidate_resume_only===true){
   ok(integer(m.journal_start,0,128*1024*1024)&&integer(m.journal_end,m.journal_start,128*1024*1024),"delta offsets");
   const f=p.files["positive_suffix.jsonl"];ok(f&&f.bytes===m.journal_end-m.journal_start,"delta size");
   ok(m.journal_prefix?.bytes===m.journal_end&&hex64(m.journal_prefix.sha256),"delta prefix pin");
   const progress=jsonFile(p.files,"progress.json");checkPins(progress.input_pins);ok(progress.o_representative===options.o&&progress.whole_opening_claimed===false,"delta progress");
   const bytes=b64(f.content);fragments.push({start:m.journal_start,end:m.journal_end,prefix:m.journal_prefix,member:f,progress});
   if(canAssemble&&assembled.length===m.journal_start){assembled=assembled.concat(bytes);checked(assembled,m.journal_prefix,"assembled delta");}
   else if(canAssemble&&assembled.length>=m.journal_end){checked(assembled.slice(0,m.journal_end),m.journal_prefix,"overlapping prefix");}
   else canAssemble=false;
  }else {ok(m.raw_recovery_only===true,"unknown bundle role");final=item;}
 }
 if(final&&final.payload.files["positive.jsonl"]){
  const journal=b64(final.payload.files["positive.jsonl"].content);
  for(const f of fragments){ok(f.end<=journal.length,"final journal shorter than delta");checked(journal.slice(0,f.end),f.prefix,"final delta prefix");}
 }
 const summary=final?inspectFiles(final.payload.files,options.o):{o_representative:options.o,proof_present:false,complete_center_opening_claimed:false};
 summary.completed_envelopes=complete.length;summary.incomplete_envelopes=incomplete.length;summary.orphan_records=orphans.length;
 summary.incremental_prefix_bytes=canAssemble?assembled.length:0;
 return {
  format:"CENTER-X-V8-DECODE-AND-ORDINARY-CHECK-V1",manifest_sha256:MANIFEST_SHA,summary,
  envelopes:complete.map(x=>({header:x.header,metadata:x.payload.metadata,members:Object.fromEntries(Object.entries(x.payload.files).map(([k,v])=>[k,{bytes:v.bytes,sha256:v.sha256}]))})),
  incomplete,orphans,final_files:final?final.payload.files:null,
  incremental_fragments:final?[]:fragments,
  reconstructed_positive_prefix:!final&&canAssemble&&assembled.length?{encoding:"base64",bytes:assembled.length,sha256:sha(assembled),content:base64Of(assembled)}:null
 };
}
return {decode,verifyProof,expectedInputPins:EXPECTED,expectedManifestSha256:MANIFEST_SHA,metadata:bytes=>({bytes:bytes.length,sha256:sha(bytes)}),fileBytes:f=>checked(b64(f.content),f,"file"),fileText:f=>textOf(checked(b64(f.content),f,"file"))};
})()
