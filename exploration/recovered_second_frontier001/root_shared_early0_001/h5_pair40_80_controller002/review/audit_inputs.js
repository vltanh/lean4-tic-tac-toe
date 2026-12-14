function auditH54080MemoryRepair(u,git,refs){
 const pinned={"aggregate_failure":{"bytes":1213,"git_blob":"dca0dd3a0e80ce24e87826d6fc413ebf714fac25","sha256":"d321c91ea54044e5cdbf2625415231b6df74b618dff895d3fb7c183115632b8e"},"baseline_delivery":{"bytes":13700,"git_blob":"4cb31ab71af44b85d2488ee056f9f0c855a6cc03","sha256":"a823b5637279d001800887f6b2038d7761bb76ceca339797a36afc1141c73d75"},"contract":{"bytes":3582,"git_blob":"c260ff0cec42f9d966636b6ccd8efd5911034b10","sha256":"57018fa27c6acb7ff21f73ca03723f488ac73d7a9ff517d405a3c0181c060457"},"diagnostic_archive":{"bytes":13613,"git_blob":"da3ac736670719b900cf6221124be1bf90070b59","sha256":"4d719c342fb2cf3ac7088828afab712d55b6cde97b326c83d1c7b2cd45773b3c"},"ledger":{"bytes":10766,"git_blob":"31e0939cd7199034bc9142abc54295ca2792c28f","sha256":"e05b2b05759b00c21284f95d5c3e935e546962b740aeee7ceac025ba03d5212e"},"new/__init__.py":{"bytes":43,"git_blob":"6bef499482876dbd522510624351fcbf4ee0d517","sha256":"13571f28a205b1fba29047d24a4226736a4fbf89fb72d428881270cdb1d389e0"},"new/authority.json":{"bytes":373950,"git_blob":"018aa3156bfd4abf5418aa2ae212b1bfb1172bd8","sha256":"04ecf42d92f43e47f60e8283259481d7cafe7795fabe34e56b7fe6ca67d689e7"},"new/common.py":{"bytes":13926,"git_blob":"06dacb946a43ca9259f8d0fa83ee0fc2497cb730","sha256":"6682192908f59ebc27a1d662ff651d9c65350ee27b9ff25802843d115987dc75"},"new/delivery.py":{"bytes":18420,"git_blob":"e6d0199b78e36ff1a5300f6ee51102b626c4ed52","sha256":"a05450ff1a62f2f3e3c1e83c01d51445ebe2810f8970528b4a8d2d7ab054344e"},"new/dependencies/narrow90.json":{"bytes":7075,"git_blob":"9462c95cbeb1984314e251a74ad0a08b687ddfb4","sha256":"40942a59e197b7354b793ae0cea67d043c70f76e45b6e608edd49d0984521d12"},"new/dependencies/o30.json":{"bytes":74004,"git_blob":"3f33cf06a38ed26382252d840e6c6ea74b4d83e4","sha256":"3c6fa8088295163e47c0e84ad48ffd8bc1778f5232dde6ab3d0ea03a47398ba6"},"new/dependencies/o30_184.json":{"bytes":98682,"git_blob":"539f2696cb17b5b92848f38d04de52b897d2f301","sha256":"3cfcebf442465905e95f96ca3680568e14753a5c74785d3dcbe792fee57ea840"},"new/dependencies/o30_3100.json":{"bytes":86131,"git_blob":"dfc3a9fccc37abddeb08d5d28124462ca3bb2d99","sha256":"03476be8fadd36e343138f37f65b88c02b6aa1e0e699432ee568d50460d81d5f"},"new/dependencies/o30_362.json":{"bytes":88079,"git_blob":"78d750597288385d3e563d901982fadf0f78bfe6","sha256":"95baf5b51ef062a9b2a712c4be63c265ca4c86dcaa7260105abb7ebc6ac796ec"},"new/dependencies/o30_52.json":{"bytes":103707,"git_blob":"efab787b5795f0f77dda01e42b58135d5db6bf9b","sha256":"eace25b10ff757546955bf71cf72e00f96b2d5c36d2c54d5caa0ef57dad288a5"},"new/domains.py":{"bytes":4363,"git_blob":"9d9e146393b52a0552c88ff9f28e76651f0b9dc0","sha256":"b6f3e5319cbc601fc9e90cab62d38dc444787bc33cd31b712c054c1eeefba02a"},"new/driver.py":{"bytes":9953,"git_blob":"61d05f1a0fe4b4742ade3d1d1bbfa00585416942","sha256":"aa17d77e898e4ec145a1b37b5eee9b12959ef8ba75a1c6d41ef9c5dabf87b091"},"new/preoutput/expected_geometry.json":{"bytes":8329,"git_blob":"5cfdc0f360dc3349e31b9b7d50b5c4cbae510477","sha256":"4039ffe57bf0f5b7a27101a591c4d993af89816d4e51a9104b26560090e5d603"},"new/preoutput/fixture_plan.json":{"bytes":38703,"git_blob":"f0d6b875d6daf1ae6ecbcbe4ab62788246355ac6","sha256":"4994379d468602320890a673ca7ac65e676ed2c914802d2fc6c856b0e2448056"},"new/recovery_contract.json":{"bytes":5412,"git_blob":"344094878e5c74c8b3acde728ca3f1f329de256f","sha256":"03537a9777294560e2373b109a7cce0f3feba7ac9430eb46eba83372c092bd3f"},"new/source.py":{"bytes":13476,"git_blob":"652d5434ec2f153e7af6880f927d0e00338b28f7","sha256":"710259f811ad59fcabad856803fae33b208fffa52cac7bd915d4b62f43bb2dd8"},"new/verify.py":{"bytes":40819,"git_blob":"e91088801b4331d080bb3aef05661b9533559a1c","sha256":"3596ab527e329a837e1ae3c67d91c1a4d55cdcf7d7f28d0a53502e54e6bbc052"},"new/workflow.yml":{"bytes":8168,"git_blob":"984ab281cd6cb2d70e902516a36f0356fd5a238b","sha256":"3886a47aa70824e89fe041052d274fc910c1959fd833585a7fd98e9c94cc345a"},"old/__init__.py":{"bytes":43,"git_blob":"6bef499482876dbd522510624351fcbf4ee0d517","sha256":"13571f28a205b1fba29047d24a4226736a4fbf89fb72d428881270cdb1d389e0"},"old/authority.json":{"bytes":373950,"git_blob":"13a7a9157e36c8e779c8064aa0a0c09ff8ea03e7","sha256":"c12fefbcbb7f84c21d5b1f957362b1b1792f356714e8036c76f7ffcbd8200f70"},"old/common.py":{"bytes":13786,"git_blob":"6e5eb96e88cbe4436bec7bf459f285cba19cb05f","sha256":"e8b110130ad3157b71c0bfbe442bb4db9019b4e498c13ee2ff8acd8a00d90f98"},"old/delivery.py":{"bytes":18249,"git_blob":"af9dcbff63833a1bba0e591d3681a206d7169028","sha256":"e00cb6558b21a782f18a3e9d61814f19ecc1e05b5669572f6ee6fd3910f74dc1"},"old/dependencies/narrow90.json":{"bytes":7075,"git_blob":"9462c95cbeb1984314e251a74ad0a08b687ddfb4","sha256":"40942a59e197b7354b793ae0cea67d043c70f76e45b6e608edd49d0984521d12"},"old/dependencies/o30.json":{"bytes":74004,"git_blob":"3f33cf06a38ed26382252d840e6c6ea74b4d83e4","sha256":"3c6fa8088295163e47c0e84ad48ffd8bc1778f5232dde6ab3d0ea03a47398ba6"},"old/dependencies/o30_184.json":{"bytes":98682,"git_blob":"539f2696cb17b5b92848f38d04de52b897d2f301","sha256":"3cfcebf442465905e95f96ca3680568e14753a5c74785d3dcbe792fee57ea840"},"old/dependencies/o30_3100.json":{"bytes":86131,"git_blob":"dfc3a9fccc37abddeb08d5d28124462ca3bb2d99","sha256":"03476be8fadd36e343138f37f65b88c02b6aa1e0e699432ee568d50460d81d5f"},"old/dependencies/o30_362.json":{"bytes":88079,"git_blob":"78d750597288385d3e563d901982fadf0f78bfe6","sha256":"95baf5b51ef062a9b2a712c4be63c265ca4c86dcaa7260105abb7ebc6ac796ec"},"old/dependencies/o30_52.json":{"bytes":103707,"git_blob":"efab787b5795f0f77dda01e42b58135d5db6bf9b","sha256":"eace25b10ff757546955bf71cf72e00f96b2d5c36d2c54d5caa0ef57dad288a5"},"old/domains.py":{"bytes":4363,"git_blob":"9d9e146393b52a0552c88ff9f28e76651f0b9dc0","sha256":"b6f3e5319cbc601fc9e90cab62d38dc444787bc33cd31b712c054c1eeefba02a"},"old/driver.py":{"bytes":9953,"git_blob":"61d05f1a0fe4b4742ade3d1d1bbfa00585416942","sha256":"aa17d77e898e4ec145a1b37b5eee9b12959ef8ba75a1c6d41ef9c5dabf87b091"},"old/preoutput/expected_geometry.json":{"bytes":8329,"git_blob":"5cfdc0f360dc3349e31b9b7d50b5c4cbae510477","sha256":"4039ffe57bf0f5b7a27101a591c4d993af89816d4e51a9104b26560090e5d603"},"old/preoutput/fixture_plan.json":{"bytes":38703,"git_blob":"f0d6b875d6daf1ae6ecbcbe4ab62788246355ac6","sha256":"4994379d468602320890a673ca7ac65e676ed2c914802d2fc6c856b0e2448056"},"old/recovery_contract.json":{"bytes":4837,"git_blob":"9bb470c893dfd7bd98cb587e06e60b3a4b7a221d","sha256":"50348a93ab7a226883cc2e6ef1e05576e2c8f5caca62ddc45fe0a0a3cb455e9a"},"old/source.py":{"bytes":13476,"git_blob":"652d5434ec2f153e7af6880f927d0e00338b28f7","sha256":"710259f811ad59fcabad856803fae33b208fffa52cac7bd915d4b62f43bb2dd8"},"old/verify.py":{"bytes":38810,"git_blob":"e78a5b7ed1f4ff4359f709a8c7c1dc1ac85a0f3f","sha256":"2e6c4bae8672f0ef8d24d1f73869a76521303acf8d97963844ef55bc51962a1b"},"old/workflow.yml":{"bytes":8165,"git_blob":"92a80b0728b86a1651f3b31ff944ece04387ce2d","sha256":"53657010a392eadd0692afb6c950b153de2b394c9411dfbd73ab913f7e9d0ade"}};
 function ok(v,m){if(!v)throw Error(m)}
 function same(a,b,m){ok(u.same(a,b),m)}
 function pin(raw){return {git_blob:git.gitBlob(u.bytes(raw)),...u.rawMeta(u.bytes(raw))}}
 same(Object.keys(refs).sort(),Object.keys(pinned).sort(),"Exact audit input roster");
 for(const [name,p] of Object.entries(pinned)){ok(typeof refs[name]==="string","UTF8 input "+name);same(pin(refs[name]),p,"Pinned input "+name)}
 const ledger=u.parse(refs.ledger),contract=u.parse(refs.contract),old=ledger.baseline_prefix,fresh=ledger.prefix;
 ok(old.endsWith("/h5_pair40_80_controller001")&&fresh===old.replace("controller001","controller002"),"Retry namespace");
 const before=u.parse(refs["old/authority.json"]),authority=u.parse(refs["new/authority.json"]);
 const inputNames=Object.keys(before.new_files).map(p=>p.slice(old.length+1));
 ok(inputNames.length===15,"Fifteen runtime input paths");
 let groups=0,replacements=0;
 function replay(raw,changes){
   for(const e of changes){ok(typeof e.before==="string"&&e.before.length>0,"Literal edit");
     ok(raw.split(e.before).length-1===e.count,"Edit count "+e.label);
     raw=raw.split(e.before).join(e.after);
   }
   return raw;
 }
 for(const name of inputNames){
   const entry=ledger.files[name],oldRaw=refs["old/"+name],newRaw=refs["new/"+name];
   ok(typeof oldRaw==="string"&&typeof newRaw==="string","Runtime file present "+name);
   if(entry){
     same(pin(oldRaw),entry.before,"Old code pin "+name);same(pin(newRaw),entry.after,"New code pin "+name);
     ok(replay(oldRaw,entry.changes)===newRaw,"Exact code port "+name);
     groups+=entry.changes.length;replacements+=entry.changes.reduce((n,e)=>n+e.count,0);
   }else ok(oldRaw===newRaw,"Unchanged runtime input "+name);
 }
 ok(groups===18&&replacements===19&&ledger.code_groups===groups&&ledger.code_replacements===replacements,"18/19 code port");
 same(ledger.unchanged_code,["__init__.py","domains.py","source.py","driver.py"],"Four unchanged executable modules");
 same(Object.keys(ledger.files).sort(),["common.py","delivery.py","verify.py"],"Only three changed executables");
 const expected=u.parse(refs["old/authority.json"].split(old).join(fresh));
 for(const field of ["code","files","new_files"]){
   for(const name of inputNames){const path=fresh+"/"+name;if(Object.hasOwn(expected[field],path))expected[field][path]=pin(refs["new/"+name]);}
 }
 ok(u.encoded(expected)===refs["new/authority.json"],"Exact authority rebind");
 same(authority.existing_files,before.existing_files,"All 640 inherited byte pins unchanged");
 same(authority.resource_plan,before.resource_plan,"Every phase/time/resource/transport bound unchanged");
 same(authority.expected_input_counts,{default:665,explicit:664,initial:656,receipt:663,static:655},"Exact proof closure");
 ok(Object.keys(authority.existing_files).length===640&&Object.keys(authority.new_files).length===15&&Object.keys(authority.files).length===655,"640/15/655 roster");
 ok(authority.basis==="b1b051897397d04016cc26555ace100c36a86912","Retained exact immutable basis");
 const workflow=ledger.workflow;
 same(pin(refs["old/workflow.yml"]),workflow.before,"Old workflow pin");
 same(pin(refs["new/workflow.yml"]),workflow.after,"New workflow pin");
 ok(workflow.changes.length===3&&workflow.changes.reduce((n,e)=>n+e.count,0)===16,"Three/16 launch replacements");
 ok(replay(refs["old/workflow.yml"],workflow.changes)===refs["new/workflow.yml"],"Exact workflow rebind");
 ok(refs["new/workflow.yml"].includes(pin(refs["new/authority.json"]).sha256),"Workflow authority SHA");
 ok(!refs["new/workflow.yml"].includes("h5_pair40_80_controller001"),"No stale parent namespace");
 function functions(raw){
   const hits=Array.from(raw.matchAll(/^def ([A-Za-z_][A-Za-z0-9_]*)\(/gm));
   return Object.fromEntries(hits.map((h,i)=>[h[1],raw.slice(h.index,i+1<hits.length?hits[i+1].index:raw.length)]));
 }
 const oldFunctions=functions(refs["old/verify.py"]),newFunctions=functions(refs["new/verify.py"]);
 const unchanged=[];
 for(const [name,raw] of Object.entries(oldFunctions))if(!["aggregate","main"].includes(name)){
   ok(newFunctions[name]===raw,"Unchanged verifier function "+name);unchanged.push(name);
 }
 same(Object.keys(newFunctions).filter(n=>!Object.hasOwn(oldFunctions,n)),["reject_uncompleted_constructor"],"Only new failed-constructor helper");
 const helper=newFunctions.reject_uncompleted_constructor,aggregate=newFunctions.aggregate,main=newFunctions.main;
 for(const literal of ["assert source.Family.__new__ is object.__new__","probe=source.Family.__new__(source.Family);reference=weakref.ref(probe)",
 "reject(lambda:source.Family.__init__(probe))","reject(lambda:source.Family.__init__(probe,out))",
 "assert probe._closed and not probe._children and not probe._issued","probe.__dict__.clear();probe._closed=True",
 "del probe","gc.collect()",'assert reference() is None,"Rejected constructor retained its Family"']){
   ok(helper.includes(literal),"Failed-constructor lifetime obligation "+literal);
 }
 ok(main.indexOf("failed_probes=[reject_uncompleted_constructor(out),reject_uncompleted_constructor(out,True)]")<
    main.indexOf("family=source.Family._for_verifier(out)"),"Both rejected probes collected before live verifier");
 ok(main.includes('elif args.phase=="aggregate":result=aggregate(spec,out,family,pins,failed_probes)'),"Lifetime evidence passed explicitly");
 ok(aggregate.indexOf("release_closed_family(family)")<aggregate.indexOf('geo=b.load(out/"geometry.json")'),"Release live verifier before receipt loading");
 for(const literal of ["del geo","del runtime_report","del current,fx","del guard","completed_child_inputs=completed_child_inputs",
    "completed=source.Family(out)","completed=source.Family()","b.rss()"]){
   // The report uses a literal key rather than keyword assignment.
   if(literal==="completed_child_inputs=completed_child_inputs")ok(aggregate.includes('"completed_child_inputs":completed_child_inputs'),"Plain child snapshot");
   else ok(aggregate.includes(literal),"Aggregate retained obligation "+literal);
 }
 ok(aggregate.split("wait=state=None\n        release_closed_family(completed)").length-1===2,"Release explicit/default probe states");
 const flags=["failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"];
 same(contract.required_flags,flags,"Receiver lifetime flags");
 for(const f of flags){
   ok(refs["new/common.py"].includes('"'+f+'"'),"Completed source requires "+f);
   ok(refs["new/delivery.py"].includes('"'+f+'":True'),"Exporter requires "+f);
   ok(aggregate.includes('"'+f+'":True')&&aggregate.includes(f+"=True"),"Verified/default evidence "+f);
 }
 const plan=u.parse(refs["new/preoutput/fixture_plan.json"]),geometry=u.parse(refs["new/preoutput/expected_geometry.json"]);
 ok(plan.rows.length===92&&plan.fixture_batches.length===4&&plan.fixture_batches.every(x=>x.row_ids.length===23),"Four exact 23-fixture batches");
 ok(geometry.first_interfaces.length===230,"All first interfaces retained");
 ok(authority.resource_plan.aggregate_RSS_admission_kib===245760,"Original RSS cap retained");
 ok(refs.aggregate_failure.includes("AssertionError: ('RSS bound', 302656)"),"Archived concrete failure");
 ok(ledger.fresh_execution_required===true&&ledger.failed_original_acceptance===false,"No failed-run adoption");
 same(contract.authority,pin(refs["new/authority.json"]),"Contract authority");
 ok(contract.validation.python_execution===false&&contract.validation.native_execution===false&&contract.validation.original_endpoint_access===false,"Honest static scope");
 const recovery=u.parse(refs["old/recovery_contract.json"].split("h5_pair40_80_controller001").join("h5_pair40_80_controller002"));
 recovery.authority=pin(refs["new/authority.json"]);
 recovery.aggregate_fields_added.push(...flags);
 recovery.lifetime_flags_required_in_verified_and_default_contract=flags;
 recovery.memory_lifetime_repair_contract=pin(refs.contract);
 recovery.failed_source_accepted=false;recovery.source_completion_requires_fresh_run=true;
 ok(u.encoded(recovery)===refs["new/recovery_contract.json"],"Exact recovery-contract port");
 return {format:"H5-PAIR40-80-CONTROLLER002-MEMORY-AUDIT-V1",status:"PASS_STATIC",raw_inputs:Object.keys(pinned).length,
 code_groups:groups,code_replacements:replacements,workflow_groups:3,workflow_replacements:16,
 unchanged_verifier_functions:unchanged.sort(),unchanged_code:ledger.unchanged_code,
 authority:pin(refs["new/authority.json"]),workflow:pin(refs["new/workflow.yml"]),
 child_inputs:640,proof_closure:authority.expected_input_counts,fixture_count:92,fixture_batches:[23,23,23,23],
 aggregate_RSS_admission_kib:245760,required_completion_flags:flags,failed_source_accepted:false,
 python_execution:false,native_execution:false,original_output_access:false,fresh_complete_execution_required:true};
}
