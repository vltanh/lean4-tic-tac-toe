function diagnoseParent92RowCount(u,refs){
"use strict";const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=r=>u.rawMeta(u.bytes(r));
const a=u.parse(refs.authority),index=u.parse(refs.index),assembly=u.parse(refs.assembly),rows=refs.policies.trimEnd().split("\n").map(u.parse);
ok(a.expected_candidate_rows===104&&rows.length===104,"Exact104 original policy records");
eq(rows.map(r=>r[0]).reduce((v,f)=>(v[f]++,v),[0,0,0]),[34,36,34],"Original frame grouping");
eq(index.rows.map(v=>v.token),Array.from({length:104},(_,i)=>i+1),"Index full token roster");
eq(index.row_witnesses.map(v=>v.token),Array.from({length:104},(_,i)=>i+1),"Witness full token roster");
ok(index.bindings.length===330&&assembly.raw_candidate_rows===104&&assembly.retained_supports===104,"Original assembled domain");
eq(pin(refs.policies),index.policies,"Original policy bytes");
let offset=0;for(let i=0;i<rows.length;i++){const r=index.rows[i],raw=u.encoded(rows[i]);eq([r.token,r.frame,r.offset,r.bytes,r.sha256],[i+1,rows[i][0],offset,u.bytes(raw).length,pin(raw).sha256],"Original record byte range");offset+=r.bytes;}
const before=a.scope.frames.map(f=>f.before_o),bindings=index.bindings.slice().sort((a,b)=>a.frame-b.frame||a.index-b.index),witnesses=index.row_witnesses.slice().sort((a,b)=>a.token-b.token);
function normalized(rs){const lines=[String(rs.length)];for(const[f,[oo,axis,masks]]of rs){const qs=oo.filter(p=>!before[f].includes(p));ok(qs.length===1,"One reply");lines.push([f,qs[0],axis,...masks].join(" "));}lines.push(String(bindings.length));for(const b of bindings)lines.push([b.frame,b.index,b.cell,b.token,b.reply].join(" "));lines.push(String(witnesses.length));for(const w of witnesses)lines.push([w.token,w.frame,w.index,w.cell].join(" "));return lines.join("\n")+"\n";}
const full=normalized(rows),stale=normalized(rows.slice(0,102));ok(full===refs.source_txt,"Exact104 Python-format reproduction of original source.txt");ok(full!==stale,"Reproduce native-phase equality failure");
ok(refs.verify.split("range(1,103)").length-1===2,"Two stale verifier loops");
ok(refs.verify.includes("rows=[family._row(t) for t in range(1,103)]")&&refs.verify.includes("for token in range(1,103):"),"Data and fixture loops");
ok(refs.verify.includes('assert (out/"source.txt").read_bytes()==b.normalized(rows,bindings,witnesses)'),"Strict equality retained");
ok(refs.native_log.includes('assert (out/"source.txt").read_bytes()==b.normalized(rows,bindings,witnesses)')&&refs.native_log.trimEnd().endsWith("AssertionError"),"Observed archived failure boundary");
ok(refs.native.includes("constexpr int supports=104,bindings_total=330;")&&refs.native.includes("const std::array<int,3> row_counts{34,36,34};"),"Native parser actual cardinality correct");
let first=0;while(first<Math.min(full.length,stale.length)&&full[first]===stale[first])first++;
return u.encoded({format:"EARLIER-PARENT92-SOURCE001-ROW-COUNT-DIAGNOSIS-V1",source_completion_accepted:false,original_endpoint_reads:0,native_or_Python_executed:false,archived_source:pin(refs.source_txt),independently_reconstructed_full:pin(full),reconstructed_stale_verifier:pin(stale),first_different_byte:first,expected_first_line:"104",stale_first_line:"102",source_rows:104,verifier_rows:102,frame_rows:[34,36,34],binding_count:330,witness_count:104,omitted_tokens:[103,104],omitted_frame_rows:rows.slice(102),selected_bindings_using_omitted_tokens:bindings.filter(b=>b.token>=103),stale_loop_occurrences:2,native_parser_counts_correct:true,failed_at_exact_normalization_equality:true,later_runtime_fixture_loop_would_also_omit_two_rows:true});
}