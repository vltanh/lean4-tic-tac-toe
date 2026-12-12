(function centerPairingDiagnostic(geometry,oracle,args,util){
"use strict";
const B=Array.from({length:125},(_,p)=>1n<<BigInt(p)),FULL=(1n<<125n)-1n,LOW=(1n<<64n)-1n;
const mask=a=>a.reduce((r,p)=>r|B[p],0n),hex=n=>"0x"+n.toString(16),pop=n=>{let k=0;while(n){n&=n-1n;k++;}return k;};
const idx=new Map(B.map((b,i)=>[b,i])),cells=n=>{let a=[];while(n){const b=n&-n;a.push(idx.get(b));n^=b;}return a;};
const lines=geometry.lines.map(mask),templates=geometry.two_core.adjacent_edge_fork_templates.map(t=>[mask(t.x_core),B[t.play],mask([...new Set(t.lines.flat())])]);
const won=x=>lines.some(l=>(l&x)===l);
function tips(x,o){let r=0n;for(const l of lines)if(!(l&o)){const m=l&~x;if(m&&!(m&(m-1n)))r|=m;}return r;}
function canonical(v){if(v===null||typeof v!=="object")return JSON.stringify(v);if(Array.isArray(v))return"["+v.map(canonical).join(",")+"]";return"{"+Object.keys(v).sort().map(k=>JSON.stringify(k)+":"+canonical(v[k])).join(",")+"}";}
const stats={visits:0,x_states:0,x_candidate_trials:0,maximum_x_count:0,horizon_returns:0,miss_cache_hits:0,known_positive_hits:0,selected_x_failures:0,oracle_unique_states:0,density_rejects:0,matching_calls:0,matching_failures:0,matching_edge_visits:0,certified_boards:0,certified_return_visits:0,oracle_cache_hits:0,oracle_ms:0,by_x_count:{},new_positive_nodes:0,certified_descendant_x_states:0,certified_subtree_candidate_trials:0,all_x_states_by_count:{}};
const nodes={...(args.known_nodes||{})},proved=new Map(),depths=new Map(),misses=new Set(),oracleCache=new Map(),witnesses=[];
function depth(id){if(depths.has(id))return depths.get(id);const n=nodes[id];const d=n.kind==="win"?1:n.kind==="fork"?2:1+(n.kind==="force"?depth(n.child):Math.max(...Object.values(n.children).map(depth)));depths.set(id,d);return d;}
for(const id of Object.keys(nodes)){const n=nodes[id],k=n.x+","+n.o,d=depth(id),old=proved.get(k);if(!old||d<old.depth)proved.set(k,{id,depth:d});}
function tick(){stats.visits++;if(stats.visits>args.visits)throw new Error("VISIT_LIMIT");if(Date.now()-start>args.max_ms)throw new Error("WALL_LIMIT");}
function order(x,o){
 const score=new Float64Array(125);
 for(const l of lines){
  if(!(l&o)){const w=2**(3*pop(l&x));for(const p of cells(l&~(x|o)))score[p]+=w;}
  if(!(l&x)){const n=pop(l&o),w=n>=2?2**(3*n):1;for(const p of cells(l&~(x|o)))score[p]+=Math.floor(w/2);}
 }
 for(const [core,shared,support]of templates){
  if(support&o)continue;const held=pop(core&x);let bonus=2**Math.max(0,2*held-2);
  if(!(shared&(x|o)))score[idx.get(shared)]+=bonus;
  if(shared&x)bonus*=4;for(const p of cells(core&~(x|o)))score[p]+=bonus;
 }
 const salt=BigInt(args.seed)^(x&LOW)^(o>>61n);
 const noise=p=>{let z=(salt^(BigInt(p)*0x9e3779b97f4a7c15n))&LOW;z=((z^(z>>30n))*0xbf58476d1ce4e5b9n)&LOW;return z^(z>>27n);};
 return cells(FULL^(x|o)).map(p=>({p,n:noise(p)})).sort((a,b)=>score[b.p]-score[a.p]||(a.n<b.n?-1:a.n>b.n?1:a.p-b.p)).map(r=>r.p);
}
function admit(n){
 const id=util.sha(util.utf8(canonical(n)));
 if(!nodes[id]){nodes[id]=n;stats.new_positive_nodes++;}
 const d=depth(id),key=n.x+","+n.o,old=proved.get(key);if(!old||d<old.depth)proved.set(key,{id,depth:d});
 return id;
}
function pairing(x,o,key,t){
 if(args.mode==="off")return false;
 let r=oracleCache.get(key);
 if(r){stats.oracle_cache_hits++;return r.status==="CERTIFIED_O_NONLOSS";}
 const began=Date.now();r=oracle.find(cells(x),cells(o));stats.oracle_ms+=Date.now()-began;oracleCache.set(key,r);
 stats.oracle_unique_states++;stats.matching_edge_visits+=r.edge_visits;
 const level=stats.by_x_count[t]??=( {states:0,density:0,matching:0,certified:0} );level.states++;
 if(r.reason==="density"){stats.density_rejects++;level.density++;}
 else {stats.matching_calls++;level.matching++;}
 if(r.status==="CERTIFIED_O_NONLOSS"){
  stats.certified_boards++;level.certified++;
  witnesses.push({x:cells(x),o:cells(o),pairs:r.pairs});
  return true;
 }
 if(r.reason==="matching")stats.matching_failures++;
 return false;
}
const rootX=B[62],rootO=B[args.o],rootKey=hex(rootX)+","+hex(rootO);
function prove(x,o,left,insideCertified=false){
 tick();stats.x_states++;if(insideCertified)stats.certified_descendant_x_states++;const t=pop(x);stats.maximum_x_count=Math.max(stats.maximum_x_count,t);stats.all_x_states_by_count[t]=(stats.all_x_states_by_count[t]||0)+1;
 const key=hex(x)+","+hex(o),known=proved.get(key);
 if(known&&known.depth<=left){stats.known_positive_hits++;return known.id;}
 if(left<=0||won(x)||won(o)){if(left<=0)stats.horizon_returns++;return null;}
 const mk=key+","+left;if(misses.has(mk)){stats.miss_cache_hits++;return null;}
 const own=tips(x,o),common={x:hex(x),o:hex(o)};
 if(own)return admit({...common,kind:"win",play:cells(own)[0]});
 if(left===1){stats.horizon_returns++;return null;}
 const enemy=tips(o,x);if(pop(enemy)>1)return null;
 const paired=pairing(x,o,key,t);
 if(paired&&args.mode==="prune"){stats.certified_return_visits++;return null;}
 const subCertified=insideCertified||paired;
 let candidates;
 if(enemy)candidates=cells(enemy);
 else{
  candidates=order(x,o);
  if(key===rootKey)candidates=candidates.filter(p=>p===args.x2);
  if(args.preferred&&args.preferred[key])candidates=[...new Set([...args.preferred[key].filter(p=>candidates.includes(p)),...candidates])];
  if(key!==rootKey)candidates=candidates.slice(0,args.beam);
 }
 for(const p of candidates){
  tick();stats.x_candidate_trials++;if(subCertified)stats.certified_subtree_candidate_trials++;const after=x|B[p];if(tips(o,after))continue;
  const ts=tips(after,o);
  if(pop(ts)>=2)return admit({...common,kind:"fork",play:p,tips:cells(ts).slice(0,2)});
  if(ts){
   const q=cells(ts)[0],c=prove(after,o|B[q],left-1,subCertified);
   if(c)return admit({...common,kind:"force",play:p,hole:q,child:c});
   stats.selected_x_failures++;continue;
  }
  const children={};let complete=true;
  for(const q of order(o,after)){
   const c=prove(after,o|B[q],left-1,subCertified);
   if(!c){complete=false;break;}
   children[q]=c;
  }
  if(complete&&Object.keys(children).length)return admit({...common,kind:"branch",play:p,children});
  stats.selected_x_failures++;
 }
 if(misses.size>=100000)misses.clear();misses.add(mk);return null;
}
const start=Date.now();let root=null,reason="SELECTIVE_SEARCH_FINISHED_WITHOUT_PROOF";
try{root=prove(rootX,rootO,args.horizon-1);}catch(e){if(!["VISIT_LIMIT","WALL_LIMIT"].includes(e.message))throw e;reason=e.message;}
const proof={format:"CENTER-X-ORDINARY-WIN-DAG-V1",o_representative:args.o,input_pins:util.input_pins,status:root?"PROVED_X_WIN":"UNKNOWN",root,nodes};
const replay=util.verifyProof(proof,args.o);
for(const w of witnesses)oracle.check(w.x,w.o,w.pairs);
return {format:"CENTER-X-PAIRING-V8-DIAGNOSTIC-V1",args:{...args,known_nodes:undefined,preferred:undefined},status:root?"PROVED_X_WIN":"UNKNOWN",reason,stats,elapsed_ms:Date.now()-start,positive_node_replay:replay,pairing_witnesses:witnesses,proof_nodes:nodes,whole_game_claimed:false,diagnostic_v8_port_not_python_run:true};
})
