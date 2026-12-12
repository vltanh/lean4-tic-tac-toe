function sha1Bytes(input) {
 const n=input.length,total=Math.ceil((n+9)/64)*64,data=new Uint8Array(total);
 data.set(input);data[n]=128;
 const bits=n*8,hi=Math.floor(bits/4294967296),lo=bits>>>0;
 for(let j=0;j<4;j++){data[total-8+j]=(hi>>>(24-8*j))&255;data[total-4+j]=(lo>>>(24-8*j))&255;}
 let h0=0x67452301,h1=0xefcdab89,h2=0x98badcfe,h3=0x10325476,h4=0xc3d2e1f0;
 const w=new Uint32Array(80),rot=(x,s)=>(x<<s)|(x>>>(32-s));
 for(let o=0;o<total;o+=64){
  for(let i=0;i<16;i++){let k=o+4*i;w[i]=((data[k]<<24)|(data[k+1]<<16)|(data[k+2]<<8)|data[k+3])>>>0;}
  for(let i=16;i<80;i++)w[i]=rot(w[i-3]^w[i-8]^w[i-14]^w[i-16],1)>>>0;
  let a=h0,b=h1,c=h2,d=h3,e=h4;
  for(let i=0;i<80;i++){
   let f,k;if(i<20){f=(b&c)|((~b)&d);k=0x5a827999;}else if(i<40){f=b^c^d;k=0x6ed9eba1;}else if(i<60){f=(b&c)|(b&d)|(c&d);k=0x8f1bbcdc;}else{f=b^c^d;k=0xca62c1d6;}
   const t=(rot(a,5)+f+e+k+w[i])>>>0;e=d;d=c;c=rot(b,30)>>>0;b=a;a=t;
  }
  h0=(h0+a)>>>0;h1=(h1+b)>>>0;h2=(h2+c)>>>0;h3=(h3+d)>>>0;h4=(h4+e)>>>0;
 }
 return[h0,h1,h2,h3,h4].map(x=>x.toString(16).padStart(8,"0")).join("");
}
function gitBlobBytes(bytes,codec){
 const header=codec.utf8Bytes("blob "+bytes.length+"\0"),all=new Uint8Array(header.length+bytes.length);
 all.set(header);all.set(bytes,header.length);return sha1Bytes(all);
}
({sha1Bytes,gitBlobBytes});
