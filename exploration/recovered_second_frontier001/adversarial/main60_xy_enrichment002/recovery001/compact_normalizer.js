// Deterministic compact recovery of the original donor prefix only.
// No coverage or certificate replay; exact ordered source rows and actual witness geometry.
(function compactPiece(authorityText,index,raw,codec,gitSha1,consumer) {
 const fail=(x,m)=>{if(!x)throw Error(m)};
 fail(codec.sha256Bytes(codec.utf8Bytes(authorityText))==="6df2f28bf1719db65a101b5b10c2f395820c72634dc6cde46ff92393dcba4ee6","authority");
 const a=consumer.strictJson(authorityText);
 fail(Number.isInteger(index)&&index>=0&&index<13,"historical piece index");
 const name=a.positive_pieces[index],p=a.files[name];
 fail(typeof raw==="string"&&raw.endsWith("\n"),"complete exact journal");
 fail(codec.utf8Bytes(raw).length===p.bytes&&codec.sha256Bytes(codec.utf8Bytes(raw))===p.sha256&&gitSha1.gitBlob(raw)===p.git_blob,"source bytes");
 const rows=[],seen=new Set();let offset=0;
 while(offset<raw.length){
  const end=raw.indexOf("\n",offset);fail(end>=offset,"line ending");
  const record=consumer.strictJson(raw.slice(offset,end+1));
  const witness=consumer.actualWitness(record);
  fail(!seen.has(witness.allocation),"duplicate row within source piece");
  seen.add(witness.allocation);rows.push(record.row);offset=end+1;
 }
 const text=JSON.stringify(rows)+"\n";
 return {text,summary:{format:"MAIN60-XY002-COMPACT-DONOR-PIECE-V1",candidate_only:true,complete_source:false,index,source:name,source_pin:p,rows:rows.length,compact:{bytes:codec.utf8Bytes(text).length,sha256:codec.sha256Bytes(codec.utf8Bytes(text)),git_blob:gitSha1.gitBlob(text)},checks:{exact_source_bytes:true,ordered_rows:true,actual_colex_witnesses:true,mandatory_reply_and_support_geometry:true,coverage_recomputed:false,certificate_replayed:false}}};
})
