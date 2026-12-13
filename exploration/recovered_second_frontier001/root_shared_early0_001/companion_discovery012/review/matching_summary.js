function summarizeCompanion012Matching(prepared,chunks,seedRaw,previousTargetRaw,u){
"use strict";
const {ok,same}=u,eq=(a,b,m)=>ok(same(a,b),m),S=u.parse(seedRaw),T=u.parse(previousTargetRaw);
u.checked(u.bytes(seedRaw),prepared.input_seed);u.checked(u.bytes(previousTargetRaw),prepared.input_targets);
ok(prepared.candidate_only===true&&prepared.complete_source===false&&prepared.rows.length===2456&&prepared.listedIndices.length===60395,"Prepared scope");
const selected=u.b64decode(T.target_mask.base64),declared=u.b64decode(S.unknown_bitset.base64),seen=new Uint8Array(234136),unknown=new Uint8Array(29267),selector=new Uint8Array(468272),view=new DataView(selector.buffer);
u.checked(selected,T.target_mask,29267);u.checked(declared,S.unknown_bitset,29267);
let cursor=0,covered=0,missing=0;
const summaries=[];
for(const C of chunks){
 ok(C.mode==="listed"&&C.start===cursor&&C.stop===Math.min(cursor+4096,60395)&&C.candidate_only===true&&C.complete_source===false,"Contiguous bounded chunk");
 const allowed=new Set(prepared.listedIndices.slice(C.start,C.stop));ok(allowed.size===C.stop-C.start,"Chunk domain");
 ok(Array.isArray(C.picks)&&Array.isArray(C.unknown)&&C.picks.length+C.unknown.length===allowed.size&&C.witnesses===C.picks.length,"Chunk partition");
 let last=-1;for(const p of C.picks){ok(Array.isArray(p)&&p.length===2&&Number.isInteger(p[0])&&Number.isInteger(p[1])&&allowed.has(p[0])&&p[0]>last&&p[1]>=1&&p[1]<=2456&&!seen[p[0]],"Unique current pick");last=p[0];seen[p[0]]=1;view.setUint16(2*p[0],p[1],true);}
 last=-1;for(const i of C.unknown){ok(Number.isInteger(i)&&allowed.has(i)&&i>last&&!seen[i],"Unique current unknown");last=i;seen[i]=2;unknown[i>>3]|=1<<(i&7);}
 for(const i of allowed)ok(seen[i]>0,"Every selected board recomputed");
 for(const k of["attempts","eligible","witnesses"])ok(Number.isSafeInteger(C[k])&&C[k]>=0,"Work counters");
 ok(C.attempts<=allowed.size*2456&&C.eligible<=C.attempts&&C.witnesses<=C.eligible,"Bounded matching work");
 covered+=C.picks.length;missing+=C.unknown.length;cursor=C.stop;
 summaries.push({start:C.start,stop:C.stop,covered:C.picks.length,unknown:C.unknown.length,attempts:C.attempts,eligible:C.eligible,witnesses:C.witnesses});
}
ok(cursor===60395&&covered===42947&&missing===17448&&chunks.length===15,"Full selected census");
for(let i=0;i<234136;i++)ok(!!seen[i]===!!(selected[i>>3]&(1<<(i&7))),"Selected domain equality");
for(let i=0;i<29267;i++)ok(unknown[i]===declared[i],"Original009 unknown bits exactly reproduced");
eq(u.rawMeta(unknown),{bytes:29267,sha256:"54439ed05a83edb0231970f6dd41ca578fe8252128b57a8d06e8af8caa604b6c"},"Unknown pin");
eq(u.rawMeta(selector),{bytes:468272,sha256:"f05060e35bda14b53fb331b73fa68ff9b90e3d3c3f050686a792afa4d1eebd2a"},"Diagnostic selector pin");
return{format:"COMPANION-DISCOVERY012-INDEPENDENT-SEED-MATCHING-V1",candidate_only:true,complete_source:false,input_pool:{git_blob:"0783b4aa53970f7355103daa887ca7cda1497cdf",...u.rawMeta(u.bytes(seedRaw))},previous_targets:{git_blob:"2872b22041a70808c4159f24866aac1433dbb16b",...u.rawMeta(u.bytes(previousTargetRaw))},selected_targets:60395,rows:2456,candidate_covered:covered,unknown:missing,all_selected_positions_recomputed:true,actual_crossing_matching_witnesses_checked:covered,declared_unknown_bitset_exact:true,unknown_mask:u.rawMeta(unknown),candidate_selector:{encoding:"UINT16LE-COLEX-V1",universe:234136,zero:"outside selected domain or no candidate",...u.rawMeta(selector)},chunks:summaries,local_games_replayed:false,native_public_admission_still_required:true};
}
