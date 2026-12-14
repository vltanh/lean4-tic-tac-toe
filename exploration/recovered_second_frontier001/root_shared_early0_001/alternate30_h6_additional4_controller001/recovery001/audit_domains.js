function auditH64IndependentDomains(u,g,refs,pins){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),sort=a=>a.slice().sort((a,b)=>a-b),meta=x=>u.rawMeta(u.bytes(x));
eq(Object.keys(refs).sort(),Object.keys(pins).sort(),"Exact independent inputs");
for(const[k,p]of Object.entries(pins))u.checked(k==="direct_coverage"?u.b64decode(refs[k]):u.bytes(refs[k]),p,2*1024*1024);
const old=u.parse(refs.old_routing),now=u.parse(refs.new_routing),rootsDoc=u.parse(refs.roots),geo=u.parse(refs.geometry),expected=u.parse(refs.interfaces),planned=u.parse(refs.plan),domain=u.parse(refs.source011_domain);
const priorRoles=["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004","primary005","primary006","primary007","primary008","primary009","primary010"],roles=[...priorRoles,"primary011"];
eq(old.role_names,priorRoles,"Prior first-fit order");eq(now.role_names,roles,"Append exactly primary011");
const before=u.b64decode(old.base64),after=u.b64decode(now.base64);
u.checked(before,{bytes:246905,sha256:old.sha256},246905);u.checked(after,{bytes:246905,sha256:now.sha256},246905);
function selected(m){u.ok(m.encoding==="LSB0-COLEX-BITSET-V1","LSB mask");const raw=u.b64decode(m.base64);u.checked(raw,m,65536);u.ok(raw.length===Math.ceil(m.universe/8),"Exact mask length");const list=[];for(let i=0;i<raw.length*8;i++)if(raw[i>>3]>>(i&7)&1){u.ok(i<m.universe,"No mask padding bit");list.push(i);}u.ok(list.length===m.set_bits,"Exact mask cardinality");return list;}
const addedH7=selected(domain.H7_mask),addedH8=selected(domain.H8_mask);
eq(addedH7,[122405,165812],"Two accepted source011 H7 addresses");eq(addedH8,[114401,156029],"Two accepted source011 H8 addresses");u.ok(domain.selected_positions===2,"Exact child scope");
let priorMissing=0,afterMissing=0;const roleDomains=Object.fromEntries(roles.map(r=>[r,0]));
for(let i=0;i<before.length;i++){const want=addedH7.includes(i)?16:before[i];if(addedH7.includes(i))u.ok(before[i]===0,"New child is an old gap");u.ok(after[i]===want,"Every old first-fit assignment is unchanged");if(!before[i])priorMissing++;if(!after[i])afterMissing++;else{u.ok(after[i]<=16,"Role code range");roleDomains[roles[after[i]-1]]++;}}
eq([priorMissing,afterMissing],[160,158],"Exactly two new routed leaves");eq(roleDomains,now.provider_domains,"Exact disjoint domain census");
const BASE=[0,1,60,120],GLOBAL=[0,1,120],BEFORE=[4,31,33,62,91],O=sort([...BEFORE,30]),V=g.B.filter(p=>!BASE.includes(p)&&!O.includes(p)),GV=g.B.filter(p=>!GLOBAL.includes(p)&&!BEFORE.includes(p));
eq([g.L.length,V.length,GV.length],[109,115,117],"Exact ordinary geometry and frames");
const rank=new Map(V.map((p,i)=>[p,i])),grank=new Map(GV.map((p,i)=>[p,i])),c2=n=>n*(n-1)/2,c3=n=>n*(n-1)*(n-2)/6;
function colex(x,base,ranks){const a=sort(x.filter(p=>!base.includes(p)).map(p=>ranks.get(p)));u.ok(a.length===3&&a.every(Number.isInteger)&&a[0]>=0&&a[0]<a[1]&&a[1]<a[2],"Three distinct colex variables");return a[0]+c2(a[1])+c3(a[2]);}
const oldRows=[],newRows=[],added=[];let lookups=0;
for(let a=0;a<V.length;a++)for(let z=a+1;z<V.length;z++){
 let oldFull=true,newFull=true;for(let k=0;k<V.length;k++){if(k===a||k===z)continue;const q=sort([a,z,k]),i=q[0]+c2(q[1])+c3(q[2]);oldFull=!!before[i]&&oldFull;newFull=!!after[i]&&newFull;lookups++;}
 const row=[colex(sort([...BASE,V[a],V[z]]),GLOBAL,grank),V[a],V[z]];
 if(oldFull)oldRows.push(row);if(newFull)newRows.push(row);u.ok(!oldFull||newFull,"Every accepted pair is preserved");if(newFull&&!oldFull)added.push(row);
}
for(const rows of[oldRows,newRows,added])rows.sort((a,b)=>a[0]-b[0]);
eq(oldRows,u.parse(refs.accepted_roots).rows,"Exact accepted6304 roster");eq([oldRows.length,newRows.length,added.length,lookups],[6304,6308,4,740715],"Exhaustive all6555 pair census");
eq(added,[[27198,20,49],[131295,49,100],[173202,20,109],[176033,100,109]],"Four new literal pairs");eq(added,rootsDoc.roots,"Producer selected roots");u.ok(!added.some(r=>r[0]===131268),"Hard alternative stays outside");
const counts=Object.fromEntries(roles.map(r=>[r,0])),distinct=Object.fromEntries(roles.map(r=>[r,new Set()])),h6=[0,0,0,0,0],h7=[0,0,0,0,0],rootRows=[],interfaceRows=[],handoffRows=[],first={},last={},requirements=[],depths={0:0,1:0};
const source=u.parse(refs.direct_source),coverage=u.b64decode(refs.direct_coverage),supports=source.supports;u.ok(supports.length===1651&&coverage.length===246905*4,"Accepted direct coverage shape");
let histories=0,forced6=0,forced7=0,counterOWIN=0,counterForced=0;
const childBase=sort([...BASE,34]),childO=sort([...O,32]),childVars=g.B.filter(p=>!childBase.includes(p)&&!childO.includes(p)),childRank=new Map(childVars.map((p,i)=>[p,i]));
for(const[index,a,z]of added){
 const x=sort([...BASE,a,z]);u.ok(!g.won(x)&&!g.won(BEFORE)&&!g.won(O),"No terminal at H6");const pre=g.status(x,BEFORE),post=g.status(x,O);u.ok(pre.holes.every(p=>p===30)&&post.holes.length===0,"O6 timing and threat block");forced6+=!!pre.holes.length;h6[post.live_max]++;rootRows.push([index,x,30]);
 for(const h5 of[a,z]){const x5=sort([...BASE,h5]),other=h5===a?z:a;u.ok(!g.won(x5)&&!g.won(BEFORE.slice(0,4))&&!g.won(BEFORE)&&g.status(x5,BEFORE).holes.length===0&&!x5.includes(other),"Earlier X5/O5/X6 timing");histories++;}
 const needs=[];let callbacks=0;
 for(const xp of g.B){if(x.includes(xp)||O.includes(xp))continue;const xx=sort([...x,xp]),i=colex(xx,BASE,rank),role=roles[after[i]-1];u.ok(role&&!g.won(xx),"Every X7 live and routed");const status=g.status(xx,O);u.ok(status.holes.length<=1,"No X fork");h7[status.live_max]++;forced7+=!!status.holes.length;counts[role]++;distinct[role].add(i);callbacks++;interfaceRows.push([index,xp,role,i,i]);
 let q,remaining,kind;if(role==="direct"){const k=4*i,token=coverage[k]+coverage[k+1]*256+coverage[k+2]*65536+coverage[k+3]*16777216;u.ok(token>=1&&token<=supports.length,"Exact direct selector");const reply=supports[token-1][0].filter(p=>!O.includes(p));u.ok(reply.length===1,"One direct O7");q=reply[0];remaining=0;kind="pure";}
 else{u.ok(role.startsWith("primary"),"No finite/alternate/narrow branch reachable");q=32;remaining=1;kind="counter";}
 const oo=sort([...O,q]);u.ok(!xx.includes(q)&&!O.includes(q)&&!g.won(oo)&&status.holes.every(p=>p===q),"Initial O7 is legal, nonterminal, and blocks X");depths[remaining]++;
 handoffRows.push([index,xp,role,i,i,q,remaining,kind]);const rec={H6_index:index,x6:x,X7_move:xp,role,H7_index:i,provider_H7_index:i,expected_O7:q,expected_remaining:remaining,expected_kind:kind};if(!first[role])first[role]=rec;last[role]=rec;
 if(kind==="counter"){let n=0;for(const x8 of g.B){if(xx.includes(x8)||oo.includes(x8))continue;const xxx=sort([...xx,x8]);u.ok(!g.won(xxx),"Actual X8 cannot win before O8");if(x8===34)counterForced++;else{u.ok(!xxx.includes(34)&&!oo.includes(34)&&g.won([...oo,34]),"Every nonforced counter reply wins now");counterOWIN++;}n++;}u.ok(n===111,"All actual counter callbacks");}
 if(addedH7.includes(i)){const H8=colex(sort([...xx,34]),childBase,childRank);u.ok(addedH8.includes(H8),"New H7 maps to accepted H8");needs.push({H7_index:i,H8_index:H8,X7:xp,role});}
 }
 u.ok(callbacks===113&&needs.length===1,"Every root has113 callbacks and one new prerequisite");requirements.push({index,new_child:needs[0],pair:[a,z]});
}
const digest=rows=>u.sha(u.bytes(rows.map(u.encoded).join(""))),dc=Object.fromEntries(roles.map(r=>[r,distinct[r].size]));
eq([histories,counterForced,counterOWIN],[8,164,18040],"Earlier histories and all counter timing checks");eq(counts,geo.role_handoffs,"Exact first role histogram");eq(dc,geo.distinct_H7_children,"Exact distinct provider census");eq(h6,geo.H6_after_O6_live_max,"H6 live maxima");eq(h7,geo.H7_live_max,"H7 live maxima");eq([forced6,forced7],[geo.forced_O6_starts,geo.forced_X7_children],"Forced timing counts");eq(requirements,geo.required_new_sources,"Exact per-root accepted leaf need");
eq(Object.fromEntries(Object.entries(first).map(([k,r])=>[k,{H6_index:r.H6_index,H7_index:r.H7_index,X7_move:r.X7_move,local_H7_index:r.provider_H7_index,x6:r.x6}])),geo.first_interface_by_role,"Exact first records");
eq(digest(rootRows),geo.root_transcript_sha256,"Root transcript");eq(digest(interfaceRows),geo.interface_transcript_sha256,"All first interface transcript");eq(digest(interfaceRows),expected.interface_sha256,"Expected interface transcript");eq(digest(handoffRows),expected.handoff_sha256,"All concrete O7/depth/kind handoffs");eq(depths,expected.reply_remaining_counts,"Exact inherited rank histogram");
const fixtures=[];for(const role of roles){if(!first[role])continue;for(const[rec,style]of[[first[role],"lowest"],[last[role],"highest"]])fixtures.push({id:fixtures.length,...rec,style,forced_prefix:role==="direct"?[]:[34]});}
eq(fixtures,planned.fixtures,"Exact first/last fixtures by role");eq(expected.reachable_finite_entries,[],"No finite entry");u.ok(fixtures.length===10&&expected.runtime_batches.length===1,"One batch and ten fullplay specifications");
const e=expected.runtime_batches[0];eq(e,{number:0,first_root:added[0][0],last_root:added.at(-1)[0],H6_roots:4,interfaces:452,role_handoffs:counts,forced_counter_handoffs:164,actual_OWIN_samples:164,interface_sha256:digest(interfaceRows),handoff_sha256:digest(handoffRows)},"Exact runtime batch expectations");
return{format:"O30-H64-INDEPENDENT-DOMAINS-AUDIT-V1",passed:true,input_pins:pins,all6555_pairs_checked:true,colex_lookups:lookups,accepted_before_gate:6304,conditional_after_gate:6308,new_roots:added,old_first_fit_preserved:true,new_source_disjoint:true,unresolved_H7:158,earlier_X5_histories:histories,interfaces:interfaceRows.length,role_handoffs:counts,remaining_counts:depths,ordinary_counter_timing_checks:counterForced+counterOWIN,counter_immediate_OWIN:counterOWIN,forced_counter_callbacks:counterForced,fixture_count:fixtures.length,finite_entries:0,root_transcript_sha256:digest(rootRows),interface_sha256:digest(interfaceRows),handoff_sha256:digest(handoffRows),source011_completed_receipt_required:true,child_certificates_replayed:false,full_ordinary_tails_replayed:false,parent_source_admission_claimed:false,python_or_native_execution:false,original_endpoint_reads:0};
}
