function deriveFamily44NativeSelection(u,git,deriveStatic,refs){
 const pin=raw=>({git_blob:git.gitBlob(u.bytes(raw)),...u.rawMeta(u.bytes(raw))});
 u.ok(pin(refs.candidates).git_blob==="657510cb70e5a6176875f211bb93755cc29d5408","Exact retained candidate bytes");
 u.ok(pin(refs.candidate_selection).git_blob==="890e7d450d1cb3dc23fc5ec32bc5cc2c5116aec8","Original candidate-assigned witness record");
 const g=eval("("+refs.geometry+")")(),c=JSON.parse(refs.candidates),old=JSON.parse(refs.candidate_selection),st=deriveStatic(u,g,c);
 const frames=[];let offset=0,examined=0,changed=0,forced=0;
 for(let f=0;f<3;f++){
  const frame=st.scope.frames[f],rows=c.frames[f].supports,preps=rows.map(r=>g.prepare(r,frame.base_x,frame.before_o));
  u.ok(preps.every(Boolean),"Every retained row prepares");const ww=new Array(rows.length).fill(null),bindings=[];
  for(const index of st.scope.selected_indices[f]){
   const cells=st.pairs[f][index],x=g.sort([...frame.base_x,...cells]);let first=-1;
   for(let r=0;r<rows.length;r++){
    examined++;if(!g.match(preps[r],x))continue;
    if(ww[r]===null)ww[r]={token:offset+r+1,frame:f,index,cells};
    if(first<0)first=r;
   }
   u.ok(first>=0,"Fresh retained coverage");
   const q=rows[first][0].find(p=>!frame.before_o.includes(p)),need=g.status(x,frame.before_o).holes;
   u.ok(!x.includes(q)&&!frame.before_o.includes(q)&&(!need.length||u.same(need,[q])),"Actual forced block");if(need.length)forced++;
   bindings.push({frame:f,index,cells,token:offset+first+1,reply:q});
  }
  u.ok(ww.every(Boolean)&&u.same(bindings,old.frames[f].bindings),"Unchanged deterministic bindings");
  for(let r=0;r<rows.length;r++){
   const prior=old.frames[f].witnesses[r];u.ok(prior.token===offset+r+1&&g.match(preps[r],g.sort([...frame.base_x,...prior.cells])),"Prior assigned witness remains valid");
   if(!u.same(prior,ww[r]))changed++;
  }
  frames.push({name:c.frames[f].name,frame:f,bindings,witnesses:ww});offset+=rows.length;
 }
 u.ok(offset===119&&examined===13094&&forced===1,"Exact native selection census");
 return u.encoded({format:"EARLY104-FAMILY44-NATIVE-SELECTION-V1",candidate_only:true,complete_source:false,
  candidates:pin(refs.candidates),candidate_selection:pin(refs.candidate_selection),
  row_witness_rule:"first_matching_target_in_canonical_selected_order",
  assigned_bindings_unchanged:true,changed_witnesses:changed,row_board_pairs_examined:examined,
  forced_leaf_bindings:forced,frames,native_execution:false});
}