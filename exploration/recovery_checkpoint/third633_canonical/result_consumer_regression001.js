(()=>{return function regression(consumerText,codecSource){
 const codec=eval(codecSource),r=eval(consumerText),p=r.primitives;
 const expected={"git_blob":"22e94471105ca56b80a348738fbc37aae977bfaa","bytes":38732,"sha256":"a6b15d52c461d72677c1e1c6b369f422a240ace002e3ef3987133e47258cc349"};
 if(codec.utf8Bytes(consumerText).length!==expected.bytes||codec.sha256Bytes(codec.utf8Bytes(consumerText))!==expected.sha256)throw Error("Consumer pin");
 const passed=[];
 function ok(name,body){body();passed.push(name);}
 function reject(name,body){let threw=false;try{body();}catch(e){threw=true;}if(!threw)throw Error("Accepted mutation "+name);passed.push(name);}
 function same(a,b){if(JSON.stringify(a)!==JSON.stringify(b))throw Error("Not equal");}
 function storedGzip(raw){
  const blocks=Math.max(1,Math.ceil(raw.length/65535)),out=new Uint8Array(10+5*blocks+raw.length+8);
  out.set([31,139,8,0,0,0,0,0,0,255]);let q=10;
  for(let off=0,b=0;b<blocks;b++,off+=65535){
   const len=Math.min(65535,raw.length-off);out[q++]=b===blocks-1?1:0;
   out[q++]=len&255;out[q++]=len>>>8;out[q++]=(~len)&255;out[q++]=((~len)>>>8)&255;
   out.set(raw.subarray(off,off+len),q);q+=len;
  }
  let crc=0xffffffff;for(const x of raw){crc^=x;for(let j=0;j<8;j++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
  for(let j=0;j<4;j++)out[q++]=(crc>>>(8*j))&255;
  for(let j=0;j<4;j++)out[q++]=(raw.length>>>(8*j))&255;
  if(q!==out.length)throw Error("Stored gzip length");return out;
 }
 function envelope(bundle,rawOverride){
  const text=rawOverride===undefined?JSON.stringify(bundle)+"\n":rawOverride;
  const raw=codec.utf8Bytes(text),packed=storedGzip(raw);
  const header={format:"THIRD633-CANONICAL-RECOVERY-HEADER-V1",complete_canonical_third:false,all_three_fresh:false,
   files:0,recovery_files:0,diagnostics:1,gzip_bytes:packed.length,gzip_sha256:codec.sha256Bytes(packed),
   raw_bytes:raw.length,raw_sha256:codec.sha256Bytes(raw),chunks:Math.ceil(packed.length/49152),old_receipts_adopted:0};
  const lines=["THIRD633_CANONICAL_BEGIN "+JSON.stringify(header)];
  for(let i=0;i<packed.length;i+=49152)lines.push("THIRD633_CANONICAL_CHUNK "+i/49152+" "+p.bytes64(packed.subarray(i,i+49152)));
  lines.push("THIRD633_CANONICAL_END "+header.gzip_sha256,"THIRD633_CANONICAL_EXPORTED "+JSON.stringify(header));
  return {header,packed,base64:p.bytes64(packed),lines,log:lines.join("\n")};
 }
 const payload=codec.utf8Bytes("bounded diagnostic ".repeat(3000));
 const member={...p.meta(payload),git_blob:p.gitBlob(payload),encoding:"base64",content:p.bytes64(payload)};
 const b={format:"THIRD633-CANONICAL-TEXT-BUNDLE-V1",complete_canonical_third:false,all_three_fresh_canonical_gates:false,
  files:{},recovery_files:{},diagnostics:{"fixture.txt":member},expanded_member_bytes:payload.length};
 const e=envelope(b);
 ok("sha1 empty and abc",()=>{same(p.sha1(new Uint8Array()),"da39a3ee5e6b4b0d3255bfef95601890afd80709");same(p.sha1(codec.utf8Bytes("abc")),"a9993e364706816aba3e25717850c26c9cd0d89d");});
 ok("Git blob hello newline",()=>same(p.gitBlob(codec.utf8Bytes("hello\n")),"ce013625030ba8dba906f756967f9e9ca394464a"));
 ok("Canonical base64 including empty",()=>{for(const raw of [new Uint8Array(),new Uint8Array([0]),new Uint8Array([0,255]),new Uint8Array([0,255,17]),payload])same([...p.base64Bytes(p.bytes64(raw))],[...raw]);});
 reject("Noncanonical base64 unused bits",()=>p.base64Bytes("Zh=="));
 reject("Duplicate JSON keys",()=>p.parseUnique('{"a":1,"a":2}'));
 reject("Nested duplicate keys",()=>p.parseUnique('{"a":{"z":1,"z":2}}'));
 reject("Unsafe JSON integer",()=>p.parseUnique('9007199254740993'));
 reject("Infinite JSON number",()=>p.parseUnique('1e999'));
 reject("Trailing JSON",()=>p.parseUnique('{} []'));
 reject("Excessive JSON depth",()=>p.parseUnique("[".repeat(130)+"0"+"]".repeat(130)));
 ok("Fatal UTF8 roundtrip and escaped Unicode",()=>same(p.utf8(codec.utf8Bytes("a é 🧪")),"a é 🧪"));
 reject("Invalid UTF8",()=>p.utf8(new Uint8Array([0xc0,0x80])));
 ok("Multiple fixed-size recovery chunks",()=>{const d=r.decodeLog(e.log);same(d.bundle,b);same(d.complete_envelopes.length,1);same(d.torn_envelopes.length,0);if(e.header.chunks<2)throw Error("Expected multi-chunk fixture");});
 ok("GitHub timestamp prefix",()=>same(r.decodeLog(e.lines.map(x=>"2026-12-12T12:34:56.1234567Z "+x).join("\n")).bundle,b));
 ok("Torn prior envelope is explicit",()=>{const d=r.decodeLog(e.lines.slice(0,2).concat(e.lines).join("\n"));same(d.torn_envelopes.length,1);same(d.complete_envelopes.length,1);});
 ok("Repeated complete envelope is preserved",()=>same(r.decodeLog(e.log+"\n"+e.log).complete_envelopes.length,2));
 reject("Missing post-END marker",()=>r.decodeLog(e.lines.slice(0,-1).join("\n")));
 reject("Missing END",()=>r.decodeLog(e.lines.filter(x=>!x.startsWith("THIRD633_CANONICAL_END ")).join("\n")));
 reject("Duplicate chunk",()=>r.decodeLog([e.lines[0],e.lines[1],e.lines[1],...e.lines.slice(2)].join("\n")));
 reject("Wrong chunk index",()=>r.decodeLog(e.log.replace("THIRD633_CANONICAL_CHUNK 0 ","THIRD633_CANONICAL_CHUNK 1 ")));
 reject("Truncated final chunk",()=>r.decodeLog(e.lines.filter((x,i)=>i!==e.header.chunks).join("\n")));
 reject("Wrong END hash",()=>r.decodeLog(e.log.replace("THIRD633_CANONICAL_END "+e.header.gzip_sha256,"THIRD633_CANONICAL_END "+"0".repeat(64))));
 reject("Wrong post-END status",()=>r.decodeLog(e.lines.slice(0,-1).concat("THIRD633_CANONICAL_EXPORTED "+JSON.stringify({...e.header,all_three_fresh:true})).join("\n")));
 reject("Compressed hash mismatch",()=>r.decodePacked({...e.header,gzip_sha256:"0".repeat(64)},e.base64));
 reject("Raw hash mismatch",()=>r.decodePacked({...e.header,raw_sha256:"0".repeat(64)},e.base64));
 reject("Oversized advertised output",()=>r.decodePacked({...e.header,raw_bytes:24*1024*1024+1},e.base64));
 reject("Gzip trailer corruption",()=>{const bad=e.packed.slice();bad[bad.length-8]^=1;r.decodePacked({...e.header,gzip_sha256:codec.sha256Bytes(bad)},p.bytes64(bad));});
 reject("Duplicate bundle key",()=>{const bad=envelope(b,'{"format":"a","format":"b"}');r.decodePacked(bad.header,bad.base64);});
 reject("Member SHA256 mismatch",()=>p.checked(payload,{bytes:payload.length,sha256:"0".repeat(64)}));
 reject("Member Git blob mismatch",()=>p.checked(payload,{...p.meta(payload),git_blob:"0".repeat(40)}));
 reject("Unsuccessful observed run",()=>r.verifyRecovered(r.decodeLog(e.log),{},{
  run_id:48997856085,head_sha:"16b5c9a82541c7310fcc44d7f90e6461433bb8dc",attempt:1,job_id:150707254847,
  conclusion:"failure",job_conclusion:"success"}));
 reject("Partial envelope cannot become complete",()=>r.verifyRecovered(r.decodeLog(e.log),{},{
  run_id:48997856085,head_sha:"16b5c9a82541c7310fcc44d7f90e6461433bb8dc",attempt:1,job_id:150707254847,
  conclusion:"success",job_conclusion:"success"}));
 return {format:"THIRD633-CONSUMER-STRUCTURAL-REGRESSION-V1",status:"PASS",consumer:expected,
  cases:passed.length,passed,synthetic_partial_fixture:true,real_canonical_output_tested:false,
  source_or_certificate_replay:false,python_or_native_execution:false,git_ref_changes:false};
};})()