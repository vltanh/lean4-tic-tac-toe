(function(log,codec,parser,git,expected){
 const blocks=parser.namedBlocks(log,"SHARED33_MIDPOINT_FINITE_BEGIN","SHARED33_MIDPOINT_FINITE_END",codec);
 if(blocks.length!==1)throw Error("Expected exactly one complete midpoint envelope");
 const block=blocks[0],header=block.header,compressed=parser.base64Bytes(block.base64);
 parser.checkedBytes(compressed,header.gzip,codec);parser.checkedBytes(block.raw,header.json,codec);
 const value=JSON.parse(block.text);
 if(value.format!=="SHARED33-MIDPOINT-FINITE-EXPORT-V1"||value.candidate_only!==true||value.complete_source!==false||
    value.run_head!==expected.head||String(value.run_id)!==String(expected.run)||value.source_checkpoint!==expected.authority||
    value.all_complete_partial_books_and_unknowns_preserved!==true||value.all_exported_writer_processes_stopped!==true)throw Error("Midpoint export authority");
 const members={};let total=0;
 for(const [name,file]of Object.entries(value.files)){
  if(file.encoding!=="base64"||name.startsWith("/")||name.split("/").includes(".."))throw Error("Member path/encoding");
  const bytes=parser.base64Bytes(file.content);parser.checkedBytes(bytes,file,codec);total+=bytes.length;
  const binary=/\.(coverage|classification)$/.test(name);
  members[name]={bytes:file.bytes,sha256:file.sha256,git_blob:git.gitBlobBytes(bytes,codec),encoding:binary?"base64":"utf-8",content:binary?file.content:parser.decodeUtf8(bytes)};
 }
 if(total!==header.expanded_member_bytes||Object.keys(members).length!==header.file_count)throw Error("Member census");
 return {header,compressedBase64:block.base64,source:{head:value.run_head,run:value.run_id,authority:value.source_checkpoint,output:value.output},log_tails:value.log_tails,members};
})