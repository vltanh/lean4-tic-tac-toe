function checkC124Root(bundle,authority,authorityRaw,codec){
 const need=(v,m)=>{if(!v)throw Error(m)},norm=v=>v&&typeof v==="object"?(Array.isArray(v)?v.map(norm):Object.fromEntries(Object.keys(v).sort().map(k=>[k,norm(v[k])]))):v,same=(a,b)=>JSON.stringify(norm(a))===JSON.stringify(norm(b)),pin=v=>({bytes:v.bytes,sha256:v.sha256}),sort=a=>[...a].sort((a,b)=>a-b),read=n=>JSON.parse(bundle.files[n].raw),prefix="ordinary-5x5x5/recovered_third_1_63_124",f=bundle.files,v=bundle.value;
 need(v.format==="THIRD163124-ORDINARY-RECOVERY-V1"&&v.complete_actual_third&&v.source_run==="49008571497"&&v.source_attempt==="1"&&v.source_head==="78b23957c55a2188d8701d0008bf50818e8a09db"&&v.public_base==="185ce4579e28b6cdbc4bf6e2bf839867ec5c86c8"&&v.target_prefix===prefix&&!v.whole_second_claimed,"source identity");
 need(bundle.header.members===13&&Object.keys(f).length===13&&bundle.header.complete_actual_third&&!bundle.header.whole_second_claimed,"envelope scope");
 need(f["recovery/authority.json"].raw===authorityRaw&&same(v.authority,pin(f["recovery/authority.json"])),"authority bytes");
 const parent=Object.fromEntries(Object.entries(authority.parent_inputs).map(([k,p])=>[k,pin(p)])),proof={...parent};
 need(Object.keys(parent).length===1426,"prior closure");
 for(const[path,row]of Object.entries(authority.case_files)){
  need(same(pin(f["case/"+path]),pin(row)),"unchanged canonical file");
  if(path.endsWith(".py")){need(!proof[path],"proof collision");proof[path]=pin(row);}
 }
 need(Object.keys(proof).length===1429,"proof1429");
 const prep=read("recovery/preparation.json"),r=read("case/"+prefix+"/verified.json"),def=read("recovery/default_verified.json"),rel=read("recovery/release.json"),status=read("recovery/status.json");
 need(prep.format==="THIRD163124-PUBLIC-PREPARATION-V1"&&prep.public_base===v.public_base&&prep.target_prefix===prefix&&prep.new_receipt_absent&&!prep.source_archives_replayed&&same(prep.parent_inputs,parent)&&same(prep.proof_inputs,proof)&&same(prep.authority,v.authority),"fresh preparation");
 need(r.format==="THIRD163124-OWNED120-TRANSPORT-VERIFIED-V1"&&r.complete_actual_third&&same(r.proof_inputs,proof)&&same(r.base_x,[1,63,124])&&same(r.before_o2,[31,62])&&r.actual_O3===93&&same(r.source_x3,[1,63,120])&&same(r.source_before_o2,[33,62])&&r.source_O3===91,"entry contract");
 const board=Array.from({length:125},(_,i)=>i),lines=[],rank=[0,3,2,1,4],motion=board.map(p=>25*rank[Math.floor(p/25)]+5*rank[Math.floor(p/5)%5]+4-rank[p%5]);
 for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){if([a,b,c].find(x=>x!==0)!==1)continue;for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)if([x+4*a,y+4*b,z+4*c].every(p=>p>=0&&p<5))lines.push(sort(Array.from({length:5},(_,t)=>25*(x+t*a)+5*(y+t*b)+z+t*c)));}
 need(lines.length===109&&new Set(motion).size===125&&motion.every((p,i)=>motion[p]===i)&&same(r.motion,motion),"independent motion");
 const lineKeys=new Set(lines.map(x=>x.join(",")));for(const line of lines)need(lineKeys.has(sort(line.map(p=>motion[p])).join(",")),"line image");
 need(same(sort([1,63,120].map(p=>motion[p])),r.base_x)&&same(sort([33,62,91].map(p=>motion[p])),[31,62,93]),"postboard equality");
 const base=[1,63,124],after=[31,62,93],won=x=>lines.some(l=>l.every(p=>x.includes(p)));let binding="",count=0;
 for(const xp of board.filter(p=>!base.includes(p)&&!after.includes(p))){const q=xp===4?0:4,xx=sort([...base,xp]),oo=sort([...after,q]);need(!xx.includes(q)&&!after.includes(q)&&!won(xx)&&!won(oo),"legal fourth");binding+=JSON.stringify([xp,q,"delegate",xx,oo])+"\n";count++;}
 const digest=codec.sha256Bytes(codec.utf8Bytes(binding));
 need(count===119&&r.actual_X4_bindings===119&&r.binding_sha256===digest&&same(r.fourth_reply_counts,{"0":1,"4":118})&&same(r.zero_fourth_reply_arrivals,[4]),"119 exact bindings");
 for(const field of ["source_payloads_preserved","actual_only_OWIN","loaded_repository_python_inputs_bound","runtime_restored","prior_complete_ordinary_source_is_explicit_premise"])need(r[field]===true,"true scope "+field);
 for(const field of ["whole_second_claimed","whole_first_claimed","empty_board_claimed","lean_formalization_claimed","prior_source_replayed"])need(r[field]===false,"false scope "+field);
 need(r.rejection_cases===7&&r.full_ordinary_plays===4&&r.ordinary_playouts.length===4,"gate fixtures");
 const labels=["minimum","maximum","legacy_fourth","owned124_child"],plays=[];
 for(let i=0;i<4;i++){const p=r.ordinary_playouts[i],x=p.x,o=p.o;need(p.fixture===labels[i]&&same(sort(new Set(x)),x)&&same(sort(new Set(o)),o)&&x.every(p=>Number.isInteger(p)&&p>=0&&p<125&&!o.includes(p))&&o.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&same(x,sort([...base,...p.x_moves]))&&new Set(p.x_moves).size===p.x_moves.length&&!won(x),"actual fixture sets");need(after.every(p=>o.includes(p))&&p.plies_after_O3===p.x_moves.length&&p.x_moves.length<=60,"fixture lengths");if(i===2)need(p.x_moves[0]===4,"legacy fixture");if(i===3)need(p.x_moves[0]===120,"owned fixture");if(p.terminal==="OWIN")need(x.length===o.length&&won(o),"actual OWIN");else need(p.terminal==="DRAW"&&x.length===63&&o.length===62&&x.length+o.length===125&&!won(o),"actual DRAW");plays.push({fixture:p.fixture,plies:p.plies_after_O3,terminal:p.terminal});}
 need(r.loaded_repository_python_modules.length>0&&r.loaded_repository_python_modules.every(p=>Object.hasOwn(proof,p)),"gate loaded inputs");
 const final={...proof,[prefix+"/verified.json"]:pin(f["case/"+prefix+"/verified.json"])};need(Object.keys(final).length===1430,"default1430");
 need(def.format==="THIRD163124-FRESH-DEFAULT-VERIFIED-V1"&&def.complete_actual_third&&same(def.inputs,final)&&def.reply===93&&def.fourth_X4===4&&def.fourth_reply===0&&def.runtime_restored&&def.loaded_repository_python_inputs_bound&&!def.whole_second_claimed&&def.loaded_repository_python.every(p=>Object.hasOwn(final,p)),"fresh default");
 const releaseFiles=Object.fromEntries(Object.keys(authority.case_files).map(p=>[p,pin(f["case/"+p])]));releaseFiles[prefix+"/verified.json"]=pin(f["case/"+prefix+"/verified.json"]);
 need(rel.format==="THIRD163124-FRESH-ORDINARY-RELEASE-V1"&&rel.complete_actual_third&&same(rel.proof_inputs,final)&&same(rel.files,releaseFiles)&&same(rel.authority,v.authority)&&same(rel.default_report,pin(f["recovery/default_verified.json"]))&&rel.binding_sha256===digest&&rel.actual_X4_bindings===119&&rel.actual_O3===93&&same(rel.root_x,base)&&same(rel.before_o2,[31,62])&&rel.public_base===v.public_base,"release closure");
 for(const k of ["source_archives_replayed","whole_second_claimed","whole_first_claimed","empty_board_claimed","lean_formalization_claimed","public_ref_changed"])need(rel[k]===false,"release scope");
 need(status.complete_actual_third===true&&status.all_managed_children_stopped===true&&status.public_ref_changed===false&&!f["recovery/failure.txt"],"successful status");
 return{format:"THIRD163124-ROOT-RECOVERY-CHECK-V1",status:"PASS",run:49008571497,job:150741936092,head:v.source_head,all13_members_independently_decoded_and_hashed:true,canonical_source_bytes_unchanged:true,parent_proof_default_closures:[1426,1429,1430],independent_lines:109,all119_binding_rows_and_digest_regenerated:true,binding_sha256:digest,plays,actual_fixture_terminals_checked:true,opaque_continuation_source_is_explicit_prior_premise:true,default_and_release_exactly_bound:true,new_complete_ordinary_third:true,whole_second_complete:false,whole_first_complete:false,new_Lean_instance:false,source_archives_replayed_by_root:false};
}
