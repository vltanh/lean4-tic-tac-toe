function recoverRepeatedFlatEnvelope(log,tag,codec,parser,recover) {
 const envelopes=[];let current=null;
 for(const line of parser.logLines(log)){
  if(line.startsWith(tag+"_BEGIN ")){if(current)throw Error("Nested envelope");current=[line];continue;}
  if(current){current.push(line);if(line.startsWith(tag+"_END ")){envelopes.push(current);current=null;}}
 }
 if(current||envelopes.length!==2)throw Error("Expected two complete stopped exports");
 if(JSON.stringify(envelopes[0])!==JSON.stringify(envelopes[1]))throw Error("Repeated exports disagree");
 const header=JSON.parse(envelopes[0][0].slice(tag.length+7));
 const normalized={...header,gzip:{bytes:header.gzip_bytes,sha256:header.gzip_sha256},json:{bytes:header.raw_bytes,sha256:header.raw_sha256}};
 const lines=[tag+"_BEGIN "+JSON.stringify(normalized),...envelopes[0].slice(1)];
 const result=recover(lines.join("\n"),tag,"numbered",codec,parser);
 result.originalHeader=header;result.identical_envelopes=2;
 return result;
}
