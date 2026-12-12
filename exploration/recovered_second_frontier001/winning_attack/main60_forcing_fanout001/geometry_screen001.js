function main60FanoutGeometry(remaining, legacyReceipt, pilotReceipt, u) {
"use strict";
const {ok,same,pin,parse,bytes,sha,object,rawMeta}=u;
const PREFIX="exploration/recovered_second_frontier001/components/main60_forcing_pilot001";
const AUTH={bytes:60198,sha256:"f0dd6aa7d17f4537eb3384ab7ec3d4cbe30e41cc5d12e9d43dcdc26598ad39c0"};
const RUN=49024954612,JOB=150795200510,HEAD="66acf82e78fc5e21da665c7fed861545e12162fb";
const OUT=PREFIX+"/runs/actions-"+RUN+"-1";
const B=[0,1,120],D=[4,31,33,60,62,91],ALL=Array.from({length:125},(_,i)=>i);
const sort=a=>a.slice().sort((a,b)=>a-b),lex=(a,b)=>a<b?-1:a>b?1:0;
function eq(a,b,label){ok(same(a,b),label);}
function canon(v){if(Array.isArray(v))return "["+v.map(canon).join(",")+"]";if(object(v))return "{"+Object.keys(v).sort(lex).map(k=>JSON.stringify(k)+":"+canon(v[k])).join(",")+"}";return JSON.stringify(v);}
const encoded=v=>canon(v)+"\n",metaText=t=>rawMeta(bytes(t));
const integer=n=>Number.isSafeInteger(n);
function cells(a,n){ok(Array.isArray(a)&&a.every(p=>integer(p)&&p>=0&&p<125),"cells");eq(a,sort([...new Set(a)]),"sorted unique cells");if(n!==undefined)ok(a.length===n,"cell count");return a;}
const has=(a,p)=>a.includes(p),subset=(a,b)=>a.every(p=>has(b,p)),disjoint=(a,b)=>a.every(p=>!has(b,p));
const union=(a,b)=>sort([...new Set([...a,...b])]),diff=(a,b)=>a.filter(p=>!has(b,p));
const key=(x,o)=>x.join(",")+"|"+o.join(",");
const flat=c=>Array.isArray(c)&&c.length===2&&integer(c[0])&&c[0]>=0&&c[0]<3&&Array.isArray(c[1])&&c[1].length===5&&c[1].every(m=>integer(m)&&m>=0&&m<33554432);
function choose(n,k){if(k<0||n<k)return 0;let x=1;for(let i=1;i<=k;i++)x=x*(n-i+1)/i;return Math.round(x);}
const vars=diff(ALL,union(B,D)),order=new Map(vars.map((p,i)=>[p,i]));
function rank(x){cells(x,7);ok(subset(B,x)&&disjoint(x,D),"frame");return diff(x,B).reduce((s,p,j)=>s+choose(order.get(p),j+1),0);}
function decode(i){ok(integer(i)&&i>=0&&i<7160245,"rank");let rem=i,m=115,e=[];for(let k=4;k>=1;k--){while(choose(m,k)>rem)m--;ok(m>=k-1,"unrank");e.push(vars[m]);rem-=choose(m,k);m--;}const x=union(B,e);ok(rem===0&&rank(x)===i,"rank roundtrip");return x;}
const lines=[];
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const p=[Math.floor(a/25),Math.floor(a/5)%5,a%5],q=[Math.floor(b/25),Math.floor(b/5)%5,b%5],d=q.map((v,j)=>v-p[j]);
 if(d.some(v=>v%4!==0))continue;const s=d.map(v=>v/4);if(s.some(v=>v< -1||v>1))continue;
 lines.push(ALL.slice(0,5).map(i=>25*(p[0]+i*s[0])+5*(p[1]+i*s[1])+p[2]+i*s[2]));
}
ok(lines.length===109&&new Set(lines.map(a=>a.join(","))).size===109,"109 independent lines");
const won=x=>lines.some(l=>subset(l,x));
function holes(x,o){return sort([...new Set(lines.filter(l=>disjoint(l,o)&&l.filter(p=>has(x,p)).length===4).map(l=>l.find(p=>!has(x,p))))]);}
function forks(x,o){const tails=lines.filter(l=>disjoint(l,o)&&l.filter(p=>has(x,p)).length===3).map(l=>diff(l,x));for(let i=0;i<tails.length;i++)for(let j=i+1;j<tails.length;j++)if(!same(tails[i],tails[j])&&!disjoint(tails[i],tails[j]))return true;return false;}
function state(x,o,n){cells(x,n);cells(o,n);ok(disjoint(x,o)&&!won(x),"actual post-state");}
function actualReply(x,before,q){cells(x);cells(before);ok(x.length===before.length+1&&disjoint(x,before)&&!won(x),"actual pre-state");ok(integer(q)&&has(ALL,q)&&!has(x,q)&&!has(before,q),"legal actual reply");const hs=holes(x,before);ok(hs.length<=1&&(!hs.length||hs[0]===q),"forced actual reply");}
function combinations(a,k,cb,at=0,v=[]){if(k===0){cb(v);return;}for(let i=at;i<=a.length-k;i++)combinations(a,k-1,cb,i+1,[...v,a[i]]);}
const fours=new Map(),wins=new Set();
for(const line of lines.filter(l=>disjoint(l,D))){
 let fixed=union(B,line),n=7-fixed.length;if(n>=0)combinations(diff(ALL,union(D,fixed)),n,e=>wins.add(rank(union(fixed,e))));
 for(const h of diff(line,B)){fixed=union(B,line.filter(p=>p!==h));n=7-fixed.length;if(n<0)continue;
 combinations(diff(ALL,union(union(D,fixed),[h])),n,e=>{const x=union(fixed,e);if(won(x))return;eq(holes(x,D),[h],"unique parent hole");const i=rank(x),r={index:i,x7:x,reply:h,before_o6:D};if(fours.has(i))eq(fours.get(i),r,"duplicate parent");fours.set(i,r);});
 }
}
ok(wins.size===11&&fours.size===5223,"full four/win census");
const tactical=new Map(),tacticalParents=new Set();
for(const t of fours.values()){const o=union(D,[t.reply]);for(const line of lines){if(!disjoint(line,o)||line.filter(p=>has(t.x7,p)).length!==3)continue;
 for(const xp of diff(line,t.x7)){const x=union(t.x7,[xp]),hs=holes(x,o);ok(!won(x)&&hs.length===1,"tactical child");const k=key(x,o),r=tactical.get(k)||{x8:x,before_o7:o,forced_reply:hs[0],bindings:[]};ok(r.forced_reply===hs[0],"tactical hole");if(!r.bindings.some(a=>a[0]===t.index&&a[1]===xp))r.bindings.push([t.index,xp]);tactical.set(k,r);tacticalParents.add(t.index);}
}}
for(const r of tactical.values())r.bindings.sort((a,b)=>a[0]-b[0]||a[1]-b[1]);
ok(tactical.size===108&&tacticalParents.size===108&&[...tactical.values()].every(r=>r.bindings.length===2),"global tactical census");
const globalPosts=new Map();for(const r of tactical.values()){const o=union(r.before_o7,[r.forced_reply]),k=key(r.x8,o);globalPosts.set(k,{x:r.x8,o});}
ok(globalPosts.size===54,"global posts");for(const p of globalPosts.values())for(const xp of diff(ALL,union(p.x,p.o))){const x=union(p.x,[xp]);ok(!won(x)&&holes(x,p.o).length===0&&!forks(x,p.o),"all global H9 quiet");}

