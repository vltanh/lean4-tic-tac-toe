function derivePrimary010Candidate(u,git,refs){
"use strict";
const PINS={"target":{"bytes":45978,"sha256":"e2955fbc734797399d668dbf1895476f5d506f83505fc1d6445da721addb947d","git_blob":"7f0c242221782da684350d2bbf57197f2ddb58aa"},"search":{"bytes":1418,"sha256":"74c8f0906f05bff08776416d35be56f1cfadf6eda235d97eb826b11e01f3b28c","git_blob":"9830a82b004487c202696bea1e4c7d2cb970b5cf"},"geometry":{"bytes":2873,"sha256":"860bf98147905a132dfac6be2535e83ade18b94f824f20bbdd16da0222107614","git_blob":"20def01e310a5aff3fe19f0a6732c07dcebe3518"},"local":{"bytes":1912,"sha256":"05cd0abd7a2850aabd190dce17c5fdc08bb67e7cfed5f91732577bd03464bf5d","git_blob":"34d8b8c2ff7754c601af9318363f8c454bf60b9f"},"accepted008":{"bytes":10290,"sha256":"81352b276fc7db29d2d48313d62c4c57cbb7dbc8875f1e7b70283b82a78267ee","git_blob":"4fea150ddc6e0600010204db55a6866415c362b8"},"domain008":{"bytes":81976,"sha256":"85182c1666a290cef221769737bbef8c5d35b6cfe42e3d068d1e14b71d9cecca","git_blob":"ddb324f2fb4ee55f56e77b56f7cb92429861d87a"},"serializer":{"bytes":732,"sha256":"c47f39180e9e6c72ad7bdda3349abee673dc22899d1ac5bd2c8a80599aafcb0c","git_blob":"ed86ab0a17cd5ab4ce880059354da48c09052e7a"},"domain009":{"bytes":82136,"sha256":"b958db574be3256588df2bbbac17b3e80da79857fdb82a496471ecfd6a751499","git_blob":"44ce317d2efbdda8faef6a43e14aa8226929bae0"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>({...u.rawMeta(u.bytes(s)),git_blob:git.gitBlob(u.bytes(s))});
eq(Object.keys(refs).sort(),Object.keys(PINS).sort(),"Exact candidate input roster");
for(const[k,p]of Object.entries(PINS)){u.checked(u.bytes(refs[k]),p,1<<20);eq(git.gitBlob(u.bytes(refs[k])),p.git_blob,"Immutable candidate input "+k);}
const encode=eval("("+refs.serializer+")"),G=eval("("+refs.geometry+")")(),local=eval("("+refs.local+")"),target=u.parse(refs.target),search=u.parse(refs.search),accepted=u.parse(refs.accepted008),old=u.parse(refs.domain008);
eq(target.format,"PRIMARY026-UNION-RESIDUAL-TARGETS-V1","Current residual format");eq([target.target_count,target.regular_query_count,target.hard_pair_count,target.accepted_primary_positions],[170,70,100,60225],"Current complete residual");
eq(target.accepted_source008,PINS.accepted008,"Accepted008 pin");eq(target.accepted_source008_domain,PINS.domain008,"Accepted008 domain pin");
ok(accepted.sourceCompletionAccepted===true&&accepted.status==="ACCEPTED_COMPLETED_ORDINARY_H7_SOURCE","Accepted008 external disjointness premise");
eq([accepted.selected_H7_roots,old.selected_positions],[34,34],"Accepted34");
const B=G.B,BASE=[0,1,60,120],BEFORE=[4,30,31,33,62,91],HBASE=[0,1,34,60,120],HBEFORE=[4,30,31,32,33,62],sort=G.sort;
HBEFORE.push(91);
const variables=B.filter(p=>!BASE.includes(p)&&!BEFORE.includes(p)),hvars=B.filter(p=>!HBASE.includes(p)&&!HBEFORE.includes(p));
const frame={name:"alternate30_h7",base_x:BASE,before_o:BEFORE,degree:3,variables,raw:246905},child={name:"alternate30_counter32_h8",base_x:HBASE,before_o:HBEFORE,degree:3,variables:hvars,raw:234136};
eq(target.frame,child,"Exact full residual frame");eq(old.frame,frame,"Accepted parent frame");eq(old.child_frame,child,"Accepted child frame");
function readMask(m,n){ok(m.encoding==="LSB0-COLEX-BITSET-V1"&&m.universe===n,"Mask frame");const bytes=u.b64decode(m.base64);u.checked(bytes,m,Math.ceil(n/8));eq(u.b64encode(bytes),m.base64,"Canonical base64");if(n%8)ok(bytes.at(-1)>>(n%8)===0,"Padding");return bytes;}
const tm=readMask(target.target_mask,child.raw),am=readMask(old.H8_mask,child.raw),indices=B.slice(0,0);
for(let i=0;i<child.raw;i++)if(tm[i>>3]&(1<<(i&7))){ok(!(am[i>>3]&(1<<(i&7))),"No already accepted008 row");indices.push(i);}
eq(indices.length,170,"All170 targeted boards");
const prior=u.parse(refs.domain009);eq(prior.frame,frame,"Source009 frame");eq(prior.child_frame,child,"Source009 child frame");
ok(prior.candidate_domain_only===true&&prior.complete_source===false&&prior.selected_positions===5,"Source009 excluded scope only");
const ex7=readMask(prior.H7_mask,frame.raw),ex8=readMask(prior.H8_mask,child.raw),excludedH7=[],excludedH8=[];
for(let i=0;i<frame.raw;i++)if(ex7[i>>3]&(1<<(i&7)))excludedH7.push(i);
for(let i=0;i<child.raw;i++)if(ex8[i>>3]&(1<<(i&7)))excludedH8.push(i);
eq(excludedH7,[121637,123332,123987,124742,125072],"Literal Source009 H7 exclusion");
eq(excludedH8,[113716,115292,115927,116662,116984],"Literal Source009 H8 exclusion");
const exclusion={domain:PINS.domain009,H7_indices:excludedH7,H8_indices:excludedH8,source_validity_inherited:false};
const choose=(n,k)=>k===2?n*(n-1)/2:n*(n-1)*(n-2)/6,rank=new Map(variables.map((p,i)=>[p,i]));
function decode(i){let k=hvars.length-1;while(choose(k,3)>i)k--;let rest=i-choose(k,3),j=k-1;while(choose(j,2)>rest)j--;const a=rest-choose(j,2);ok(0<=a&&a<j&&j<k,"Colex triple");return sort([...HBASE,hvars[a],hvars[j],hvars[k]]);}
function parent(x8){const x=x8.filter(p=>p!==34),rs=x.filter(p=>!BASE.includes(p)).map(p=>rank.get(p));return{x,index:rs[0]+choose(rs[1],2)+choose(rs[2],3)};}
const row=search.found.row;eq(row,[[4,24,30,31,32,33,62,91],0,[990688,25778204,28410744,21002201,23572982]],"Exact new v14 row");
const xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5,rows=[row,[sort(row[0].map(xy)),1,row[2].slice()]],prep=rows.map(r=>G.prepare(r,HBASE,HBEFORE));ok(prep.every(Boolean),"Exact support geometry");
const games=[];let nodes=0;const unique=new Set();
for(let token=1;token<=2;token++){const[o,axis,ms]=rows[token-1];ok(!G.won(o),"Nonterminal initial pure O");
 for(let z=0;z<5;z++){const es=[];for(const line of G.L)if(line.every(p=>G.C[p][axis]===z)&&!line.some(p=>o.includes(p))){let edge=0;for(const p of line){const ij=G.C[p].filter((_,i)=>i!==axis);edge|=ms[z]&(1<<(5*ij[0]+ij[1]));}es.push(edge);}
  const edges=[...new Set(es)].sort((a,b)=>a-b),q=local(edges.slice(),{nodes:1000000,memo:250000,millis:15000});ok(q.result===true,"Every local game freshly solved");nodes+=q.nodes;unique.add(edges.join(","));games.push({token,layer:z,edges,result:true,nodes:q.nodes,memo:q.memo,pairing:q.pairing});
 }}
const all=[],selected=[],bindings=[],h7hist=[0,0,0,0,0],h8hist=[0,0,0,0,0];let regular=0,hard=0;
for(const i of indices){const x8=decode(i),par=parent(x8),matching=prep.flatMap((r,k)=>G.match(r,x8)?[k+1]:[]),isHard=x8.includes(20)&&x8.includes(100);if(isHard)hard++;else regular++;
 const v={H7_index:par.index,H8_index:i,x7:par.x,x8,matching_tokens:matching};all.push(v);if(!matching.length)continue;
 const token=matching[0],reply=rows[token-1][0].find(p=>!HBEFORE.includes(p));ok(!par.x.some(p=>[32,34,90].includes(p))&&!G.won(par.x)&&!G.won(x8),"Literal X7/X8 nonwin");
 const h7=G.status(par.x,BEFORE).live_max,h8=G.status(x8,HBEFORE).live_max;ok(h7<4&&h8<4,"Quiet canonical prefix");h7hist[h7]++;h8hist[h8]++;
 ok(!G.won(HBEFORE)&&G.won([...HBEFORE,34])&&!x8.includes(reply)&&!G.won(rows[token-1][0]),"Exact counter and pure handoff timing");
 const callbacks=B.filter(p=>!par.x.includes(p)&&!HBEFORE.includes(p));eq(callbacks.length,111,"All legal actual X8");
 for(const xp of callbacks){const xx=sort([...par.x,xp]);ok(!G.won(xx),"X-before-O terminal check");if(xp!==34)ok(!xx.includes(34)&&G.won([...HBEFORE,34]),"Immediate actual OWIN");else ok(!xx.includes(reply)&&!G.won([...HBEFORE,reply]),"Forced pure handoff");}
 selected.push({...v,token,reply,H7_live_max:h7,H8_live_max:h8});bindings.push({index:par.index,H8_index:i,token,reply});
}
eq([regular,hard],[70,100],"Entire current170 partition");eq(selected.map(v=>v.H7_index),[121632,122630,123042,123647,191572],"Exact five H7");eq(selected.map(v=>v.H8_index),[113711,114616,115012,115597,180784],"Exact five H8");eq([...new Set(bindings.map(v=>v.token))].sort(),[1,2],"Both retained rows used");
ok(selected.every(v=>!excludedH7.includes(v.H7_index)&&!excludedH8.includes(v.H8_index)),"Selected five disjoint from Source009");
eq(bindings.map(v=>v.token),[1,2,1,2,1],"Exact first-fit token order");
function mask(values,n){const bytes=new Uint8Array(Math.ceil(n/8));for(const i of values)bytes[i>>3]|=1<<(i&7);return{encoding:"LSB0-COLEX-BITSET-V1",universe:n,...u.rawMeta(bytes),base64:u.b64encode(bytes),set_bits:values.length};}
const domain={format:"PRIMARY32-5-COUNTER-DOMAIN-V1",candidate_domain_only:true,complete_source:false,concrete_Lean_instance:false,ordinary_opening_complete:false,whole_H6_router_complete:false,whole_H7_frame_complete:false,frame,child_frame:child,selected_positions:5,counter_O7:32,forced_X8:34,max_reply_remaining:1,H7_mask:mask(selected.map(v=>v.H7_index),frame.raw),H8_mask:mask(selected.map(v=>v.H8_index),child.raw),geometry:{H7_live_max:h7hist,H8_live_max:h8hist,actual_X8_interfaces:555,actual_OWIN_deviations:550,pure_handoffs:5},current_residual_input:PINS.target,disjoint_from_source009:exclusion};
const candidates={format:"PRIMARY010-ADDITIVE-COLD-PROPOSALS-V1",candidate_only:true,complete_source:false,frame:child,supports:rows,source_admission:false,all_rows_are_proposals_only:true,descriptive_origins:[{search:PINS.search,orientation:"canonical",reply:24},{search:PINS.search,orientation:"XY",reply:104}],current_residual_input:PINS.target,disjoint_from_source009:exclusion};
const hb=u.b64decode(domain.H8_mask.base64),hex=[];for(let i=0;i<hb.length;i+=32)hex.push([...hb.slice(i,i+32)].map(b=>"0x"+b.toString(16).padStart(2,"0")).join(",")+(i+32<hb.length?",":""));
const header="// Exact selected H8 LSB0 colex mask. SHA256 "+domain.H8_mask.sha256+"\n#pragma once\nstatic constexpr unsigned char selected_h8_mask[29267]={\n"+hex.join("\n")+"\n};\n";
const audit={format:"PRIMARY010-FULL170-CANDIDATE-AUDIT-V1",candidate_only:true,complete_source:false,source_admission:false,ordinary_opening_complete:false,whole_H6_router_complete:false,accepted_primary_before:60225,accepted_primary_after:60225,full_current_residual:170,regular:70,hard:100,all_row_board_queries:340,candidate_covered:5,current_unknown_after_candidate_projection:165,rows,selected,unknown_H8_indices:all.filter(v=>!v.matching_tokens.length).map(v=>v.H8_index),per_row_indices:rows.map((_,i)=>selected.filter(v=>v.matching_tokens.includes(i+1)).map(v=>v.H8_index)),bindings,H7_live_max:h7hist,H8_live_max:h8hist,actual_X8_callbacks:555,immediate_OWIN:550,forced_pure_handoffs:5,local_slices:10,distinct_local_games:unique.size,local_states:nodes,local_games:games,original_endpoint_reads:0,all_current_target_boards_scanned:true,all_selected_X_before_O_checks:true,all_selected_crossing_matchings_fresh:true,prior_accepted_positions_excluded_only:true,prior_validity_inherited:false,disjoint_from_source009:exclusion,source009_overlap:0,source009_validity_inherited:false,binding_sha256:u.sha(u.bytes(bindings.map(v=>encode([v.index,v.H8_index,v.token,v.reply])).join(""))),input_pins:PINS};
return{candidates:encode(candidates),domain:encode(domain),header,bindings:encode(bindings),audit:encode(audit),residual:refs.target};
}