function replayH5EightLazyReceiverPorts(u,git,baseline,production,fixture,port,fixturePort){
 const ok=u.ok;
 for(const [file,p]of Object.entries(port.baseline)){u.checked(u.bytes(baseline[file]),p);ok(git.gitBlob(baseline[file])===p.git_blob,"Baseline Git");}
 const output=Object.fromEntries(Object.keys(port.target).map(f=>[f,baseline[f]]));let replacements=0;
 for(const e of port.edits){const s=output[e.file];let count;
 if(e.kind==="numeric_tokens"){const re=new RegExp("(?<![A-Za-z0-9_])"+e.before+"(?![A-Za-z0-9_])","g");count=[...s.matchAll(re)].length;output[e.file]=s.replace(re,e.after);}
 else{count=s.split(e.before).length-1;output[e.file]=s.split(e.before).join(e.after);}
 ok(count===e.replacements&&count>0,"Exact recorded replacement count");replacements+=count;}
 for(const[f,p]of Object.entries(port.target)){ok(output[f]===production[f],"Production exact port");u.checked(u.bytes(production[f]),p);ok(git.gitBlob(production[f])===p.git_blob,"Production Git");}
 let text=baseline["synthetic_fixture.js"],helperReplacements=0;u.checked(u.bytes(text),fixturePort.baseline);
 for(const e of fixturePort.edits){const n=text.split(e.before).length-1;ok(n===e.replacements&&n>0,"Exact fixture replacement");text=text.split(e.before).join(e.after);helperReplacements+=n;}
 ok(text===fixture,"Exact fixture port");u.checked(u.bytes(fixture),fixturePort.target);ok(git.gitBlob(fixture)===fixturePort.target.git_blob,"Fixture Git");
 return{format:"H5-EIGHT20-LAZY-INDEPENDENT-PORT-REPLAY-V1",passed:true,production_groups:port.edits.length,production_replacements:replacements,production_files:Object.keys(production).length,fixture_groups:fixturePort.edits.length,fixture_replacements:helperReplacements,production_unchanged:true,source_execution_claimed:false,original_outputs_read:false};
}
