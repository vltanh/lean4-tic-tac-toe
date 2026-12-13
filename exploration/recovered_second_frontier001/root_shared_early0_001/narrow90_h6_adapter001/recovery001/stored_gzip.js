function narrow90StoredGzip(bytes){
 const chunks=[new Uint8Array([31,139,8,0,0,0,0,0,0,255])];let used=0;
 do{const n=Math.min(65535,bytes.length-used),last=used+n===bytes.length;chunks.push(new Uint8Array([last?1:0,n&255,n>>>8,(~n)&255,((~n)>>>8)&255]));chunks.push(bytes.slice(used,used+n));used+=n;if(last)break;}while(true);
 let crc=0xffffffff;for(const byte of bytes){crc^=byte;for(let k=0;k<8;k++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
 chunks.push(new Uint8Array([crc&255,crc>>>8&255,crc>>>16&255,crc>>>24,bytes.length&255,bytes.length>>>8&255,bytes.length>>>16&255,bytes.length>>>24]));
 const out=new Uint8Array(chunks.reduce((n,c)=>n+c.length,0));let at=0;for(const c of chunks){out.set(c,at);at+=c.length;}return out;
}
