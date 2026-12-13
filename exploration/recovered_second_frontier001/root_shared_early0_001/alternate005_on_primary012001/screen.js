function screenAlternate005On012Residual(u,refs){
"use strict";const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),pin={primary:{bytes:301923,sha256:"5970afbaba218a598b0dfd7e4e560b8390b8d9137b1c2b24cf5303338cf8ddb8"},alternate:{bytes:55797,sha256:"e20bf81243155b48f88f4d7432ac7b9a6e7ed97f4a27afe2846cda35222cf277"},targets:{bytes:81393,sha256:"d4a9a83e53ca81d75deeb2288d0e398bc355ec216af1f2d3e507009906cb45e6"},prior:{bytes:326676,sha256:"302ce65fa1a086ef5f1f70711aa0f75d7a31cffdbca6ec8ffc3eec2c3a18855f"}};
for(const[k,p]of Object.entries(pin))u.checked(u.bytes(refs[k]),p,512*1024);
const P=u.parse(refs.primary),A=u.parse(refs.alternate),T=u.parse(refs.targets),R=u.parse(refs.prior),ALL=Array.from({length:125},(_,i)=>i),B=[0,1,32,60,120],O=[4,30,31,33,34,62,91],PB=[0,1,34,60,120],PO=[4,30,31,32,33,62,91],BASE=[0,1,60,120],BEFORE=[4,30,31,33,62,91],V=ALL.filter(p=>!B.includes(p)&&!O.includes(p)),HV=ALL.filter(p=>!BASE.includes(p)&&!BEFORE.includes(p)),xyz=p=>[p/25|0,(p/5|0)%5,p%5],xy=p=>25*((p/5|0)%5)+5*(p/25|0)+p%5,sort=a=>a.slice().sort((a,b)=>a-b),C2=n=>n*(n-1)/2,C3=n=>n*(n-1)*(n-2)/6,bit=(b,i)=>!!(b[i>>>3]&(1<<(i&7)));
eq(P.frame.base_x,PB,"Exact primary X8");eq(P.frame.before_o,PO,"Exact primary O7");eq(A.frame.base_x,B,"Exact alternate X8");eq(A.frame.before_o,O,"Exact alternate O7");eq(P.frame.variables,V,"Common variables");eq(A.frame.variables,V,"Same actual variable triples");eq(T.frame,P.frame,"Selected primary frame");
ok(P.candidate_only&&P.complete_source===false&&A.candidate_only&&A.complete_source===false&&A.supports.length===210&&T.target_count===60395,"Candidate-only sources");
const unknown=u.b64decode(P.unknown_bitset.base64),target=u.b64decode(T.target_mask.base64),oldChoice=u.b64decode(R.alternate_choice_mask.base64),oldRemaining=u.b64decode(R.remaining_primary_unknown_mask.base64);
u.checked(unknown,{bytes:29267,sha256:"f32ba3160615e498cb669eda1a6971fc801de70c1dc096711e121569c88ba751"},29267);u.checked(target,T.target_mask,29267);u.checked(oldChoice,R.alternate_choice_mask,29267);u.checked(oldRemaining,R.remaining_primary_unknown_mask,29267);
ok(P.unknown_bitset.set_bits===10793&&P.candidate_covered_targets===49602&&R.alternate_matching_covered===13131&&R.donor_XY_closure_rows===210,"Prior candidate census");
eq({bytes:R.input_pins.alternate.bytes,sha256:R.input_pins.alternate.sha256},pin.alternate,"Exact prior alternate pool");
const lines=[];for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const x=xyz(a),d=xyz(b).map((v,k)=>(v-x[k])/4);if(d.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(x[0]+k*d[0])+5*(x[1]+k*d[1])+x[2]+k*d[2]));}ok(lines.length===109,"109 lines");
const lineKeys=new Set(lines.map(l=>l.join(",")));for(const l of lines)ok(lineKeys.has(sort(l.map(xy)).join(",")),"XY preserves lines");eq(sort(B.map(xy)),B,"XY fixed X");eq(sort(O.map(xy)),O,"XY fixed O");
function prepared(row,swap){
 const[o,a,ms]=row;ok(o.length===8&&new Set(o).size===8&&a>=0&&a<3&&Number.isInteger(a)&&ms.length===5&&ms.every(v=>Number.isInteger(v)&&v>=0&&v<33554432),"Flat shape");eq(o,sort(o),"Sorted O");
 const axis=swap?[1,0,2][a]:a,masks=[0,0,0,0,0],H=new Uint8Array(125),of=new Uint8Array(125);
 for(const p of ALL){const x=xyz(p),r=x.filter((_,k)=>k!==a);if(ms[x[a]]&(1<<(5*r[0]+r[1]))){const q=swap?xy(p):p,y=xyz(q),rr=y.filter((_,k)=>k!==axis);H[q]=1;masks[y[axis]]|=1<<(5*rr[0]+rr[1]);}}
 const oo=sort(swap?o.map(xy):o);for(const p of oo)of[p]=1;
 ok(O.every(p=>of[p])&&B.every(p=>!of[p]&&!H[p])&&oo.every(p=>!H[p]),"Exact alternate occupied cells");
 const crossing=[];for(let i=0;i<109;i++){const l=lines[i];if(l.some(p=>of[p])||l.every(p=>xyz(p)[axis]===xyz(l[0])[axis]))continue;crossing.push({id:i,cells:l.filter(p=>!H[p]&&!of[p])});}
 return{row:[oo,axis,masks],H,of,crossing};
}
const rows=A.supports.map(r=>prepared(r,false)),rowKeys=new Set(rows.map(r=>u.encoded(r.row)));ok(rowKeys.size===210,"210 distinct rows");for(const r of A.supports)ok(rowKeys.has(u.encoded(prepared(r,true).row)),"No additional XY donor");
const owner=new Int16Array(125),visited=new Uint32Array(125),sizes=new Uint8Array(109),order=new Uint16Array(218);let stamp=0;
function match(edges,x){
 owner.fill(-1);let slots=0,max=0;for(let e=0;e<edges.length;e++){let n=0;for(const p of edges[e].cells)if(!x[p])n++;if(n<2)return null;sizes[e]=n;max=Math.max(max,n);}
 for(let n=2;n<=max;n++)for(let e=0;e<edges.length;e++)if(sizes[e]===n){order[slots++]=2*e;order[slots++]=2*e+1;}
 function augment(slot){for(const p of edges[slot>>1].cells)if(!x[p]&&visited[p]!==stamp&&owner[p]===-1){visited[p]=stamp;owner[p]=slot;return true;}for(const p of edges[slot>>1].cells){if(x[p]||visited[p]===stamp)continue;visited[p]=stamp;if(augment(owner[p])){owner[p]=slot;return true;}}return false;}
 for(let j=0;j<slots;j++){stamp=(stamp+1)>>>0;if(!stamp){visited.fill(0);stamp=1;}if(!augment(order[j]))return null;}
 const assigned=new Int16Array(slots);assigned.fill(-1);for(let p=0;p<125;p++)if(owner[p]>=0){ok(assigned[owner[p]]<0,"One cell per slot");assigned[owner[p]]=p;}
 const witness=[],used=new Set();for(let e=0;e<edges.length;e++){const a=assigned[2*e],b=assigned[2*e+1];ok(a>=0&&b>=0&&a!==b&&!x[a]&&!x[b]&&edges[e].cells.includes(a)&&edges[e].cells.includes(b)&&!used.has(a)&&!used.has(b),"Actual disjoint pair witness");used.add(a);used.add(b);witness.push([edges[e].id,a,b]);}return witness;
}
const max=(x,o)=>Math.max(...lines.filter(l=>!l.some(p=>o.includes(p))).map(l=>l.filter(p=>x.includes(p)).length)),x=new Uint8Array(125);for(const p of B)x[p]=1;
let targets=0,queries=0,occupancy=0,priorSubset=0;const hits=[],unsafe=[],hist={},mapping=[];
for(let c=2;c<113;c++)for(let b=1;b<c;b++)for(let a=0;a<b;a++){
 const i=a+C2(b)+C3(c);ok(!bit(target,i)||!bit(oldChoice,i),"Current target excludes known alternate switches");
 if(!bit(unknown,i))continue;targets++;ok(bit(target,i)&&bit(oldRemaining,i),"Current unknown remains in prior alternate residual");priorSubset++;
 const extra=[V[a],V[b],V[c]],x7=sort([...BASE,...extra]),ax=sort([...B,...extra]),ranks=extra.map(p=>HV.indexOf(p)),j=ranks[0]+C2(ranks[1])+C3(ranks[2]);ok(max(x7,BEFORE)<=3,"Actual H7 counter safety");const m=max(ax,O);ok(m<5,"Forced alternate X8 has not won");hist[m]=(hist[m]||0)+1;
 if(m===4){const holes=sort([...new Set(lines.filter(l=>!l.some(p=>O.includes(p))&&l.filter(p=>ax.includes(p)).length===4).flatMap(l=>l.filter(p=>!ax.includes(p))))]);unsafe.push({primary_index:i,H7_index:j,extra,alternate_holes:holes});}
 mapping.push([i,j,...extra]);for(const p of extra)x[p]=1;
 let token=0;for(let k=0;k<rows.length;k++){const row=rows[k];if(extra.some(p=>row.H[p]||row.of[p])){occupancy++;continue;}queries++;const witness=match(row.crossing,x);if(witness){token=k+1;hits.push({primary_index:i,H7_index:j,alternate_index:i,donor_row:token,witness});break;}}
 for(const p of extra)x[p]=0;
}
ok(targets===10793&&priorSubset===10793,"Exact residual count");
return{format:"ALTERNATE005-ON-PRIMARY012-RESIDUAL-SCREEN-V1",candidate_only:true,complete_source:false,input_pins:pin,primary_unknowns:targets,existing_alternate_rows:rows.length,XY_closed_rows:rowKeys.size,prior_alternate_switches:13131,current_targets_exclude_prior_switches:true,current_unknown_subset_prior_remaining:priorSubset,alternate_live_max_histogram:hist,alternate_current_fours:unsafe,matching_queries:queries,occupied_proposal_rejections:occupancy,candidate_covered_by_existing_alternate:hits.length,unknown_after_existing_alternate:targets-hits.length,selected_matching_witnesses_checked:hits.length,hits,mapping:{format:"PRIMARY_H8_INDEX-PARENT_H7_INDEX-THREE_VARIABLE_CELLS-V1",count:mapping.length,...u.rawMeta(u.bytes(u.encoded(mapping)))},local_games_replayed:false,source_validity_adopted:false,ordinary_opening_complete:false,concrete_Lean_instance:false,new_original_job_log_retrievals:0};
}