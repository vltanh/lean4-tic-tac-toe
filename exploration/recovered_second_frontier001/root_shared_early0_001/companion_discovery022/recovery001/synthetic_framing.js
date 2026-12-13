function frameCompanion022SyntheticBundle(bundle,u,changeHeader){
"use strict";
const raw=u.bytes(u.encoded(bundle)),n=raw.length,count=Math.max(1,Math.ceil(n/65535)),out=new Uint8Array(10+n+5*count+8);out.set([31,139,8,0,0,0,0,0,0,255]);let p=10,at=0;
for(let i=0;i<count;i++){const k=Math.min(65535,n-at);out[p++]=i===count-1?1:0;out[p++]=k&255;out[p++]=k>>>8;out[p++]=(~k)&255;out[p++]=((~k)>>>8)&255;out.set(raw.subarray(at,at+k),p);p+=k;at+=k;}
let crc=0xffffffff;for(const b of raw){crc^=b;for(let j=0;j<8;j++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;for(let i=0;i<4;i++)out[p++]=(crc>>>(8*i))&255;for(let i=0;i<4;i++)out[p++]=(n>>>(8*i))&255;
const header={format:"COMPANION-DISCOVERY-LOG-V1",candidate_only:true,complete_source:false,gzip:u.rawMeta(out),raw:u.rawMeta(raw),members:Object.keys(bundle.members).length,member_bytes:bundle.member_bytes,skipped_files:bundle.skipped_files,chunk_characters:8192};
if(changeHeader)changeHeader(header);
const b64=u.b64encode(out),lines=["COMPANION_DISCOVERY_BEGIN "+u.encoded(header).trimEnd()];for(let i=0;i<b64.length;i+=8192)lines.push("COMPANION_DISCOVERY_CHUNK "+i/8192+" "+b64.slice(i,i+8192));lines.push("COMPANION_DISCOVERY_END "+header.gzip.sha256);
return{log:"\ufeff"+lines.map(line=>"2026-12-13T00:00:00.0000000Z "+line).join("\n")+"\n",gzip:u.rawMeta(out),raw:u.rawMeta(raw)};
}
