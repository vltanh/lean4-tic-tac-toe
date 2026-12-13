function force90ProposalScreen(bookText,helpers,options){
 "use strict";
 options=options||{};
 const ok=(v,m)=>{if(!v)throw Error("force90 proposal: "+m);};
 const {sha,bytes,encoded,b64encode}=helpers;
 const BOOK={bytes:56213,sha256:"eddc0afc4020ac16223d7679a8b74ef1cab0807bd42761d70340f8a52f095a2c"};
 ok(bytes(bookText).length===BOOK.bytes&&sha(bytes(bookText))===BOOK.sha256,"source book pin");
 const book=JSON.parse(bookText),BASE=[0,1,60,120],BEFORE=[4,31,33,62,90,91];
 ok(book.format==="B30-EARLY0-H7-FRAME-SOURCE-V1","book format");
 ok(JSON.stringify(book.frame.base_x)===JSON.stringify([0,1,30,60,120])&&JSON.stringify(book.frame.before_o)===JSON.stringify(BEFORE),"book frame");
 ok(book.supports.length===788,"source rows");
 const lines=[],lineSet=new Set();
 for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
  if((dx||dy||dz)!==1)continue;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
   if(x+4*dx<0||x+4*dx>4||y+4*dy<0||y+4*dy>4||z+4*dz<0||z+4*dz>4)continue;
   const line=Array.from({length:5},(_,i)=>25*(x+i*dx)+5*(y+i*dy)+z+i*dz).sort((a,b)=>a-b);
   const key=line.join(",");ok(!lineSet.has(key),"duplicate line");lineSet.add(key);lines.push(line);
  }
 }
 ok(lines.length===109,"line count");
 const coords=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5];
 const swap=p=>{const a=coords(p);return 25*a[1]+5*a[0]+a[2];};
 for(const line of lines)ok(lineSet.has(line.map(swap).sort((a,b)=>a-b).join(",")),"XY line preservation");
 const occupiedBase=new Uint8Array(125),beforeFlag=new Uint8Array(125);
 BASE.forEach(p=>occupiedBase[p]=1);BEFORE.forEach(p=>beforeFlag[p]=1);
 const variables=Array.from({length:125},(_,i)=>i).filter(p=>!occupiedBase[p]&&!beforeFlag[p]);
 const choose2=n=>n*(n-1)/2,choose3=n=>n*(n-1)*(n-2)/6,total=choose3(variables.length);
 ok(variables.length===115&&total===246905,"domain");
 const rows=[],origins=[],seenRows=new Set();
 function add(row,sourceIndex,xy){
  const oo=row[0],axis=row[1],masks=row[2];
  ok(Array.isArray(oo)&&oo.length===7&&new Set(oo).size===7&&oo.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&BEFORE.every(p=>oo.includes(p)),"row O");
  ok(Number.isInteger(axis)&&axis>=0&&axis<=2&&Array.isArray(masks)&&masks.length===5&&masks.every(n=>Number.isInteger(n)&&n>=0&&n<(1<<25)),"row certificate");
  const finalO=xy?oo.map(swap).sort((a,b)=>a-b):oo.slice(),axis2=xy?(axis===0?1:axis===1?0:2):axis;
  const hflag=new Uint8Array(125),newMasks=[0,0,0,0,0];
  for(let p=0;p<125;p++){
   const a=coords(p);let local=0;for(let j=0;j<3;j++)if(j!==axis)local=5*local+a[j];
   if(masks[a[axis]]&(1<<local)){
    const q=xy?swap(p):p,b=coords(q);let k=0;for(let j=0;j<3;j++)if(j!==axis2)k=5*k+b[j];
    hflag[q]=1;newMasks[b[axis2]]|=1<<k;
   }
  }
  const value=[finalO,axis2,newMasks],key=JSON.stringify(value);if(seenRows.has(key))return;seenRows.add(key);
  const finalFlag=new Uint8Array(125);for(const p of finalO){ok(!occupiedBase[p]&&!hflag[p],"O/base/local disjoint");finalFlag[p]=1;}
  for(const p of BASE)ok(!hflag[p],"fixed X/local disjoint");
  const reply=finalO.filter(p=>!beforeFlag[p]);ok(reply.length===1,"reply");
  const blocked=new Uint8Array(125);for(let p=0;p<125;p++)blocked[p]=hflag[p]|finalFlag[p];
  const crossing=[];
  for(const line of lines){
   if(line.some(p=>finalFlag[p]))continue;
   if(line.every(p=>coords(p)[axis2]===coords(line[0])[axis2]))continue;
   const edge=line.filter(p=>!occupiedBase[p]&&!hflag[p]&&!finalFlag[p]);
   crossing.push(edge);
  }
  rows.push({value,blocked,reply:reply[0],crossing});origins.push({source_row:sourceIndex,xy_swap:xy});
 }
 for(let i=0;i<book.supports.length;i++)add(book.supports[i],i,false);
 for(let i=0;i<book.supports.length;i++)add(book.supports[i],i,true);
 const owner=new Int16Array(125),visited=new Uint32Array(125),sizes=new Uint8Array(109),order=new Uint16Array(218);
 let stamp=0;
 function matching(edges,a,b,c){
  owner.fill(-1);
  let slots=0,maxSize=0;
  for(let e=0;e<edges.length;e++){
   let count=0;for(const p of edges[e])if(p!==a&&p!==b&&p!==c)count++;
   if(count<2)return false;sizes[e]=count;if(count>maxSize)maxSize=count;
  }
  for(let size=2;size<=maxSize;size++)for(let e=0;e<edges.length;e++)if(sizes[e]===size){order[slots++]=2*e;order[slots++]=2*e+1;}
  ok(slots===2*edges.length,"slot order");
  function augment(slot){
   const edge=edges[Math.floor(slot/2)];
   for(const p of edge)if(p!==a&&p!==b&&p!==c&&visited[p]!==stamp&&owner[p]===-1){visited[p]=stamp;owner[p]=slot;return true;}
   for(const p of edge){
    if(p===a||p===b||p===c||visited[p]===stamp)continue;
    visited[p]=stamp;
    if(augment(owner[p])){owner[p]=slot;return true;}
   }
   return false;
  }
  for(let i=0;i<slots;i++){stamp=(stamp+1)>>>0;if(stamp===0){visited.fill(0);stamp=1;}if(!augment(order[i]))return false;}
  return true;
 }
 if(options.regression){
  let compared=0;
  const edges=Array.from({length:64},(_,mask)=>Array.from({length:6},(_,i)=>i).filter(p=>mask&(1<<p)));
  const pop=n=>{let c=0;while(n){n&=n-1;c++;}return c;};
  for(let a=0;a<64;a++)for(let b=0;b<64;b++)for(let c=0;c<64;c++){
   const masks=[a,b,c];let hall=true;
   for(let subset=1;subset<8;subset++){let union=0;for(let k=0;k<3;k++)if(subset&(1<<k))union|=masks[k];if(pop(union)<2*pop(subset)){hall=false;break;}}
   ok(matching([edges[a],edges[b],edges[c]],-1,-1,-1)===hall,"independent exhaustive Hall regression");compared++;
  }
  return {format:"FORCE90-PROPOSAL-MATCHING-REGRESSION-V1",compared,three_edges_six_cells_all_graphs:true,source_book:BOOK,local_games_replayed:false,source_complete:false};
 }
 const tokens=new Uint32Array(total),counts={quiet:0,win:0,four:0,fork:0},missing=[],used=new Set(),coveredByKind={quiet:0,win:0,four:0,fork:0};
 const xflag=new Uint8Array(125);for(const p of BASE)xflag[p]=1;
 const live=lines.filter(line=>!line.some(p=>beforeFlag[p]));
 let checks=0,skipped=0,covered=0,at=0;
 const begun=Date.now();
 for(let k=2;k<variables.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){
  const index=i+choose2(j)+choose3(k);ok(index===at++,"colex");
  const a=variables[i],b=variables[j],c=variables[k];xflag[a]=xflag[b]=xflag[c]=1;
  let kind="quiet",hole=-1;const tails=[];
  for(const line of live){let n=0;for(const p of line)n+=xflag[p];if(n===5){kind="win";break;}if(n===4){kind="four";const h=line.find(p=>!xflag[p]);ok(hole===-1||hole===h,"multiple fours");hole=h;}else if(n===3)tails.push(line.filter(p=>!xflag[p]));}
  if(kind==="quiet")for(let s=0;s<tails.length;s++)for(let t=0;t<s;t++)if((tails[s][0]!==tails[t][0]||tails[s][1]!==tails[t][1])&&tails[s].some(p=>tails[t].includes(p)))kind="fork";
  counts[kind]++;
  if(kind!=="win")for(let r=0;r<rows.length;r++){
   const row=rows[r];if(row.blocked[a]||row.blocked[b]||row.blocked[c]||(hole!==-1&&row.reply!==hole)){skipped++;continue;}
   checks++;if(matching(row.crossing,a,b,c)){tokens[index]=r+1;used.add(r);covered++;coveredByKind[kind]++;break;}
  }
  if(!tokens[index]&&kind!=="win")missing.push({index,extra:[a,b,c],kind,hole:hole<0?null:hole});
  xflag[a]=xflag[b]=xflag[c]=0;
  if(options.progress&&at%25000===0)options.progress({checked:at,total,covered,matching_queries:checks,seconds:(Date.now()-begun)/1000});
 }
 ok(at===total&&counts.quiet===246849&&counts.win===0&&counts.four===56&&counts.fork===0,"independent exact geometry");
 const selector=new Uint8Array(4*total),view=new DataView(selector.buffer);for(let i=0;i<total;i++)view.setUint32(4*i,tokens[i],true);
 const candidate={format:"FORCE90-RELAXED-X30-CANDIDATE-V1",candidate_only:true,complete_source:false,base_x:BASE,before_o6:BEFORE,raw_positions:total,supports:rows.map(r=>r.value),origins};
 const candidateText=encoded(candidate);
 const report={format:"FORCE90-RELAXED-X30-PROPOSAL-SCREEN-V1",candidate_only:true,complete_source:false,ordinary_opening_complete:false,source_book:BOOK,domain:{base_x:BASE,before_o6:BEFORE,variables,degree:3,raw_positions:total,counts},candidate:{bytes:bytes(candidateText).length,sha256:sha(bytes(candidateText))},selector:{bytes:selector.length,sha256:sha(selector)},support_rows:rows.length,used_supports:used.size,covered_positions:covered,covered_by_kind:coveredByKind,missing_positions:missing.length,actual_crossing_matching_queries:checks,occupancy_or_forced_rejections:skipped,fresh_local_games:false,fresh_public_runtime:false,seconds:(Date.now()-begun)/1000,missing};
 return {candidateText,selectorBase64:b64encode(selector),report};
}