function auditH620IndependentGeometry(u,g,refs,pins){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),sort=a=>a.slice().sort((a,b)=>a-b);
for(const[k,p]of Object.entries(pins))u.checked(u.bytes(refs[k]),p,2*1024*1024);
const old=u.parse(refs.old_routing),now=u.parse(refs.new_routing),rootsDoc=u.parse(refs.roots),expected=u.parse(refs.geometry),impact=u.parse(refs.impact),b9=u.parse(refs.bindings009),b10=u.parse(refs.bindings010);
const oldRoles=["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004","primary005","primary006","primary007","primary008"],roles=[...oldRoles,"primary009","primary010"];
eq(old.role_names,oldRoles,"Exact prior routing order");eq(now.role_names,roles,"Exact appended routing order");
const prior=u.b64decode(old.base64),flags=prior.slice(),given=u.b64decode(now.base64);
u.ok(prior.length===246905&&u.sha(prior)===old.sha256&&given.length===246905&&u.sha(given)===now.sha256,"Exact byte routing tables");
const additions=new Map(),newH8=new Set();for(const[rows,role,code]of [[b9,"primary009",14],[b10,"primary010",15]]){
u.ok(rows.length===5,"Exactly five new source bindings");for(const b of rows){u.ok(Number.isSafeInteger(b.index)&&b.index>=0&&b.index<prior.length&&prior[b.index]===0&&!additions.has(b.index)&&!newH8.has(b.H8_index),"New leaves have no prior or mutual overlap");flags[b.index]=code;additions.set(b.index,{role,H8_index:b.H8_index,token:b.token,reply:b.reply});newH8.add(b.H8_index);}}
eq(Array.from(flags),Array.from(given),"Only ten previously missing leaves change the table");
const hist=Array(16).fill(0);for(const v of flags){u.ok(v>=0&&v<=15,"Exact role code");hist[v]++;}u.ok(hist[0]===160,"Exactly160 conditional gaps");for(let k=0;k<roles.length;k++)eq(hist[k+1],now.provider_domains[roles[k]],"Exact provider-domain partition");
const BASE=[0,1,60,120],GLOBAL=[0,1,120],BEFORE=[4,31,33,62,91],O=sort([...BEFORE,30]),V=g.B.filter(p=>!BASE.includes(p)&&!O.includes(p)),GV=g.B.filter(p=>!GLOBAL.includes(p)&&!BEFORE.includes(p));
u.ok(V.length===115&&GV.length===117,"Both exact coordinate frames");
const rank=new Map(V.map((p,i)=>[p,i])),grank=new Map(GV.map((p,i)=>[p,i])),c2=n=>n*(n-1)/2,c3=n=>n*(n-1)*(n-2)/6;
function globalIndex(x){const a=sort(x.filter(p=>!GLOBAL.includes(p)).map(p=>grank.get(p)));return a[0]+c2(a[1])+c3(a[2]);}
function broadIndex(x){const a=sort(x.filter(p=>!BASE.includes(p)).map(p=>rank.get(p)));return a[0]+c2(a[1])+c3(a[2]);}
let oldComplete=0,newComplete=0,lookups=0;const added=[];
for(let a=0;a<V.length;a++)for(let z=a+1;z<V.length;z++){
 let before=true,after=true;for(let k=0;k<V.length;k++){if(k===a||k===z)continue;const q=sort([a,z,k]),i=q[0]+c2(q[1])+c3(q[2]);before=before&&prior[i]>0;after=after&&flags[i]>0;lookups++;}
 if(before)oldComplete++;if(after)newComplete++;u.ok(!before||after,"Every prior fully routed pair is preserved");
 if(after&&!before)added.push([globalIndex(sort([...BASE,V[a],V[z]])),V[a],V[z]]);
}
added.sort((a,b)=>a[0]-b[0]);eq(added,rootsDoc.roots,"Exactly twenty new literal roots");eq(added.map(r=>r[0]),impact.fixed_O6_30_H6_complete_candidates.map(r=>r.index),"Independent prior-gap census roots");
eq([oldComplete,newComplete,lookups,added.length],[6284,6304,740715,20],"Exhaustive6555 conditional census");u.ok(!added.some(r=>r[0]===131268),"Hard alternative remains outside scope");
const counts=Object.fromEntries(roles.map(r=>[r,0])),distinct=Object.fromEntries(roles.map(r=>[r,new Set()])),hist6=[0,0,0,0,0],hist7=[0,0,0,0,0],rootRows=[],interfaceRows=[],first={},required=[];let forced6=0,forced7=0;
for(const[index,a,z]of added){
 const x=sort([...BASE,a,z]);u.ok(!g.won(x)&&!g.won(BEFORE)&&!x.includes(30),"Actual O6 start timing");const sb=g.status(x,BEFORE),sa=g.status(x,O);u.ok(sb.holes.every(p=>p===30)&&sa.holes.length===0&&!g.won(O),"O6 blocks all X threats without premature terminal");
 hist6[sa.live_max]++;forced6+=sb.holes.length>0;rootRows.push([index,x,30]);const needs=[];let n=0;
 for(const xp of g.B){if(x.includes(xp)||O.includes(xp))continue;const xx=sort([...x,xp]),i=broadIndex(xx),role=roles[flags[i]-1],local=role==="narrow"?4022:i;
 u.ok(role&&!g.won(xx),"Every actual X7 is nonwinning and routed");const st=g.status(xx,O);u.ok(st.holes.length<=1&&st.live_max<=4,"No X7 fork");hist7[st.live_max]++;forced7+=st.holes.length>0;
 counts[role]++;distinct[role].add(i);interfaceRows.push([index,xp,role,i,local]);n++;if(!first[role])first[role]={H6_index:index,H7_index:i,X7_move:xp,local_H7_index:local,x6:x};
 if(additions.has(i))needs.push({H7_index:i,H8_index:additions.get(i).H8_index,X7:xp,role});}
 u.ok(n===113&&needs.length===1,"Exactly one new prerequisite among113 interfaces");
 eq(needs.map(r=>r.H8_index),impact.fixed_O6_30_H6_complete_candidates.find(r=>r.index===index).prior_gaps,"Exact historical missing leaf");
 required.push({index,new_child:needs[0],pair:[a,z]});
}
const distinctCounts=Object.fromEntries(roles.map(r=>[r,distinct[r].size])),digest=rows=>u.sha(u.bytes(rows.map(u.encoded).join("")));
eq(counts,expected.role_handoffs,"All2260 exact role handoffs");eq(distinctCounts,expected.distinct_H7_children,"All distinct provider children");
eq(hist6,expected.H6_after_O6_live_max,"All20 live H6 boards");eq(hist7,expected.H7_live_max,"All2260 live H7 boards");eq([forced6,forced7],[expected.forced_O6_starts,expected.forced_X7_children],"Forced-interface counts");
eq(first,expected.first_interface_by_role,"Exact first interface for every reached role");eq(required,expected.required_new_sources,"Exact source prerequisite per root");
eq(digest(rootRows),expected.root_transcript_sha256,"Exact root transcript");eq(digest(interfaceRows),expected.interface_transcript_sha256,"Exact interface transcript");
return{format:"O30-H6-20-INDEPENDENT-GEOMETRY-AUDIT-V1",passed:true,input_pin_map:pins,
 all6555_pairs_checked:true,colex_lookups:lookups,prior_fully_routed_pairs:oldComplete,conditional_fully_routed_pairs:newComplete,new_roots:added,interfaces:interfaceRows.length,
 role_handoffs:counts,distinct_H7_children:distinctCounts,H6_live_max:hist6,H7_live_max:hist7,required_new_sources:required,
 first_fit_old_roles_preserved:true,new_domains_disjoint_from_prior_and_each_other:true,conditional_unresolved_H7:160,
 root_transcript_sha256:digest(rootRows),interface_transcript_sha256:digest(interfaceRows),
 source009_and010_completed_receipts_required:true,parent_admission_claimed:false,child_source_validity_replayed:false,ordinary_opening_complete:false,original_endpoint_reads:0};
}