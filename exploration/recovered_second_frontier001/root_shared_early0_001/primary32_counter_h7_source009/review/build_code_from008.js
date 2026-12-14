function buildPrimary009Code(u,old,inputs){
"use strict";
const ok=u.ok,files={},edits=[],prefix=inputs.prefix,basePrefix="exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source008";
const own=["__init__.py","domains.py","common.py","policy.py","source.py","assemble.py","source_check.cpp","selected_mask.hpp","verify.py","driver.py","delivery.py"];
for(const name of own){ok(typeof old[basePrefix+"/"+name]==="string","Baseline "+name);files[name]=old[basePrefix+"/"+name];}
function replace(name,from,to,count){const raw=files[name],actual=raw.split(from).length-1;ok(from.length>0&&actual===count,"Exact replacement "+name+" "+JSON.stringify(from)+" "+actual);files[name]=raw.split(from).join(to);edits.push({file:name,old:from,new:to,occurrences:count});}
replace("domains.py","SELECTED=34\nCANDIDATE_SUPPORTS=34\nSUPPORTS=34","SELECTED=5\nCANDIDATE_SUPPORTS=2\nSUPPORTS=2",1);
replace("domains.py","DOMAIN_BYTES=81976","DOMAIN_BYTES="+inputs.domainPin.bytes,1);
replace("domains.py",'DOMAIN_SHA256="85182c1666a290cef221769737bbef8c5d35b6cfe42e3d068d1e14b71d9cecca"','DOMAIN_SHA256="'+inputs.domainPin.sha256+'"',1);
replace("domains.py","PRIMARY32-34-COUNTER-DOMAIN-V1","PRIMARY32-5-COUNTER-DOMAIN-V1",1);
replace("domains.py","[0,0,16,18,0]","[0,0,0,5,0]",2);
replace("common.py","import hashlib\n","import base64\nimport hashlib\n",1);
replace("common.py",'assert spec["candidate_input"]["path"]=="exploration/recovered_second_frontier001/root_shared_early0_001/primary025_fresh_union001/candidates.json"','assert spec["candidate_input"]["path"]==str((HERE/"candidates.json").relative_to(ROOT))',1);
replace("common.py",'    required=set(spec["code"])|set(spec["runtime_inputs"])|set(spec["native_inputs"])|{spec["candidate_input"]["path"],spec["domain_input"]["path"]}',
'    assert spec["residual_input"]["path"]==str((HERE/"residual170.json").relative_to(ROOT))\n    assert set(spec["residual_input"])=={"path","bytes","sha256","git_blob"}\n    assert {k:spec["residual_input"][k] for k in ("bytes","sha256","git_blob")}==d._DOMAIN["current_residual_input"]\n    required=set(spec["code"])|set(spec["runtime_inputs"])|set(spec["native_inputs"])|{spec["candidate_input"]["path"],spec["domain_input"]["path"],spec["residual_input"]["path"]}',1);
replace("common.py",'for field in ("candidate_input","domain_input"):','for field in ("candidate_input","domain_input","residual_input"):',1);
replace("common.py","    return spec\n\n",`    residual(spec)
    return spec

def residual(spec):
    value=load(safe(spec["residual_input"]["path"]),1<<20)
    assert value["format"]=="PRIMARY026-UNION-RESIDUAL-TARGETS-V1"
    assert value["candidate_only"] is True and value["complete_source"] is False
    assert value["residual_only"] is True and value["coverage_validity_inherited"] is False
    assert value["frame"]==d.child_frame() and value["target_count"]==170
    assert value["regular_query_count"]==70 and value["hard_pair_count"]==100
    assert value["accepted_primary_positions"]==60225
    mask=value["target_mask"]
    assert set(mask)=={"encoding","universe","bytes","sha256","base64"}
    assert mask["encoding"]=="LSB0-COLEX-BITSET-V1" and mask["universe"]==d.H8_TOTAL
    assert mask["bytes"]==(d.H8_TOTAL+7)//8
    raw=base64.b64decode(mask["base64"],validate=True)
    assert base64.b64encode(raw).decode()==mask["base64"]
    assert len(raw)==mask["bytes"] and hashlib.sha256(raw).hexdigest()==mask["sha256"]
    if d.H8_TOTAL%8:assert raw[-1]>>(d.H8_TOTAL%8)==0
    assert sum(v.bit_count() for v in raw)==170
    assert all(raw[i>>3]&(1<<(i&7)) for i in d.H8_INDICES)
    # The full current residual bounds this selection; historical coverage is not validity.
    return value

`,1);
replace("common.py","PRIMARY025-ADDITIVE-COLD-PROPOSALS-V1","PRIMARY009-ADDITIVE-COLD-PROPOSALS-V1",1);
replace("common.py",'    assert value["frame"]==d.child_frame()\n','    assert value["frame"]==d.child_frame()\n    assert value["current_residual_input"]=={k:spec["residual_input"][k] for k in ("bytes","sha256","git_blob")}\n',1);
replace("source.py","34-board","5-board",3);
replace("verify.py","[0,0,16,18,0]","[0,0,0,5,0]",2);
replace("verify.py","assert len(proof_inputs)==42","assert len(proof_inputs)==43",1);
replace("verify.py","assert len(expected)==43","assert len(expected)==44",1);
replace("verify.py","assert len(defaults)==44","assert len(defaults)==45",1);
replace("verify.py",'"prepared_proof_inputs":38,"proof_inputs":42,"explicit_proof_inputs":43,"default_proof_inputs":44','"prepared_proof_inputs":39,"proof_inputs":43,"explicit_proof_inputs":44,"default_proof_inputs":45',1);
replace("verify.py","len(pins)==38","len(pins)==39",1);
replace("source_check.cpp","selected_total=34,candidate_supports=34,retained_supports=34","selected_total=5,candidate_supports=2,retained_supports=2",1);
replace("source_check.cpp","callbacks==3774&&owins==3740&&forced==34","callbacks==555&&owins==550&&forced==5",1);
replace("source_check.cpp","{0,0,16,18,0}","{0,0,0,5,0}",2);
replace("source_check.cpp","checked+missing==34","checked+missing==5",1);
replace("source_check.cpp",'\\"selected_positions\\":34,\\"excluded_positions\\":246871','\\"selected_positions\\":5,\\"excluded_positions\\":246900',1);
replace("source_check.cpp",'\\"actual_X8_callbacks\\":3774,\\"actual_OWIN_deviations\\":3740,\\"forced_pure_handoffs\\":34','\\"actual_X8_callbacks\\":555,\\"actual_OWIN_deviations\\":550,\\"forced_pure_handoffs\\":5',1);
replace("source_check.cpp","[0,0,16,18,0]","[0,0,0,5,0]",2);
for(const name of ["driver.py","delivery.py"]){
 replace(name,"34-start","5-start",1);
 replace(name,'receipt["runtime_counter_callbacks"]==68','receipt["runtime_counter_callbacks"]==10',1);
 replace(name,'receipt["runtime_actual_OWIN_samples"]==34','receipt["runtime_actual_OWIN_samples"]==5',1);
 replace(name,'receipt["runtime_pure_handoffs"]==34','receipt["runtime_pure_handoffs"]==5',1);
 replace(name,'receipt["native_counter_callbacks"]==3774','receipt["native_counter_callbacks"]==555',1);
 replace(name,'receipt["native_actual_OWIN_deviations"]==3740','receipt["native_actual_OWIN_deviations"]==550',1);
 replace(name,'receipt["selected_supports"]==receipt["public_certificate_witnesses"]==34','receipt["selected_supports"]==receipt["public_certificate_witnesses"]==2',1);
 replace(name,"==[38,42,43,44]","==[39,43,44,45]",1);
}
replace("delivery.py",'len(receipt["proof_inputs"])==42','len(receipt["proof_inputs"])==43',1);
replace("delivery.py","len(boundary)==44","len(boundary)==45",1);
files["selected_mask.hpp"]=inputs.header;
edits.push({file:"selected_mask.hpp",generated:"Exact two-row five-bit H8 mask, same 32-byte-line header algorithm",old_sha256:u.rawMeta(u.bytes(old[basePrefix+"/selected_mask.hpp"])).sha256,new_sha256:u.rawMeta(u.bytes(inputs.header)).sha256});
ok(files["source.py"].replace(/5-board/g,"34-board")===old[basePrefix+"/source.py"],"Unchanged source mechanics");
ok(files["assemble.py"]===old[basePrefix+"/assemble.py"]&&files["policy.py"]===old[basePrefix+"/policy.py"],"Assembly and exact recurrence unchanged");
return {files,edits,prefix,basePrefix};
}
