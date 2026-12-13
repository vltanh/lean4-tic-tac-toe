function deriveDirect008H6Closure(maskRaw,u){
 "use strict";
 const ok=u.ok,eq=(a,b,label)=>ok(u.same(a,b),label),B=[0,1,60,120],O5=[4,31,33,62,91],O6=[4,30,31,33,62,91];
 eq(u.rawMeta(u.bytes(maskRaw)),{bytes:41351,sha256:"ce5ef2f3527ad026750a73cbe8973869f44282c5aeb688f9b8eb022a899be7d7"},"exact covered-mask JSON");
 const m=u.parse(maskRaw);
 eq(Object.keys(m).sort(),["base64","bytes","encoding","set_bits","sha256","universe"],"mask fields");
 eq([m.encoding,m.universe,m.bytes,m.sha256,m.set_bits],["LSB0-COLEX-BITSET-V1",246905,30864,"78fb1f5ffe15a4130014c201d246cef9fa1aafb2b05f8d8269f95ae514d2ee36",186095],"mask identity");
 const bits=u.b64decode(m.base64);eq(u.b64encode(bits),m.base64,"canonical mask base64");eq(u.rawMeta(bits),{bytes:m.bytes,sha256:m.sha256},"mask raw pin");ok((bits.at(-1)&254)===0,"padding");
 const has=i=>(bits[i>>3]>>(i&7))&1,C2=n=>n*(n-1)/2,C3=n=>n*(n-1)*(n-2)/6,all=Array.from({length:125},(_,i)=>i);
 const V=all.filter(p=>!B.includes(p)&&!O6.includes(p)),R=new Map(V.map((p,i)=>[p,i]));eq([V.length,C2(V.length),C3(V.length)],[115,6555,246905],"domains");
 const index3=points=>{const a=points.map(p=>R.get(p)).sort((a,b)=>a-b);ok(a.length===3&&a.every(Number.isInteger)&&a[0]<a[1]&&a[1]<a[2],"triple rank");return a[0]+C2(a[1])+C3(a[2]);};
 const xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],lines=[];
 for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
  const x=xyz(a),y=xyz(b),d=y.map((p,i)=>p-x[i]);
  if(d.some(p=>p%4!==0))continue;const s=d.map(p=>p/4);if(s.some(p=>Math.abs(p)>1))continue;
  const line=Array.from({length:5},(_,k)=>25*(x[0]+k*s[0])+5*(x[1]+k*s[1])+x[2]+k*s[2]);lines.push(line);
 }
 eq(lines.length,109,"ordinary lines");const live=lines.filter(l=>!l.some(p=>O6.includes(p)));eq(live.length,71,"O6-live lines");
 const won=x=>lines.some(l=>l.every(p=>x.has(p))),holes=(x,o)=>[...new Set(lines.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.has(p)).length===4).map(l=>l.find(p=>!x.has(p))))].sort((a,b)=>a-b);
 eq(Math.max(...live.map(l=>l.filter(p=>B.includes(p)).length)),1,"fixed base live occupancy");
 ok(!won(new Set(O5))&&!won(new Set(O6)),"no earlier O terminal");
 const four=new Map();
 for(const l of live){
  if(l.filter(p=>B.includes(p)).length!==1)continue;const free=l.filter(p=>!B.includes(p));eq(free.length,4,"four pattern");
  for(const hole of free){const triple=free.filter(p=>p!==hole),i=index3(triple);ok(!four.has(i),"unique live-four hole");four.set(i,{H7_index:i,hole,x7:[...B,...triple].sort((a,b)=>a-b)});}
 }
 eq(four.size,56,"all current fours");const selectedFours=[...four.values()].filter(r=>has(r.H7_index)).sort((a,b)=>a.H7_index-b.H7_index);
 eq(selectedFours.map(r=>[r.H7_index,r.hole]),[[243,20],[48873,100],[60218,100],[124075,20]],"selected current fours");
 let setBits=0;for(let i=0;i<246905;i++)setBits+=has(i);eq(setBits,186095,"mask popcount");
 const flags=new Uint8Array(6555),missingCounts=new Uint8Array(6555),direct=[],augmented=[],newDirect=[],near=[],safeHist={},missingHist={},selectedOnlyMisses=[],directTranscript=[],newTranscript=[],augmentedTranscript=[];
 let totalInterfaces=0,own90=0,endpoints=0,other=0;
 for(let j=1;j<115;j++)for(let i=0;i<j;i++){
  const hid=i+C2(j),pair=[V[i],V[j]],x=new Set([...B,...pair]);ok(!won(x)&&!x.has(30),"legal nonterminal H6");
  const hs=holes(x,O5);ok(hs.length===0||(hs.length===1&&hs[0]===30),"O6=30 blocks every prior X threat");
  const key=hs.length?"forced30":"quiet";safeHist[key]=(safeHist[key]||0)+1;
  let missing=0,maskMissing=0,d=0,n=0;const dr=[],ar=[],unknown=[];
  for(const p of V)if(!x.has(p)){
   const hi=index3([...pair,p]),selected=has(hi),narrow=x.has(90)||p===90;totalInterfaces++;
   ok(!won(new Set([...x,p])),"no earlier X7 win");
   if(!selected)maskMissing++;else dr.push([hid,p,hi]);
   if(narrow){n++;ar.push([hid,p,hi,"narrow_force30"]);}
   else if(selected){d++;ar.push([hid,p,hi,"direct008"]);}
   else {missing++;unknown.push({x7_move:p,H7_index:hi});}
  }
  eq(d+n+missing,113,"all H6 interfaces");missingCounts[hid]=missing;missingHist[missing]=(missingHist[missing]||0)+1;
  if(!maskMissing){flags[hid]|=1;direct.push(hid);directTranscript.push(...dr);if(!x.has(90)){flags[hid]|=4;newDirect.push(hid);newTranscript.push(...dr);}}
  if(!missing){
   flags[hid]|=2;augmented.push({H6_index:hid,variable_x:pair,direct_handoffs:d,narrow_handoffs:n});
   augmentedTranscript.push(...ar);
   if(x.has(90))own90++;else if(x.has(32)||x.has(34))endpoints++;else other++;
   if(maskMissing)selectedOnlyMisses.push({H6_index:hid,variable_x:pair,missing_in_direct:maskMissing});
  }else if(missing===1)near.push({H6_index:hid,variable_x:pair,unknown:unknown[0]});
 }
 eq([totalInterfaces,direct.length,augmented.length,newDirect.length,own90,endpoints,other],[740715,453,455,341,114,225,116],"closure counts");
 eq(selectedOnlyMisses,[{H6_index:3338,variable_x:[20,90],missing_in_direct:1},{H6_index:4177,variable_x:[90,100],missing_in_direct:1}],"two finite-child additions");
 eq([directTranscript.length,newTranscript.length,augmentedTranscript.length],[51189,38533,51415],"closed interface counts");
 const meta=records=>u.rawMeta(u.bytes(u.encoded(records)));
 return {
  format:"ALTERNATE30-DIRECT008-H6-CLOSURE-CENSUS-V1",
  inputs:{covered_mask:{git_blob:"45493faaf994d952af3847996ccec030b5027840",...u.rawMeta(u.bytes(maskRaw))},mask:{...u.rawMeta(bits),set_bits:setBits}},
  frame:{base_x6:B,before_o5:O5,reply_o6:30,before_o6:O6,variables:V,H6_raw:6555,H7_raw:246905,interfaces:totalInterfaces},
  safety:{ordinary_lines:109,O6_live_lines:71,fixed_X_on_each_live_line_at_most:1,H6_X_wins:0,earlier_O_wins:0,H6_threats:safeHist,earlier_X7_wins:0,current_four_H7:56,selected_current_four_H7:selectedFours},
  closure:{direct_mask_only:{roots:453,interfaces:51189,H6_indices:direct,transcript:meta(directTranscript)},with_existing_narrow_force30:{roots:455,interfaces:51415,owned90:114,endpoints_without90:225,other_roots:116,roots_detail:augmented,transcript:meta(augmentedTranscript)},additional_direct_roots_without90:{roots:341,interfaces:38533,H6_indices:newDirect,transcript:meta(newTranscript)},selected_only_misses:selectedOnlyMisses,remaining_roots:6100,remaining_unknown_handoff_histogram:missingHist,one_unknown_roots:near},
  binary_digests:{flags:{...u.rawMeta(flags),bits:{direct_mask_closed:1,augmented_closed:2,new_direct_without90:4}},missing_counts:u.rawMeta(missingCounts)},
  proposed_next_change:"After cold acceptance of the exact direct008 selected-mask H7 source, add an ordinary H6 wrapper on the explicit 341 non-90 H6 indices. It plays O6=30, then delegates all 38533 legal X7 interfaces to that source. The 114 old narrowforce30 roots remain with their accepted provider.",
  interpretation:"This is a geometry and literal-mask closure computation. It does not check any planar policy, crossing matching, producer runtime, source receipt or Lean instance. Every new direct handoff remains conditional on cold acceptance of the exact selected H7 source.",
  candidate_only:true,complete_source:false,complete_local_H6_controller:false,whole_H6_router_complete:false,concrete_Lean_instance:false,native_or_public_replay:false
 };
}
