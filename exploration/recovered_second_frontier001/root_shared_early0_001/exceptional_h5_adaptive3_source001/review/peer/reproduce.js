function reproduceExceptional3SemanticPeer(u,git,refs,request){
 "use strict";
 const PINS={"producer":{"bytes":15146,"sha256":"dd501bb03a473530b2ade76b00e13b65a0a908ea2f691dbd28c646c5c389a0f8","git_blob":"5bdd3f36f04db4750048c94b7219a17d31bfecb7"},"reference":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive3_source001/review/peer/reference.js","bytes":10925,"sha256":"875d9c99e6b7f6207f7e54bdcf900bb9b4e9a58275f19f1d0ffda19c19a0f12e","git_blob":"cbeef703a065f1f095229afb6a62cd09a683bad2"},"literal_local":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive3_source001/review/peer/literal_local.js","bytes":1247,"sha256":"507e968e17436e86ebe823d40692f1821ff902e204b7080acbb538a05da0edb7","git_blob":"3d89cc6aacf47f89797af3d08f1ccb3b23ce4e62"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m);
 function check(raw,pin,label){ok(typeof raw==="string",label+" raw text");u.checked(u.bytes(raw),pin,2<<20);ok(git.gitBlob(raw)===pin.git_blob,label+" Git");return raw;}
 check(refs.producer,PINS.producer,"producer");
 check(refs.reference,PINS.reference,"reference");
 check(refs.literal_local,PINS.literal_local,"literal local");
 const delivery=u.parse(refs.producer),prefix=delivery.prefix;
 ok(delivery.format==="EXCEPTIONAL3-SOURCE-PRODUCER-DELIVERY-V1"&&delivery.files.length===30,"Producer schema");
 eq(Object.keys(refs.files).sort(),delivery.files.map(x=>x.path).sort(),"Exact30 input files");
 for(const pin of delivery.files)check(refs.files[pin.path],pin,pin.path);
 const authority=u.parse(refs.files[prefix+"/authority.json"]);
 eq(Object.keys(refs.dependencies).sort(),authority.existing_files,"Exact21 basis dependencies");
 for(const path of authority.existing_files)check(refs.dependencies[path],authority.files[path],path);
 const prepared=prefix+"/review/prepared/",policyRaw=refs.files[prepared+"policies.jsonl"];
 ok(policyRaw.endsWith("\n"),"Canonical policy stream");
 const rows=policyRaw.slice(0,-1).split("\n").map(line=>u.parse(line)),index=u.parse(refs.files[prepared+"index.json"]),seed=u.parse(refs.files[prefix+"/seeds/candidates.json"]);
 eq(rows,seed.frames.flatMap((f,i)=>f.supports.map(row=>[i,row])),"Exact seed projection");
 let offset=0;
 for(let i=0;i<rows.length;i++){
  const raw=u.encoded(rows[i]),record=index.rows[i];
  eq(record,{token:i+1,frame:rows[i][0],offset,...u.rawMeta(u.bytes(raw))},"Exact row offsets/pins");offset+=u.bytes(raw).length;
 }
 eq(index.policies,u.rawMeta(u.bytes(policyRaw)),"Policy total pin");ok(offset===u.bytes(policyRaw).length,"Policy whole coverage");
 const make=eval("("+refs.reference+")"),local=eval("("+refs.literal_local+")"),api=make(u,rows,index,local),kind=request.kind;
 let result;
 if(kind==="geometry"){
  result=api.inputGeometry();
 }else{
  const[from,to]=[request.from,request.to];ok(Number.isInteger(from)&&Number.isInteger(to)&&from>=0&&to>from,"Canonical batch range");
  if(kind==="local"){
   const g=api.inputGeometry().groups;ok(to<=g.length&&to-from<=32,"Bounded local batch");
   result=g.slice(from,to).map((v,j)=>{ok(api.local.solve(v.edges),"Literal local "+(from+j));return{index:from+j,edges:v.edges,origins:v.origins,result:true};});
  }else if(kind==="pure"){
   ok(from>=1&&to<=113&&to-from<=16,"Bounded one-based pure batch");result=api.pureFixtures(from,to-1);
  }else if(kind==="ordinary"){
   ok(to<=339&&to-from<=16,"Bounded zero-based ordinary batch");result=api.ordinaryFixtures(from,to);
  }else if(kind==="initial"){
   ok(to<=339&&to-from<=16,"Bounded initial batch");result=[];
   for(let k=from;k<to;k++){const b=index.bindings[k],s=api.start(b.frame),[q,child]=api.ordinaryStep(s,b.cell);ok(child.kind==="single"&&child.remaining===111,"Exact initial state");result.push([b.frame,b.cell,q,child.kind,child.remaining,b.token]);}
  }else throw Error("Unknown peer batch");
 }
 return{format:"EXCEPTIONAL3-SEMANTIC-PEER-BATCH-V1",producer_delivery:PINS.producer.git_blob,reference:PINS.reference.git_blob,literal_local:PINS.literal_local.git_blob,request,result,statistics:api.stats(),V8_reference_only:true,native_or_Python_executed:false,ordinary_source_accepted:false,original_endpoint_reads:0,refs_changed:false};
}
