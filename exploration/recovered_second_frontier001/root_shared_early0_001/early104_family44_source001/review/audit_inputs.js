function auditFamily44SourceInputs(u,git,deriveStatic,bindAuthority,deriveData,refs){
 const pin=raw=>({git_blob:git.gitBlob(u.bytes(raw)),...u.rawMeta(u.bytes(raw))}),eq=(a,b,s)=>u.ok(u.same(a,b),s);
 const port=JSON.parse(refs.production_port),names=Object.keys(port.current).sort();
 eq(Object.keys(refs.code).sort(),names,"Exact ten executable names");
 function replay(raw,edits,file){
  for(const e of edits.filter(e=>e.file===file)){
   if(e.kind==="numeric_literal"){
    const r=new RegExp("(?<![A-Za-z0-9_])"+e.from+"(?![A-Za-z0-9_])","g");
    u.ok([...raw.matchAll(r)].length===e.count,"Numeric literal port count "+file);raw=raw.replace(r,e.to);
   }else{u.ok(raw.split(e.from).length-1===e.count,"Literal port count "+file);raw=raw.split(e.from).join(e.to);}
  }return raw;
 }
 for(const n of names){eq(pin(refs.baseline_code[n]),port.baseline[n],"Baseline "+n);eq(pin(refs.code[n]),port.current[n],"Current "+n);u.ok(replay(refs.baseline_code[n],port.edits,n)===refs.code[n],"Exact executable replay "+n);}
 u.ok(port.groups===port.edits.length&&port.replacements===port.edits.reduce((n,e)=>n+e.count,0),"Exact production edit census");
 const hp=JSON.parse(refs.helper_port);
 for(const key of ["static","data"]){u.ok(replay(refs["baseline_"+key],hp.edits,key)===refs[key],"Exact helper replay "+key);}
 let workflow=refs.baseline_workflow;const wp=JSON.parse(refs.workflow_port);
 for(const e of wp.edits){u.ok(workflow.split(e.from).length-1===e.count,"Workflow edit count");workflow=workflow.split(e.from).join(e.to);}
 u.ok(workflow===refs.workflow,"Exact workflow replay");
 const authority=bindAuthority(u,git,deriveStatic,refs);u.ok(authority===refs.authority,"Exact authority");
 const a=JSON.parse(authority),g=eval("("+refs.geometry+")")(),c=JSON.parse(refs.candidates),s=deriveStatic(u,g,c);
 const data=deriveData(u,git,deriveStatic,{authority,candidates:refs.candidates,selection:refs.selection,geometry:refs.geometry,verify:refs.code["verify.py"],common:refs.code["common.py"]});
 u.ok(data.expected===refs.expected,"Exact preoutput reconstruction");const exp=JSON.parse(data.expected);
 eq(a.scope,s.scope,"Literal static scope");eq(s.statistics.frame_rows,[41,37,41],"Frame counts");
 u.ok(a.scope.supported_H6_roots===2&&a.phase_names.length===6&&a.complete_export_files===22,"Two roots and phase/output plan");
 eq(a.expected_closures,{static:32,initial:33,prepared:37,receipt:41,explicit:42,default:43},"Exact default closure");
 const cc=refs.code["common.py"],dd=refs.code["domains.py"],vv=refs.code["verify.py"],nn=refs.code["source_check.cpp"],delivery=refs.code["delivery.py"];
 u.ok(cc.includes('isinstance(value["frames"],list) and len(value["frames"])==3')&&cc.includes('item=value["frames"][f]'),"Array candidate loader");
 function shape(v){
  u.ok(v.format==="EARLY104-FAMILY44-COMPLETE-PROPOSALS-V1"&&v.candidate_only===true&&v.complete_source===false,"Candidate flags");
  u.ok(Array.isArray(v.frames)&&v.frames.length===3&&v.families.length===1&&u.same(v.family_values,[44]),"Candidate list/arity");
  const f=v.families[0];u.ok(f.family_value===44&&f.canonical_H6_index===26993&&f.XY_H6_index===132824,"Candidate family");
  for(let i=0;i<3;i++)u.ok(v.frames[i].name===["h7","virtual_x32","virtual_x34"][i]&&u.same(v.frames[i].frame,s.scope.frames[i])&&v.frames[i].supports.length===[41,37,41][i]&&v.frames[i].origins.length===[41,37,41][i],"Candidate frame");
 }
 shape(c);let rejected=0;
 for(const mutation of [
 v=>v.frames=Object.fromEntries(v.frames.map((x,i)=>[String(i),x])),
 v=>v.frames.pop(),v=>[v.frames[0],v.frames[1]]=[v.frames[1],v.frames[0]],
 v=>v.frames[0].supports.pop(),v=>v.families.push(v.families[0]),v=>v.families[0].canonical_H6_index++
 ]){const v=JSON.parse(refs.candidates);mutation(v);let bad=false;try{shape(v);}catch(_){bad=true;}u.ok(bad,"Malformed candidate model rejected");rejected++;}
 const strings=[
 [dd,"FAMILY_INFO=tuple(tuple(row) for row in [[44,26993,132824,74,35]])"],
 [dd,"ROW_COUNTS=(41,37,41)"],[dd,"PUBLIC_BATCHES=1"],[dd,"RUNTIME_BATCHES=1"],
 [nn,"constexpr int supports=119,bindings_total=330;"],[nn,"const std::array<int,1> families{44};"],
 [nn,"const std::array<int,3> row_counts{41,37,41};"],[nn,"examined==13094"],
 [nn,"mirrored_checks==449"],[nn,"n.first==113&&n.counter==111&&n.endpoint==2&&n.equal==74&&n.unequal==35"],
 [nn,"n.safe==3850&&n.pending==3815&&n.owin==3780&&n.handoff==35"],
 [delivery,"len(OUTPUTS)==22"],[delivery,'len(receipt["proof_inputs"])==b.d.EXPECTED_CLOSURES["receipt"]'],
 [delivery,'len(boundary)==b.d.EXPECTED_CLOSURES["default"]'],[delivery,"len(b.PHASES)==6"],
 [vv,"len(results)==len(b.RESULTS)==4"],[vv,"other_value=45;assert other_value not in d.VALUE_SET"],
 [vv,'mutation("same_family_issued_same_board_payload_rejected"'],[vv,"results.clear()"],
 [vv,"del nn,gg,cc,rr,mirrored,pure,ordinary,all_pure,all_ordinary,item"],
 [vv,"release_closed_family(family)"],[vv,"finally:release_closed_family(completed)"],
 [cc,"size<=245760"],[workflow,'[[44,26993,132824]]'],
 [workflow,'spec["public_batches"]==1 and spec["runtime_batches"]==1 and spec["complete_export_files"]==22']
 ];
 for(const [raw,literal] of strings)u.ok(raw.includes(literal),"Declared count/lifecycle check "+literal);
 u.ok((delivery.match(/len\(OUTPUTS\)==22/g)||[]).length===3,"Export and restore output cardinalities");
 u.ok(!vv.includes("d.VALUES[1]")&&!cc.includes("all_nine")&&!nn.includes("k<9"),"No unavailable second family");
 const selection=JSON.parse(refs.selection),originalSelection=JSON.parse(refs.candidate_selection),fresh=[],witnesses=[],used=new Set();let examined=0,forced=0,offset=0;
 u.ok(selection.changed_witnesses===74&&selection.assigned_bindings_unchanged===true,"Native witness-order normalization");
 for(let f=0;f<3;f++){
  const frame=s.scope.frames[f],rows=c.frames[f].supports,preps=rows.map(r=>g.prepare(r,frame.base_x,frame.before_o));
  u.ok(preps.every(Boolean)&&rows.every(r=>!g.won(r[0])),"Nonterminal valid row geometry");
  const ww=new Array(rows.length).fill(null),bb=[];
  for(const i of s.scope.selected_indices[f]){
   const pair=s.pairs[f][i],x=g.sort([...frame.base_x,...pair]);let first=-1;
   for(let r=0;r<rows.length;r++){examined++;if(!g.match(preps[r],x))continue;if(!ww[r])ww[r]={token:offset+r+1,frame:f,index:i,cells:pair};if(first<0)first=r;}
   u.ok(first>=0,"Fresh complete retained corpus");const row=rows[first],q=row[0].find(p=>!frame.before_o.includes(p)),need=g.status(x,frame.before_o).holes;
   u.ok(!x.includes(q)&&!frame.before_o.includes(q)&&!g.won(x)&&(!need.length||u.same(need,[q])),"Actual forced reply timing");if(need.length)forced++;
   const binding={frame:f,index:i,cells:pair,token:offset+first+1,reply:q};bb.push(binding);used.add(binding.token);
  }
  u.ok(ww.every(Boolean),"Every row has fresh witness");eq(bb,selection.frames[f].bindings,"Fresh exact first-fit bindings");eq(bb,originalSelection.frames[f].bindings,"Candidate bindings unchanged");eq(ww,selection.frames[f].witnesses,"Fresh exact witnesses");
  fresh.push(...bb);witnesses.push(...ww);offset+=rows.length;
 }
 u.ok(examined===13094&&fresh.length===330&&witnesses.length===119&&used.size===119&&forced===1,"Fresh native census model");
 let mirrored=0;
 for(const v of [...fresh,...witnesses]){
  const row=c.frames[v.frame].supports[v.token-1-[0,41,78][v.frame]],frame=s.scope.frames[v.frame],r=g.transform(row);
  const x=g.sort([...frame.base_x,...v.cells].map(g.xy)),pp=g.prepare(r,frame.base_x.map(g.xy),frame.before_o.map(g.xy));
  u.ok(g.match(pp,x),"Independent XY actual crossing");mirrored++;
 }
 u.ok(mirrored===449&&exp.runtime_batches[0].initial_counter_cases.unequal===35,"Mirrored witness and pending census");
 const basis=JSON.parse(refs.basis_check);u.ok(basis.all_exact===true&&basis.basis===a.basis&&basis.files===21,"Basis readback record");
 eq(basis.paths.map(v=>v.path).sort(),a.existing_files.slice().sort(),"Readback path roster");
 return u.encoded({format:"EARLY104-FAMILY44-INPUT-AUDIT-V1",authority:pin(authority),workflow:pin(workflow),
  production_groups:port.groups,production_replacements:port.replacements,workflow_groups:wp.edits.length,
  workflow_replacements:wp.edits.reduce((n,e)=>n+e.count,0),helper_groups:hp.edits.length,
  inherited_basis_paths:basis.files,static_inputs:32,initial_inputs:33,prepared_inputs:37,receipt_inputs:41,explicit_inputs:42,default_inputs:43,
  retained_rows:119,frame_rows:[41,37,41],fresh_retained_row_board_checks:examined,fresh_bindings:330,fresh_witnesses:119,
  fresh_mirrored_checks:mirrored,forced_bindings:forced,normalized_witnesses_changed:74,assigned_bindings_unchanged:true,counter_cases:exp.runtime_batches[0].initial_counter_cases,
  candidate_shape_model_rejections:rejected,phase_count:6,complete_exports:22,
  same_family_issued_payload_probe:true,consumed_phase_documents_released_before_completed_constructors:true,
  data:exp.data,public_batch_count:exp.public_batches.length,runtime_batch_count:exp.runtime_batches.length,
  ordinary_source_accepted:false,native_or_public_execution:false,original_endpoint_reads:0,refs_mutated:false});
}