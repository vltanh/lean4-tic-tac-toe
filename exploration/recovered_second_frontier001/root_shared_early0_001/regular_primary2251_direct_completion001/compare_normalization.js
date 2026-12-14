function compareRegularPureNormalization(u,git,raws){
"use strict";const eq=(a,b,m)=>u.ok(u.same(a,b),m),sort=a=>a.slice().sort((a,b)=>a-b),P=u.parse,pin=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)});
const expected={independent_model:"a81a7d91313564383628a82593a3194694c5d335",normalized_seed:"35db548e0eb27ff68b4031fb74b6fc391b249812",library:"e87079583c7275aeed995dc34a691c50b48813ea",producer_model:"d2a7af6484d4b75e2aacc2bb06b484cd73fa509e"};
for(const[k,v]of Object.entries(expected))u.ok(git.gitBlob(raws[k])===v,"Exact comparison input "+k);
const own=P(raws.independent_model),seed=P(raws.normalized_seed),lib=P(raws.library),model=P(raws.producer_model);
eq(lib.rows,own.library.filter(r=>r.root===0).map(r=>r.certificate),"Exact41 discovery rows");
function cmp(a,b){for(let i=0;i<Math.min(a.length,b.length);i++){const n=Array.isArray(a[i])?cmp(a[i],b[i]):a[i]-b[i];if(n)return n;}return a.length-b.length;}
const supports=own.library.map(r=>r.certificate).sort(cmp);u.ok(supports.length===82&&new Set(supports.map(JSON.stringify)).size===82,"Exact distinct supports");eq(supports,seed.support_rows,"Independent global numeric support sort");
const tokens=new Map(supports.map((r,i)=>[JSON.stringify(r),i+1])),priority=[],timing=[],history=[],callbacks=[],terminals=[],fixtures=[],entries=[],seen=new Set(),mapping=[];
for(const r of own.roots){
 const s=seed.roots[r.root],rows=own.library.filter(x=>x.root===r.root).map(x=>x.certificate),selectors=r.bindings.map(b=>[b.X9,b.row+1,b.O9]),global=r.bindings.map(b=>[b.X9,tokens.get(JSON.stringify(rows[b.row])),b.O9]);
 eq([s.H7,s.H8,s.variables,s.X7,s.frame.x,s.frame.o],[r.H7,r.H8,r.variables,r.X7,r.X8,r.before_X9_O],"Exact literal frame");eq(s.library_selectors,selectors,"Exact109 first-fit choices");eq(s.selectors,global,"Exact sorted-token remap");
 for(const b of r.bindings)for(let j=0;j<=b.row;j++)priority.push([r.H7,b.X9,j+1]);
 for(const h of r.earlier_histories)history.push([r.H7,...h]);
 const childBook=Object.fromEntries(r.bindings.map(b=>[String(b.X9),[b.O9,rows[b.row].slice(1)]])),child={book:childBook,o:r.before_X9_O,unknown:[],x:r.X8},book={};
 for(const b of r.initial_bindings){
  const p=b.X8,path=[p],kind=b.kind==="NODE"?"finite":"OWIN";book[String(p)]=[b.O8,b.kind==="NODE"?child:"OWIN"];timing.push([r.H7,p,b.O8,kind,b.remaining]);callbacks.push([r.H7,path,b.O8,kind,b.remaining]);
  if(b.kind==="OWIN"){terminals.push([r.H7,path,sort([...r.X7,p]),sort([...r.O6,32,34]),"OWIN"]);continue;}
  for(const d of r.bindings){const row=rows[d.row],x=sort([...r.X8,d.X9]),path2=[34,d.X9],cert=row.slice(1);callbacks.push([r.H7,path2,d.O9,"pure",0]);terminals.push([r.H7,path2,x,row[0],cert]);const key=JSON.stringify(row);if(!seen.has(key)){seen.add(key);fixtures.push({source_index:r.H7,finite_path:path2,x,o:row[0],certificate:cert});}}
 }
 entries.push({index:r.H7,node:{book,o:sort([...r.O6,32]),unknown:[],x:r.X7},reply:32});
 mapping.push(...rows.map((row,i)=>({root:r.root,discovery_row:i,discovery_token:r.root*41+i+1,global_support_token:tokens.get(JSON.stringify(row)),first_compatible_X9:r.row_witnesses[i].first_compatible_X9,first_selected_X9:r.row_witnesses[i].first_selected_X9})));
}
eq(priority.length,seed.first_fit_checks,"2914 actual first-fit probes");eq(u.sha(u.bytes(priority.map(u.encoded).join(""))),seed.first_fit_sha256,"First-fit stream hash");eq(u.sha(u.bytes(timing.map(u.encoded).join(""))),seed.counter_timing_sha256,"Counter timing hash");eq(u.sha(u.bytes(u.encoded(history))),seed.earlier_history_sha256,"Earlier-history hash");
eq(model.entries,entries,"Exact complete producer-shaped nodes");eq(model.finite_callbacks,callbacks,"All440 callback records");eq(model.finite_terminals,terminals,"All438 terminal records");eq(model.ordinary_fixtures,fixtures,"All82 actual first-occurrence fixture witnesses");
eq(u.sha(u.bytes(callbacks.map(u.encoded).join(""))),model.finite_callback_sha256,"Finite callback hash");eq(u.sha(u.bytes(terminals.map(u.encoded).join(""))),model.finite_terminal_sha256,"Finite terminal hash");
u.ok(fixtures.length===82&&callbacks.length===440&&terminals.length===438,"Complete shape");
return{format:"REGULAR-PURE-NORMALIZATION-COMPATIBILITY-V1",inputs:Object.fromEntries(Object.entries(raws).map(([k,raw])=>[k,pin(raw)])),status:"PASS",roots:[2251,142514],selected_callbacks:218,first_fit_checks:priority.length,global_support_rows:82,ordinary_fixture_count:fixtures.length,finite_callback_sha256:model.finite_callback_sha256,finite_terminal_sha256:model.finite_terminal_sha256,ordinary_fixture_sha256:u.sha(u.bytes(u.encoded(fixtures))),token_and_witness_mapping:mapping,complete_entries_exact:true,all440_callbacks_and438_terminals_exact:true,first_occurrence_fixture_order_exact:true,source_admission:false,source_executed:false,original_endpoints_read:0};
}
