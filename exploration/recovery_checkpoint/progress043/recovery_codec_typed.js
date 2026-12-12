// Pure JavaScript recovery helpers. No file, network, Node or native dependencies.
// Typed-array revision: bounded decompression and SHA buffers avoid boxed-byte arrays.
// eval(source) returns {sha256Bytes, utf8Bytes, gunzip64}. gunzip64 checks gzip CRC and ISIZE.
function sha256Bytes(input) {
 const n=input.length, a=new Uint8Array(Math.ceil((n+9)/64)*64), bitlo=(n*8)>>>0, bithi=Math.floor(n/0x20000000)>>>0;
 a.set(input);a[n]=128;let padding=a.length-8;
 for(let i=3;i>=0;i--)a[padding++]=(bithi>>>(8*i))&255;
 for(let i=3;i>=0;i--)a[padding++]=(bitlo>>>(8*i))&255;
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
function utf8Bytes(s){const text=unescape(encodeURIComponent(s)),out=new Uint8Array(text.length);for(let i=0;i<text.length;i++)out[i]=text.charCodeAt(i);return out;}
function gunzip64(s) {
 const abc="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
 const clean=s.replace(/\s/g,"");if(clean.length%4||! /^[A-Za-z0-9+/]*={0,2}$/.test(clean))throw Error("base64");
 const tail=clean.endsWith("==")?2:clean.endsWith("=")?1:0,data=new Uint8Array(clean.length/4*3-tail);let buf=0,bits=0,filled=0;
 for(const c of clean){if(c==="=")break;const v=abc.indexOf(c);buf=(buf<<6)|v;bits+=6;if(bits>=8){bits-=8;data[filled++]=(buf>>>bits)&255;}}
 if(filled!==data.length||data.length<18)throw Error("gzip input size");
 if(data[0]!==31||data[1]!==139||data[2]!==8)throw Error("gzip header");
 let pos=10,flags=data[3];if(flags&224)throw Error("gzip reserved flags");
 if(flags&4){const n=data[pos]|(data[pos+1]<<8);pos+=n+2;}
 if(flags&8){while(pos<data.length&&data[pos++]);}if(flags&16){while(pos<data.length&&data[pos++]);}if(flags&2)pos+=2;
 if(pos>data.length-8)throw Error("gzip header length");
 const sizeAt=data.length-4,size=(data[sizeAt]|data[sizeAt+1]<<8|data[sizeAt+2]<<16|data[sizeAt+3]<<24)>>>0;
 if(size>268435456)throw Error("gzip output limit");
 let used=0;const output=new Uint8Array(size),put=value=>{if(used>=size)throw Error("gzip output overflow");output[used++]=value;};
 let bp=pos*8;
 const read=n=>{let v=0;for(let i=0;i<n;i++){if(bp>=data.length*8)throw Error("truncated");v|=((data[bp>>3]>>(bp&7))&1)<<i;bp++;}return v;};
 const huff=lens=>{const max=Math.max(...lens),cnt=Array(max+1).fill(0),next=Array(max+1).fill(0),maps=Array.from({length:max+1},()=>new Map());for(const x of lens)if(x)cnt[x]++;let code=0;for(let n=1;n<=max;n++){code=(code+(cnt[n-1]||0))<<1;next[n]=code;}for(let i=0;i<lens.length;i++){const n=lens[i];if(!n)continue;let c=next[n]++,r=0;for(let k=0;k<n;k++){r=(r<<1)|(c&1);c>>>=1;}maps[n].set(r,i);}return{max,maps};};
 const decode=t=>{let code=0;for(let n=1;n<=t.max;n++){code|=read(1)<<(n-1);const v=t.maps[n].get(code);if(v!==undefined)return v;}throw Error("invalid Huffman");};
 const LB=[3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258],LE=[0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0],DB=[1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577],DE=[0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13],out=output;
 let last=0;do{
  last=read(1);const type=read(2);
  if(type===0){bp=(bp+7)&~7;const n=read(16),nn=read(16);if((n^nn)!==65535)throw Error("stored lengths");for(let i=0;i<n;i++)put(read(8));continue;}
  let lt,dt;
  if(type===1){lt=huff(Array.from({length:288},(_,i)=>i<144?8:i<256?9:i<280?7:8));dt=huff(Array(32).fill(5));}
  else if(type===2){const nl=read(5)+257,nd=read(5)+1,nc=read(4)+4,order=[16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15],cl=Array(19).fill(0);for(let i=0;i<nc;i++)cl[order[i]]=read(3);const ct=huff(cl),ls=[];while(ls.length<nl+nd){const v=decode(ct);if(v<16)ls.push(v);else{let n,x=0;if(v===16){if(!ls.length)throw Error("repeat");n=read(2)+3;x=ls[ls.length-1];}else if(v===17)n=read(3)+3;else if(v===18)n=read(7)+11;else throw Error("code");for(let k=0;k<n;k++)ls.push(x);}}if(ls.length!==nl+nd)throw Error("length excess");lt=huff(ls.slice(0,nl));dt=huff(ls.slice(nl));}
  else throw Error("block type");
  while(true){const v=decode(lt);if(v<256)put(v);else if(v===256)break;else{const i=v-257;if(i>=LB.length)throw Error("length code");const n=LB[i]+read(LE[i]),di=decode(dt);if(di>=DB.length)throw Error("distance code");const dist=DB[di]+read(DE[di]);if(dist>used)throw Error("distance");for(let k=0;k<n;k++)put(out[used-dist]);}}
 }while(!last);
 const trailer=(bp+7)>>3,read32=p=>(data[p]|data[p+1]<<8|data[p+2]<<16|data[p+3]<<24)>>>0;
 if(trailer+8!==data.length||used!==size||read32(trailer+4)!==(used>>>0))throw Error("gzip size");
 const table=new Uint32Array(256);for(let i=0;i<256;i++){let v=i;for(let k=0;k<8;k++)v=(v>>>1)^((v&1)?0xedb88320:0);table[i]=v;}
 let crc=0xffffffff;for(const byte of out)crc=(crc>>>8)^table[(crc^byte)&255];crc=(crc^0xffffffff)>>>0;if(crc!==read32(trailer))throw Error("gzip crc");
 return out;
}
({sha256Bytes, utf8Bytes, gunzip64});
