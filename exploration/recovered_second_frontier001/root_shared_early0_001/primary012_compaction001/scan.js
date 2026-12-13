function createPrimary012Compactor(u,poolText,targetText,proposedRows){
"use strict";const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),POOL={bytes:301923,sha256:"5970afbaba218a598b0dfd7e4e560b8390b8d9137b1c2b24cf5303338cf8ddb8"},TARGET={bytes:81393,sha256:"d4a9a83e53ca81d75deeb2288d0e398bc355ec216af1f2d3e507009906cb45e6"};
u.checked(u.bytes(poolText),POOL,512*1024);u.checked(u.bytes(targetText),TARGET,128*1024);
const source=u.parse(poolText),target=u.parse(targetText),B=[0,1,34,60,120],O=[4,30,31,32,33,62,91],Q=Array.from({length:125},(_,i)=>i),V=Q.filter(p=>!B.includes(p)&&!O.includes(p)),c2=n=>n*(n-1)/2,c3=n=>n*(n-1)*(n-2)/6;
eq(source.frame,target.frame,"Shared frame");eq(source.frame.base_x,B,"Actual X base");eq(source.frame.before_o,O,"Actual O7");eq(source.frame.variables,V,"113 variables");
ok(source.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&source.candidate_only===true&&source.complete_source===false&&source.supports.length===3540,"Exact012 candidate pool");
ok(target.target_count===60395&&target.coverage_validity_inherited===false&&source.target_count===60395,"Selected scope");eq(source.target_selection,target.selection,"Mask contract");
const mask=u.b64decode(target.target_mask.base64),unknown=u.b64decode(source.unknown_bitset.base64);
u.checked(mask,{bytes:29267,sha256:"474acb343879fb95b700883328a5263c6fc3f1c1b9ac088fdfeca8ceeb5aa829"},29267);u.checked(unknown,source.unknown_bitset,29267);
ok(unknown.length===29267&&source.unknown_bitset.set_bits===10793&&source.candidate_covered_targets===49602,"Original census");
const selected=i=>!!(mask[i>>>3]&(1<<(i&7))),wasUnknown=i=>!!(unknown[i>>>3]&(1<<(i&7))),xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5,sort=a=>a.slice().sort((a,b)=>a-b),lines=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const x=xyz(a),y=xyz(z),d=y.map((v,j)=>v-x[j]);if(d.some(v=>v%4))continue;const step=d.map(v=>v/4);if(step.some(v=>Math.abs(v)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(x[0]+k*step[0])+5*(x[1]+k*step[1])+x[2]+k*step[2]));}
ok(lines.length===109&&V.length===113&&c3(113)===234136,"Independent geometry");
const keys=new Set(lines.map(l=>l.join(",")));for(const l of lines)ok(keys.has(sort(l.map(xy)).join(",")),"XY line isometry");
eq(sort(B.map(xy)),B,"XY X base");eq(sort(O.map(xy)),O,"XY O base");
const live=lines.filter(l=>!l.some(p=>O.includes(p)));ok(Math.max(...live.map(l=>l.filter(p=>B.includes(p)).length))===1,"All raw boards nonwinning");
const targets=[],originalUnknownIndices=[];
for(let k=2;k<113;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){const index=i+c2(j)+c3(k);if(wasUnknown(index)){ok(selected(index),"Unknown only selected");originalUnknownIndices.push(index);}if(selected(index))targets.push([index,V[i],V[j],V[k]]);}
ok(targets.length===60395&&originalUnknownIndices.length===10793,"Exact geometry counts");

