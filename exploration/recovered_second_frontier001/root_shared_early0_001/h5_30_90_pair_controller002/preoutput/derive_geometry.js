function deriveH53090Pair002(u,git,refs){
"use strict";
const INPUTS={"o30_roots":{"bytes":38689,"sha256":"737f33b8ab2b90738623485a9f5505997281634187f4c169a726961c7fe4204a","git_blob":"91ea18fb0eea9cabccc35d8a1221783b152e2966"},"o30_routing":{"bytes":330581,"sha256":"fc94f7437f156913c13854679ffc6d8f88bbed6c00c49bf19f75cdcc2b3280a8","git_blob":"a77a6687a56ef1cfee86cb41bd0e3031b8a63074"},"narrow_late":{"bytes":6594,"sha256":"b992672e171a742bad86fb785b3a12fd5064fd9b26ea1a8e88e8c023fa1e4283","git_blob":"2df849407b01f80540c60804879346fc97140a91"},"nested_index":{"bytes":1397,"sha256":"fd1c3a3c4c8b8229e7229dec7fd0df9b70cd404027ea7dcd738c0c4c8982f2cc","git_blob":"992db4dc6a3821c756222d0f41bf1d0a8c0c43fc"},"nested_policies":{"bytes":8546,"sha256":"cf27d58e6fd415ca68f2f57366bb24116a56c22db09c24a654bfb0ef51c2fcd7","git_blob":"7dc4c9f56421ec1a2d23db6113063e66d898ff45"},"census":{"bytes":85592,"sha256":"a5c1007835110b3be2473becbf69dd00d41929d08e24ce72cdec3addada0eb04","git_blob":"0914aff19c15b96212679e2022fbe4bfbe60e0b4"},"fourth_authority":{"bytes":20655,"sha256":"aa85b972013f4e9ac989db45bd6ca691c2122becd34dd8e5e9760819a227ca52","git_blob":"6b24006ffc7102a44fa89bf9bb2383de2dab928f"}};
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=a=>a.slice().sort((x,y)=>x-y);
const encoded=function encodePythonAsciiJson(value){
"use strict";
function enc(v){
 if(v===null)return"null";
 if(typeof v==="boolean")return v?"true":"false";
 if(typeof v==="number"){if(!Number.isSafeInteger(v)||Object.is(v,-0))throw Error("Only exact integer JSON is admitted");return String(v);}
 if(typeof v==="string"){if([...v].some(c=>c.charCodeAt(0)>127))throw Error("Only ASCII strings are admitted");return JSON.stringify(v);}
 if(Array.isArray(v))return"["+v.map(enc).join(",")+"]";
 if(v&&typeof v==="object"&&(Object.getPrototypeOf(v)===null||Object.getPrototypeOf(v)===Object.prototype))return"{"+Object.keys(v).sort().map(k=>enc(k)+":"+enc(v[k])).join(",")+"}";
 throw Error("Unsupported JSON value");
}
return enc(value)+"\n";
};
for(const[k,p]of Object.entries(INPUTS)){ok(typeof refs[k]==="string","Raw "+k);u.checked(u.bytes(refs[k]),p);ok(git.gitBlob(refs[k])===p.git_blob,"Git "+k);}
const B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]),L=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const st=C[z].map((v,j)=>(v-C[a][j])/4);if(st.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[a][0]+k*st[0])+5*(C[a][1]+k*st[1])+C[a][2]+k*st[2]));}
ok(L.length===109,"Independent lines");
const won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));};
const holes=(x,o)=>{const a=new Set(x),b=new Set(o);return sort([...new Set(L.filter(l=>!l.some(p=>b.has(p))&&l.filter(p=>a.has(p)).length===4).map(l=>l.find(p=>!a.has(p))))]);};
const add=(x,p)=>sort([...x,p]),free=(x,o)=>B.filter(p=>!x.includes(p)&&!o.includes(p));
const choose=(n,k)=>k===1?n:k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
const colex=(x,base,vars)=>sort(x.filter(p=>!base.includes(p)).map(p=>{const n=vars.indexOf(p);ok(n>=0,"colex cell");return n;})).reduce((s,n,i)=>s+choose(n,i+1),0);
const X4=[0,1,60,120],O4=[4,31,33,62],CB=add(O4,91),selected=[30,90],roles=["o30","narrow90","exceptional3","exceptional4"];
const maximum={o30:3,narrow90:2,exceptional3:113,exceptional4:113},semantics=Object.fromEntries(roles.map(r=>[r,r.startsWith("exceptional")?"actual_free_cells":"finite_stage_then_pure"]));
const globals=free([0,1,120],CB),narrowVars=free(add(X4,30),add(CB,90)),broadVars=free(X4,add(CB,30));
const roots=u.parse(refs.o30_roots),rootMap=new Map(roots.roots.map(([i,a,b])=>[i,sort([...X4,a,b])]));
ok(rootMap.size===2552,"original O30 domain");
const routing=u.parse(refs.o30_routing),flags=u.b64decode(routing.base64);
ok(flags.length===246905&&u.sha(flags)===routing.sha256,"O30 route bytes");
const late=u.parse(refs.narrow_late);eq(Object.keys(late.entries),["14"],"narrow finite entry");
const nestedIndex=u.parse(refs.nested_index),nested=u.parse(refs.nested_policies);
ok(nested.index===4022&&nestedIndex.entries.length===1,"nested entry");
const nr=nestedIndex.entries[0];u.checked(u.bytes(refs.nested_policies),nr);ok(nr.remaining===2&&nr.offset===0,"nested pin");
eq(encoded(late),refs.narrow_late,"Python-compatible whole accepted narrow file");
eq(encoded(nested),refs.nested_policies,"Python-compatible whole accepted nested file");
const entryRaw=encoded(late.entries["14"]),entryPin=u.rawMeta(u.bytes(entryRaw));
eq(entryPin,{bytes:6534,sha256:"23de743cd8b81715483a0cf35e1ee000dd241a07c5164c715de185ad226afad1"},"Correct Python-sorted narrow90/14 row pin");
function finite(row,pin){
  const counts={nodes:0,callbacks:0,pure:0,OWIN:0},paths=[];
  function walk(node,prefix,replies,ranks){
    eq(Object.keys(node).sort(),["book","o","unknown","x"],"node keys");eq(node.unknown,[],"closed finite book");
    const x=node.x,o=node.o;ok(x.length===o.length&&!x.some(p=>o.includes(p))&&!won(x)&&!won(o),"finite state");
    const legal=free(x,o);eq(Object.keys(node.book).map(Number).sort((a,b)=>a-b),legal,"all finite callbacks");
    counts.nodes++;let height=1;
    for(const xp of legal){
      const pair=node.book[String(xp)];ok(Array.isArray(pair)&&pair.length===2,"edge pair");
      const[q,child]=pair,xx=add(x,xp);ok(!won(xx)&&Number.isInteger(q)&&free(xx,o).includes(q),"ordinary finite timing");
      const oo=add(o,q);counts.callbacks++;
      if(child==="OWIN"){ok(won(oo),"actual finite OWIN");counts.OWIN++;paths.push({xs:[...prefix,xp],qs:[...replies,q],terminal:"OWIN"});}
      else if(Array.isArray(child)){ok(child.length===2&&Number.isInteger(child[0])&&child[0]>=0&&child[0]<3&&Array.isArray(child[1])&&child[1].length===5&&child[1].every(m=>Number.isInteger(m)&&m>=0&&m<2**25)&&!won(oo),"pure finite leaf");counts.pure++;paths.push({xs:[...prefix,xp],qs:[...replies,q],terminal:"CONTINUE"});}
      else{eq(child.x,xx,"child X");eq(child.o,oo,"child O");height=Math.max(height,1+walk(child,[...prefix,xp],[...replies,q],ranks));}
    }return height;
  }
  const height=walk(row.node,[],[],[]);
  return {summary:{height,entry_pin:pin,...counts},paths};
}
const nf=finite(late.entries["14"],entryPin),of=finite(nested,u.pin(nr));
eq(nf.summary,{height:1,entry_pin:entryPin,nodes:1,callbacks:111,pure:111,OWIN:0},"narrow finite census");
eq(of.summary,{height:2,entry_pin:u.pin(nr),nodes:2,callbacks:220,pure:109,OWIN:110},"nested finite census");
function route(v,xp){
 const x5=add(X4,v),o5=add(O4,v===30?90:30),x6=add(x5,xp);
 if(xp===91)return {role:v===30?"exceptional3":"exceptional4",index:0,actual:20,canonical:20,x6,o6:add(o5,20)};
 const role=v===30?"narrow90":"o30",index=v===30?narrowVars.indexOf(xp):colex(x6,[0,1,120],globals),canonical=v===30?90:30;
 if(v===90)eq(rootMap.get(index),x6,"accepted O30 exact root");else ok(index>=0,"narrow root");
 eq(add(o5,91),add(CB,canonical),"actual/canonical postboard equality");
 ok(o5.includes(canonical)&&!x6.includes(91),"occupied provider reply is hidden");
 return {role,index,actual:91,canonical,x6,o6:add(o5,91)};
}
function next(v,xp,p){
 const r=route(v,xp),xx=add(r.x6,p);
 if(r.role==="o30"){const i=colex(xx,X4,broadVars),role=routing.role_names[flags[i]-1];ok(["direct","narrow"].includes(role),"reached O30 role");return {role,index:i,native:role==="narrow"?4022:i};}
 if(r.role==="narrow90"){const i=colex(xx,add(X4,30),narrowVars);return {role:i===14?"narrow90_finite":"narrow90_direct",index:i,native:i};}
 const variables=free(r.x6,r.o6),i=variables.indexOf(p);
 return {role:r.role+(r.role==="exceptional4"&&p===93?"_counter":"_direct"),index:r.role==="exceptional4"&&p===93?null:i,native:i};
}
const first=[],second=[],starts=[],roleCounts={},nextCounts={},nestedCounts={},finiteRoutes=[],unique=new Set();
const inc=(m,k)=>m[k]=(m[k]||0)+1;
for(const v of selected){
 const x5=add(X4,v),o5=add(O4,v===30?90:30);ok(!won(x5)&&!won(O4)&&!won(o5)&&holes(x5,o5).length===0,"start timing");starts.push([v,x5,v===30?90:30]);
 const legal=free(x5,o5);ok(legal.length===115,"X6 domain");
 for(const xp of legal){
  const r=route(v,xp);ok(!won(r.x6)&&!won(r.o6)&&holes(r.x6,r.o6).length===0,"first timing");
  first.push([v,xp,r.index,r.role,r.actual,113,maximum[r.role],semantics[r.role],r.canonical]);unique.add(r.x6.join(",")+"/"+r.o6.join(","));inc(roleCounts,r.role);
  const legal7=free(r.x6,r.o6);ok(legal7.length===113,"X7 domain");
  for(const p of legal7){ok(!won(add(r.x6,p)),"X7 before O");const t=next(v,xp,p);
   second.push([v,xp,r.index,p,r.role,t.role,t.index]);inc(nextCounts,t.role);inc(nestedCounts,r.role+"/"+t.role);
   if(t.role==="narrow90_finite"||t.role==="narrow")finiteRoutes.push({H5_move:v,X6_move:xp,H6_index:r.index,X7_move:p,role:r.role,H7_role:t.role,child_H7_index:t.index,native_child_index:t.native});
  }
 }
}
ok(first.length===230&&second.length===25990&&unique.size===230,"full pair domain");
eq(roleCounts,{narrow90:114,exceptional3:1,o30:114,exceptional4:1},"role counts");
eq(nextCounts,{narrow90_direct:12880,narrow90_finite:2,exceptional3_direct:113,direct:12880,narrow:2,exceptional4_direct:112,exceptional4_counter:1},"next counts");
const census=u.parse(refs.census);ok(census.rows.length===230,"peer control domain");
for(let i=0;i<first.length;i++){const f=first[i],r=census.rows[i];eq([r.H5,r.X6,r.provider_index,r.provider_role,r.actual_O6,r.outer_remaining,r.provider_initial_remaining,r.provider_reply],[f[0],f[1],f[2],f[3],f[4],f[5],f[6],f[8]],"independent census row");}
const frame={base_x:X4,before_o4:O4,selected_X5:selected,selected_O5:[90,30],selected_H5_roots:2,legal_X6_interfaces:230,local_H5_only:true,rank_semantics:"actual_free_cells",max_start_remaining:115,retimed_provider_starts:228,exceptional_provider_starts:2,retimed_actual_O6:91,exceptional_actual_O6:20};
const sha=value=>u.sha(u.bytes(encoded(value)));
const geometry={format:"H5-30-90-PAIR2-GEOMETRY-V1",frame,lines:109,all_start_boards_and_O5_legal:true,all_legal_X6_nonwinning:true,all_child_O6_legal:true,all_legal_X7_nonwinning:true,H5_starts:2,X6_interfaces:230,distinct_H6_children:unique.size,child_roles:roleCounts,geometric_X7_interfaces:second.length,next_roles:nextCounts,next_roles_by_H6_role:nestedCounts,all_reached_O30_H7_assigned:true,rank_semantics:"actual_free_cells",max_start_remaining:115,rank_after_first_O6:113,child_rank_semantics:semantics,child_max_remaining:maximum,start_rows:starts,first_interfaces:first,first_interface_sha256:sha(first),second_interface_sha256:sha(second),finite_route_instances:finiteRoutes,finite_entries:{"narrow90/14":nf.summary,"o30/narrow/4022":of.summary},retimed_provider_starts:228,exceptional_provider_starts:2,canonical_reply_not_exposed:true,actual_and_canonical_child_boards_equal:true,child_source_validity_replayed:false};
let rows=[];
function push(v,xp,prefix,scenario,opts={}){
 const r=route(v,xp),t=next(v,xp,prefix[1]);
 const row={id:0,H5_move:v,X6_move:xp,role:r.role,first_child_index:r.index,H7_role:t.role,child_H7_index:t.index,native_child_index:t.native,scenario,prefix_X_moves:prefix,expected_prefix_O_replies:opts.qs||[],expected_child_rank_path:opts.ranks||[],expected_child_kinds:opts.kinds||[],finite_entry_pin:opts.pin||null,expected_terminal_on_prefix:opts.terminal||null,minimum_X_callbacks:prefix.length,maximum_X_callbacks:58,rule:"prefix_then_smallest_legal_X_then_actual_ordinary_terminal"};
 rows.push(row);
}
for(const f of first){const r=route(f[0],f[1]),p=free(r.x6,r.o6)[0];push(f[0],f[1],[f[1],p],"first_branch");}
for(const r of finiteRoutes){
 const fin=r.role==="narrow90"?nf:of,root=r.role==="narrow90"?late.entries["14"]:nested;
 const paths=fin.paths.filter(p=>p.terminal==="CONTINUE").sort((a,b)=>{for(let i=0;i<Math.min(a.xs.length,b.xs.length);i++)if(a.xs[i]!==b.xs[i])return a.xs[i]-b.xs[i];return a.xs.length-b.xs.length;});
 const targets=[["finite_lowest",paths[0]],["finite_highest",paths[paths.length-1]]];
 const win=fin.paths.find(p=>p.terminal==="OWIN");if(win)targets.push(["finite_OWIN",win]);
 for(const[name,p]of targets){
  const rs=[maximum[r.role],...p.qs.map((_,i)=>fin.summary.height-i-1)];rs.splice(1,0,fin.summary.height);
  if(p.terminal==="OWIN")rs[rs.length-1]=0;
  push(r.H5_move,r.X6_move,[r.X6_move,r.X7_move,...p.xs],name,{qs:[91,root.reply,...p.qs],ranks:rs,pin:fin.summary.entry_pin,terminal:p.terminal});
 }
}
const fourth=route(90,91);const pendingX=add(fourth.x6,93),pendingO=add(fourth.o6,32);
ok(holes(pendingO,pendingX).length===1&&holes(pendingO,pendingX)[0]===34,"actual fourth threat");
for(const xp of free(pendingX,pendingO)){
 const forced=xp===34,q=forced?41:34,xx=add(pendingX,xp),oo=add(pendingO,q);
 ok(!won(xx)&&!pendingO.includes(q)&&!xx.includes(q)&&won(oo)===!forced,"fourth actual terminal");
 push(90,91,[91,93,xp],forced?"exceptional_forced":"exceptional_OWIN",{qs:[20,32,q],ranks:[113,111,forced?109:0],kinds:["start","pending",forced?"single":"OWIN"],terminal:forced?"CONTINUE":"OWIN"});
}
rows.sort((a,b)=>a.H5_move-b.H5_move||a.X6_move-b.X6_move||a.scenario.localeCompare(b.scenario)||JSON.stringify(a.prefix_X_moves).localeCompare(JSON.stringify(b.prefix_X_moves)));
rows.forEach((r,i)=>r.id=i);
const batches=[];
for(const v of selected){const group=rows.filter(r=>r.H5_move===v);for(let i=0;i<group.length;i+=20){const part=group.slice(i,i+20),number=batches.length;batches.push({H5_move:v,number,phase:"fixtures"+String(number).padStart(3,"0"),row_ids:part.map(r=>r.id),ordinary_fixture_count:part.length,fixed_OWIN:part.filter(r=>r.expected_terminal_on_prefix==="OWIN").length});}}
const scenarios={};for(const r of rows)inc(scenarios,r.scenario);
ok(rows.length===351&&batches.length===18,"fixture counts");eq(scenarios,{first_branch:230,finite_lowest:4,finite_highest:4,finite_OWIN:2,exceptional_OWIN:110,exceptional_forced:1},"scenario counts");
const fixture={format:"H5-30-90-PAIR2-FIXTURE-PLAN-V1",frame,ordinary_fixture_count:rows.length,fixture_batches:batches,rows,scenario_counts:scenarios,first_branch_fixture_count:230,finite_fixture_count:10,exceptional_counter_fixture_count:111,fixed_OWIN_on_prefix:112,DRAW_eligible:239,pure_certificates_replayed:false,all_first_X6_branches_covered:true,all_fourth_counter_X8_prefixes_covered:true};
const scope=u.parse(refs.fourth_authority).scope;eq(scope.roots[0].x6,fourth.x6,"fourth authority root");eq(scope.roots[0].after_o6,fourth.o6,"fourth authority O6");
return {geometry,fixture_plan:fixture,first,second,finite_route_instances:finiteRoutes,derived:true,source_execution_claimed:false,ordinary_source_accepted:false};
}