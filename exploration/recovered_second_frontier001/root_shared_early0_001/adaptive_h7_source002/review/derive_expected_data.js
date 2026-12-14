function deriveAdaptiveH7Source002Expected(u,git,refs){
"use strict";const eq=(a,b,m)=>u.ok(u.same(a,b),m),ok=u.ok,P=u.parse;
const freeze=P(refs.freeze),model=P(refs.model),index=P(refs.index),plays=P(refs.plays),audit=P(refs.audit);
eq(git.gitBlob(refs.freeze),"dbbe4fa70289eef7849a7e564c40ba547f61c27c","Final pretest production");
eq(git.gitBlob(refs.ordinary_auditor),"79b333b723559fc788b667d00b69e40c3cdb146d","Frozen independent transition auditor");
eq(git.gitBlob(refs.geometry),"20def01e310a5aff3fe19f0a6732c07dcebe3518","Exact geometry");
const pin=(path,raw)=>({path,...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)}),part=p=>({bytes:p.bytes,sha256:p.sha256});
eq(part(pin("",refs.model)),part(freeze.model),"Frozen model bytes");eq(git.gitBlob(refs.model),freeze.model.git_blob,"Frozen model Git");
eq(part(pin("",refs.index)),part(freeze.prepared_files.index),"Frozen index bytes");
const ar={prefix:refs.root_shard,tail:refs.tail_shard,model:refs.model,geometry:refs.geometry},ap=Object.fromEntries(Object.entries(ar).map(([k,v])=>[k,{...u.rawMeta(u.bytes(v)),git_blob:git.gitBlob(v)}]));
const fresh=eval("("+refs.ordinary_auditor+")")(u,git,ar,ap);
eq(fresh,audit,"Exact independent fullplay transition replay");eq(plays,audit.producer_plays,"Exact producer-format play array");
eq([audit.count,audit.steps,audit.OWIN,audit.DRAW,audit.expected_runtime_opaque_public_payloads],[142,4547,140,2,5780],"Actual reference counts");
ok(audit.source_admission===false&&audit.native_source_execution===false,"Reference-only result");
const py=eval("("+refs.serializer+")"),publicRoots=model.entries.map(row=>{const leaves=model.finite_terminals.filter(x=>x[0]===row.index),keys=new Set(leaves.filter(x=>x[4]!=="OWIN").map(x=>py([x[3],...x[4]]))),e=index.entries.find(x=>x.index===row.index);return{index:row.index,statistics:e.statistics,terminal_sha256:e.terminal_sha256,actual_leaf_sha256:u.sha(u.bytes(leaves.map(py).join(""))),unique_flat_rows:keys.size};});
const probes={};for(const label of ["explicit","no_argument"])for(const kind of ["root_replies","offhole_OWIN","forced_X8_handoffs","adaptive_X9_handoffs","pure_steps"])probes[label+"_"+kind]=10;
const pre=freeze.prefix+"/review/";
return{format:"ADAPTIVE-TEN-H7-EXPECTED-DATA-V1",production_freeze:pin(pre+"production_freeze.json",refs.freeze),prepared_files:freeze.prepared_files,scope:index.scope,statistics:model.statistics,native:{root_count:10,finite_nodes:20,callbacks:2200,terminals:2190,pure_terminals:1090,OWIN_terminals:1100,max_remaining:2,lines:109,fresh_actual_matchings:1090},public_roots:publicRoots,runtime:{source_replies:10,finite_callbacks:2200,finite_terminals:2190,pure_terminals:1090,OWIN_terminals:1100,unique_flat_rows:142,ordinary_fixture_count:142,ordinary_OWIN:140,ordinary_DRAW:2,ordinary_steps:4547,ordinary_plays_sha256:u.sha(u.bytes(refs.plays)),opaque_public_payloads:5780,callback_sha256:model.finite_callback_sha256,terminal_sha256:model.finite_terminal_sha256},constructor_probes:probes,independent_reference:{plays:pin(pre+"expected_ordinary_plays.json",refs.plays),audit:pin(pre+"ordinary_reference_audit.json",refs.audit),root_shard:ap.prefix,tail_shard:ap.tail,transition_auditor:pin(pre+"audit_ordinary_reference.js",refs.ordinary_auditor)},source_execution_claimed:false,source_admission:false,original_endpoints_read:0};
}
