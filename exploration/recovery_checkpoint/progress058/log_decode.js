function logLines(log){return log.split(/\r?\n/).map(line=>line.replace(/^\uFEFF/,"").replace(/^\d{4}-\d{2}-\d{2}T\S+\s/,"").trim());}
function base64Bytes(s){
 if(typeof s!=="string"||!s.length||s.length%4||!/^[A-Za-z0-9+/]*={0,2}$/.test(s))throw Error("Invalid base64");
 const pad=s.endsWith("==")?2:s.endsWith("=")?1:0,abc="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/",out=new Uint8Array(s.length/4*3-pad);
 let buffer=0,bits=0,used=0;
 for(let i=0;i<s.length-pad;i++){buffer=(buffer<<6)|abc.indexOf(s[i]);bits+=6;if(bits>=8){bits-=8;out[used++]=(buffer>>>bits)&255;}}
 if(used!==out.length||(bits&&(buffer&((1<<bits)-1))!==0))throw Error("Noncanonical base64");
 return out;
}
function bytes64(data){const abc="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/",chunks=[];let part="";for(let i=0;i<data.length;i+=3){const a=data[i],b=i+1<data.length?data[i+1]:0,c=i+2<data.length?data[i+2]:0;part+=abc[a>>2]+abc[((a&3)<<4)|(b>>4)]+(i+1<data.length?abc[((b&15)<<2)|(c>>6)]:"=")+(i+2<data.length?abc[c&63]:"=");if(part.length>=16384){chunks.push(part);part="";}}if(part)chunks.push(part);return chunks.join("");}
function decodeUtf8(data){const chunks=[];for(let i=0;i<data.length;i+=8192)chunks.push(String.fromCharCode(...data.subarray?data.subarray(i,i+8192):data.slice(i,i+8192)));const raw=chunks.join("");return decodeURIComponent(escape(raw));}
function checkedBytes(data,pin,codec){if(data.length!==pin.bytes||codec.sha256Bytes(data)!==pin.sha256)throw Error("Byte/hash mismatch");return data;}
function namedBlocks(log,begin,end,codec){
 const lines=logLines(log),blocks=[];let active=null;
 for(const line of lines){if(line.startsWith(begin+" ")){if(active)throw Error("Nested envelope");active={header:JSON.parse(line.slice(begin.length+1)),parts:[]};}
 else if(line===end){if(!active)throw Error("End without begin");const base64=active.parts.join(""),raw=codec.gunzip64(base64);blocks.push({header:active.header,base64,raw,text:decodeUtf8(raw)});active=null;}
 else if(active){if(!/^[A-Za-z0-9+/]+={0,2}$/.test(line))throw Error("Unexpected envelope line");active.parts.push(line);}}
 if(active)throw Error("Incomplete envelope");return blocks;
}
({logLines,base64Bytes,bytes64,decodeUtf8,checkedBytes,namedBlocks});