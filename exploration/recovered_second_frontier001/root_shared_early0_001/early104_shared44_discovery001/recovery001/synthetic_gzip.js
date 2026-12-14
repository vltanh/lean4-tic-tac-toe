function sharedEarly104SyntheticGzip(raw){
"use strict";
if((!Array.isArray(raw)&&!(raw instanceof Uint8Array))||raw.length>4*1048576)throw Error("Synthetic gzip part bound");raw=Uint8Array.from(raw);
const n=raw.length,buf=new Uint8Array(n+Math.ceil(n/8)+65536);let at=10,word=0,bits=0;
buf.set([31,139,8,0,0,0,0,0,0,255]);
function put(v,k){word|=v<<bits;bits+=k;while(bits>=8){buf[at++]=word&255;word>>>=8;bits-=8;}}
function rev(v,k){let r=0;for(let j=0;j<k;j++){r=(r<<1)|(v&1);v>>>=1;}return r;}
function sym(s){if(s<144)put(rev(s+48,8),8);else if(s<256)put(rev(s-144+400,9),9);else if(s<280)put(rev(s-256,7),7);else put(rev(s-280+192,8),8);}
const lb=[3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258];
const le=[0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0];
const db=[1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577];
const de=[0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13];
const heads=new Int32Array(65536),prev=new Int32Array(n);heads.fill(-1);prev.fill(-1);
const hash=i=>(raw[i]*251+raw[i+1]*17+raw[i+2])&65535;
function insert(i){if(i+2<n){const h=hash(i);prev[i]=heads[h];heads[h]=i;}}
put(3,3);
for(let i=0;i<n;){
 let best=0,where=-1;
 if(i+2<n){let p=heads[hash(i)],steps=0;const stop=Math.max(0,i-32768),limit=Math.min(258,n-i);
  while(p>=stop&&p>=0&&steps++<64){if(raw[p]===raw[i]&&raw[p+best]===raw[i+best]){let k=0;while(k<limit&&raw[p+k]===raw[i+k])k++;if(k>best){best=k;where=p;if(best===limit)break;}}p=prev[p];}}
 if(best>=3){let li=0;while(li+1<lb.length&&lb[li+1]<=best)li++;sym(257+li);put(best-lb[li],le[li]);const distance=i-where;let di=0;while(di+1<db.length&&db[di+1]<=distance)di++;put(rev(di,5),5);put(distance-db[di],de[di]);for(let j=0;j<best;j++)insert(i+j);i+=best;}
 else{sym(raw[i]);insert(i);i++;}
}
sym(256);if(bits)buf[at++]=word&255;
const table=new Uint32Array(256);for(let j=0;j<256;j++){let c=j;for(let k=0;k<8;k++)c=(c>>>1)^((c&1)?0xedb88320:0);table[j]=c>>>0;}
let crc=0xffffffff;for(const b of raw)crc=table[(crc^b)&255]^(crc>>>8);crc=(crc^0xffffffff)>>>0;
function footer(out,pos){for(let j=0;j<4;j++)out[pos+j]=(crc>>>(8*j))&255;for(let j=0;j<4;j++)out[pos+4+j]=(n>>>(8*j))&255;}
const blocks=Math.max(1,Math.ceil(n/65535)),storedLen=18+5*blocks+n;
if(at+8>storedLen){const out=new Uint8Array(storedLen);out.set(buf.subarray(0,10));let p=10,off=0;for(let j=0;j<blocks;j++){const len=Math.min(65535,n-off);out[p++]=j===blocks-1?1:0;out[p++]=len&255;out[p++]=len>>>8;out[p++]=(~len)&255;out[p++]=((~len)>>>8)&255;out.set(raw.subarray(off,off+len),p);p+=len;off+=len;}footer(out,p);return out;}
footer(buf,at);return buf.slice(0,at+8);
}