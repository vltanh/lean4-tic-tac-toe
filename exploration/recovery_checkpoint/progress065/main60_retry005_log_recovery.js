(function recover005(log,c,p,q,g,rawField,source){
  function need(ok,msg){if(!ok)throw Error(msg);}
  function canon(v){if(Array.isArray(v))return "["+v.map(canon).join(",")+"]";if(v!==null&&typeof v==="object")return "{"+Object.keys(v).sort().map(k=>JSON.stringify(k)+":"+canon(v[k])).join(",")+"}";return JSON.stringify(v);}
  const heads=p.logLines(log).filter(x=>x.startsWith("MAIN60_CONTINUE005_EXPORT "));
  need(heads.length===1,"export count");
  const manifest=JSON.parse(heads[0].slice("MAIN60_CONTINUE005_EXPORT ".length)),result={source,manifest};
  need(manifest.format==="MAIN60-CONTINUATION005-EXPORT-V1"&&manifest.candidate_only===true&&manifest.complete_source===false,"scope");
  for(const kind of ["positive","attempts","observation"]){
    const tag=kind==="observation"?"OBSERVATION":"NEW_"+kind.toUpperCase();
    const bs=p.namedBlocks(log,"BEGIN_MAIN60_CONTINUE005_"+tag+"_BASE64","END_MAIN60_CONTINUE005_"+tag+"_BASE64",c);
    need(bs.length===1,"block count");const b=bs[0],pin=kind==="observation"?manifest.observation:manifest.journals[kind];
    need(canon(pin)===canon(b.pin),"export binding");
    p.checkedBytes(b.compressed,kind==="observation"?pin.compressed:pin.new_compressed,c);
    p.checkedBytes(b.bytes,kind==="observation"?pin.uncompressed:pin.new,c);
    result[kind]={pin,compressedBase64:q.bytes64(b.compressed),raw:b.text,git_blob:g.gitBlobBytes(b.bytes,c)};
  }
  const obs=JSON.parse(result.observation.raw),pre="exploration/recovered_second_frontier001/root_shared_early0_001/main60/remote_candidate005/";
  need(obs.metadata["seed_receipt.json"].checkout_sha===source.head,"head");
  need(obs.metadata["run_result.json"].profile===source.profile&&["axis0","axis1"].includes(source.profile),"profile");
  need(obs.latest_snapshot_validated===true&&obs.snapshot_problem===null,"snapshot");
  const frame="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31";
  need(obs.frame_sha256===frame,"frame");
  for(const name of Object.keys(obs.metadata))p.checkedBytes(c.utf8Bytes(rawField(result.observation.raw,["metadata",name])+"\n"),manifest.files[pre+name],c);
  const reports=Object.keys(manifest.files).filter(n=>n.startsWith(pre+"output/snapshots/")&&n.endsWith("/report.json"));
  need(reports.length===1,"report count");p.checkedBytes(c.utf8Bytes(rawField(result.observation.raw,["latest_report"])+"\n"),manifest.files[reports[0]],c);
  if(obs.latest_worker_log&&!obs.latest_worker_log.tail_only)p.checkedBytes(c.utf8Bytes(obs.latest_worker_log.tail_utf8),obs.latest_worker_log,c);
  const base=[0,1,120],before=[4,31,33,60,62,91],vars=Array.from({length:125},(_,i)=>i).filter(i=>!base.includes(i)&&!before.includes(i)),rank=new Map(vars.map((p,i)=>[p,i]));
  function choose(n,k){let v=1;for(let i=1;i<=k;i++)v=v*(n-i+1)/i;return Math.round(v);}
  function board(x,index){need(Array.isArray(x)&&x.length===7&&new Set(x).size===7&&x.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&base.every(p=>x.includes(p))&&!before.some(p=>x.includes(p)),"board");const ord=x.filter(p=>!base.includes(p)).map(p=>rank.get(p)).sort((a,b)=>a-b);need(ord.reduce((a,n,i)=>a+choose(n,i+1),0)===index,"colex");}
  for(const kind of ["positive","attempts"]){
    const data=result[kind],pin=data.pin;
    need(pin.seed.records===(kind==="positive"?28284:24733),"seed count");
    need(pin.seed.sha256===(kind==="positive"?"bf4539453b4c44b218ce04148d671290bfdcdd6512d56e45683d56605a64cf70":"3c29c9ab949727fe0d154099853805cfb063b3693762e5932c4a98e4f99a650f"),"seed hash");
    need(pin.full.bytes===pin.seed.bytes+pin.new.bytes&&pin.full.records===pin.seed.records+pin.new.records,"suffix arithmetic");
    need(data.raw===""||data.raw.endsWith("\n"),"complete lines");
    const rows=data.raw?data.raw.slice(0,-1).split("\n").map(JSON.parse):[],keys=new Set();
    need(rows.length===pin.new.records,"new record count");
    for(const row of rows){
      need(row.frame_sha256===frame,"record frame");
      if(kind==="positive"){
        need(row.candidate_only===true&&row.public_checked===true&&Number.isInteger(row.candidate_gain)&&row.candidate_gain>0,"positive");
        board(row.witness_x,row.witness);const [oo,axis,masks]=row.row;
        need(oo.length===7&&new Set(oo).size===7&&before.every(p=>oo.includes(p))&&oo.every(p=>Number.isInteger(p)&&p>=0&&p<125&&!row.witness_x.includes(p)),"allocation");
        need(Number.isInteger(axis)&&axis>=0&&axis<3&&masks.length===5&&masks.every(n=>Number.isInteger(n)&&n>=0&&n<33554432),"flat");
        const key=canon(row.row);need(!keys.has(key),"duplicate new original");keys.add(key);
      }else{board(row.x,row.index);need(["UNKNOWN","POSITIVE"].includes(row.result)&&Number.isInteger(row.reply)&&row.reply>=0&&row.reply<125&&!row.x.includes(row.reply)&&!before.includes(row.reply),"attempt");}
    }
    data.records=rows.length;
  }
  result.validation={gzip_raw_and_lossless_metadata_hashes_checked:true,actual_witness_and_attempt_colex_checked:true,new_originals_distinct:true,seed_hashes_and_suffix_arithmetic_checked:true,full_seed_plus_suffix_bytes_reconstructed_here:false,public_checked_flags_adopted_as_proof:false,source_completeness_claimed:false};
  return result;
})