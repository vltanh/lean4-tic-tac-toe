function deriveRegularH7Source002Seed(u,git,g,raws){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),ok=u.ok,P=u.parse,S=a=>a.slice().sort((a,b)=>a-b);
const exact={compact_seed:"fe1388643110d42232f35d0433b26e26dda18b77",residual:"534cb5c84491fab91f176bb1ab8e18446362d28c",accepted001:"8f1920c73b25facc3cc9ba31631e4808069a5f81",accepted002:"f0036d222462a575467b2fbc37b5a2c6ccdcf13b",accepted_regular001:"207774e67401cb2236bafe62881b9fb57cc9b794"};
for(const[k,v]of Object.entries(exact))eq(git.gitBlob(raws[k]),v,"Exact input "+k);
const compact=P(raws.compact_seed),res=P(raws.residual),prior=[P(raws.accepted001),P(raws.accepted002),P(raws.accepted_regular001)];
ok(prior[2].status==="ACCEPTED_WITH_EXACT_ORIGINAL_ARCHIVE_READBACK"&&prior[2].source_accepted===true&&prior[2].all_resource_caps_unchanged===true&&prior[2].original_files===20&&prior[2].statistics.roots===2,"Accepted regular001 external premise metadata");
eq(compact.format,"REGULAR-SOURCE002-FOUR-ROOT-COMPACT-SEED-V1","Compact seed format");ok(compact.source_admission===false&&compact.original_endpoints_read===0,"Candidate seed boundary");
eq(compact.roots,[{H7:52621,H8:48132,orientation:"canonical",variables:[20,24,77]},{H7:142524,H8:133696,orientation:"xy",variables:[17,100,104]},{H7:240757,H8:228213,orientation:"canonical",variables:[20,27,124]},{H7:244563,H8:231840,orientation:"xy",variables:[7,100,124]}],"Literal four-root roster");
eq([compact.initial_O7,compact.forced_X8,compact.selected_O8],[32,34,2],"Literal finite replies");
eq(compact.current_residual.git_blob,exact.residual,"Current residual provenance");
eq(res.format,"PRIMARY-H7-RESIDUAL141-V1","Current residual format");
eq([res.target_count,res.regular_query_count,res.hard_pair_count,res.accepted_primary_positions,res.full_primary_positions],[141,68,73,60254,60395],"Current census");
ok(res.accepted_positions_are_external_premises===true&&res.accepted_sources_revalidated_here===false,"No prior validity revalidation claim");
const mask=u.b64decode(res.target_mask.base64);eq(mask.length,29267,"Residual mask length");eq(u.sha(mask),res.target_mask.sha256,"Residual mask SHA");
eq(res.target_mask.encoding,"LSB0-COLEX-BITSET-V1","Residual order");eq(res.target_mask.universe,234136,"Residual universe");
let pop=0;for(const byte of mask)for(let bit=0;bit<8;bit++)pop+=(byte>>>bit)&1;eq(pop,141,"Fresh mask population");
const B=g.B,BASE=[0,1,60,120],BEFORE=[4,30,31,33,62,91],O7=S([...BEFORE,32]),O8=S([...O7,2]),BASE8=S([...BASE,34]);
const vars7=B.filter(p=>!BASE.includes(p)&&!BEFORE.includes(p)),vars8=B.filter(p=>!BASE8.includes(p)&&!O7.includes(p));
eq(res.frame,{name:"alternate30_counter32_h8",base_x:BASE8,before_o:O7,degree:3,variables:vars8,raw:234136},"Exact residual frame");
const colex=(x,base,vars)=>{const rs=S(x.filter(p=>!base.includes(p)).map(p=>vars.indexOf(p)));ok(rs.length===3&&rs.every(r=>r>=0),"Colex extras");return rs[0]+rs[1]*(rs[1]-1)/2+rs[2]*(rs[2]-1)*(rs[2]-2)/6;};
const exclusions=prior.map((a,i)=>({accepted_source_git_blob:exact[["accepted001","accepted002","accepted_regular001"][i]],H7:a.H7,H8:a.H8,source_validity_inherited:false}));
eq(exclusions[0].H7,[123213,124583,124905,125507,219932],"Prior001 roots");eq(exclusions[1].H7,[121692,121998,122168,122828,122987,123272,124277,124662,124988,138156],"Prior002 roots");eq(exclusions[2].H7,[2251,142514],"Prior regular001 H7 roots");eq(exclusions[2].H8,[2251,133686],"Prior regular001 H8 roots");
for(const e of exclusions)for(const h of e.H8)ok(((mask[h>>>3]>>>(h&7))&1)===0,"Accepted root excluded");
eq(compact.canonical_rows.length,89,"Frozen89 discovery rows");
const rows=compact.canonical_rows.map(({proof,evidence},i)=>{
 const r=proof.row;eq(git.gitBlob(u.encoded(proof)),evidence.git_blob,"Original proof bytes "+i);eq(u.rawMeta(u.bytes(u.encoded(proof))),{bytes:evidence.bytes,sha256:evidence.sha256},"Original proof digest");
 ok(proof.candidate_only===true&&proof.source_admission===false,"Original candidate-only proof");
 ok(Array.isArray(r)&&r.length===3&&r[0].length===9&&new Set(r[0]).size===9,"Nine-O row");eq(r[0],S(r[0]),"Sorted O marks");ok(r[0].every(p=>Number.isSafeInteger(p)&&p>=0&&p<125),"O cell bounds");
 ok([0,1,2].includes(r[1])&&r[2].length===5&&r[2].every(m=>Number.isSafeInteger(m)&&m>=0&&m<33554432),"Local masks");ok(O8.every(p=>r[0].includes(p))&&!g.won(r[0]),"Live extension");return r;
});
eq(new Set(rows.map(JSON.stringify)).size,89,"Distinct donor rows");
const library={format:"REGULAR-H7-DISCOVERY-LIBRARY-V1",candidate_only:true,source_admission:false,base_O8:O8,row_count:89,rows,compact_seed_git_blob:exact.compact_seed,discovery_evidence:compact.canonical_rows.map(v=>v.evidence),selection_order:"Frozen discovery order, then first compatible row on each actual X9 board."};
const libRaw=u.encoded(library),donors={canonical:rows,reflected:rows.map(g.transform)};
for(let i=0;i<89;i++)eq(g.transform(donors.reflected[i]),rows[i],"XY involution");
const priority=[],timing=[],selected=[],allRows=new Map(),origins=new Map(),history=[];
for(const rr of compact.roots){
 const projection=rr.orientation==="canonical"?"canonical":"reflected",X7=S([...BASE,...rr.variables]),x8=S([...X7,34]);
 eq(colex(X7,BASE,vars7),rr.H7,"Fresh H7 colex");eq(colex(x8,BASE8,vars8),rr.H8,"Fresh H8 colex");ok(((mask[rr.H8>>>3]>>>(rr.H8&7))&1)===1,"Current residual member");ok(!rr.variables.includes(20)||!rr.variables.includes(100),"Regular, not hard pair");
 for(const e of exclusions)ok(!e.H7.includes(rr.H7)&&!e.H8.includes(rr.H8),"Prior source disjointness");
 ok(!g.won(X7)&&!g.won(BEFORE)&&g.status(X7,BEFORE).holes.length===0&&!g.won(O7),"Safe exact O7 entry");
 for(const a of rr.variables)for(const b of rr.variables)if(a!==b){const c=rr.variables.find(p=>p!==a&&p!==b),x5=S([...BASE,a]),x6=S([...BASE,a,b]),o4=[4,31,33,62],o5=S([...o4,91]);ok(!g.won(x5)&&!g.won(x6)&&!g.won(o4)&&!g.won(o5)&&!x5.some(p=>o5.includes(p))&&!x6.some(p=>BEFORE.includes(p)),"Every earlier prefix live");history.push([rr.H7,a,b,c]);}
 for(const xp of B.filter(p=>!X7.includes(p)&&!O7.includes(p))){const xx=[...X7,xp];ok(!g.won(xx),"Actual X8-before-O");if(xp===34){ok(!xx.includes(2)&&!O7.includes(2)&&!g.won(O8),"Live O8=2 handoff");timing.push([rr.H7,xp,2,"finite",1]);}else{ok(!xx.includes(34)&&g.won([...O7,34]),"Actual offhole OWIN");timing.push([rr.H7,xp,34,"OWIN",0]);}}
 const donor=donors[projection],prepared=donor.map(r=>g.prepare(r,x8,O8)),selectors=[];
 for(const xp of B.filter(p=>!x8.includes(p)&&!O8.includes(p))){
  const xx=[...x8,xp];ok(!g.won(xx),"Actual X9-before-O");let t=0;
  for(let j=0;j<89;j++){priority.push([rr.H7,xp,j+1]);if(g.match(prepared[j],xx)){t=j+1;break;}}
  ok(t>0,"Complete first-fit109 domain");const r=donor[t-1],q=r[0].filter(p=>!O8.includes(p));ok(q.length===1&&!xx.includes(q[0])&&!g.won(r[0]),"Live pure O9");
  const key=JSON.stringify(r);allRows.set(key,r);if(!origins.has(key))origins.set(key,new Set());origins.get(key).add(projection+":"+t);selectors.push([xp,t,q[0]]);
 }
 eq(selectors.length,109,"Full109 callbacks");selected.push({H7:rr.H7,H8:rr.H8,variables:rr.variables,O7:32,forced_X8:34,O8:2,projection,X7,before_O7:BEFORE,frame:{x:x8,o:O8},library_selectors:selectors});
}
const cmp=(a,b)=>{for(let i=0;i<Math.min(a.length,b.length);i++){const v=Array.isArray(a[i])?cmp(a[i],b[i]):a[i]-b[i];if(v)return v;}return a.length-b.length;};
const support=[...allRows.values()].sort(cmp),tokens=new Map(support.map((r,i)=>[JSON.stringify(r),i+1])),roots=selected.map((r,root)=>{const ds=donors[r.projection],selectors=r.library_selectors.map(([x,t,q])=>[x,tokens.get(JSON.stringify(ds[t-1])),q]);return{root,...r,selectors,selected_support_tokens:S([...new Set(selectors.map(x=>x[1]))])};});
eq(new Set(roots.flatMap(r=>r.selected_support_tokens)).size,support.length,"Every support selected");
const seed={format:"REGULAR-H7-CANDIDATE-SEED-V1",candidate_only:true,source_admission:false,native_source_execution:false,scope_selection:"Exactly 52621,142524,240757,244563; literal triples; O8=2; frozen89-row discovery first-fit.",compact_seed_git_blob:exact.compact_seed,library_git_blob:git.gitBlob(libRaw),library_row_count:89,current_residual_git_blob:exact.residual,current_residual_count:141,accepted_primary_positions:60254,accepted001_exclusion:exclusions[0],accepted002_exclusion:exclusions[1],accepted_regular001_exclusion:exclusions[2],root_count:4,H7:roots.map(r=>r.H7),H8:roots.map(r=>r.H8),O8:[2,2,2,2],roots,support_row_count:support.length,support_rows:support,support_origins:support.map((r,i)=>({token:i+1,origins:[...origins.get(JSON.stringify(r))].sort().map(s=>{const[a,b]=s.split(":");return{projection:a,library_token:Number(b)};})})),selected_adaptive_X9_callbacks:436,first_counter_X8_callbacks:444,immediate_OWIN_X8_callbacks:440,forced_X8_branches:4,first_fit_checks:priority.length,first_fit_sha256:u.sha(u.bytes(priority.map(u.encoded).join(""))),counter_timing_sha256:u.sha(u.bytes(timing.map(u.encoded).join(""))),earlier_history_sha256:u.sha(u.bytes(u.encoded(history))),local_validity:"Fresh local games and actual crossing matching remain required; original candidate proof truth is not inherited.",whole_primary_frame_complete:false,original_endpoints_read:0};
return{format:"REGULAR-H7-SOURCE002-SEED-DERIVATION-V1",library,seed,earlier_histories:history,first_fit_checks:priority.length,source_admission:false,native_source_execution:false};
}