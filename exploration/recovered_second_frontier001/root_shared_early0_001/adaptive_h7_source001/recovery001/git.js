// Pure JavaScript SHA-1 and Git blob hashing. No native, Node, file or network dependencies.
// eval(source) returns {sha1Bytes, gitBlob, utf8Bytes}.
(() => {
"use strict";
function utf8Bytes(text) {
 if(typeof text!=="string") throw new TypeError("expected string");
 const out=[];
 for(let i=0;i<text.length;i++) {
  let c=text.charCodeAt(i);
  if(c>=0xd800&&c<=0xdbff) {
   const d=text.charCodeAt(i+1);
   if(d>=0xdc00&&d<=0xdfff){c=0x10000+((c-0xd800)<<10)+(d-0xdc00);i++;}
   else c=0xfffd;
  } else if(c>=0xdc00&&c<=0xdfff) c=0xfffd;
  if(c<128) out.push(c);
  else if(c<2048) out.push(192|(c>>6),128|(c&63));
  else if(c<65536) out.push(224|(c>>12),128|((c>>6)&63),128|(c&63));
  else out.push(240|(c>>18),128|((c>>12)&63),128|((c>>6)&63),128|(c&63));
 }
 return out;
}
function bytesOf(raw) {
 if(typeof raw==="string") return utf8Bytes(raw);
 if(!Array.isArray(raw)&&!(raw instanceof Uint8Array)) throw new TypeError("expected bytes");
 if(raw instanceof Uint8Array) return raw;
 for(const x of raw) if(!Number.isInteger(x)||x<0||x>255) throw new TypeError("invalid byte");
 return Uint8Array.from(raw);
}
function sha1Bytes(raw) {
 const input=bytesOf(raw),n=input.length;
 if(!Number.isSafeInteger(n*8)) throw new RangeError("input too long");
 const bits=n*8, a=new Uint8Array(Math.ceil((n+9)/64)*64);
 a.set(input);a[n]=0x80;
 const hi=Math.floor(bits/4294967296),lo=bits>>>0;
 let p=a.length-8;
 for(let s=24;s>=0;s-=8)a[p++]=(hi>>>s)&255;
 for(let s=24;s>=0;s-=8)a[p++]=(lo>>>s)&255;
 let h0=0x67452301,h1=0xefcdab89,h2=0x98badcfe,h3=0x10325476,h4=0xc3d2e1f0;
 const w=new Int32Array(80),rol=(x,s)=>(x<<s)|(x>>>(32-s));
 for(let off=0;off<a.length;off+=64) {
  for(let i=0;i<16;i++) {
   const j=off+4*i;
   w[i]=(a[j]<<24)|(a[j+1]<<16)|(a[j+2]<<8)|a[j+3];
  }
  for(let i=16;i<80;i++)w[i]=rol(w[i-3]^w[i-8]^w[i-14]^w[i-16],1);
  let A=h0,B=h1,C=h2,D=h3,E=h4;
  for(let i=0;i<80;i++) {
   let f,k;
   if(i<20){f=(B&C)|(~B&D);k=0x5a827999;}
   else if(i<40){f=B^C^D;k=0x6ed9eba1;}
   else if(i<60){f=(B&C)|(B&D)|(C&D);k=0x8f1bbcdc;}
   else{f=B^C^D;k=0xca62c1d6;}
   const t=(rol(A,5)+f+E+k+w[i])|0;
   E=D;D=C;C=rol(B,30);B=A;A=t;
  }
  h0=(h0+A)|0;h1=(h1+B)|0;h2=(h2+C)|0;h3=(h3+D)|0;h4=(h4+E)|0;
 }
 return [h0,h1,h2,h3,h4].map(x=>(x>>>0).toString(16).padStart(8,"0")).join("");
}
function gitBlob(raw) {
 const data=bytesOf(raw),header=utf8Bytes("blob "+data.length+"\0");
 const joined=new Uint8Array(header.length+data.length);
 joined.set(header);joined.set(data,header.length);
 return sha1Bytes(joined);
}
return {sha1Bytes,gitBlob,utf8Bytes};
})()
