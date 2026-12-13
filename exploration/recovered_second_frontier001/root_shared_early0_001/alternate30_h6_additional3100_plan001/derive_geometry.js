function deriveH6Additional3100(u,g,makeSHA,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pins={
roots:{bytes:38689,sha256:"737f33b8ab2b90738623485a9f5505997281634187f4c169a726961c7fe4204a"},
routing:{bytes:330581,sha256:"fc94f7437f156913c13854679ffc6d8f88bbed6c00c49bf19f75cdcc2b3280a8"},
domain:{bytes:81968,sha256:"cdf05075949a9a7382ad1827a9e05ac06de7ba162d264a6b87744e9523aebaee"},
incidence_report:{bytes:61782,sha256:"76d805b2e56bb335c7d2a52f1e342aba24afd5a6b17458d5e815abe812154090"},
incidence_mapping:{bytes:225803,sha256:"228c96eeceba7fa9c617dedf5aa44e771d393d55c4739b30e20fc0abf878841f"},
old_authority:{bytes:161759,sha256:"ae826e5f1c458bbee23b27e98794eabdebb6e64f915c376ccce375d70b7c7547"},
new_authority:{bytes:25942,sha256:"931943ab8d388ffa41d082b667bb4624da7e6ef45252415cec09ec0a77e3a35c"},
old_expected_interfaces:{bytes:12585,sha256:"d28a2625265ec20cdbded791918ab4fff1dc988b200088e57755da93961bbca7"}
};
eq(Object.keys(refs).sort(),Object.keys(pins).sort(),"Exact raw reference roster");
const v={};for(const[k,p]of Object.entries(pins)){u.checked(u.bytes(refs[k]),p,1<<20);v[k]=u.parse(refs[k]);}
const B=Array.from({length:125},(_,i)=>i),BASE=[0,1,60,120],BEFORE=[4,31,33,62,91],O=[4,30,31,33,62,91],GBASE=[0,1,120];
const variables=B.filter(p=>!BASE.includes(p)&&!O.includes(p)),globalVariables=B.filter(p=>!GBASE.includes(p)&&!BEFORE.includes(p));
const c2=n=>n*(n-1)/2,c3=n=>n*(n-1)*(n-2)/6,rankTriple=xs=>{const z=xs.slice().sort((a,b)=>a-b);return z[0]+c2(z[1])+c3(z[2]);};
ok(variables.length===115&&globalVariables.length===117&&c3(115)===246905&&c3(117)===260130,"Exact colex spaces");
const coordinate=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],cell=(x,y,z)=>25*x+5*y+z;
const lineMap=new Map();
for(const p of B)for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const d=[dx,dy,dz];if(d.every(x=>x===0)||d.find(x=>x!==0)<0)continue;
 const a=coordinate(p),q=a.map((x,i)=>x+4*d[i]);if(q.some(x=>x<0||x>4))continue;
 const line=Array.from({length:5},(_,k)=>cell(a[0]+k*dx,a[1]+k*dy,a[2]+k*dz)).sort((a,b)=>a-b);
 lineMap.set(line.join(","),line);
}
const lines=[...lineMap.values()].sort((a,b)=>a.join(",").localeCompare(b.join(",")));
ok(lines.length===109,"Independently enumerate all 109 winning lines");
eq([...g.L].map(x=>[...x].sort((a,b)=>a-b).join(",")).sort(),lines.map(x=>x.join(",")).sort(),"Pinned and independent geometry agree");
const live=oo=>lines.filter(line=>!line.some(p=>oo.includes(p))),live5=live(BEFORE),live6=live(O);
ok(!lines.some(line=>line.every(p=>BEFORE.includes(p)))&&!lines.some(line=>line.every(p=>O.includes(p))),"No earlier O win");
function status(xx,ls){let max=0;const holes=[];const set=new Set(xx);for(const line of ls){let n=0,h=-1;for(const p of line)if(set.has(p))n++;else h=p;max=Math.max(max,n);if(n===4)holes.push(h);}return{max,holes:[...new Set(holes)].sort((a,b)=>a-b)};}
const old=v.routing;
eq(old.role_names,["direct","primary","alternate","finite26","finite22","finite4","narrow"],"Exact accepted role-code convention");
ok(old.encoding==="U8-COLEX-ROLE-CODES-V1"&&old.bytes===246905&&old.raw_H7_positions===246905,"Old routing shape");
const flags=u.b64decode(old.base64);u.checked(flags,old,246905);ok(u.b64encode(flags)===old.base64,"Canonical old flags");
const roles=[...old.role_names,"primary002"],domains=Object.fromEntries(roles.map(r=>[r,0])),oldFlags=flags.slice();
for(const f of flags){ok(f>=0&&f<=7,"Old code range");if(f)domains[roles[f-1]]++;}
eq(Object.fromEntries(old.role_names.map(r=>[r,domains[r]])),old.provider_domains,"Old complete provider domains");
const dom=v.domain,m=dom.H7_mask,bits=u.b64decode(m.base64);
ok(dom.selected_positions===6188&&dom.counter_O7===32&&dom.forced_X8===34&&dom.candidate_domain_only===true&&dom.complete_source===false,"Pending source002 scope");
eq(dom.frame.base_x,BASE,"New H7 X frame");eq(dom.frame.before_o,O,"New H7 O frame");eq(dom.frame.variables,variables,"New H7 colex variables");
ok(m.encoding==="LSB0-COLEX-BITSET-V1"&&m.universe===246905&&m.bytes===30864,"New mask shape");u.checked(bits,m,30864);ok(u.b64encode(bits)===m.base64&&(bits.at(-1)>>>1)===0,"Canonical new mask");
for(let i=0;i<flags.length;i++)if(bits[i>>3]&(1<<(i&7))){ok(flags[i]===0,"New domain disjoint from all seven accepted roles");flags[i]=8;domains.primary002++;}
ok(domains.primary002===6188&&flags.filter(n=>n===0).length===945,"Exact new role and residual count");
const a=v.old_authority,na=v.new_authority;
eq(Object.keys(a.providers).sort(),old.role_names.slice().sort(),"Seven old bound dependencies");
ok(a.bound_completed_children===true&&na.selected_positions===6188&&na.expected_retained_supports===2894,"Frozen authority scopes");
eq(na.expected_closures,{default:69,explicit:68,initial:34,prepared:38,receipt:67,static:33},"Pending primary002 closure contract");
const priorRows=v.roots.roots;ok(priorRows.length===2552,"Old selected roots");
const priorMap=new Map(priorRows.map(row=>[row[0],row]));
const incidence=v.incidence_mapping;
eq(incidence.H6_columns,["H6_index","O30_pair_index","variable0","variable1","remaining7133","remaining3337","remaining1670","remaining945"],"Incidence column contract");
ok(incidence.H6_rows.length===6555,"Complete existing census");
const incMap=new Map(incidence.H6_rows.map(row=>[row[0],row]));
ok(incMap.size===6555,"Unique incidence roots");
const all=[],additional=[],blocked=[],oldSelected=[];
for(let j=1;j<variables.length;j++)for(let i=0;i<j;i++){
 const aa=variables[i],bb=variables[j],gi=rankTriple([60,aa,bb].map(p=>globalVariables.indexOf(p))),x=[...BASE,aa,bb].sort((a,b)=>a-b);
 const before=status(x,live5),after=status(x,live6);
 ok(!lines.some(line=>line.every(p=>x.includes(p)))&&before.holes.every(q=>q===30)&&after.max<=3,"Legal safe O6=30 for every pair root");
 let missOld=0,missNew=0,children=0;
 for(let k=0;k<variables.length;k++)if(k!==i&&k!==j){const q=rankTriple([i,j,k]);missOld+=oldFlags[q]===0;missNew+=flags[q]===0;children++;}
 ok(children===113,"Every legal X7 exactly once");
 const ir=incMap.get(gi);ok(ir&&ir[1]===i+c2(j)&&ir[2]===aa&&ir[3]===bb&&ir[4]===missOld&&ir[7]===missNew,"Fresh role census equals archived incidence");
 const row=[gi,aa,bb];all.push(row);
 if(missOld===0){eq(priorMap.get(gi),row,"Original2552 exact");oldSelected.push(row);}
 if(missNew===0){if(missOld>0)additional.push(row);}else blocked.push([gi,aa,bb,missNew]);
}
const order=rows=>rows.sort((a,b)=>a[0]-b[0]);order(all);order(additional);order(blocked);order(oldSelected);
eq(oldSelected,priorRows,"Full old roster reproduced");
const combined=order([...oldSelected,...additional]);
eq(combined.map(row=>row[0]),v.incidence_report.conditional_closed_roots,"Full candidate-clear roster reproduced");
ok(additional.length===3100&&combined.length===5652&&blocked.length===903&&!combined.some(row=>row[0]===131268),"Exact disjoint H6 partition");
function maskOf(rows,local){const raw=new Uint8Array(Math.ceil((local?6555:260130)/8));for(const row of rows){const i=local?variables.indexOf(row[1])+c2(variables.indexOf(row[2])):row[0];raw[i>>3]|=1<<(i&7);}return{encoding:"LSB0-COLEX-BITSET-V1",universe:local?6555:260130,...u.rawMeta(raw),set_bits:rows.length,base64:u.b64encode(raw)};}
function histogram(values){const z={};for(const x of values)z[x]=(z[x]||0)+1;return z;}
const rootHash=makeSHA(),interfaceHash=makeSHA(),counts=Object.fromEntries(roles.map(r=>[r,0])),distinct=Object.fromEntries(roles.map(r=>[r,new Set()])),first={},hist6=[0,0,0,0,0],hist7=[0,0,0,0,0],mult=new Uint8Array(246905),childCache=new Map(),runtimeBatches=[];
let forced6=0,forced7=0,callbacks=0,batchLines=[];
const flush=()=>{if(batchLines.length){interfaceHash.update(u.bytes(batchLines.join("")));batchLines=[];}};
for(let n=0;n<additional.length;n++){
 const[index,aa,bb]=additional[n],x=[...BASE,aa,bb].sort((a,b)=>a-b),s6=status(x,live6),s5=status(x,live5),ab=[variables.indexOf(aa),variables.indexOf(bb)];
 hist6[s6.max]++;forced6+=s5.holes.length>0;rootHash.update(u.bytes(u.encoded([index,x,30])));
 const bn=Math.floor(n/160);if(!runtimeBatches[bn])runtimeBatches[bn]={batch:bn,H6_roots:0,interfaces:0,role_handoffs:Object.fromEntries(roles.map(r=>[r,0])),first_H6_index:index,last_H6_index:index};
 const br=runtimeBatches[bn];br.H6_roots++;br.last_H6_index=index;
 for(const xp of B){if(x.includes(xp)||O.includes(xp))continue;const i=rankTriple([...ab,variables.indexOf(xp)]),code=flags[i];ok(code>=1&&code<=8,"Bound role for every selected interface");
 let st=childCache.get(i);if(!st){const xx=[...x,xp].sort((a,b)=>a-b);st=status(xx,live6);ok(st.max<=4&&st.holes.length<=1&&!lines.some(line=>line.every(p=>xx.includes(p))),"Actual X7 nonwinning and no fork");childCache.set(i,st);}
 const role=roles[code-1],local=role==="narrow"?4022:i;counts[role]++;distinct[role].add(i);hist7[st.max]++;forced7+=st.holes.length>0;mult[i]++;br.interfaces++;br.role_handoffs[role]++;
 if(!first[role])first[role]={H6_index:index,x6:x,X7_move:xp,H7_index:i,provider_H7_index:local,forced_hole:st.holes.length?st.holes[0]:null};
 batchLines.push(u.encoded([index,xp,role,i,local]));if(batchLines.length>=1024)flush();callbacks++;
 }
}
flush();ok(callbacks===350300&&runtimeBatches.length===20&&runtimeBatches.at(-1).H6_roots===60,"Exact additive runtime extent");
const finite=Object.fromEntries(["finite26","finite22","finite4","narrow"].map(role=>[role,[...distinct[role]].sort((a,b)=>a-b)]));
const routing={format:"O30-H6-ADDITIONAL3100-ROUTING-V1",candidate_routing_only:true,complete_controller:false,role_names:roles,
raw_H7_positions:246905,assigned_H7_positions:245960,unassigned_H7_positions:945,provider_domains:domains,encoding:"U8-COLEX-ROLE-CODES-V1",
...u.rawMeta(flags),base64:u.b64encode(flags),old_routing:pins.routing,new_domain:pins.domain,
pending_completed_child:"primary002",ordinary_opening_complete:false,concrete_Lean_instance:false};
const roots={format:"O30-H6-ADDITIONAL3100-ROOTS-V1",candidate_only:true,complete_H6_controller:false,
frame:{base_x:BASE,before_o5:BEFORE,selected_O6:30,global_base_x:GBASE,global_raw_positions:260130,local_pair_positions:6555},
columns:["H6_index","variable0","variable1"],count:3100,X7_interfaces:350300,roots:additional,
global_mask:maskOf(additional,false),pair_mask:maskOf(additional,true),
accepted2552_disjoint:true,pending_completed_child:"primary002",ordinary_opening_complete:false,concrete_Lean_instance:false};
const partition={format:"O30-H6-5652-CONDITIONAL-PARTITION-V1",candidate_only:true,complete_H6_controller:false,
old2552_global_mask:maskOf(oldSelected,false),additional3100_global_mask:roots.global_mask,combined5652_global_mask:maskOf(combined,false),
blocked903_global_mask:maskOf(blocked,false),combined_roots:combined,blocked_columns:["H6_index","variable0","variable1","remaining945"],blocked_roots:blocked,
independently_recomputed_pair_roots:6555,independently_recomputed_X7_interfaces:6555*113,old_H6_starts:2552,additional_H6_starts:3100,combined_H6_starts:5652,
combined_X7_interfaces:5652*113,hard24_singleton:{H6_index:131268,x6:[0,1,20,60,100,120],before_o5:BEFORE,selected_O6:24,outside_O30_rosters:true,remaining_O30_children:100,other_H6_predecessors_not_closed_by_this:200},
pending_completed_child:"primary002",ordinary_opening_complete:false,concrete_Lean_instance:false};
const report={format:"O30-H6-ADDITIONAL3100-GEOMETRY-V1",candidate_only:true,complete_controller:false,
input_pins:pins,independently_generated_lines:109,runtime_H6_starts:3100,runtime_X7_interfaces:callbacks,role_handoffs:counts,
distinct_H7_children:Object.fromEntries(roles.map(r=>[r,distinct[r].size])),reachable_finite_H7_indices:finite,
H6_after_O6_live_max:hist6,H7_live_max:hist7,forced_O6_starts:forced6,forced_X7_interfaces:forced7,
all_earlier_terminals_checked:true,all_legal_children_present:true,old_role_codes_preserved:true,new_role_domain_disjoint:true,
root_transcript_sha256:rootHash.digest(),interface_transcript_sha256:interfaceHash.digest(),
transcript_columns:["H6_index","X7_move","role","broad_H7_index","provider_H7_index"],first_interface_by_role:first,
H7_interface_multiplicities:histogram(mult),multiplicity_bytes:u.rawMeta(mult),
forced_counter_handoffs:counts.primary+counts.alternate+counts.primary002,actual_OWIN_samples_for_proposed_gate:counts.primary+counts.alternate+counts.primary002,
runtime_batches:runtimeBatches,blocked_root_gap_histogram:histogram(blocked.map(row=>row[3])),
domain_complete_source_pending:"primary002",selected_domain_fullplay_or_public_checks_executed_here:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
return{roots:u.encoded(roots),routing:u.encoded(routing),partition:u.encoded(partition),report:u.encoded(report)};
}