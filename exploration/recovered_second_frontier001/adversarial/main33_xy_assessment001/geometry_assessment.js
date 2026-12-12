// Independent frame-only main33 XY assessment; no source/certificate replay.
(function assess(codec,sha,inputs){
 "use strict";
 const must=(x,m)=>{if(!x)throw Error(m)},canon=x=>Array.isArray(x)?x.map(canon):x&&typeof x==="object"?Object.fromEntries(Object.keys(x).sort().map(k=>[k,canon(x[k])])):x;
 const enc=x=>JSON.stringify(canon(x))+"\n",pin=s=>({bytes:codec.utf8Bytes(s).length,sha256:codec.sha256Bytes(codec.utf8Bytes(s)),git_blob:sha.gitBlob(s)});
 const expected={
 kernel:{git_blob:"467db0c1bc8d7a56f0b8ded2e3e937d574c0f6de",bytes:150707,sha256:"a921731567e176e3c36f008488e124f98055c2b2b03036ec5e2ef81933c6fab4"},
 authority:{git_blob:"6351812f75ec64e53728dc88cdad783dd8c87baa",bytes:11317,sha256:"594f04cd7b32730e3809633400a5a0ddfe642ac1759beef080072a0ebd066fbb"},
 reconstruction:{git_blob:"67ce13cc70d6d510da77a705a878b64d23d405d2"},
 prepared:{git_blob:"a1737090621beb59b63c1e2fd712b38933f8d43a"}
 };
 for(const [k,p] of Object.entries(expected)){const a=pin(inputs[k]);for(const n of Object.keys(p))must(a[n]===p[n],"input "+k+" "+n);}
 const bundle=JSON.parse(inputs.kernel),authority=JSON.parse(inputs.authority),r=JSON.parse(inputs.reconstruction),prepared=JSON.parse(inputs.prepared);
 const d=bundle.files["main/domains.py"];must(d.sha256==="e707644ed6262d85eec8873f0251bf0c206601fbf255982be3d64e81d1a9a6af"&&codec.sha256Bytes(codec.utf8Bytes(d.content))===d.sha256,"frame member");
 must(d.content.includes("BASE = frozenset((1,33,93))")&&d.content.includes("BEFORE = frozenset((0,4,31,62,63,124))"),"exact frame literals");
 const base=[1,33,93],before=[0,4,31,62,63,124],board=Array.from({length:125},(_,i)=>i),xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5,sort=a=>[...a].sort((a,b)=>a-b);
 const variables=board.filter(p=>!base.includes(p)&&!before.includes(p)),rank=new Map(variables.map((p,i)=>[p,i]));
 const comb=(n,k)=>{if(k<0||n<k)return 0;let z=1;for(let j=1;j<=k;j++)z=z*(n-k+j)/j;return z;};
 const index=x=>sort(x.filter(p=>!base.includes(p))).reduce((s,p,i)=>s+comb(rank.get(p),i+1),0);
 const choices=(a,n)=>{if(n===0)return [[]];if(n===1)return a.map(p=>[p]);const out=[];for(let i=0;i<a.length;i++)for(const tail of choices(a.slice(i+1),n-1))out.push([a[i],...tail]);return out;};
 const lines=new Map();for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
  const ds=[dx,dy,dz];if(ds.find(v=>v)!==1)continue;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){if([x+4*dx,y+4*dy,z+4*dz].some(t=>t<0||t>4))continue;const e=sort(Array.from({length:5},(_,t)=>25*(x+t*dx)+5*(y+t*dy)+z+t*dz));lines.set(e.join(","),e);}
 }
 must(lines.size===109&&[...lines.values()].every(e=>lines.has(sort(e.map(xy)).join(","))),"109-line XY");
 must([...base,...before].every(p=>xy(p)===p)&&board.every(p=>xy(xy(p))===p),"pointwise fixed frame");
 function orient(p,a){const v=[Math.floor(p/25),Math.floor(p/5)%5,p%5],o=[0,1,2].filter(k=>k!==a).concat([a]);return 25*v[o[0]]+5*v[o[1]]+v[o[2]];}
 for(let a=0;a<3;a++)for(const p of board){const q=orient(p,a),wanted=5*(a===2?5*(Math.floor(q/5)%5)+Math.floor(Math.floor(q/5)/5):Math.floor(q/5))+q%5;must(orient(xy(p),[1,0,2][a])===wanted,"375 planar coordinate map");}
 const live=[...lines.values()].filter(e=>!e.some(p=>before.includes(p)));
 must(Math.max(...live.map(e=>e.filter(p=>base.includes(p)).length))===1,"base incidence");
 function classify(x){const holes=new Set(),tails=[];for(const e of live){const t=e.filter(p=>!x.includes(p));if(!t.length)return{kind:1,holes:[]};if(t.length===1)holes.add(t[0]);if(t.length===2)tails.push(t);}
  must(holes.size<=1,"unique hole");if(holes.size)return{kind:2,holes:sort(holes)};
  let allowed=null;for(let i=0;i<tails.length;i++)for(let j=0;j<i;j++){const a=tails[i],b=tails[j];if(a.join(",")===b.join(",")||!a.some(p=>b.includes(p)))continue;const set=new Set([...a,...b]);allowed=allowed===null?set:new Set([...allowed].filter(p=>set.has(p)));}
  return{kind:allowed?3:0,holes:[],allowed:allowed?sort(allowed):[]};
 }
 const wins=new Map(),fours=new Map(),forks=new Map();
 for(const e of live){const x=sort(new Set([...base,...e]));if(x.length===7)wins.set(index(x),x);}
 for(const e of live)for(const h of e.filter(p=>!base.includes(p))){const seed=sort(new Set([...base,...e.filter(p=>p!==h)])),left=7-seed.length;if(left<0)continue;must(left<=1,"four envelope degree");for(const tail of choices(board.filter(p=>!seed.includes(p)&&!before.includes(p)&&p!==h),left)){const x=sort(seed.concat(tail)),c=classify(x);if(c.kind===1)continue;must(c.kind===2&&c.holes[0]===h,"four membership");fours.set(index(x),{x,h});}}
 for(let i=0;i<live.length;i++)for(let j=0;j<i;j++){const a=live[i],b=live[j],meet=a.filter(p=>b.includes(p));if(!meet.length||meet.some(p=>base.includes(p)))continue;must(meet.length===1,"line intersection");const p=meet[0],na=3-a.filter(p=>base.includes(p)).length,nb=3-b.filter(p=>base.includes(p)).length;if(na+nb>4)continue;
  for(const xa of choices(a.filter(q=>!base.includes(q)&&q!==p),na))for(const xb of choices(b.filter(q=>!base.includes(q)&&q!==p),nb)){const x=sort(new Set([...base,...xa,...xb]));must(x.length===7,"minimal fork degree");const c=classify(x);if(c.kind===3)forks.set(index(x),{x,allowed:c.allowed});}}
 must(wins.size===11&&fours.size===5223&&forks.size===36,"complete tactical counts");
 for(const [i,x] of wins)must(wins.has(index(x.map(xy))),"wins equivariant");
 for(const [i,{x,h}] of fours){const t=fours.get(index(x.map(xy)));must(t&&t.h===xy(h),"fours equivariant");}
 for(const [i,{x,allowed}] of forks){const t=forks.get(index(x.map(xy)));must(t&&enc(t.allowed)===enc(sort(allowed.map(xy))),"fork-safe replies equivariant");}
 must(r.format==="MAIN33-FOUR88-RECONSTRUCTION-V1"&&r.originals_consumed===26020&&r.covered===7027207&&r.retained_originals===26008,"exact completed original-only reconstruction");
 must(enc(r.remaining_by_flag)===enc({"0":129685,"1":11,"2":3342,"3":0})&&r.saved_selector_input===false&&r.old_local_games_replayed===false&&r.runtime_restored===true,"reconstruction scope");
 must(r.original_pieces.length===2&&r.original_pieces[0].records===23586&&r.original_pieces[1].records===2434&&r.original_pieces[0].sha256==="fa58fc3e2b86d7cced38da38e8f2b6936a3ef36c2ef3143e4792d04f226b89bb"&&r.original_pieces[1].sha256==="a407c5d64eb779b6cf81f9a89270905fefbfe542e5618063f3b7d57fa12e4b8b","ordered exact original pieces");
 must(r.native_statistics.probes===26020&&r.native_statistics.committed_originals===26008&&r.native_statistics.fresh_public_witnesses===0,"original-only propagation, no validity replay");
 return {
  format:"MAIN33-XY-READONLY-ASSESSMENT-V1",candidate_only:true,complete_source:false,
  input_pins:Object.fromEntries(Object.keys(expected).map(k=>[k,pin(inputs[k])])),
  frame:{base,before,degree:4,variables:116,raw:7160245,counts:[7154975,11,5223,36],pointwise_XY_fixed:true,independent_lines:109,independent_planar_slots:375},
  exact_tactical_equivariance:{wins:11,fours:5223,fork_safe_sets:36},
  original_pool:{records:26020,ordered_pieces:r.original_pieces,combined_bytes:r.original_pieces.reduce((n,p)=>n+p.bytes,0),combined_sha256_not_independently_recomputed_here:true},
  fresh_reconstruction:{covered:7027207,retained_originals:26008,remaining_required:133027,remaining_by_flag:r.remaining_by_flag,payload_pins:r.generated_candidate_files,report_performance:r.performance,performance_is_post_reconstruction_not_peak:true},
  adaptation:{same_motion_and_mask_transport:true,same_live_original_only_donor_selection:true,expected_full_gain_formula:"U minus (U intersect XY(U)); no numeric gain assumed",baseline_requires_fresh_full_selector_flags_and_retained_rows_equal:true,same_public_check_before_fsync_and_nonce_commit:true,Finder_queries:0,proposed_limits:{donors_per_pass:4096,passes:3,proposal_seconds:170,rss_kib:245760},source_receipts_unchanged:true},
  limits:{original_pool_not_downloaded_or_replayed_in_this_assessment:true,mirror_novelty_not_measured:true,new_coverage_not_measured:true,native_or_certificate_execution:false,new_launch_authority_or_workflow:false,source_or_opening_claim:false},
  explicit_next_boundary:"Use authenticated immutable seed bundle plus exact suffix in a new directory, rebuild from originals, compare all three payload pins, then derive live U and its XY intersection before any donor admission."
 };
})
