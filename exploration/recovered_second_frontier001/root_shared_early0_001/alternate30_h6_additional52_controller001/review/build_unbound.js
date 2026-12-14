function buildH652Unbound(u,git,baseline,data){
"use strict";
const BASE_PINS={"__init__.py":{"git_blob":"0691a56a796667ca82aad222ae19f56c3a00f3b0","bytes":129,"sha256":"893d97847c033b5cf0c0a64fb4da0030ee17967621f55e540305dd840dafe137"},"domains.py":{"git_blob":"2a07d8826a0faafd2d5cbebd3ccb038e09d058de","bytes":5791,"sha256":"2dbe964882199c34b7cb512ad7c1e22cfe0836a8ce129ee6db2c708014321540"},"common.py":{"git_blob":"296327b67d1adaa050e709631f43dfd6aaa1871c","bytes":18552,"sha256":"eb9872725b925e9f907335366c8dc8e6c5289ce773a1d173fb3b5f69df172baf"},"source.py":{"git_blob":"517b51e2f267423eb46835a4c5ef4f0d6e35576d","bytes":14467,"sha256":"ca81405df4acd9837112c4e8f7d149210230179f545bc94cbb36965f0c9d1a29"},"verify.py":{"git_blob":"c935d28034fef3c8abfb3ec64192bd3027630968","bytes":42303,"sha256":"014eca6de8facacc9a96183e18b1535793a38b6b006ccae5c9d61f80dec885e0"},"driver.py":{"git_blob":"07aef4d68d21ce4d4c7f302ea8213f32c46a25ed","bytes":9949,"sha256":"a9660522df2d3c285f522470076654bedc07491cc2f011c43f474eafbdbd24fb"},"delivery.py":{"git_blob":"7241c70e0e6b770926277e97e008d98d7a48d8c6","bytes":18417,"sha256":"fa8874e749f18735daa8f6c02d9f96235d9f2864052759b9829f9730f4da5b8e"},"review/workflow.template.yml":{"git_blob":"80fcf7c571ae0a7502c10b266967e7f33dd7437d","bytes":8573,"sha256":"95e18dd6a9ed8f2f1aa9dd04a8d9c010e1e8e594e6033a3bb3f06a8024965dcc"}},DATA_PINS={"roots52.json":{"git_blob":"da25ef27ad1a2039eaddff13a86502f45c29eb33","bytes":934,"sha256":"87f6296ebcea0ec96a5c292a05db427ef5e0139b8c06303dcd6e32582ca17d53"},"routing.json":{"git_blob":"a9b9de0bada320659c933181d83f495221676379","bytes":330089,"sha256":"63fdc5ab9fd82bdf35f19597acd36d50ec8a10e78917c5d9ffb8fff17b1b87a0"},"review/expected_geometry.json":{"git_blob":"da70cddacd9eff84c2b6636eac450c83eb4e37f3","bytes":5875,"sha256":"09f159b589beb063011b46b096f71326963cb6ba8c6d758f7ca6e648e9e1da68"},"review/expected_interfaces.json":{"git_blob":"6db06a9975d3095ab956e3678d2a9d3b345ec9b7","bytes":5265,"sha256":"d6073669721e91fe6703c1a77a6af8522f78229bd5c66b9b7faa014fc0ff04ac"},"review/fixture_plan.json":{"git_blob":"869031da3588a57f0f1cedc06e8cfbd8261b3416","bytes":7106,"sha256":"336d85a9799626e24aa925ef49c4cd71f76ac8d82037d2e2cc4a36c6218f4789"}};
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
eq(Object.keys(baseline).sort(),Object.keys(BASE_PINS).sort(),"Eight baseline files");
eq(Object.keys(data).sort(),Object.keys(DATA_PINS).sort(),"Five exact scope artifacts");
for(const[k,p]of Object.entries(BASE_PINS))eq(pin(baseline[k]),p,"Baseline "+k);
for(const[k,p]of Object.entries(DATA_PINS))eq(pin(data[k]),p,"Data "+k);
const geometry=u.parse(data["review/expected_geometry.json"]),interfaces=u.parse(data["review/expected_interfaces.json"]),plan=u.parse(data["review/fixture_plan.json"]),roots=u.parse(data["roots52.json"]),routing=u.parse(data["routing.json"]);
ok(roots.roots.length===52&&roots.count===52&&geometry.runtime_X7_interfaces===5876,"Exact domain");
ok(interfaces.finite_nodes===14&&interfaces.finite_callbacks===1538&&interfaces.fixture_count===30,"Exact finite scope");
ok(plan.fixtures.length===30&&interfaces.forced_counter_handoffs===2594,"Exact runtime scope");
eq(interfaces.role_handoffs,geometry.role_handoffs,"Independent roles");
eq(interfaces.reply_remaining_counts,{"0":3276,"1":2598,"2":2},"Exact reply rank");
const files={...baseline},edits=[];
function rep(file,old,value){const count=files[file].split(old).length-1;ok(count>0,"Missing literal "+file+": "+old);files[file]=files[file].split(old).join(value);edits.push({file,old,new:value,count});}
function part(k){const {bytes,sha256}=DATA_PINS[k];return{bytes,sha256};}
rep("domains.py",'ROLES=("direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004","primary005","primary006")','ROLES=("direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004","primary005","primary006","primary007")');
rep("domains.py",files["domains.py"].split("\n").find(l=>l.startsWith("ROLE_COUNTS=")),"ROLE_COUNTS="+JSON.stringify(geometry.role_handoffs));
rep("domains.py",'"primary004":525,"primary005":30,"primary006":150}', '"primary004":525,"primary005":30,"primary006":150,"primary007":36}');
rep("domains.py",files["domains.py"].split("\n").find(l=>l.startsWith("ROOTS_PIN=")),"ROOTS_PIN="+JSON.stringify(part("roots52.json")));
rep("domains.py",files["domains.py"].split("\n").find(l=>l.startsWith("ROUTING_PIN=")),"ROUTING_PIN="+JSON.stringify(part("routing.json")));
rep("domains.py",'assert _root_data["format"]=="O30-H6-ADDITIONAL184-ROOTS-V1"','assert _root_data["format"]=="O30-H6-52-LITERAL-ROOTS-V1"');
rep("domains.py",'assert _root_data["count"]==184 and _root_data["X7_interfaces"]==20792','assert _root_data["count"]==52 and _root_data["source007_acceptance_required"] is True');
rep("domains.py","len(ROOT_ROWS)==184","len(ROOT_ROWS)==52");
rep("domains.py","len(ROOT_INDEX)==184","len(ROOT_INDEX)==52");
rep("domains.py","set(range(12))","set(range(13))");
rep("domains.py","_FLAGS.count(0)==240","_FLAGS.count(0)==204");
rep("domains.py","assert 1<=code<=11","assert 1<=code<=12");
rep("domains.py",'"selected_H6_roots":184','"selected_H6_roots":52');
rep("common.py",'"primary005":44,"primary006":44}','"primary005":44,"primary006":44,"primary007":44}');
rep("common.py",'"primary005":1,"primary006":1}','"primary005":1,"primary006":1,"primary007":1}');
rep("common.py",'"primary006":PREFIX_BASE+"primary32_counter_h7_source006"}','"primary006":PREFIX_BASE+"primary32_counter_h7_source006",\n          "primary007":PREFIX_BASE+"primary32_counter_h7_source007"}');
rep("common.py","RUNTIME_BATCHES=2","RUNTIME_BATCHES=1");
rep("common.py","FIXTURES=44","FIXTURES=30");
rep("common.py",'"primary006","alternate"','"primary006","primary007","alternate"');
rep("common.py",'"primary005":(30,12,1,1),"primary006":(150,116,1,1),"alternate"','"primary005":(30,12,1,1),"primary006":(150,116,1,1),"primary007":(36,28,1,1),"alternate"');
rep("common.py","min((number+1)*RUNTIME_BATCH_SIZE,184)","min((number+1)*RUNTIME_BATCH_SIZE,52)");
rep("common.py",'value["runtime_H6_starts"]==184 and value["runtime_X7_interfaces"]==20792','value["runtime_H6_starts"]==52 and value["runtime_X7_interfaces"]==5876');
rep("source.py",'report["runtime_H6_starts"]==184 and report["runtime_X7_interfaces"]==20792','report["runtime_H6_starts"]==52 and report["runtime_X7_interfaces"]==5876');
rep("verify.py","6371","6503");
rep("verify.py",'"primary006","alternate"','"primary006","primary007","alternate"');
rep("verify.py",'"primary005","primary006")','"primary005","primary006","primary007")');
rep("verify.py",'assert len(plays)==b.FIXTURES and set(nested)=={"finite22","finite4"}','assert len(plays)==b.FIXTURES and {role:sorted(set(indices)) for role,indices in nested.items()}=={"finite4":[122063,124058]}');
rep("verify.py",'assert set(first)==set(b.ROLES)-{"narrow"}','assert set(first)=={role for role in b.ROLES if d.ROLE_COUNTS[role]}');
rep("verify.py","len(mutations)==50","len(mutations)==45");
rep("verify.py",'"mutation_rejection_count":50','"mutation_rejection_count":45');
rep("verify.py",'"H6_roots":184,"interfaces":20792','"H6_roots":52,"interfaces":5876');
rep("verify.py",'"runtime_H6_starts":184,"runtime_X7_interfaces":20792','"runtime_H6_starts":52,"runtime_X7_interfaces":5876');
rep("verify.py",'"forced_counter_handoffs":8398,"actual_OWIN_samples":8398','"forced_counter_handoffs":2594,"actual_OWIN_samples":2594');
rep("verify.py",'"forced_counter_handoffs":8398,"actual_counter_OWIN_samples":8398','"forced_counter_handoffs":2594,"actual_counter_OWIN_samples":2594');
rep("verify.py",'len(plays["reachable_finite_entries"])==12','len(plays["reachable_finite_entries"])==6');
rep("verify.py",'assert set(plays["nested_decrements"])=={"finite22","finite4"}','assert plays["nested_decrements"]=={"finite4":[122063,124058]}');
rep("verify.py",'len(guard["mutation_rejections"])==50','len(guard["mutation_rejections"])==45');
rep("verify.py",'len(set(guard["mutation_rejections"]))==50','len(set(guard["mutation_rejections"]))==45');
rep("verify.py",'for role in b.ROLES if role!="narrow"','for role in b.ROLES if d.ROLE_COUNTS[role]');
rep("verify.py",'"reachable_finite_entries":12','"reachable_finite_entries":6');
rep("driver.py",'len(observation["phases"])==6','len(observation["phases"])==5');
rep("driver.py",'"selected_H6_roots":184','"selected_H6_roots":52');
rep("driver.py",'"legal_X7_interfaces":20792','"legal_X7_interfaces":5876');
rep("delivery.py","assert len(PHASES)==6","assert len(PHASES)==5");
rep("delivery.py",'assert len(OUTPUTS-{"failure.txt"})+1==17','assert len(OUTPUTS-{"failure.txt"})+1==15');
rep("delivery.py",'"runtime_H6_starts":184,"runtime_X7_interfaces":20792','"runtime_H6_starts":52,"runtime_X7_interfaces":5876');
rep("delivery.py",'"forced_counter_handoffs":8398,"actual_counter_OWIN_samples":8398','"forced_counter_handoffs":2594,"actual_counter_OWIN_samples":2594');
rep("delivery.py",'"reachable_finite_entries":12,"finite_nodes":54,"finite_callbacks":5910','"reachable_finite_entries":6,"finite_nodes":14,"finite_callbacks":1538');
rep("delivery.py",'"finite_terminals":5868,"finite_pure_terminals":1332,"finite_OWIN_terminals":4536','"finite_terminals":1530,"finite_pure_terminals":666,"finite_OWIN_terminals":864');
rep("delivery.py",'"mutation_rejection_count":50','"mutation_rejection_count":45');
rep("delivery.py",'len(stopped["phases"])==6','len(stopped["phases"])==5');
rep("review/workflow.template.yml",'"primary005","primary006"}','"primary005","primary006","primary007"}');
rep("review/workflow.template.yml",'"H6_roots":184','"H6_roots":52');
rep("review/workflow.template.yml",'"legal_X7_interfaces":20792','"legal_X7_interfaces":5876');
for(const name of Object.keys(files)){
for(const [a,z]of [["alternate30_h6_additional184_controller001","alternate30_h6_additional52_controller001"],["O30-H6-184","O30-H6-52"],["O30-H6184","O30-H652"],["O30_H6184","O30_H652"],["o30-h6184","o30-h652"],["_o30_h6184","_o30_h652"],["roots184.json","roots52.json"],["184-root","52-root"],["184 H6 roots","52 H6 roots"],["184 literal H6 roots","52 literal H6 roots"],["eleven","twelve"]]){
if(files[name].includes(a))rep(name,a,z);
}
ok(!/\b(?:184|20792|6371|8398|5910|5868|1332|4536)\b/.test(files[name]),"No inherited scope literal "+name);
}
const lifecycle=s=>s.slice(s.indexOf("def release_closed_family("),s.indexOf("\ndef aggregate("));
eq(lifecycle(files["verify.py"]),lifecycle(baseline["verify.py"]),"Exact accepted disposal helper");
for(const name of ["_json_refs","_child_value","_seal","_issue","_check_state","start","_adopt","step","close"]){
const take=s=>{const start=s.indexOf("    def "+name+"(");ok(start>=0,name);let end=s.indexOf("\n    def ",start+1);if(end<0)end=s.indexOf("\ndef completed_receipt(",start);return s.slice(start,end);};
eq(take(files["source.py"]),take(baseline["source.py"]),"Unchanged issued-state method "+name);
}
ok(files["delivery.py"].includes('len(paths)==len(OUTPUTS-{"failure.txt"})+1')&&files["delivery.py"].includes('len(expected)==len(OUTPUTS-{"failure.txt"})+1'),"Both dynamic export/restore counts");
ok((files["review/workflow.template.yml"].match(/--output "\$SOURCE_OUTPUT" 2>&1/g)||[]).length===2,"Both ordered streams");
const ledger={format:"O30-H6-52-EXACT-PORT-FROM-184-V1",baseline_pins:BASE_PINS,data_pins:DATA_PINS,result_pins:Object.fromEntries(Object.entries(files).map(([k,s])=>[k,pin(s)])),groups:edits.length,replacements:edits.reduce((n,e)=>n+e.count,0),edits,protected_policy_methods_byte_identical:true,sequential_disposal_byte_identical:true};
return {files,ledger,scope:{roots:52,interfaces:5876,roles:geometry.role_handoffs,runtime_batches:1,phases:5,exports:15,finite_entries:6,finite_nodes:14,finite_callbacks:1538,finite_pure:666,finite_OWIN:864,fixtures:30,mutations:45,pending_completed_children:["primary007"],authority_bound:false,source_completion_claimed:false}};
}