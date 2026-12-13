function prepareParent116Transfer(u,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>u.rawMeta(u.bytes(s)),sort=a=>a.slice().sort((a,b)=>a-b);
const fixed={
 targets:{bytes:48426,sha256:"6b6a35c78177a88450142b5173215ce0e14f4e9964d3678526c2351eb8892daa"},
 geometry:{bytes:910,sha256:"354e1afebfe52c44a043cff113d519cafc90616cb01517880a5b6229209e4b60"},
 matching:{bytes:1533,sha256:"5b865ed6e0a1c40d710f78e882f3914fcbbd7c62c87102b3fd28ca88e2f78f82"},
 XY:{bytes:365,sha256:"60bc7a8dd03c04aafb701a0e18debfd72dffeb28f98409d6a153c4618267f9be"},
 local:{bytes:1912,sha256:"05cd0abd7a2850aabd190dce17c5fdc08bb67e7cfed5f91732577bd03464bf5d"}
};
for(const[k,p]of Object.entries(fixed)){ok(typeof refs[k]==="string"&&refs[k].length<=p.bytes,"Bounded helper/target "+k);eq(pin(refs[k]),p,"Frozen helper/target "+k);}
ok(typeof refs.archive==="string"&&u.bytes(refs.archive).length<=8192,"Small caller-frozen archive lease");
const lease=u.parse(refs.archive);
ok(lease.format==="EARLIER-PARENT116-TRANSFER-ARCHIVE-V1"&&["authenticated_original","synthetic_fixture"].includes(lease.mode),"Archive mode");
for(const k of["source_binding","recovery_receipt"]){u.pinShape(lease[k],65536);ok(typeof refs[k]==="string"&&refs[k].length<=65536,"Bounded archive reference");eq(pin(refs[k]),lease[k],"Frozen archive "+k);}
const binding=u.parse(refs.source_binding),receipt=u.parse(refs.recovery_receipt);
const inputPin={bytes:9595,sha256:"cbe3aa2c7cd19eb7b0086c6a851c3f9806b9ae0056505eda57e69168584ffe83"};
eq(receipt.inputs,inputPin,"Frozen producer input roster");
ok(binding.format==="EARLIER-PARENT116-EARLY104-DISCOVERY001-SOURCE-V1","Exact source binding format");
for(const k of["run_id","job_id"])ok(Number.isSafeInteger(binding[k])&&binding[k]>0,"Numeric source ID");
ok(binding.run_attempt===1&&/^[0-9a-f]{40}$/.test(binding.head_sha)&&binding.workflow_path===".github/workflows/earlier_parent116_discovery001.yml","Bound original workflow");
ok(binding.output==="exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent116_discovery001/runs/actions-"+binding.run_id+"-1","Bound archived output");
ok(receipt.format==="EARLIER-PARENT116-EARLY104-DISCOVERY-RECOVERY-V1"&&receipt.status==="RECOVERED_CANDIDATES_ONLY"&&receipt.candidate_only===true&&receipt.complete_source===false,"Frozen independent candidate receipt");
eq(receipt.source_binding,lease.source_binding,"Receipt binding pin");
ok(receipt.all_member_hashes_checked===true&&receipt.all_managed_processes_normal===true&&receipt.parent_variable===116&&receipt.O6===104&&receipt.total_targets===330,"Original candidate recovery scope");
for(const k of["run_id","job_id","run_attempt","head_sha","workflow_path"])eq(receipt.observed_source[k],binding[k],"Recovered source "+k);
ok(receipt.observed_source.status==="completed"&&receipt.observed_source.conclusion==="success","Successful original producer");
const g=eval("("+refs.geometry+")")({}),xy=eval("("+refs.XY+")"),local=eval("("+refs.local+")");
const names=["h7","virtual_x32","virtual_x34"],X6=[0,1,20,60,116,120],O6=[4,31,33,62,91,104];
const roles=["H7_DIRECT","PURE_VIRTUAL_X32","PURE_VIRTUAL_X34"],tables={},pool=[],localLedger=[],cache=new Map();
const limits={source_rows:331,transformed_rows:662,local_games:3310,local_nodes:8000000,nodes_per_game:500000,memo_per_game:100000,millis_per_game:5000,prepare_millis:45000};
let nodes=0,calls=0,cacheHits=0,budgetStopped=false;const started=Date.now();
function frame(k){const base=k?sort([...X6,90,k===1?32:34]):X6,before=k?sort([...O6,30,k===1?34:32]):O6;return{name:k?"earlier_parent116_virtual_x"+(k===1?32:34)+"_h9":"earlier_parent116_early104_h7",base_x:base,before_o:before,degree:1,variables:g.B.filter(p=>!base.includes(p)&&!before.includes(p)),raw:k?109:113};}
function rowShape(row,f){
 ok(Array.isArray(row)&&row.length===3&&Array.isArray(row[0])&&row[0].length===f.before_o.length+1,"Flat row shape");
 const[o,a,m]=row;eq(o,sort([...new Set(o)]),"Sorted distinct O");
 ok(o.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&f.before_o.every(p=>o.includes(p)),"Actual O extension");
 ok(Number.isInteger(a)&&a>=0&&a<3&&Array.isArray(m)&&m.length===5&&m.every(v=>Number.isInteger(v)&&v>=0&&v<(1<<25)),"Axis/masks");
}
function edges(row){const[o,a,m]=row,other=[0,1,2].filter(i=>i!==a),out=Array.from({length:5},()=>[]);
 for(const line of g.lines){if(line.some(p=>o.includes(p)))continue;const cs=line.map(p=>[p/25|0,(p/5|0)%5,p%5]);
  if(cs.some(c=>c[a]!==cs[0][a]))continue;let mask=0;for(const c of cs)mask|=1<<(5*c[other[0]]+c[other[1]]);
  out[cs[0][a]].push(mask&m[cs[0][a]]);
 }return out.map(es=>es.sort((a,b)=>a-b));}
for(let k=0;k<3;k++){
 const name=names[k],raw=refs.candidates[name];ok(typeof raw==="string"&&raw.length<=32768,"Bounded original candidate table");u.pinShape(lease.candidates[name],32768);eq(pin(raw),lease.candidates[name],"Exact archived table "+name);
 const t=u.parse(raw),f=frame(k);eq(t.inputs,inputPin,"Table input roster");eq(t.frame,f,"Exact source frame "+name);
 ok(t.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&t.candidate_only===true&&t.complete_source===false&&t.fixed_reply===null&&t.parent_variable===116&&t.scope_name===name&&t.frame_role===roles[k],"Candidate table scope");
 ok(Array.isArray(t.supports)&&t.supports.length<=f.raw,"Actual retained row bound");tables[name]=t;
 const seen=new Set();for(let i=0;i<t.supports.length;i++){const row=t.supports[i];rowShape(row,f);const key=u.encoded(row);ok(!seen.has(key),"Distinct original rows");seen.add(key);
  for(const mirror of[false,true]){const r=mirror?xy(row):row,indices=[];let pass=true;
   for(const es of edges(r)){const key=es.join(",");let index=cache.get(key);
    if(index===undefined){let result="UNKNOWN",used=0;
     if(calls<limits.local_games&&nodes+1<limits.local_nodes&&Date.now()-started<limits.prepare_millis){
      const v=local(es,{nodes:Math.min(limits.nodes_per_game,limits.local_nodes-nodes-1),memo:limits.memo_per_game,millis:limits.millis_per_game});result=v.result;used=v.nodes;nodes+=used;calls++;
     }else budgetStopped=true;
     index=localLedger.length;localLedger.push({edges:es,result,nodes:used});cache.set(key,index);
    }else cacheHits++;
    indices.push(index);if(localLedger[index].result!==true)pass=false;
   }
   pool.push({scope_name:name,early_O6:mirror?24:104,row:r,origin:{scope_name:name,source_row:i,XY:mirror},local_games:indices,local_result:pass?"PASS":indices.some(j=>localLedger[j].result===false)?"FAIL":"UNKNOWN"});
  }
 }
}
ok(pool.length<=limits.transformed_rows,"Total transformed row bound");
ok(receipt.retained_support_rows===names.reduce((n,k)=>n+tables[k].supports.length,0),"Recovered retained-row total");
const prepared={format:"EARLIER-PARENT116-TRANSFER-PREPARED-V1",candidate_only:true,complete_source:false,
 archive_mode:lease.mode,input_pins:{...fixed,archive:pin(refs.archive),source_binding:pin(refs.source_binding),recovery_receipt:pin(refs.recovery_receipt),candidates:lease.candidates},
 source:{run_id:binding.run_id,job_id:binding.job_id,head_sha:binding.head_sha,run_attempt:1},source_row_counts:names.map(n=>tables[n].supports.length),pool,local_games:localLedger,
 statistics:{distinct_local_games:localLedger.length,executed_local_games:calls,local_nodes:nodes,cache_hits:cacheHits,
  passing_transformed_rows:pool.filter(r=>r.local_result==="PASS").length,failed_transformed_rows:pool.filter(r=>r.local_result==="FAIL").length,unknown_transformed_rows:pool.filter(r=>r.local_result==="UNKNOWN").length,budget_stopped:budgetStopped},
 limits,all_local_checks_current:true,saved_selectors_used:false,public_or_native_admission:false,ordinary_controller_validated:false,Lean_instance_validated:false};
ok(u.bytes(u.encoded(prepared)).length<=1048576,"Bounded prepared artifact");return prepared;
}