function transformed(row,swap){
 const [oo,axis,masks]=row;ok(Array.isArray(oo)&&oo.length===8&&new Set(oo).size===8&&oo.every(p=>Number.isInteger(p)&&p>=0&&p<125),"Eight actual O cells");
 ok(Number.isInteger(axis)&&axis>=0&&axis<=2&&Array.isArray(masks)&&masks.length===5&&masks.every(h=>Number.isInteger(h)&&h>=0&&h<33554432),"Flat masks");
 const ax=swap?(axis===0?1:axis===1?0:2):axis,H=new Uint8Array(125),ms=[0,0,0,0,0];
 for(let p=0;p<125;p++){const a=xyz(p),rest=[0,1,2].filter(i=>i!==axis);if(masks[a[axis]]&(1<<(5*a[rest[0]]+a[rest[1]]))){const q=swap?xy(p):p,b=xyz(q),r=[0,1,2].filter(i=>i!==ax);H[q]=1;ms[b[ax]]|=1<<(5*b[r[0]]+b[r[1]]);}}
 const o=sort(swap?oo.map(xy):oo),of=new Uint8Array(125);for(const p of o){ok(!H[p],"O outside local support");of[p]=1;}
 const crossing=[];
 for(let i=0;i<lines.length;i++){const l=lines[i];if(l.some(p=>of[p])||l.every(p=>xyz(p)[ax]===xyz(l[0])[ax]))continue;crossing.push({id:i,cells:l.filter(p=>!H[p]&&!of[p])});}
 return {row:[o,ax,ms],H,of,crossing};
}
const owner=new Int16Array(125),visit=new Uint32Array(125),sizes=new Uint8Array(109),order=new Uint16Array(218);let stamp=0,queries=0;
function match(edges,x,extra){
 owner.fill(-1);let slots=0,max=0;
 for(let e=0;e<edges.length;e++){let n=0;for(const p of edges[e].cells)if(!x[p]&&p!==extra)n++;if(n<2)return null;sizes[e]=n;max=Math.max(max,n);}
 for(let n=2;n<=max;n++)for(let e=0;e<edges.length;e++)if(sizes[e]===n){order[slots++]=2*e;order[slots++]=2*e+1;}
 function augment(slot){
  const edge=edges[Math.floor(slot/2)].cells;
  for(const p of edge)if(!x[p]&&p!==extra&&visit[p]!==stamp&&owner[p]===-1){visit[p]=stamp;owner[p]=slot;return true;}
  for(const p of edge){if(x[p]||p===extra||visit[p]===stamp)continue;visit[p]=stamp;if(augment(owner[p])){owner[p]=slot;return true;}}
  return false;
 }
 for(let s=0;s<slots;s++){stamp=(stamp+1)>>>0;if(!stamp){visit.fill(0);stamp=1;}if(!augment(order[s]))return null;}
 const assigned=new Int16Array(slots);assigned.fill(-1);for(let p=0;p<125;p++)if(owner[p]>=0){ok(assigned[owner[p]]===-1,"Unique matching slot");assigned[owner[p]]=p;}
 const result=edges.map((e,i)=>[e.id,assigned[2*i],assigned[2*i+1]]),used=new Set();
 for(const[id,a,b]of result){ok(a>=0&&b>=0&&a!==b&&lines[id].includes(a)&&lines[id].includes(b)&&!x[a]&&!x[b]&&a!==extra&&b!==extra&&!used.has(a)&&!used.has(b),"Fresh actual matching witness");used.add(a);used.add(b);}
 return result;
}

const inputRows=proposedRows===undefined?source.supports:proposedRows;
ok(Array.isArray(inputRows)&&inputRows.length>0&&inputRows.length<=8192,"Bounded compact proposal pool");
const rows=inputRows.map(r=>{const t=transformed(r,false);eq(r,t.row,"Canonical row");ok(O.every(p=>t.of[p])&&B.every(p=>!t.of[p]&&!t.H[p]),"Exact frame occupancy");return t;});
ok(new Set(rows.map(r=>u.encoded(r.row))).size===rows.length,"Unique rows");
function scan(start,end,onlyOriginalUnknown){
 ok(Number.isInteger(start)&&Number.isInteger(end)&&start>=0&&end>=start&&end<=targets.length,"Bounded target slice");
 const tokens=[],indices=[],used=new Set(),x=new Uint8Array(125);for(const p of B)x[p]=1;
 let occupancy=0,covered=0,mismatches=0;const beforeQueries=queries;
 for(let at=start;at<end;at++){
  const[index,a,b,c]=targets[at];if(onlyOriginalUnknown&&!wasUnknown(index))continue;
  x[a]=x[b]=x[c]=1;let token=0;
  for(let k=0;k<rows.length;k++){
   const row=rows[k];if(row.H[a]||row.H[b]||row.H[c]||row.of[a]||row.of[b]||row.of[c]){occupancy++;continue;}
   queries++;const witness=match(row.crossing,x,-1);
   if(witness){token=k+1;covered++;used.add(k);break;}
  }
  x[a]=x[b]=x[c]=0;if(Boolean(token)===wasUnknown(index))mismatches++;
  indices.push(index);tokens.push(token);
 }
 const raw=new Uint8Array(tokens.length*4),view=new DataView(raw.buffer);tokens.forEach((t,i)=>view.setUint32(i*4,t,true));
 return{start,end,only_original_unknown:!!onlyOriginalUnknown,indices,tokens_base64:u.b64encode(raw),tokens_pin:u.rawMeta(raw),covered,unknown:tokens.length-covered,coverage_mismatches:mismatches,matching_queries:queries-beforeQueries,occupancy_rejections:occupancy,used_rows:[...used].sort((a,b)=>a-b),selected_witnesses_freshly_checked:covered};
}
return{scan,swapped:row=>transformed(row,true).row,target_indices:targets.map(t=>t[0]),original_unknown_indices:originalUnknownIndices,source,frame:source.frame,pool_pin:POOL,target_pin:TARGET,target_mask_pin:u.rawMeta(mask),original_unknown_pin:u.rawMeta(unknown),row_count:rows.length};
}
