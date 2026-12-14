function verifyPairCanonicalJSON(u,inputs){
"use strict";
function encode(v){
 if(v===null)return"null";
 if(typeof v==="boolean")return v?"true":"false";
 if(typeof v==="number"){u.ok(Number.isSafeInteger(v),"Only safe integer JSON numbers");return String(v);}
 if(typeof v==="string"){u.ok([...v].every(c=>c.charCodeAt(0)<128),"Only ASCII strings");return JSON.stringify(v);}
 if(Array.isArray(v))return"["+v.map(encode).join(",")+"]";
 u.ok(typeof v==="object"&&v!==null,"JSON value");return"{"+Object.keys(v).sort().map(k=>encode(k)+":"+encode(v[k])).join(",")+"}";
}
const canonical=v=>encode(v)+"\n",late=u.parse(inputs.narrow_late),nested=inputs.nested_policies.trim().split(/\n/).map(u.parse);
u.ok(canonical(late)===inputs.narrow_late,"Exact accepted narrow whole-file bytes");
u.ok(nested.map(canonical).join("")===inputs.nested_policies,"Exact accepted nested whole-file bytes");
const row=late.entries["14"],strict=u.rawMeta(u.bytes(canonical(row))),old=u.rawMeta(u.bytes(u.encoded(row)));
u.ok(strict.bytes===6534&&strict.sha256==="23de743cd8b81715483a0cf35e1ee000dd241a07c5164c715de185ad226afad1","Correct canonical row pin");
u.ok(old.bytes===6534&&old.sha256==="ae5b1c59d1e62b15ea7956901d5db90f21fb1c72ce38ffec096aa215b5416b71","Reproduced old JavaScript row pin");
return{format:"H53090-CANONICAL-JSON-INDEPENDENT-PEER-V1",diagnosis_reproduced:true,whole_narrow_bytes_exact:true,whole_nested_bytes_exact:true,correct_row_pin:strict,incorrect_row_pin:old,counterexample:{strict:canonical({"2":0,"10":0}),existing_encoder:u.encoded({"2":0,"10":0})},Python_executed:false,source_accepted:false,original_endpoint_reads:0,correction_required:"Regenerate geometry and all four narrow90 finite fixture entry pins with explicit recursive ASCII integer encoding; retain the native equality assertion."};
}
