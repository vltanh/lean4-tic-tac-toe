function auditRegularH7ReceiverPorts(u,git,r){
"use strict";const eq=(a,b,m)=>u.ok(u.same(a,b),m),meta=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)});
const pf=u.parse(r.production_freeze),hf=u.parse(r.helper_freeze),p=u.parse(r.production_port),h=u.parse(r.helper_port),check=eval("("+r.checker+")");
function exact(raw,p,label){const m=meta(raw);u.ok(m.bytes===p.bytes&&m.sha256===p.sha256&&m.git_blob===p.git_blob,label);}
u.ok(meta(r.production_freeze).git_blob==="06bf9cac766c8c783296641881a5ea1273b1d3de"&&pf.matched_tests_started===false,"Exact pretest production");
u.ok(meta(r.helper_freeze).git_blob==="8885078886d497459989f930debaa1b9eeddabf2"&&hf.revision===2,"Exact revised helpers");
exact(r.production_port,pf.production_port,"Frozen production port");exact(r.helper_port,hf.helper_port,"Frozen helper port");exact(r.checker,hf.modules["check_exact_port.js"],"Frozen checker");
for(const[n,x]of Object.entries(p.files))eq(x.target,pf.production_modules[n],"Production target "+n);
for(const[n,x]of Object.entries(h.files))eq(x.target,hf.modules[n],"Helper target "+n);
const production=check(u,git,p,r.production_before,r.production_after,r.components),helpers=check(u,git,h,r.helper_before,r.helper_after,r.components);
eq([production.files.length,production.groups,production.replacements,production.scoped_header_groups],[7,54,68,25],"Production edit census");
eq([helpers.files.length,helpers.groups,helpers.replacements,helpers.scoped_header_groups],[5,48,80,0],"Helper edit census");
for(const n of ["derive_data.js","derive_obligations.js","reconstruct_candidates.js"]){exact(r.components[n],pf.production_modules[n],"Shared component "+n);u.ok(r.production_after["check_receipts.js"].split(r.components[n]).length-1===1,"Exact one embedded consumer component "+n);}
eq(pf.scope.H7,[2251,142514],"Two roots");eq(pf.scope.H8,[2251,133686],"Two child roots");eq([pf.scope.O7,pf.scope.O8,pf.scope.forced_X8],[32,2,34],"Literal forcing moves");
eq([pf.scope.actual_supports,pf.scope.first_fit_checks,pf.scope.ordinary_fixtures,pf.scope.phases,pf.scope.exports,pf.scope.default_inputs],[82,2914,82,6,20,44],"Exact execution dimensions");
u.ok(pf.resource_limits_unchanged===true&&pf.source_admission===false&&pf.original_endpoints_read===0,"Production preparation boundary");
return{format:"REGULAR-H7-RECEIVER-PORT-AUDIT-V1",status:"PASS_PREOUTPUT_EXACT_PORTS",production_freeze:meta(r.production_freeze),helper_freeze:meta(r.helper_freeze),production,helpers,all12_ported_files_byte_exact:true,all3_embedded_consumer_helpers_exact:true,resource_caps_unchanged:true,source_execution:false,source_admission:false,original_endpoints_read:0};
}