'use strict';
const geometry=require('./last4_h7_geometry.js');
function build(){
 const h=geometry.geometry(),geom=geometry.verify(),all=[];
 const C2=n=>n*(n-1)/2,C3=n=>n*(n-1)*(n-2)/6;
 for(const f of geom.frames){
  const O=new Set(f.before_o6),B=new Set(f.base_x),rank=new Map(f.variables.map((p,i)=>[p,i])),bounds=new Map(f.reply_capacity_bounds.map(r=>[r.reply,r.bounds]));
  const oldAll=[];
  for(let j=1;j<f.variables.length;j++)for(let i=0;i<j;i++)oldAll.push({index:i+C2(j),pair:[f.variables[i],f.variables[j]],x6:[...B,f.variables[i],f.variables[j]].sort((a,b)=>a-b)});
  const oldSelected=new Map();
  for(let i=0;i<12;i++){const r=oldAll[Math.floor(i*(oldAll.length-1)/11)];oldSelected.set(r.index,r);}
  for(const pair of [[24,100],[2,12],[31,121],[63,123]]){const r=oldAll.find(r=>r.pair.join(',')===pair.join(','));if(!r)throw Error('old pilot pair');oldSelected.set(r.index,r);}
  const prev=[...oldSelected.values()].sort((a,b)=>a.index-b.index);
  const quiet=[],seen=new Set(),choices=[2,12,31,121,24,100,57,78,120,124,8,16,55,95];
  for(let t=0;t<12;t++){
   const row=prev[Math.floor(t*(prev.length-1)/11)];
   for(const p of [...choices,...f.variables]){
    if(row.x6.includes(p)||O.has(p))continue;
    const x=[...row.x6,p].sort((a,b)=>a-b),s=h.cls(new Set(x),O);
    if(s.win||s.holes.length||s.forkAt.length)continue;
    const [i,j,k]=x.filter(p=>!B.has(p)).map(p=>rank.get(p)).sort((a,b)=>a-b),index=i+C2(j)+C3(k);
    if(seen.has(index))continue;
    seen.add(index);quiet.push({index,x7:x,kind:'quiet',holes:[],predecessor_h6_index:row.index});break;
   }
  }
  if(quiet.length!==12)throw Error('quiet count');
  const forced=new Map(),sorted=[...f.tactical].sort((a,b)=>Math.min(...bounds.get(b.holes[0]))-Math.min(...bounds.get(a.holes[0]))||a.index-b.index);
  for(const r of sorted){if([...forced.values()].some(t=>t.holes[0]===r.holes[0]))continue;forced.set(r.index,r);if(forced.size===3)break;}
  for(let t=0;forced.size<8&&t<20;t++){const r=f.tactical[Math.floor(t*(f.tactical.length-1)/7)%f.tactical.length];forced.set(r.index,r);}
  if(forced.size!==8)throw Error('forced count');
  const ranks=[91,124,120,31,24,100,12,2,8,16,78,52,26,61,121];
  const selected=[...forced.values(),...quiet].sort((a,b)=>a.index-b.index);
  for(const row of selected){
   const X=new Set(row.x7),replies=row.kind==='four'?row.holes:h.minus(h.board,X,O).sort((a,b)=>{
    const sa=h.cls(X,h.U(O,[a])),sb=h.cls(X,h.U(O,[b]));
    return sa.triples-sb.triples||Math.min(...bounds.get(a))-Math.min(...bounds.get(b))||
     (ranks.indexOf(a)<0?1000:ranks.indexOf(a))-(ranks.indexOf(b)<0?1000:ranks.indexOf(b))||a-b;
   }).slice(0,3);
   const p={id:f.ghost+':'+row.index,ghost:f.ghost,index:row.index,x7:row.x7,before_o6:f.before_o6,
    kind:row.kind,forced_reply:row.kind==='four'?row.holes[0]:null,
    predecessor_h6_index:row.predecessor_h6_index??null,
    replies:replies.map(q=>({reply:q,elementary_bounds:bounds.get(q),axes:[0,1,2].filter(a=>bounds.get(q)[a]<=111).sort((a,b)=>bounds.get(q)[a]-bounds.get(q)[b]||a-b)}))};
   if(p.replies.some(r=>r.axes.length===0))throw Error('no capacity-compatible axis');
   all.push(p);
  }
 }
 return{format:'LAST4-BODY-COUNTER-H7-PILOT-V1',candidate_only:true,complete_source:false,source_round:7,
 source_contract:'A legal actual O7 and a flat pure certificate for the exact X7/O7. Never an ordinary OWIN shortcut.',
 full_domain_per_ghost:246905,ordered_h6_x7_bindings_per_ghost:740715,
 sampling:{per_ghost:20,quiet:12,current_four:8,quiet_method:'Extend twelve of the earlier bounded-H6-pilot boards by one legal quiet X mark.',forced_method:'Three distinct forced holes with the largest elementary lower bound, then spread across colex order.'},
 cases:all.sort((a,b)=>a.index-b.index||a.ghost-b.ghost),
 max_native_queries:88,budget:{seconds:170,per_query_seconds:1.5,local_calls:200000,options:384,growth:4,packing_nodes:300000,mask_cap:150000,rss_MiB:240,address_MiB:512},
 acceptance:'Fresh public literal local-game recurrence and crossing matching on every actual positive; resume replays every retained positive. A bounded miss stays UNKNOWN.',
 unproved:'No completion of either 246905-position H7 source, any6555-position H6 source, the third root, or earlier opening is claimed.'};
}
module.exports={build};
if(require.main===module)process.stdout.write(JSON.stringify(build(),null,2)+'\n');
