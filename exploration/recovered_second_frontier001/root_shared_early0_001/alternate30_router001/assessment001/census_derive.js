function alternate30RouterCensus(){
 const B=Array.from({length:125},(_,i)=>i),base3=[0,1,120],base4=[0,1,60,120],O5=[4,31,33,62,91],O30=[...O5,30],O90=[...O5,90];
 const lines=[];
 for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const x=[Math.floor(a/25),Math.floor(a/5)%5,a%5],y=[Math.floor(b/25),Math.floor(b/5)%5,b%5],v=y.map((p,i)=>p-x[i]);if(v.some(p=>p%4))continue;const d=v.map(p=>p/4);if(d.some(p=>p<-1||p>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(x[0]+k*d[0])+5*(x[1]+k*d[1])+x[2]+k*d[2]));}
 if(lines.length!==109)throw Error("geometry");
 const live=o=>{const s=new Set(o);return lines.filter(e=>!e.some(p=>s.has(p)));},h6live=live(O5),newlive=live(O30),oldlive=live(O90),live32=live([...O30,32]),live34=live([...O30,34]);
 function info(mark,ls){
  let maximum=0;const holes=[],tails=[];let win=false;
  for(const e of ls){let n=0;for(const p of e)n+=mark[p];maximum=Math.max(maximum,n);if(n===5)win=true;else if(n===4)holes.push(e.find(p=>!mark[p]));else if(n===3)tails.push(e.filter(p=>!mark[p]));}
  let fork=false;for(let i=0;i<tails.length&&!fork;i++)for(let j=0;j<i;j++)if(tails[i][0]!==tails[j][0]||tails[i][1]!==tails[j][1])if(tails[i].some(p=>tails[j].includes(p))){fork=true;break;}
  return {kind:win?"win":holes.length?"four":fork?"fork":"quiet",holes:[...new Set(holes)].sort((a,b)=>a-b),maximum};
 }
 const choose=(n,k)=>{let r=1;for(let j=1;j<=k;j++)r=r*(n-j+1)/j;return Math.round(r);};
 const incr=(map,key)=>map[key]=(map[key]||0)+1;
 const raw6=B.filter(p=>!base3.includes(p)&&!O5.includes(p)),mark=new Uint8Array(125);for(const p of base3)mark[p]=1;
 const h6={raw:0,Xwins:0,old:{main60:0,force90:0,force30:0,retiming:0},new:{main60:0,broad30:0,narrow90:0,retiming:0},transitions:{},new30_holes:{},retiming:[],narrow90:[]};
 for(let k=2;k<raw6.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){
  const extra=[raw6[i],raw6[j],raw6[k]];for(const p of extra)mark[p]=1;h6.raw++;const q=info(mark,h6live),x=[...base3,...extra].sort((a,b)=>a-b);
  if(q.kind==="win")h6.Xwins++;
  else{
   let old,newer;
   if(!mark[60]&&q.holes.every(p=>p===60)){old=newer="main60";}
   else if(!mark[60]){old=newer="retiming";h6.retiming.push({x,holes:q.holes});}
   else{
    old=mark[90]?"force30":"force90";
    if(!mark[30]){newer="broad30";if(!q.holes.every(p=>p===30))throw Error("unsafe O30");incr(h6.new30_holes,q.holes.join(",")||"none");}
    else{newer="narrow90";if(mark[90]||q.holes.join(",")!=="90")throw Error("narrow");h6.narrow90.push(x);}
   }
   h6.old[old]++;h6.new[newer]++;incr(h6.transitions,old+"->"+newer);
  }
  for(const p of extra)mark[p]=0;
 }
 const variables=B.filter(p=>!base4.includes(p)&&!O30.includes(p));
 const h7={raw:0,statuses:{},by_endpoints:{},owns90:0,owns90_statuses:{},both_free:0,safe_counter:0,exact_safe_counter:0,unsafe:[],forced32_extra:[],counter32:{raw_statuses:{},safe_statuses:{},safe_four:[],safe_owns90:0},counter34:{raw_statuses:{},safe_statuses:{},safe_four:[],safe_owns90:0},safe_orientation_pairs:{},endpoints:[],collisions:[]};
 mark.fill(0);for(const p of base4)mark[p]=1;
 for(let k=2;k<variables.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){
  const extra=[variables[i],variables[j],variables[k]];for(const p of extra)mark[p]=1;
  const index=i+choose(j,2)+choose(k,3),x=[...base4,...extra].sort((a,b)=>a-b),q=info(mark,newlive);h7.raw++;incr(h7.statuses,q.kind);
  const endpoints=Number(!!mark[32])+Number(!!mark[34]),label=endpoints===0?"both_free":endpoints===1?"one_owned":"both_owned";
  if(!h7.by_endpoints[label])h7.by_endpoints[label]={count:0,statuses:{},owns90:0};const group=h7.by_endpoints[label];group.count++;incr(group.statuses,q.kind);group.owns90+=mark[90];
  if(mark[90]){h7.owns90++;incr(h7.owns90_statuses,q.kind);}
  if(!endpoints){
   h7.both_free++;const safe=q.kind!=="win"&&q.holes.length===0,exact=q.kind!=="win"&&q.holes.every(p=>p===32);
   if(safe)h7.safe_counter++;else h7.unsafe.push({index,x,kind:q.kind,holes:q.holes});
   if(exact)h7.exact_safe_counter++;if(exact&&!safe)h7.forced32_extra.push({index,x,holes:q.holes});
   mark[34]=1;const r32=info(mark,live32);mark[34]=0;
   mark[32]=1;const r34=info(mark,live34);mark[32]=0;
   for(const [name,r] of [["counter32",r32],["counter34",r34]]){
    const group=h7[name];incr(group.raw_statuses,r.kind);
    if(safe){incr(group.safe_statuses,r.kind);group.safe_owns90+=mark[90];if(r.kind==="four")group.safe_four.push({index,parent_x7:x,x8:[...x,name==="counter32"?34:32].sort((a,b)=>a-b),holes:r.holes});}
   }
   if(safe)incr(h7.safe_orientation_pairs,r32.kind+"/"+r34.kind);
  }else if(q.kind!=="quiet"){
   (endpoints===1?h7.endpoints:h7.collisions).push({index,x,kind:q.kind,holes:q.holes});
  }
  for(const p of extra)mark[p]=0;
 }
 const oldvars=B.filter(p=>!base4.includes(p)&&!O90.includes(p)),old={raw:0,statuses:{},with30:{},without30:{},four_without30:[]};
 mark.fill(0);for(const p of base4)mark[p]=1;
 for(let k=2;k<oldvars.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){
  const extra=[oldvars[i],oldvars[j],oldvars[k]];for(const p of extra)mark[p]=1;
  const q=info(mark,oldlive);old.raw++;incr(old.statuses,q.kind);incr(mark[30]?old.with30:old.without30,q.kind);
  if(q.kind==="four"&&!mark[30])old.four_without30.push({index:i+choose(j,2)+choose(k,3),x:[...base4,...extra].sort((a,b)=>a-b),holes:q.holes});
  for(const p of extra)mark[p]=0;
 }
 if(h6.raw!==260130||h6.Xwins!==1||h7.raw!==246905||h7.both_free!==234136||old.raw!==246905)throw Error("counts");
 return {format:"ALTERNATE-O6-30-ROUTER-CENSUS-V1",candidate_only:true,certification_claim:false,base_x3:base3,before_o5:O5,h6,new_H7:{base:base4,before:O30,variables,...h7},old_force90_H7:old,
 candidate_H8:{base:[0,1,34,60,120],before:[4,30,31,32,33,62,91],degree:3,variables:B.filter(p=>![0,1,34,60,120,4,30,31,32,33,62,91].includes(p)),raw:234136},
 arithmetic:{safe_counter_X8_interfaces:h7.safe_counter*111,immediate_ordinary_O8_wins:h7.safe_counter*110,forced_X8_continuations:h7.safe_counter,narrow_H6_roots:114,narrow_H7_boards:6441,narrow_H6_X7_interfaces:12882,old_new_X7_mark_set_overlap:choose(114,3),exact_board_overlap_between_O6_routes:0},
 notes:["The old large force90 route is replaced on6441 H6 roots; its114 owns30 roots keep mandatory O6=90 and have an existing published narrow source.",
 "A new broad O6=30 H7 source must still defend endpoint-owned and collision boards plus unsafe counter parents; no validity is supplied by this census.",
 "The pending6441-board force30 free-O7 source is the owns90 subset and can be reused at its exact H7 entry after acceptance."],
 whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}
alternate30RouterCensus
