function auditPrimary007Inputs(u,git,g,refs,files){
"use strict";
const PINS={"builder":{"git_blob":"dcb262a293ed67dc3c5ae788971c2c858d6986b7","bytes":10051,"sha256":"061a5f5a1f1517df3520c43ab77d931a091579f38aa08c2f2d97e7b7ed3eac8c"},"baseline_delivery":{"git_blob":"6db2a0c5c00e30d3996140a7d35bd2cd6b7771f1","bytes":9435,"sha256":"47ac7fde833a1c7e3189ed84e5cf218116e280cd42c39e8a46b337991f34e317"},"candidates":{"git_blob":"3571c578e1821cf49852d4d9a284abff01c0ae99","bytes":4601,"sha256":"b76e3486fcc7d5cf6a3167e981737010dc7ad4cd098f630cd02d9584a5c6b5cb"},"domain":{"git_blob":"a93bd3fc5a552a6a9707e9e5862035183c155eb0","bytes":81976,"sha256":"df5ed4a16f53af4acb4eb6f8a2cf1688a31d68b3c2a6cd7dfc607a0350a4e525"},"candidate_audit":{"git_blob":"edaf58804d9f7a86302fcc5c6e91ccfb972b3fd9","bytes":57265,"sha256":"9f69c6c4a9f02641bcd6ae3691417566c882751e1d6b22d70729937ec3447fcb"},"original024":{"git_blob":"4e10fbf3f9cf2855b87a8881f9f4cf448744403a","bytes":42480,"sha256":"c638a90c932fd79d824acb664437699ff0ed01f90ffd4d0416bed575f9cc760b"},"local":{"git_blob":"34d8b8c2ff7754c601af9318363f8c454bf60b9f","bytes":1912,"sha256":"05cd0abd7a2850aabd190dce17c5fdc08bb67e7cfed5f91732577bd03464bf5d"},"basis_readbacks":{"git_blob":"aecabee959545502c0284c4331389a21a6311d03","bytes":4340,"sha256":"261e26ebe0d9e12b03c5bd6001f2921f4f7b40242dc68ee7dc57ccf44e4c842b"},"geometry":{"git_blob":"20def01e310a5aff3fe19f0a6732c07dcebe3518","bytes":2873,"sha256":"860bf98147905a132dfac6be2535e83ade18b94f824f20bbdd16da0222107614"},"excluded":{"domain004":{"git_blob":"d9d0bacc6759356dd166eeafe3698f4fc3b2d528","bytes":81985,"sha256":"d29e3c51760e72aba2a33b2c3a9779418a5340338ec63a592e9d8d3b9ac4e789"},"domain006":{"git_blob":"7a1a6a84f3347f1aabd65aaa6bc0332873cce258","bytes":81983,"sha256":"501fe980b4f31f010055ba4aa031e91667e6f18627ba7e448a1b9cfea2a91906"},"domain001":{"git_blob":"f373699c68ff2fcad97b2907d5cfdc5d5ad67304","bytes":81979,"sha256":"5379081c45b52439060ec5d4a74ad4a5d1b0eca5ba96065f5d2428827247de52"},"domain005":{"git_blob":"dd133401b7b7a498439f41b0e9a19db90a491a61","bytes":81976,"sha256":"26dae3b4427f782782c0df2c65efd1e34cec11e371260ec66eb40ae574dc0512"},"domain003":{"git_blob":"59e0288aaf7b1469274b48c58f37b47e9f97b93b","bytes":81968,"sha256":"cdf05075949a9a7382ad1827a9e05ac06de7ba162d264a6b87744e9523aebaee"},"target":{"git_blob":"c9af6a8bacb7c7e5fdc660f53566a1563b32312b","bytes":81393,"sha256":"d4a9a83e53ca81d75deeb2288d0e398bc355ec216af1f2d3e507009906cb45e6"}}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
for(const[k,p]of Object.entries(PINS))if(k!=="excluded"){ok(typeof refs[k]==="string","Raw "+k);eq(pin(refs[k]),p,"Exact "+k);}
eq(Object.keys(refs.excluded).sort(),Object.keys(PINS.excluded).sort(),"Six exclusion/target refs");for(const[k,p]of Object.entries(PINS.excluded))eq(pin(refs.excluded[k]),p,"Excluded "+k);
const base=u.parse(refs.baseline_delivery),old=refs.baseline_files;
eq(Object.keys(old).sort(),base.files.map(p=>p.path).sort(),"Full exact006 baseline roster");
for(const p of base.files)eq(pin(old[p.path]),{git_blob:p.git_blob,bytes:p.bytes,sha256:p.sha256},"Baseline "+p.path);
const built=eval("("+refs.builder+")")(u,git,old,{candidates:refs.candidates,domain:refs.domain,audit:refs.candidate_audit});
for(const[name,s]of Object.entries(built.files))ok(files[name]===s,"Exact reconstructed "+name);
const a=u.parse(files["authority.json"]),basis=u.parse(refs.basis_readbacks);
ok(a.basis==="778d7e38999185ef60e3af8cd541f9db84bc1020"&&a.basis_tree==="1ad837e404854e7bef0777fc99ac87ca1312167c"&&basis.basis===a.basis&&basis.count===20,"Immutable173 basis");
eq(Object.keys(refs.basis_files).sort(),Object.keys(a.existing_files).sort(),"Existing20 inputs");
for(const[name,p]of Object.entries(a.existing_files)){eq(pin(refs.basis_files[name]),p,"Exact basis bytes "+name);const r=basis.files.find(x=>x.name===name);ok(r&&r.git_blob===p.git_blob&&r.bytes===p.bytes&&r.sha256===p.sha256,"Readback record");}
const c=u.parse(refs.candidates),d=u.parse(refs.domain),audit=u.parse(refs.candidate_audit),original=u.parse(refs.original024);
ok(c.candidate_only===true&&c.complete_source===false&&c.candidate_validity_inherited===false&&c.supports.length===28,"Proposal-only28");
eq(c.supports,original.supports,"All28 original024 values retained unchanged");
ok(c.origins.length===28&&c.origins.every((r,i)=>r.source==="original024"&&r.source_row===i&&r.XY===false),"Literal original provenance");
eq(c.source_inputs.original024,u.rawMeta(u.bytes(refs.original024)),"Actual original pin");
const keys=new Set(c.supports.map(JSON.stringify));ok(c.supports.every(r=>keys.has(JSON.stringify(g.transform(r)))),"XY closed without invented rows");
const counts={domain001:53262,domain003:6188,domain004:525,domain005:30,domain006:150};
function bits(field,n,count){ok(field.universe===n&&field.bytes===Math.ceil(n/8),"Mask size");const b=u.b64decode(field.base64);u.checked(b,field,Math.ceil(n/8));if(n%8)ok(!(b.at(-1)>>>(n%8)),"Mask padding");let k=0;for(let x of b)for(;x;x&=x-1)k++;ok(k===count,"Mask population");return b;}
const target=bits(u.parse(refs.excluded.target).target_mask,234136,60395),accepted=new Uint8Array(29267);
for(const[k,n]of Object.entries(counts)){const dd=u.parse(refs.excluded[k]);ok(dd.selected_positions===n,"Exact excluded scope");const bb=bits(dd.H8_mask,234136,n);for(let i=0;i<bb.length;i++){ok(!(bb[i]&accepted[i])&&!(bb[i]&~target[i]),"Disjoint prior domains");accepted[i]|=bb[i];}}
const h8=bits(d.H8_mask,234136,36),h7=bits(d.H7_mask,246905,36);
for(let i=0;i<h8.length;i++)ok(!(h8[i]&accepted[i])&&!(h8[i]&~target[i]),"Source007 disjoint from60155");
eq(d.geometry.H7_live_max,[0,0,10,26,0],"H7 histogram");eq(d.geometry.H8_live_max,[0,0,10,26,0],"H8 histogram");
const baseX=[0,1,34,60,120],beforeO=[4,30,31,32,33,62,91],prepared=c.supports.map(r=>{const p=g.prepare(r,baseX,beforeO);ok(p&&!g.won(r[0]),"Native pure-start row geometry");return p;});
const solve=eval("("+refs.local+")"),games=new Map();let slices=0,nodes=0;
for(const[o,axis,masks]of c.supports){const other=[0,1,2].filter(a=>a!==axis),edges=Array.from({length:5},()=>[]);
 for(const line of g.L){if(line.some(p=>o.includes(p)))continue;const cs=line.map(p=>g.C[p]);if(cs.some(c=>c[axis]!==cs[0][axis]))continue;let edge=0;for(const c of cs)edge|=1<<(5*c[other[0]]+c[other[1]]);edges[cs[0][axis]].push(edge&masks[cs[0][axis]]);}
 for(const es of edges){slices++;const key=es.slice().sort((a,b)=>a-b).join(",");if(!games.has(key)){const result=solve(es,{nodes:1000000,memo:500000,millis:10000});ok(result.result===true,"Fresh local game");nodes+=result.nodes;ok(nodes<=20000000,"Bounded recurrence");games.set(key,true);}}
}
ok(slices===140&&games.size===45&&nodes===94760,"All exact28 local support checks");
const vars=d.frame.variables,C2=n=>n*(n-1)/2,C3=n=>n*(n-1)*(n-2)/6,has=(b,i)=>!!(b[i>>3]&(1<<(i&7)));
function decode(index){let k=2;while(k+1<vars.length&&C3(k+1)<=index)k++;let r=index-C3(k),j=1;while(j+1<k&&C2(j+1)<=r)j++;return g.sort([0,1,60,120,vars[r-C2(j)],vars[j],vars[k]]);}
const rank8=new Map(d.child_frame.variables.map((p,i)=>[p,i])),selected=[],bindings=[];let queries=0,callbacks=0,owins=0;const transcript=[];
for(let index=0;index<246905;index++)if(has(h7,index)){selected.push(index);const x=decode(index),xx=g.sort(x.concat(34)),r=x.filter(p=>![0,1,60,120].includes(p)).map(p=>rank8.get(p)),h8index=r[0]+C2(r[1])+C3(r[2]);
 ok(has(h8,h8index)&&!g.won(x)&&!g.won(xx)&&![32,34,90].some(p=>x.includes(p)),"Actual paired H7/H8 domain");
 let token=0;for(let j=0;j<prepared.length;j++){queries++;if(g.match(prepared[j],xx)){token=j+1;break;}}
 ok(token>0,"Fresh first-fit coverage");const reply=c.supports[token-1][0].find(p=>!beforeO.includes(p));
 const b={index,H8_index:h8index,token,reply};bindings.push(b);
 for(const xp of g.B.filter(p=>!x.includes(p)&&!beforeO.includes(p))){const actual=g.sort(x.concat(xp));ok(!g.won(actual),"Actual X-before-O safety");callbacks++;
  if(xp===34){eq(actual,xx,"Forced actual board");transcript.push([index,xp,reply,"PURE",token]);}
  else{ok(!actual.includes(34)&&g.won(beforeO.concat(34)),"Actual immediate OWIN");owins++;transcript.push([index,xp,34,"OWIN"]);}
 }
}
eq(bindings,audit.bindings,"Fresh first-fit bindings");eq(bindings,u.parse(files["preoutput/candidate_bindings.json"]),"Preoutput binding file");
ok(selected.length===36&&callbacks===3996&&owins===3960&&new Set(bindings.map(b=>b.token)).size===28,"Exhaustive native-model census");
eq(u.sha(u.bytes(u.encoded(transcript))),audit.fresh_actual_counter_geometry.transcript_sha256,"Whole actual counter transcript");
const derived=eval("("+files["preoutput/derive_data.js"]+")")(u,g,{candidates:refs.candidates,domain:refs.domain,candidate_bindings:files["preoutput/candidate_bindings.json"],authority:files["authority.json"]});
const expected=u.parse(files["preoutput/expected_data.json"]);eq(expected,Object.fromEntries(Object.keys(expected).map(k=>[k,derived[k]])),"Exact independent pre-output data and batch hashes");
const batch=eval("("+files["review/check_batch_contract.js"]+")")(u,files,files["authority.json"],files["review/phase_plan.json"]);eq(u.parse(files["review/batch_contract.json"]),batch,"Both declared batch postconditions");
for(const name of ["domains.py","source_check.cpp","source.py","driver.py","delivery.py","verify.py"]){
 let raw=files[name];if(name==="domains.py")raw=raw.replace(/^DOMAIN_SHA256="[^"]+"$/m,"").replace(/^_COLEX[23]=tuple\(comb\(v,[23]\) for v in range\(116\)\)$/gm,"");
 ok(!/\b(?:150|116|16650|16500|246755)\b/.test(raw),"No stale Source006 scope in "+name);
}
ok((files["workflow.yml"].match(/--output "\$SOURCE_OUTPUT" 2>&1/g)||[]).length===2,"Ordered run/export streams");
ok(files["verify.py"].includes('with runtime.bounded_runtime():')&&files["verify.py"].includes('with authenticated_public_phase('),"Reviewed authenticated cache retained");
ok(a.expected_closures.static===33&&a.expected_closures.initial===34&&a.expected_closures.prepared===38&&a.expected_closures.receipt===42&&a.expected_closures.default===44,"Exact default closure");
return{format:"PRIMARY32-SOURCE007-INDEPENDENT-INPUT-AUDIT-V1",selected_positions:36,raw_supports:28,retained_supports:28,already_accepted_positions_excluded:60155,fresh_local_slices:slices,fresh_local_games:games.size,fresh_local_nodes:nodes,first_fit_matching_queries:queries,fresh_actual_counter_callbacks:callbacks,fresh_actual_OWIN_deviations:owins,H7_live_max:[0,0,10,26,0],H8_live_max:[0,0,10,26,0],exact_edit_groups:built.ledger.exact_edit_groups,exact_replacements:built.ledger.exact_replacements,basis_paths:20,static_inputs:33,default_inputs:44,public_batches:1,runtime_batches:1,managed_phases:6,complete_export_files:22,declared_batch_postconditions:batch,data_hashes:derived.data,ordinary_policy_or_cache_changed:false,all_input_bytes_checked:true,original_row_values_preserved:true,earlier_validity_imported:false,Python_native_public_or_Lean_execution:false,source_completion_claimed:false,original_endpoint_reads:0,ref_changes:false};
}