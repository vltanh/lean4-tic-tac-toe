function materializePrimary32FixtureData(refs,u){
"use strict";const e=u.parse(refs.expected_data),a=u.parse(refs.authority),pool=u.parse(refs.candidates),old=u.parse(refs.candidate_bindings);
u.ok(u.same(u.rawMeta(u.bytes(refs.candidate_bindings)),{bytes:3078640,sha256:"91a796cc4f6f548507f76f0bd4071acd24031b39b5bbe7ec549a0f41361f86e7"}),"Frozen fixture candidate bindings");
u.ok(pool.supports.length===3800&&old.length===53262&&e.candidate_tokens.length===3761,"Fixture cardinality");
const tokens=e.candidate_tokens,remap=new Map(tokens.map((t,i)=>[t,i+1])),rows=tokens.map(t=>pool.supports[t-1]),bindings=old.map(b=>({...b,token:remap.get(b.token)}));
u.ok(bindings.every(b=>Number.isSafeInteger(b.token)&&b.token>=1&&b.token<=3761),"Fixture remapped tokens");
let policies="",offset=0;const records=[];
for(let i=0;i<rows.length;i++){const raw=u.encoded(rows[i]),pin=u.rawMeta(u.bytes(raw));records.push({token:i+1,offset,...pin});policies+=raw;offset+=pin.bytes;}
const initial=Object.fromEntries(Object.entries(a.files).map(([n,p])=>[n,{bytes:p.bytes,sha256:p.sha256}]));
initial[a.prefix+"/authority.json"]=u.rawMeta(u.bytes(refs.authority));
u.ok(u.same(initial,e.initial_proof_inputs),"Fixture exact initial closure");
const index={format:"PRIMARY32-COUNTER-INDEX-V1",candidate_only:true,complete_source:false,scope:e.scope,policies:u.rawMeta(u.bytes(policies)),rows:records,bindings,candidate_tokens:tokens};
const source={format:"PRIMARY32-COUNTER-DATA-V1",candidate_only:true,complete_source:false,scope:e.scope,proof_inputs:initial,statistics:e.statistics};
const before=e.scope.child_frame.before_o;
const text=[String(rows.length),...rows.map(([o,a,m])=>[o.find(p=>!before.includes(p)),a,...m].join(" ")),String(bindings.length),...bindings.map(b=>[b.index,b.H8_index,b.token,b.reply].join(" "))].join("\n")+"\n";
const files={"source.json":u.encoded(source),"index.json":u.encoded(index),"policies.jsonl":policies,"source.txt":text};
for(const[n,raw]of Object.entries(files))u.ok(u.same(u.rawMeta(u.bytes(raw)),e.data[n]),"Fixture independently pinned data "+n);
return{...e,files,bindings,synthetic_only:true};
}
