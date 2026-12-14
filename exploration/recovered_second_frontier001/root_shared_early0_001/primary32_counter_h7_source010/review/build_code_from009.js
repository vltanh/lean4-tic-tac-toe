function buildPrimary010Code(u,old,inputs){
"use strict";
const ok=u.ok,files={},edits=[],own=["__init__.py","domains.py","common.py","policy.py","source.py","assemble.py","source_check.cpp","selected_mask.hpp","verify.py","driver.py","delivery.py"];
for(const n of own){ok(typeof old[n]==="string","Frozen009 "+n);files[n]=old[n];}
function replace(file,before,after,count){const n=files[file].split(before).length-1;ok(n===count,"Exact010 replacement "+file+" "+n);files[file]=files[file].split(before).join(after);edits.push({file,old:before,new:after,occurrences:count});}
replace("domains.py","DOMAIN_BYTES=82136","DOMAIN_BYTES="+inputs.domainPin.bytes,1);
replace("domains.py",'DOMAIN_SHA256="b958db574be3256588df2bbbac17b3e80da79857fdb82a496471ecfd6a751499"','DOMAIN_SHA256="'+inputs.domainPin.sha256+'"',1);
replace("common.py","PRIMARY009-ADDITIVE-COLD-PROPOSALS-V1","PRIMARY010-ADDITIVE-COLD-PROPOSALS-V1",1);
const marker='    assert {k:spec["residual_input"][k] for k in ("bytes","sha256","git_blob")}==d._DOMAIN["current_residual_input"]\n';
replace("common.py",marker,marker+`    excluded=spec["source009_exclusion"]
    assert set(excluded)=={"domain","H7_indices","H8_indices","source_validity_inherited"}
    assert excluded==d._DOMAIN["disjoint_from_source009"]
    assert excluded["domain"]=={"bytes":82136,"sha256":"b958db574be3256588df2bbbac17b3e80da79857fdb82a496471ecfd6a751499","git_blob":"44ce317d2efbdda8faef6a43e14aa8226929bae0"}
    assert excluded["H7_indices"]==[121637,123332,123987,124742,125072]
    assert excluded["H8_indices"]==[113716,115292,115927,116662,116984]
    assert excluded["source_validity_inherited"] is False
    assert not set(d.INDICES)&set(excluded["H7_indices"])
    assert not set(d.H8_INDICES)&set(excluded["H8_indices"])
`,1);
const cm='    assert value["current_residual_input"]=={k:spec["residual_input"][k] for k in ("bytes","sha256","git_blob")}\n';
replace("common.py",cm,cm+'    assert value["disjoint_from_source009"]==spec["source009_exclusion"]\n',1);
files["selected_mask.hpp"]=inputs.header;
edits.push({file:"selected_mask.hpp",generated:"Same exact five-bit H8 mask header algorithm",old_sha256:u.rawMeta(u.bytes(old["selected_mask.hpp"])).sha256,new_sha256:u.rawMeta(u.bytes(inputs.header)).sha256});
for(const n of own.filter(n=>!["domains.py","common.py","selected_mask.hpp"].includes(n)))ok(files[n]===old[n],"Unchanged source/runtime/gate "+n);
return{files,edits};
}