const old=legacyReceipt.root_indices,pilot=pilotReceipt.complete_indices;
ok(legacyReceipt.complete_exact_subset===true&&legacyReceipt.root_count===45&&pilotReceipt.complete_exact_subset===true&&pilotReceipt.root_count===128,"completed literal subsets");
eq(remaining.indices,sort([...new Set(remaining.indices)]),"sorted fresh remaining");
ok(remaining.indices.length===7087&&remaining.candidate_only===true&&remaining.complete_source===false,"fresh002 zeros");
const required=remaining.indices.filter(i=>fours.has(i)),oldHere=required.filter(i=>old.includes(i)),pilotHere=required.filter(i=>pilot.includes(i));
ok(required.length===3121&&oldHere.length===31&&pilotHere.length===127&&disjoint(oldHere,pilotHere),"exact subset intersections");
const targets=required.filter(i=>!old.includes(i)&&!pilot.includes(i)).map(i=>fours.get(i));
ok(targets.length===2963&&targets.every(t=>!tacticalParents.has(t.index)),"all tactical parents already removed");
let candidateForkArrivals=0;
for(const t of targets){
 const o=union(D,[t.reply]),x=t.x7;ok(!won(x)&&!holes(x,o).length&&!forks(x,o),"blocked parent quiet");
 const live=lines.filter(l=>disjoint(l,o)),threes=live.filter(l=>l.filter(p=>x.includes(p)).length===3).map(l=>diff(l,x)),twos=live.filter(l=>l.filter(p=>x.includes(p)).length===2).map(l=>diff(l,x));
 const arrivals=new Set();
 for(const a of threes)for(const b of twos)if(!disjoint(a,b))for(const xp of b)arrivals.add(xp);
 for(const xp of arrivals){const xx=union(x,[xp]);ok(!won(xx)&&holes(xx,o).length===0&&!forks(xx,o),"no new H8 fork");candidateForkArrivals++;}
}
const batches=Array.from({length:24},(_,b)=>({batch:b,count:targets.slice(128*b,128*(b+1)).length,indices:targets.slice(128*b,128*(b+1)).map(t=>t.index)}));
eq(batches.map(b=>b.count),[...Array(23).fill(128),19],"24 bounded batches");
return {format:"MAIN60-FORCING-FANOUT-SCOPE-GEOMETRY-V1",geometry_only:true,complete_source:false,source_pool_head:"12a41752e3cb5d1d96acf943a3686fe8bae5d62b",base_x:B,before_o6:D,independent_lines:109,full_single_four_parents:5223,full_tactical_parent_count:108,fresh_required_zeros:7087,fresh_single_four_zeros:3121,legacy45_current:oldHere,pilot128_current:pilotHere,remaining_four_parents:2963,remaining_tactical_parents:0,all_remaining_H8_quiet:true,H8_bindings:2963*111,potential_new_fork_arrivals_checked:candidateForkArrivals,proof_of_fork_screen:"Two distinct board lines meet in at most one cell. A new free-tail intersection after a single X arrival can only pair a previous live-three with a previous live-two; previous live-three pairs are already checked, and two newly promoted live-twos intersect only at the newly occupied X cell. Every remaining candidate arrival of the former kind is checked explicitly.",batches,targets,excluded_completed_policies_modified:false,no_pure_certificate_existence_claim:true};
}