function checkRegularH7ExactPort(u,git,port,before,after,components){
"use strict";const eq=(a,b,m)=>u.ok(u.same(a,b),m),names=Object.keys(port.files).sort();
eq(Object.keys(before).sort(),names,"Exact baseline file set");eq(Object.keys(after).sort(),names,"Exact target file set");
let groups=0,replacements=0,headerGroups=0;const records=[];
for(const n of names){const item=port.files[n];for(const[raw,p]of[[before[n],item.baseline],[after[n],item.target]]){u.checked(u.bytes(raw),p,2<<20);eq(git.gitBlob(raw),p.git_blob,"Exact file Git "+n);}let raw=before[n];
for(const edit of item.edits){u.ok(typeof edit.from==="string"&&edit.from.length>0&&typeof edit.to==="string"&&Number.isSafeInteger(edit.count)&&edit.count>0,"Exact edit shape");eq(raw.split(edit.from).length-1,edit.count,"Exact edit occurrence "+n);
if(edit.header_edits){let h=edit.from;for(const e of edit.header_edits){eq(h.split(e.from).length-1,e.count,"Exact scoped header occurrence");h=h.split(e.from).join(e.to);headerGroups++;}eq(h,edit.to,"Every scoped header byte derived");}
raw=raw.split(edit.from).join(edit.to);groups++;replacements+=edit.count;}
eq(raw,after[n],"Every target byte derived "+n);records.push({file:n,baseline:item.baseline.git_blob,target:item.target.git_blob});}
const embedded=port.embedded_helpers||{},checked=[];
for(const[n,p]of Object.entries(embedded)){u.checked(u.bytes(components[n]),p,2<<20);eq(git.gitBlob(components[n]),p.git_blob,"Exact embedded helper Git");for(const container of ["check_receipts.js","fixture_tools.js"].filter(k=>Object.hasOwn(after,k))){eq(after[container].split(components[n]).length-1,1,"One embedded helper "+n+" in "+container);checked.push(container+":"+n);}}
return{format:"REGULAR-H7-EXACT-PORT-REPLAY-V1",passed:true,groups,replacements,scoped_header_groups:headerGroups,files:records,embedded_helpers_checked:checked.sort(),source_or_native_execution:false,original_outputs_read:false};}