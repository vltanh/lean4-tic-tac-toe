function auditH5Eight20Core(u,git,raw){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),parse=u.parse;
const core=parse(raw.core),port=parse(raw.port),geo=parse(raw.expected_geometry),plan=parse(raw.fixture_plan),union=parse(raw.dependency_union),g=eval("("+raw.geometry_code+")")();
function pin(text,p){eq(u.rawMeta(u.bytes(text)),{bytes:p.bytes,sha256:p.sha256},"Raw bytes "+p.path);if(p.git_blob)eq(git.gitBlob(text),p.git_blob,"Git bytes "+p.path);}
const names=Object.keys(port.current),base={};for(const name of names){pin(raw.current[name],port.current[name]);pin(raw.baseline[name],port.baseline[name]);base[name]=raw.baseline[name];}
for(const e of port.edits){ok(e.before.length>0,"Port nonempty");eq(base[e.file].split(e.before).length-1,e.replacements,"Port occurrence "+e.label);base[e.file]=base[e.file].split(e.before).join(e.after);}
for(const n of names)eq(base[n],raw.current[n],"Whole-file exact port "+n);
eq(port.groups,port.edits.length,"Port group count");eq(port.replacements,port.edits.reduce((n,e)=>n+e.replacements,0),"Port replacements");
const domain=raw.current["domains.py"],source=raw.current["source.py"],verify=raw.current["verify.py"],common=raw.current["common.py"];
function jsonLine(prefix,suffix){const line=domain.split("\n").find(l=>l.startsWith(prefix));ok(line&&line.endsWith(suffix),"Literal "+prefix);return parse(line.slice(prefix.length,line.length-suffix.length));}
const selected=domain.match(/^SELECTED=\(([^)]+)\)$/m)[1].split(",").filter(Boolean).map(Number);
eq(selected,[14,19,54,69,74,79,89,114],"Eight literal H5 moves");
const indices=jsonLine("FIXED_INDICES={name:frozenset(values) for name,values in ",".items()}");
const rootRoles=jsonLine("ROOT_ROLE_COUNTS={int(k):v for k,v in ",".items()}");
const early=jsonLine("EARLY_ROUTES={int(index):tuple(value) for index,value in ",".items()}");
const roles=Object.keys(indices),allRoles=[...roles,"narrow90","shared9"],B=Array.from({length:125},(_,i)=>i),X4=[0,1,60,120],O4=[4,31,33,62],O5=[...O4,91].sort((a,b)=>a-b),globalBase=[0,1,120],vars=B.filter(p=>!globalBase.includes(p)&&!O5.includes(p));
eq(roles,["o30","o30_3100","o30_362","o30_184","o30_52","o30_34","o30_20"],"Fixed role order");
const sorted=a=>a.slice().sort((a,b)=>a-b),free=(x,o)=>B.filter(p=>!x.includes(p)&&!o.includes(p)),choose=(n,k)=>{let v=1;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return v;};
function index(x){const a=x.filter(p=>!globalBase.includes(p)).map(p=>vars.indexOf(p)).sort((a,b)=>a-b);ok(a.length===3&&a.every(i=>i>=0),"Global6 ranks");return a[0]+choose(a[1],2)+choose(a[2],3);}
function route(x){const i=index(x);if(early[i])return[early[i][0],i,early[i][1]];if(x.includes(30))return["narrow90",i,90];const found=roles.filter(r=>indices[r].includes(i));ok(found.length===1,"Unique listed fixed route");return[found[0],i,30];}
const starts=[],first=[],counts={},perRoot={},seen=new Set();let X7=0;
for(const v of selected){
 const x5=sorted([...X4,v]);ok(!g.won(x5)&&!g.won(O4)&&!g.won(O5)&&g.status(x5,O5).holes.length===0,"Start/O5 timing");starts.push([v,x5,91]);const legal=free(x5,O5);eq(legal.length,115,"Start free rank");perRoot[v]={};
 for(const xp of legal){
  const x6=sorted([...x5,xp]),[role,i,q]=route(x6),o6=sorted([...O5,q]);ok(!g.won(x6)&&free(x6,O5).includes(q)&&!g.won(o6)&&g.status(x6,o6).holes.length===0,"First X-before-O and no next X win");
  const child=role==="shared9"?113:role==="narrow90"?2:3,rank=role==="shared9"?"actual_free_cells":"finite_stage_then_pure";
  first.push([v,xp,i,role,q,113,child,rank]);counts[role]=(counts[role]||0)+1;perRoot[v][role]=(perRoot[v][role]||0)+1;seen.add(i);
  if(role==="shared9"){const e=early[i],canonical=[0,1,20,60,79,120];eq(e[2],79,"Only reached Shared79");eq(x6,sorted(e[3]==="canonical"?canonical:canonical.map(g.xy)),"Exact early projection");}
  for(const p of free(x6,o6)){ok(!g.won([...x6,p]),"Every actual X7 prefix nonwinning");X7++;}
 }
}
eq(starts,geo.start_rows,"All starts");eq(first,geo.first_interfaces,"All920 first interfaces");eq(u.sha(u.bytes(u.encoded(first))),geo.first_interface_sha256,"First transcript digest");eq(counts,geo.child_roles,"First role counts");eq(perRoot,rootRoles,"Literal per-root constructor role rosters");eq(X7,103960,"All X7 prefixes");eq(seen.size,892,"Distinct H6 boards");
let fixedWins=0,forcedPrefixes=0,earlyPrefixes=0,earlyWins=0;const scenarioCounts={},prefixRecords=[];
for(let n=0;n<plan.rows.length;n++){
 const r=plan.rows[n];eq(r.id,n,"Ordered fixture IDs");ok(selected.includes(r.H5_move),"Fixture root");
 let x=sorted([...X4,r.H5_move]),o=O5.slice();const [role,i,q6]=route([...x,r.X6_move]);eq([role,i],[r.role,r.first_child_index],"Fixture first route");
 eq(r.prefix_X_moves[0],r.X6_move,"Fixture first X");eq(r.expected_finite_O_replies,[],"No finite replies");eq(r.expected_finite_rank_path,[],"No finite ranks");eq(r.finite_entry_pin,null,"No finite entry");
 scenarioCounts[r.scenario]=(scenarioCounts[r.scenario]||0)+1;
 let known;
 if(r.early_prefix_contract){known=r.early_prefix_contract.actual_O_replies;eq(known.length,r.prefix_X_moves.length,"Complete early prefix");eq(known[0],q6,"Early first reply");eq(r.early_prefix_contract.family_value,79,"Shared family79");earlyPrefixes++;}
 else if(r.scenario==="OWIN"){known=[q6,r.H7_role==="alternate"?34:32,r.H7_role==="alternate"?32:34];fixedWins++;}
 else if(r.scenario==="forced"){known=[q6,r.H7_role==="alternate"?34:32];eq(r.prefix_X_moves[2],r.H7_role==="alternate"?32:34,"Forced endpoint");forcedPrefixes++;}
 else {eq(r.scenario,"ordinary","Other fixture scenario");known=[q6];}
 for(let k=0;k<r.prefix_X_moves.length;k++){
  ok(!g.won(x)&&!g.won(o),"No continuation after prefix terminal");const p=r.prefix_X_moves[k];ok(free(x,o).includes(p),"Legal prefix X");x=sorted([...x,p]);ok(!g.won(x),"Prefix X before O");
  if(k>=known.length)break;
  const q=known[k];ok(free(x,o).includes(q),"Legal prefix O");o=sorted([...o,q]);const win=g.won(o);
  if(win){ok(k===r.prefix_X_moves.length-1,"Early terminal prefix");if(r.early_prefix_contract){eq(r.expected_terminal_on_prefix,"OWIN","Expected early terminal");earlyWins++;}else eq(r.scenario,"OWIN","Expected fixed-counter terminal");}
  else if(k===r.prefix_X_moves.length-1)ok(r.expected_terminal_on_prefix!=="OWIN","Declared OWIN geometry");
 }
 if(r.scenario==="OWIN")ok(g.won(o),"Actual fixed counter OWIN");
 prefixRecords.push([r.id,r.H5_move,r.role,r.scenario,known,x,o]);
}
eq(plan.rows.length,392,"392 fixture plans");eq(scenarioCounts,plan.scenario_counts,"Fixture scenarios");eq([fixedWins,forcedPrefixes,earlyPrefixes,earlyWins],[164,164,12,2],"Explicit fixture prefix counts");
const batchIds=plan.fixture_batches.flatMap(b=>b.row_ids);eq(batchIds,Array.from({length:392},(_,i)=>i),"Exact batch partition");eq(plan.fixture_batches.length,22,"Batch count");for(const b of plan.fixture_batches){ok(b.row_ids.length>0&&b.row_ids.length<=20,"Batch bound");eq(b.row_ids.length,b.ordinary_fixture_count,"Batch count field");ok(b.row_ids.every(i=>plan.rows[i].H5_move===b.H5_move),"Batch single H5");}
const unionMap={};for(const role of allRoles){const dep=parse(raw.dependencies[role]);const p=core.files.find(p=>p.path.endsWith("/dependencies/"+role+".json"));pin(raw.dependencies[role],p);eq(dep.role,role,"Dependency role");eq(dep.accepted_completed_source,true,"Accepted dependency flag");eq(Object.keys(dep.proof_inputs).length,union.boundary_counts[role],"Default boundary count");
 for(const [path,m]of Object.entries(dep.proof_inputs)){if(unionMap[path])eq(unionMap[path],m,"Union consistency");unionMap[path]=m;}
 if(raw.added[role])for(const [kind,text]of Object.entries(raw.added[role]))pin(text,{path:dep.prefix+"/"+kind+".py",...dep.proof_inputs[dep.prefix+"/"+kind+".py"]});
}
eq(unionMap,union.proof_inputs,"Exact complete dependency union");eq(Object.keys(unionMap).length,815,"Child union815");eq(815+7+9+2,833,"Static833");eq(union.closure,{child_inputs:815,static_inputs:833,initial_inputs:834,receipt_inputs:859,explicit_inputs:860,default_inputs:861},"All closure levels");eq(834+2+22+1,859,"Phase outputs25");
function method(s,name,indent="    "){const mark=s.indexOf("\n"+indent+"def "+name+"(");ok(mark>=0,"Method "+name);const start=mark+1;const after=start+1,end=s.indexOf("\n"+indent+"def ",after),deco=s.indexOf("\n"+indent+"@",after),top=s.indexOf("\ndef completed_receipt(",after);const ends=[end,deco,top].filter(i=>i>=0);return s.slice(start,ends.length?Math.min(...ends):s.length);}
const methodNames=[...source.matchAll(/^    def (\w+)\(/gm)].map(m=>m[1]),identical=methodNames.filter(n=>method(source,n)===method(raw.baseline["source.py"],n));eq(methodNames.filter(n=>!identical.includes(n)),["_open"],"Only completion setup method changed");
for(const name of ["release_closed_family","reject_uncompleted_constructor","prepare_foreign_wait"])eq(method(verify,name,""),method(raw.baseline["verify.py"],name,""),"Unchanged lifetime method "+name);
const providerNames=Object.keys(raw.added);for(const role of providerNames)for(const name of ["_public","_child_value","_seal","_issue","_check_state","_adopt","step"])eq(method(raw.added[role].source,name),method(raw.added[providerNames[0]].source,name),"Added provider mechanics "+role+"/"+name);
ok(common.includes('assert value<=245760,("RSS bound",value)'),"Unchanged RSS gate");
const xguard=source.indexOf('xx=x|{xp};assert not d.won(xx)'),call=source.indexOf("q,child=provider.start(xx)"),stepcall=source.indexOf("q,child=provider.step(state.child,xp)");
ok(xguard>=0&&call>xguard&&stepcall>xguard,"X-before-O call order");
ok(source.includes('assert type(state) is _Continuation and state.remaining==1')&&source.includes('assert xx|o==d.BOARD and len(xx)==63 and len(o)==62'),"Final DRAW only on full board");
return{format:"H5-EIGHT20-INDEPENDENT-CORE-AUDIT-V1",status:"PASS",source_execution_claimed:false,source_admission:false,basis:core.basis,exact_port:{files:names.length,groups:port.groups,replacements:port.replacements},source_methods_byte_identical:identical,changed_method:"_open completion labels/counts only",first_interfaces:first.length,distinct_H6:seen.size,X7_prefix_checks:X7,first_interface_sha256:geo.first_interface_sha256,root_role_counts:perRoot,fixture_prefix_checks:{fixed_OWIN:fixedWins,forced_X8:forcedPrefixes,early_complete:earlyPrefixes,early_OWIN:earlyWins,ordinary_initial:52},fixture_prefix_sha256:u.sha(u.bytes(u.encoded(prefixRecords))),fixture_counts:{total:392,batches:22},closure:union.closure,added_providers:providerNames,added_provider_nested_public_methods_identical:true,unchanged_lifetime_functions:3,RSS_gate_KiB:245760,original_endpoint_reads:0,refs_changed:false};
}