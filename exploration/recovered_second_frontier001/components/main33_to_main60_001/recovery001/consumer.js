// Read-only lossless recovery of MAIN33_TO_MAIN60 stdout exports.
// Original evidence is authenticated before semantic candidate acceptance.
// No native certificate replay, file writes, network access or ref changes.
(function makeCrossConsumer(codec, gitSha1) {
"use strict";
const BEGIN="MAIN33_TO_MAIN60_BEGIN ",CHUNK="MAIN33_TO_MAIN60_CHUNK ",END="MAIN33_TO_MAIN60_END ";
const PREFIX="exploration/recovered_second_frontier001/components/main33_to_main60_001";
const FRAME="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31";
const AUTH={bytes:76214,sha256:"fe5fad94d965f7b64f72f4726eb9fc629c7ba14ca2edba54f7bad8806c80bb71",blob:"faa5d6c2b386164e29ba89f07e06ed62e7f95175"};
const WORKFLOW={bytes:7220,sha256:"4867f4ba260e5a0abd70571a09c3a44ae796c33ecd278ac3b1e94d1c36076f27",blob:"130b4b676ebadb73e3e7f3700f651fb8633fcdba",path:".github/workflows/main33_to_main60_actual001.yml"};
const RUN={run:49030925396,attempt:1,head:"8bb8611d737c700c3b1903548b25931dcf643272",job:150814454231};
const LIMITS={rss_kib:245760,rebuild_seconds:600,proposal_seconds:170,donor_proposals_per_pass:128,actual_targets_per_donor:4,passes:3,native_queries:0,child_timeout_seconds:900,run_budget_seconds:3900,preflight_timeout_seconds:600};
const SELECTOR={bytes:28640980,sha256:"45eaddffe5f281850cb8fe118337ce05a5dd2aaa6447d2b5a376931cee62e79d"};
const RETAINED={bytes:3266233,sha256:"aeb28b65d0a2aa0f46a8da6b11d1e69781486e2ddaabbc98491abb5c2b880628"};
const FLAGS={bytes:7160245,sha256:"1fb670d62cdf6d7c043e8c466bd3c16fa062f0db29fb47b3652871670d33fb58"};
const ABC="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
const BASE=[0,1,120],BEFORE=[4,31,33,60,62,91],SOURCE_BASE=[1,33,93],SOURCE_BEFORE=[0,4,31,62,63,124];
const VARIABLES=Array.from({length:125},(_,i)=>i).filter(i=>!BASE.includes(i)&&!BEFORE.includes(i));
function git(raw){return gitSha1.gitBlob(typeof raw==="string"?codec.utf8Bytes(raw):raw);}

function must(ok,why){if(!ok)throw Error(why);}
function integer(x,lo=0,hi=Number.MAX_SAFE_INTEGER){return Number.isSafeInteger(x)&&x>=lo&&x<=hi;}
function object(x){return x!==null&&typeof x==="object"&&!Array.isArray(x);}
function canonical(x){if(Array.isArray(x))return x.map(canonical);if(object(x)){const o={};for(const k of Object.keys(x).sort())Object.defineProperty(o,k,{value:canonical(x[k]),enumerable:true});return o;}return x;}
function same(a,b){return JSON.stringify(canonical(a))===JSON.stringify(canonical(b));}
function pyencode(x){return JSON.stringify(canonical(x)).replace(/[\u007f-\uffff]/g,c=>"\\u"+c.charCodeAt(0).toString(16).padStart(4,"0"))+"\n";}
function meta(bytes){return {bytes:bytes.length,sha256:codec.sha256Bytes(bytes)};}
function textMeta(s){return meta(codec.utf8Bytes(s));}
function pin(p){must(object(p)&&integer(p.bytes)&&typeof p.sha256==="string"&&/^[a-f0-9]{64}$/.test(p.sha256),"pin shape");return {bytes:p.bytes,sha256:p.sha256};}
function keys(o,want,label){must(object(o)&&same(Object.keys(o).sort(),want.slice().sort()),label+" keys");}
function utf8(b) {
 let out="";
 for(let i=0;i<b.length;){
  const c=b[i++];let n,cp,min;
  if(c<128){out+=String.fromCharCode(c);continue;}
  if(c>=194&&c<=223){n=1;cp=c&31;min=128;}
  else if(c>=224&&c<=239){n=2;cp=c&15;min=2048;}
  else if(c>=240&&c<=244){n=3;cp=c&7;min=65536;}
  else throw Error("invalid UTF8 lead");
  must(i+n<=b.length,"partial UTF8");
  while(n--){const z=b[i++];must((z&192)===128,"UTF8 continuation");cp=cp*64+(z&63);}
  must(cp>=min&&cp<=1114111&&!(cp>=55296&&cp<=57343),"invalid UTF8 scalar");
  out+=cp<65536?String.fromCharCode(cp):String.fromCharCode(55296+((cp-65536)>>10),56320+((cp-65536)&1023));
 }
 return out;
}
function b64encode(bytes) {
 let s="";
 for(let i=0;i<bytes.length;i+=3){const a=bytes[i],b=bytes[i+1],c=bytes[i+2];s+=ABC[a>>2]+ABC[((a&3)<<4)|((b||0)>>4)]+(i+1<bytes.length?ABC[((b&15)<<2)|((c||0)>>6)]:"=")+(i+2<bytes.length?ABC[c&63]:"=");}
 return s;
}
function b64decode(s,max) {
 must(typeof s==="string"&&s.length%4===0&&s.length<=4*Math.ceil(max/3),"base64 size");
 const shapePad=s.endsWith("==")?2:s.endsWith("=")?1:0;let shapeOK=true;
 for(let i=0;i<s.length;i++){const c=s.charCodeAt(i);if(i<s.length-shapePad){if(!((c>=65&&c<=90)||(c>=97&&c<=122)||(c>=48&&c<=57)||c===43||c===47))shapeOK=false;}else if(c!==61)shapeOK=false;}
 must(shapeOK,"base64 shape");
 const pad=s.endsWith("==")?2:s.endsWith("=")?1:0,out=new Uint8Array(s.length/4*3-pad);
 let j=0;
 for(let i=0;i<s.length;i+=4){const a=ABC.indexOf(s[i]),b=ABC.indexOf(s[i+1]),c=s[i+2]==="="?0:ABC.indexOf(s[i+2]),d=s[i+3]==="="?0:ABC.indexOf(s[i+3]);
  const v=(a<<18)|(b<<12)|(c<<6)|d;if(j<out.length)out[j++]=(v>>16)&255;if(j<out.length)out[j++]=(v>>8)&255;if(j<out.length)out[j++]=v&255;
 }
 must(b64encode(out)===s&&out.length<=max,"noncanonical base64");
 return out;
}
function strictJson(s) {
 must(typeof s==="string","JSON text");
 let p=0;
 const ws=()=>{while(p<s.length&&/[\t\n\r ]/.test(s[p]))p++;};
 function str(){must(s[p]==='"',"string start");const start=p++;while(p<s.length){const c=s[p++];if(c==='"')return JSON.parse(s.slice(start,p));if(c==="\\"){must(p<s.length,"escape EOF");p++;}else must(c.charCodeAt(0)>=32,"control string");}throw Error("string EOF");}
 function value(depth){must(depth<=64,"JSON depth");ws();const c=s[p];
  if(c==='"')return str();
  if(c==="{"){p++;ws();const out=Object.create(null),seen=new Set();if(s[p]==="}"){p++;return out;}while(true){ws();const k=str();must(!seen.has(k),"duplicate JSON key");seen.add(k);ws();must(s[p++]===":","object colon");out[k]=value(depth+1);ws();const q=s[p++];if(q==="}")return out;must(q===",","object delimiter");}}
  if(c==="["){p++;ws();const out=[];if(s[p]==="]"){p++;return out;}while(true){out.push(value(depth+1));ws();const q=s[p++];if(q==="]")return out;must(q===",","array delimiter");}}
  for(const [lit,v] of [["true",true],["false",false],["null",null]])if(s.slice(p,p+lit.length)===lit){p+=lit.length;return v;}
  const m=/^-?(?:0|[1-9]\d*)(?:\.\d+)?(?:[eE][+-]?\d+)?/.exec(s.slice(p));must(m,"JSON value");p+=m[0].length;const v=Number(m[0]);must(Number.isFinite(v),"nonfinite JSON");return v;
 }
 const out=value(0);ws();must(p===s.length,"JSON trailing bytes");return out;
}
function choose(n,k){if(n<k)return 0;let c=1;for(let i=1;i<=k;i++)c=c*(n-k+i)/i;return c;}
function decodeIndex(i){must(integer(i,0,7160244),"colex range");let rest=i,max=115,positions=[];for(let k=4;k>=1;k--){while(choose(max,k)>rest)max--;positions.push(max);rest-=choose(max,k);max--;}must(rest===0,"colex residual");return BASE.concat(positions.reverse().map(p=>VARIABLES[p])).sort((a,b)=>a-b);}
const FRAME_OBJECT={base_x:BASE,before_o6:BEFORE,variables:VARIABLES,degree:4,raw_positions:7160245,nonwinning_positions:7160234,quiet_positions:7154957,single_four_positions:5223,X_win_positions:11,quiet_fork_positions:54};
must(textMeta(pyencode(FRAME_OBJECT)).sha256===FRAME,"independent frame digest");
const LINES=(()=>{
 const result=[],seen=new Set();
 for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
  const delta=[dx,dy,dz];if(!delta.some(Boolean)||delta.find(x=>x!==0)<0)continue;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
   const start=[x,y,z],end=start.map((v,j)=>v+4*delta[j]);if(end.some(v=>v<0||v>4))continue;
   const line=Array.from({length:5},(_,t)=>25*(x+t*dx)+5*(y+t*dy)+z+t*dz).sort((a,b)=>a-b);
   const k=line.join(",");if(!seen.has(k)){seen.add(k);result.push(line);}
  }
 }
 must(result.length===109,"109 independent lines");return result;
})();
function tactics(x){const X=new Set(x),O=new Set(BEFORE),holes=new Set();let won=false;for(const line of LINES){if(line.some(q=>O.has(q)))continue;const n=line.filter(q=>X.has(q)).length;if(n===5)won=true;else if(n===4)for(const q of line)if(!X.has(q))holes.add(q);}return {won,holes:[...holes].sort((a,b)=>a-b)};}
function rowWitness(item) {
 must(item.candidate_only===true&&item.public_checked===true&&item.frame_sha256===FRAME,"positive boundary");
 const x=decodeIndex(item.witness);must(same(x,item.witness_x),"positive colex");
 const row=item.row;must(Array.isArray(row)&&row.length===3&&Array.isArray(row[0])&&row[0].length===7,"row shape");
 must(row[0].every(q=>integer(q,0,124))&&same([...new Set(row[0])].sort((a,b)=>a-b),row[0]),"row O set");
 must(integer(row[1],0,2)&&Array.isArray(row[2])&&row[2].length===5&&row[2].every(m=>integer(m,0,33554431)),"row certificate shape");
 must(BEFORE.every(q=>row[0].includes(q))&&!row[0].some(q=>x.includes(q)),"actual positive board");
 const extra=row[0].filter(q=>!BEFORE.includes(q));must(extra.length===1,"positive reply");const q=extra[0],t=tactics(x);
 must(!t.won&&t.holes.length<=1&&(!t.holes.length||t.holes[0]===q),"mandatory positive reply");
 return {index:item.witness,reply:q,allocation:JSON.stringify(row),forced:t.holes.length===1};
}

const RANK=new Map(VARIABLES.map((p,i)=>[p,i]));
const LIVE=LINES.filter(e=>e.every(p=>!BEFORE.includes(p)));
const memo=new Map();
function xy(p){must(integer(p,0,124),"XY cell");return 25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5;}
function indexOf(x){const q=x.filter(p=>!BASE.includes(p)).sort((a,b)=>a-b);must(q.length===4&&q.every(p=>RANK.has(p)),"colex frame");return q.reduce((n,p,k)=>n+choose(RANK.get(p),k+1),0);}
function mirrorIndex(i){return indexOf(decodeIndex(i).map(xy));}
function transpose(m){let n=0;for(let u=0;u<5;u++)for(let v=0;v<5;v++)if(m&(1<<(5*u+v)))n|=1<<(5*v+u);return n;}
function xyImage(row){return [row[0].map(xy).sort((a,b)=>a-b),[1,0,2][row[1]],row[2].map(m=>row[1]===2?transpose(m):m)];}
function classification(i){
 if(memo.has(i))return memo.get(i);
 const x=decodeIndex(i),X=new Set(x),holes=new Set(),tails=[];let won=false;
 for(const e of LIVE){const t=e.filter(p=>!X.has(p));if(!t.length)won=true;else if(t.length===1)holes.add(t[0]);else if(t.length===2)tails.push(t);}
 must(holes.size<=1||won,"multiple-hole frame");
 let kind=won?1:holes.size?2:0,allowed=null;
 if(!kind)for(let a=0;a<tails.length;a++)for(let b=0;b<a;b++){
  const u=tails[a],v=tails[b];if(same(u,v)||!u.some(p=>v.includes(p)))continue;
  kind=3;const set=new Set([...u,...v]);allowed=allowed===null?set:new Set([...allowed].filter(p=>set.has(p)));
 }
 const r={kind,holes:[...holes].sort((a,b)=>a-b),allowed:allowed===null?null:[...allowed].sort((a,b)=>a-b)};
 memo.set(i,r);return r;
}
function actualWitness(z){
 const basic=rowWitness(z),c=classification(z.witness),X=new Set(z.witness_x),O=new Set(z.row[0]);
 must(c.kind!==1&&(!c.allowed||c.allowed.includes(basic.reply)),"fork-safe actual reply");
 for(let p=0;p<125;p++){
  const x=Math.floor(p/25),y=Math.floor(p/5)%5,t=p%5;
  const slot=z.row[1]===0?25*y+5*t+x:z.row[1]===1?25*x+5*t+y:p;
  if(z.row[2][slot%5]&(1<<Math.floor(slot/5)))must(!X.has(p)&&!O.has(p),"reserved support intersects actual board");
 }
 return {...basic,kind:c.kind};
}
function scope(x,format,label){
 must(object(x)&&x.candidate_only===true&&x.complete_source===false&&(!format||x.format===format),label+" scope");
 if("source_or_opening_completion_claim" in x)must(x.source_or_opening_completion_claim===false,label+" no source claim");
}
function shapePinMap(x){must(object(x),"pin map");for(const [n,p] of Object.entries(x)){safePath(n);pin(p);}}
function safePath(name){must(typeof name==="string"&&name&&!name.startsWith("/")&&!name.includes("\\")&&!name.split("/").some(p=>!p||p==="."||p===".."),"safe path");}
function loaded(list,prepared){
 must(Array.isArray(list)&&same(list,[...new Set(list)].sort()),"loaded modules unique/sorted");
 must(list.every(n=>n.endsWith(".py")&&prepared[n]),"loaded module closure");
}
function rss(z){must(object(z)&&integer(z.current_rss_kib,0,245760),"live RSS bound");}
function stream(z){
 must(object(z)&&z.bytes===28640980&&z.chunk_tokens===16384&&z.max_buffer_bytes===65536&&z.rss_interval_tokens===1048576,"bounded selector buffer");
 must(Array.isArray(z.live_chunk_rss_samples)&&z.live_chunk_rss_samples.length===8,"full selector live RSS samples");
 z.live_chunk_rss_samples.forEach(rss);
}
function mergePins(...values){
 const r={};for(const value of values){shapePinMap(value);for(const [n,p] of Object.entries(value)){must(!r[n]||same(r[n],pin(p)),"contradictory closure "+n);r[n]=pin(p);}}return r;
}


const MOTIONS=[
 [[1,0,2,4,3],[0,1,2],4],[[1,0,2,4,3],[1,0,2],4],
 [[1,4,2,0,3],[0,1,2],3],[[1,4,2,0,3],[1,0,2],3]
];
const coords=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],cell=v=>25*v[0]+5*v[1]+v[2];
const MAPS=MOTIONS.map(([rank,axes,flips])=>Array.from({length:125},(_,p)=>{
 const v=coords(p),w=axes.map(k=>rank[v[k]]);
 return cell(w.map((x,k)=>(flips&(1<<k))?4-x:x));
}));
const INVERSES=MAPS.map(m=>Array.from({length:125},(_,p)=>m.indexOf(p)));
function axisImages(m){return [0,1,2].map(a=>{
 const v=[0,0,0];v[a]=1;const x=coords(m[0]),y=coords(m[cell(v)]),changed=[0,1,2].filter(k=>x[k]!==y[k]);
 must(changed.length===1,"axis image");return changed[0];
});}
const AXES=MAPS.map(axisImages),INV_AXES=INVERSES.map(axisImages);
const DOMAINS=[0,1,2].map(a=>Array.from({length:5},(_,plane)=>Array.from({length:25},(_,bit)=>{
 const others=[0,1,2].filter(k=>k!==a),v=[0,0,0];v[a]=plane;v[others[0]]=Math.floor(bit/5);v[others[1]]=bit%5;return cell(v);
})));
function rowShape(row,before){
 must(Array.isArray(row)&&row.length===3&&Array.isArray(row[0])&&row[0].length===7,"allocation shape");
 must(row[0].every(q=>integer(q,0,124))&&same(row[0],[...new Set(row[0])].sort((a,b)=>a-b)),"allocation O");
 must(integer(row[1],0,2)&&Array.isArray(row[2])&&row[2].length===5&&row[2].every(m=>integer(m,0,33554431)),"allocation masks");
 if(before)must(before.every(p=>row[0].includes(p)),"allocation frame");
 return row;
}
function transport(row,mapping,axes){
 rowShape(row);const a=axes[row[1]],others=[0,1,2].filter(k=>k!==a),masks=[0,0,0,0,0];
 for(let plane=0;plane<5;plane++)for(let bit=0;bit<25;bit++)if(row[2][plane]&(1<<bit)){
  const v=coords(mapping[DOMAINS[row[1]][plane][bit]]);
  masks[v[a]]|=1<<(5*v[others[0]]+v[others[1]]);
 }
 return[row[0].map(p=>mapping[p]).sort((a,b)=>a-b),a,masks];
}
function image(row,mi){must(integer(mi,0,3),"motion index");return transport(row,MAPS[mi],AXES[mi]);}
function support(row){
 rowShape(row);const result=new Set(row[0]);
 for(let plane=0;plane<5;plane++)for(let bit=0;bit<25;bit++)if(row[2][plane]&(1<<bit))result.add(DOMAINS[row[1]][plane][bit]);
 return result;
}
function geometry(g){
 const want={format:"MAIN33-TO-MAIN60-TRANSPORT-GEOMETRY-V1",candidate_only:true,complete_source:false,
  lines:109,motions:4,source_rows:26020,full_row_round_trips:104080,certificate_or_coverage_acceptance:false};
 must(same(g,want),"exact transport preflight");
 const all=new Set(LINES.map(e=>e.join(",")));
 for(const m of MAPS)must(new Set(m).size===125&&LINES.every(e=>all.has(e.map(p=>m[p]).sort((a,b)=>a-b).join(","))),"independent line automorphism");
 for(let mi=0;mi<4;mi++)for(let a=0;a<3;a++)for(let p=0;p<5;p++)for(let b=0;b<25;b++){
  const row=[SOURCE_BEFORE.concat(2).sort((x,y)=>x-y),a,[0,0,0,0,0]];row[2][p]=1<<b;
  must(same(transport(image(row,mi),INVERSES[mi],INV_AXES[mi]),row),"independent planar-slot inverse");
 }
}
function authenticateText(raw,path,spec){
 must(typeof raw==="string"&&spec.files[path],"reference path");
 const want=spec.files[path];must(same(textMeta(raw),pin(want)),"reference byte/SHA: "+path);
 if("git_blob" in want)must(git(raw)===want.git_blob,"reference Git: "+path);
 return strictJson(raw);
}
function donors(spec,refs){
 keys(refs,["catalog","screen","extraction_report","support_inputs","support_recheck","root_recovery"],"donor reference texts");
 const paths={catalog:spec.donor_catalog,screen:spec.proposal_screen,extraction_report:spec.catalog.extraction_report,
  support_inputs:spec.catalog.support_inputs,support_recheck:spec.catalog.support_recheck,root_recovery:spec.catalog.root_recovery};
 const v={};for(const[k,path]of Object.entries(paths))v[k]=authenticateText(refs[k],path,spec);
 const c=v.catalog,s=v.screen,e=v.extraction_report;
 scope(c,"MAIN33-ORDERED-ALLOCATION-CATALOG-V1","catalog");
 must(c.row_count===26020&&c.distinct_rows===26020&&same(c.base_x,SOURCE_BASE)&&same(c.before_o6,SOURCE_BEFORE),"catalog frame");
 must(c.actual_certificate_replay===false&&c.native_execution===false&&c.new_coverage_claim===false&&c.source_or_opening_completion_claim===false,"catalog proposal-only");
 must(c.frame_sha256==="cb7e2837136c4213543ac2afeae091401f7b0bf9c361538e5cd697e3a51634b9","catalog frame digest");
 must(Array.isArray(c.rows)&&c.rows.length===26020&&textMeta(pyencode(c.rows)).sha256===c.ordered_rows_sha256&&c.ordered_rows_sha256==="4039006263ed518b366c92e057832431ea3e2d926c43f72332d0d34016cf37f7","catalog ordered rows");
 must(object(c.inputs)&&Object.keys(c.inputs).length===5&&same(c.inputs,e.inputs),"five catalog inputs");
 for(const[n,p]of Object.entries(c.inputs))must(same(p,spec.files[n]),"exact original catalog input");
 scope(e,"MAIN33-ORDERED-ALLOCATION-CATALOG-EXTRACTION-V1","extraction");
 must(e.complete_catalog===true&&e.actual_certificate_replay===false&&e.native_execution===false&&e.native_queries===0&&e.new_coverage_claim===false&&same(e.source_counts,[23586,2434]),"extraction scope");
 must(same(e.catalog,spec.files[spec.donor_catalog])&&e.ordered_rows_sha256===c.ordered_rows_sha256,"extraction catalog pin");
 const values=new Uint32Array(26020*13),seen=new Set();
 for(let i=0;i<c.rows.length;i++){
  const row=rowShape(c.rows[i],SOURCE_BEFORE),key=JSON.stringify(row);
  must(!seen.has(key),"distinct catalog rows");seen.add(key);
  values.set([...row[0],row[1],...row[2]],13*i);
 }
 const row=i=>{must(integer(i,0,26019),"catalog row index");const q=Array.from(values.subarray(13*i,13*i+13));return[q.slice(0,7),q[7],q.slice(8)];};
 scope(s,"MAIN33-TO-MAIN60-SUPPORT-AVOIDANCE-CENSUS-V1","support screen");
 must(s.actual_certificate_or_native_check===false&&s.new_coverage_claim===false&&s.source_rows===26020&&s.current_targets===9085&&s.intersection_targets===7087&&s.independent_lines===109,"screen boundary");
 must(textMeta(pyencode(s.bindings)).sha256===s.bindings_sha256,"screen exact bindings hash");
 must(same(s.potential_matches,{current:{total:6310,quiet:5911,four:398,fork:1},intersection:{total:4324,quiet:3958,four:366,fork:0}}),"screen potential counts");
 must(Array.isArray(s.motions)&&s.motions.length===4,"screen four motions");
 for(let i=0;i<4;i++){const d=s.motions[i].description;must(s.motions[i].motion===i&&same(d.p,MOTIONS[i][0])&&same(d.axes,MOTIONS[i][1])&&d.flips===MOTIONS[i][2],"screen exact motion");}
 must(Array.isArray(s.useful_donors)&&s.useful_donors.length===46297,"ranked donor count");
 const pairs=s.useful_donors.slice(),unique=new Set();
 for(const z of pairs){
  must(Array.isArray(z)&&z.length===4&&integer(z[0],0,3)&&integer(z[1],0,26019)&&integer(z[2],0,124)&&integer(z[3],1,9085),"ranked donor shape");
  const [mi,ri,q]=z,k=mi+","+ri;must(!unique.has(k),"unique donor/motion");unique.add(k);
  must(!BEFORE.includes(q)&&same(row(ri)[0].map(p=>MAPS[mi][p]).sort((a,b)=>a-b),BEFORE.concat(q).sort((a,b)=>a-b)),"ranked actual final O");
 }
 pairs.sort((a,b)=>b[3]-a[3]||a[0]-b[0]||a[1]-b[1]);
 const first=[],chosen=new Set();
 for(let mi=0;mi<4;mi++)for(const z of pairs.filter(p=>p[0]===mi).slice(0,3)){first.push(z);chosen.add(z[0]+","+z[1]);}
 const ordered=first.concat(pairs.filter(p=>!chosen.has(p[0]+","+p[1]))),ranking=new Uint32Array(4*46297);
 ordered.forEach((z,i)=>ranking.set(z,4*i));
 must(same(v.support_inputs.record,spec.files[spec.proposal_screen])&&same(v.support_inputs.inputs.catalog,spec.files[spec.donor_catalog]),"support input bindings");
 must(same(v.root_recovery.files["catalog.json"],spec.files[spec.donor_catalog])&&v.root_recovery.ordered_rows_sha256===c.ordered_rows_sha256,"root catalog binding");
 const catalogAuth={format:"MAIN33-TO-MAIN60-CATALOG-AUTHENTICATION-V1",candidate_only:true,complete_source:false,rows:26020,
  original_catalog_inputs:Object.fromEntries(Object.entries(c.inputs).map(([n,p])=>[n,pin(p)])),
  files:Object.fromEntries(["catalog","extraction_report","extractor","support_report","support_generator","support_inputs","support_recheck","root_recovery"].map(k=>[spec.catalog[k],pin(spec.files[spec.catalog[k]])])),
  source_witness_validity_adopted:false,native_or_public_checks_bypassed:false,screen_is_ordering_only:true};
 return {row,ranking,catalogAuth,source_rows:26020,ranked:46297,catalog_pin:pin(spec.files[spec.donor_catalog]),screen_pin:pin(spec.files[spec.proposal_screen])};
}
function proposal(data,ordinal){
 must(integer(ordinal,0,46296),"proposal ordinal");
 const [mi,ri,q,frequency]=Array.from(data.ranking.subarray(4*ordinal,4*ordinal+4)),donor=data.row(ri),row=image(donor,mi);
 must(same(row[0],BEFORE.concat(q).sort((a,b)=>a-b))&&!row[0].some(p=>BASE.includes(p)),"actual proposal O frame");
 must(!BASE.some(p=>support(row).has(p)),"proposal support avoids fixed X");
 return {mi,ri,q,frequency,donor,row,row_hash:textMeta(pyencode(row)).sha256};
}
function candidateTargets(row,mi,targets){
 const used=support(row),q=row[0].find(p=>!BEFORE.includes(p)),baseImage=SOURCE_BASE.map(p=>MAPS[mi][p]),aligned=[],other=[];
 for(const t of targets){
  if(t.x.some(p=>used.has(p))||(t.hole!==null&&t.hole!==q))continue;
  (baseImage.every(p=>t.x.includes(p))?aligned:other).push(t.index);
 }
 const priority=[];
 for(const a of[aligned,other])if(a.length)priority.push(a[0],a[Math.floor(a.length/2)],a[a.length-1]);
 return [...new Set(priority.concat(aligned,other))];
}
function baseReport(b){
 must(object(b)&&b.input_originals===45685&&b.covered===7153147&&b.retained_originals===45490,"fresh baseline counts");
 must(same(b.selector,SELECTOR)&&same(b.retained_rows,RETAINED)&&same(b.classification,FLAGS)&&same(b.remaining_by_flag,{"0":3962,"1":11,"2":3121,"3":4}),"fresh baseline full array pins");
 stream(b.stream);
 must(b.statistics.probes===45685&&b.statistics.committed_originals===45490&&b.statistics.fresh_native_witnesses===45490&&b.statistics.fresh_public_witnesses===0,"baseline original-only counters");
}


function readJournal(raw,role,lease,format="MAIN33-TO-MAIN60"){
 must(typeof raw==="string"&&codec.utf8Bytes(raw).length<=4<<20,"journal size");
 const end=raw.endsWith("\n")?raw.length:raw.lastIndexOf("\n")+1,full=raw.slice(0,end),tail=raw.slice(end);
 const rows=[];let previous="0".repeat(64),lineBytes=0;
 if(full)for(const bare of full.slice(0,-1).split("\n")){
  const line=bare+"\n",z=strictJson(line);must(pyencode(z)===line&&codec.utf8Bytes(line).length<=65536,"canonical journal line");
  must(z.format===format+"-"+role.toUpperCase()+"-V1"&&z.candidate_only===true&&z.sequence===rows.length&&z.previous_sha256===previous&&z.lease_sha256===lease,"journal chain/lease");
  previous=textMeta(line).sha256;rows.push(z);lineBytes+=codec.utf8Bytes(line).length;
 }
 return{rows,complete_records:rows.length,complete_bytes:lineBytes,torn_final_bytes:codec.utf8Bytes(tail).length,last_record_sha256:previous,full_pin:textMeta(raw),raw};
}
function priorAccepted(spec,rawRefs){
 const roles=["authority","preparation","historical_bootstrap","seed","lease","report","manifest","remaining","latest","result","root_acceptance","positive","events","census","geometry"];
 keys(rawRefs,roles,"accepted002 references");
 const pool=spec.pool,oldPrefix="exploration/recovered_second_frontier001/adversarial/main60_xy_enrichment002",oldOut=oldPrefix+"/runs/actions-49024954626-1",refs={};
 must(pool.kind==="accepted_self_XY002"&&pool.run_root===oldOut&&pool.run===49024954626&&pool.job===150795200511&&pool.attempt===1&&pool.head==="66acf82e78fc5e21da665c7fed861545e12162fb","accepted002 context");
 for(const role of roles){
  const raw=rawRefs[role],path=pool[role],want=spec.files[path];
  must(typeof raw==="string"&&want&&same(textMeta(raw),pin(want))&&(!want.git_blob||git(raw)===want.git_blob),"accepted002 raw reference "+role);
  if(role!=="positive"&&role!=="events")refs[role]=strictJson(raw);
 }
 const a=refs.authority,p=refs.preparation,r=refs.report,s=refs.seed,l=refs.lease,c=refs.census,rem=refs.remaining;
 scope(a,"MAIN60-XY002-ENRICHMENT-AUTHORITY-V1","accepted authority");
 must(a.prefix===oldPrefix&&a.source_checkpoint==="9ecab291a6d2570f346a71c80432beb516c20c49"&&Object.keys(a.files).length===129,"accepted authority shape");
 const oldFixed=mergePins(a.files,{[pool.authority]:textMeta(rawRefs.authority)});
 must(Object.keys(oldFixed).length===130,"old130");
 for(const[n,q]of Object.entries(oldFixed))must(spec.files[n]&&same(pin(spec.files[n]),q),"unchanged prior static pin");
 scope(p,"MAIN60-XY002-PREPARATION-V1","accepted preparation");
 must(same(p.inputs,oldFixed)&&Object.keys(p.history_inputs).length===151,"old prep static/history");
 const oldBoot={[oldOut+"/historical_bootstrap/bootstrap.json"]:textMeta(rawRefs.historical_bootstrap)};
 must(same(p.history_bootstrap,oldBoot),"old bootstrap pin");
 const copies=Object.fromEntries(Object.entries(a.runtime_copies).map(([n,source])=>[oldOut+"/runtime/"+n,pin(spec.files[source])]));
 copies[oldOut+"/runtime/copied_inputs.json"]=textMeta(pyencode({format:"MAIN60-XY002-PRIVATE-COPIES-V1",candidate_only:true,complete_source:false,mapping:a.runtime_copies,source_inputs:oldFixed,old_runtime_or_lease_reused:false,Finder_is_not_instantiated:true}));
 must(Object.keys(copies).length===12&&same(p.copies,copies),"old exact private copies");
 const current=mergePins(oldFixed,p.history_inputs,oldBoot,copies,{[pool.preparation]:textMeta(rawRefs.preparation)});
 must(Object.keys(current).length===175&&same(r.inputs,current)&&same(s.inputs,current)&&same(l.inputs,current),"accepted175 closure");
 scope(s,"MAIN60-XY002-SEED-V1","accepted seed");
 must(s.original_records===43826&&s.duplicate_originals===0&&s.positive_seed.bytes===17002825&&s.ordered_authenticated_piece_concatenation===true&&s.saved_selector_or_worker_lease_seeded===false&&s.attempts_seeded===false&&s.native_queries===0,"old seed boundary");
 must(Array.isArray(s.pieces)&&s.pieces.length===14&&same(s.pieces.map(z=>z.path),a.positive_pieces)&&same(spec.positive_pieces.slice(0,14),a.positive_pieces)&&spec.positive_pieces[14]===pool.positive,"ordered old14/current15");
 const counts=[10295,1429,3413,8409,4093,423,222,1425,31,2181,361,1441,1414,8689];
 s.pieces.forEach((z,i)=>{keys(z,["path","pin","records"],"old seed piece");must(z.records===counts[i]&&same(z.pin,current[z.path]),"old seed exact piece");if(spec.files[z.path])must(same(z.pin,pin(spec.files[z.path])),"old static seed pin");else must(same(z.pin,p.history_inputs[z.path]),"old restored seed pin");});
 must(same(s.checkpoints,a.positive_checkpoints)&&same(spec.positive_checkpoints,a.positive_checkpoints),"old cumulative seed checkpoints");
 scope(r,"MAIN60-XY002-FRESH-RECONSTRUCTION-V1","accepted fresh report");
 must(r.input_originals===45685&&r.retained_originals===45490&&r.covered===7153147&&r.new_originals===1859&&r.new_candidate_positions===1998&&r.remaining_required===7087,"accepted fresh counts");
 must(same(r.remaining_by_flag,{"0":3962,"1":11,"2":3121,"3":4})&&r.initial_required_zeros===9085&&r.intersection_count===7087&&r.possible_exact_gain===1998&&r.useful_donor_count===1998&&r.resolved_donors===1998,"accepted target counts");
 for(const k of["all_new_originals_freshly_rechecked","runtime_restored","selected_donors_exhausted","symmetry_target_reached"])must(r[k]===true,"accepted "+k);
 must(r.saved_selectors_used===false&&r.source_or_opening_completion_claim===false&&r.native_queries===0&&r.rss_ceiling_kib===245760,"accepted no source claim");
 rss(r.final_rss);loaded(r.loaded_repository_files,current);
 must(r.baseline.input_originals===43826&&r.baseline.covered===7151149&&r.baseline.retained_originals===43631,"accepted older baseline");
 must(same(r.files["selector.bin"],SELECTOR)&&same(r.files["classification.bin"],FLAGS)&&same(r.files["retained.json"],RETAINED)&&same(r.files["remaining.json"],textMeta(rawRefs.remaining)),"accepted full arrays");
 keys(r.files,["selector.bin","classification.bin","retained.json","remaining.json"],"accepted file map");
 must(same(refs.manifest,{candidate_only:true,complete_source:false,files:{...r.files,"report.json":textMeta(rawRefs.report)}}),"accepted exact manifest");
 must(refs.latest.snapshot===oldOut+"/check001"&&same(refs.latest.manifest,textMeta(rawRefs.manifest)),"accepted latest pointer");
 scope(l,"MAIN60-XY002-LEASE-V1","accepted lease");
 must(same(l.seed,textMeta(rawRefs.seed))&&same(l.positive_seed,s.positive_seed)&&same(l.census,textMeta(rawRefs.census))&&same(l.geometry,textMeta(rawRefs.geometry))&&same(l.limits,a.limits)&&l.original_only_reconstruction===true&&l.saved_selectors_used===false&&l.native_queries===0,"accepted lease links");
 must(same(r.seed,textMeta(rawRefs.seed))&&same(r.lease,textMeta(rawRefs.lease))&&same(r.census,textMeta(rawRefs.census)),"accepted report links");
 scope(refs.result,"MAIN60-XY002-RUN-RESULT-V1","accepted run result");
 must(refs.result.fresh_final_reconstruction_passed===true&&refs.result.error===null&&refs.result.native_queries===0&&same(refs.result.limits,a.limits)&&refs.result.passes_requested===3&&integer(refs.result.passes_finished,1,3)&&refs.result.passes.length===refs.result.passes_finished,"accepted successful run");
 scope(c,"MAIN60-XY002-FRESH-CENSUS-V1","accepted census");
 must(c.zeros.length===9085&&c.intersection.length===7087&&c.donors.length===1998&&c.possible_exact_gain===1998,"accepted census counts");
 scope(rem,null,"accepted remaining");
 must(same(rem.indices,rem.intersection)&&same(rem.indices,c.intersection)&&same(rem.indices,[...new Set(rem.indices)].sort((a,b)=>a-b))&&rem.indices.length===7087&&same(rem.selected_donors_not_resolved,[]),"accepted exact remaining set");
 const U=new Set(rem.indices),byFlag={0:0,2:0,3:0};for(const i of U){const k=classification(i).kind;must(k!==1,"accepted no wins");byFlag[k]++;}
 must(same(byFlag,{"0":3962,"2":3121,"3":4}),"accepted independent flags");
 const positive=readJournal(rawRefs.positive,"positive",textMeta(rawRefs.lease).sha256,"MAIN60-XY002"),events=readJournal(rawRefs.events,"event",textMeta(rawRefs.lease).sha256,"MAIN60-XY002");
 must(!positive.torn_final_bytes&&!events.torn_final_bytes&&positive.rows.length===1859,"accepted complete journals");
 must(same(r.journals,{"positive.jsonl":positive.full_pin,"events.jsonl":events.full_pin}),"accepted exact journal pins");
 const starts=new Map(),done=new Map(),donors=new Map(c.donors.map(z=>[z[0],z])),accepted=new Map(),seen=new Set();let gain=0;
 for(const e of events.rows){
  const donor=donors.get(e.donor_token);must(donor&&integer(e.donor_token,1,34942)&&e.selected_gap===donor[2],"accepted event donor");
  if(e.kind==="START"){must(integer(e.phase,1,3)&&e.native_queries===0,"accepted START");starts.set(e.sequence,e);}
  else{const t=starts.get(e.start);must(e.kind==="DONE"&&t&&!done.has(e.start)&&t.donor_token===e.donor_token&&t.row_sha256===e.row_sha256&&["ACCEPTED","ZERO_GAIN"].includes(e.status),"accepted DONE");done.set(e.start,e);}
 }
 for(const z of positive.rows){
  actualWitness(z);const o=z.origin,t=starts.get(o.start);
  must(o.kind==="xy_image"&&t&&o.donor_token===t.donor_token&&o.selected_gap===donors.get(o.donor_token)[2]&&!accepted.has(o.donor_token),"accepted positive origin");
  must(integer(z.candidate_gain,1,1998)&&textMeta(pyencode(z.row)).sha256===t.row_sha256&&!seen.has(JSON.stringify(z.row)),"accepted positive row");
  if(done.has(o.start))must(done.get(o.start).status==="ACCEPTED","accepted positive completion");
  seen.add(JSON.stringify(z.row));accepted.set(o.donor_token,z);gain+=z.candidate_gain;
 }
 const resolved=new Set(accepted.keys());
 for(const[k,e]of done){if(e.status==="ACCEPTED")must(accepted.has(e.donor_token)&&accepted.get(e.donor_token).origin.start===k,"accepted positive/DONE");else must(!accepted.has(e.donor_token),"accepted zero cannot be positive");resolved.add(e.donor_token);}
 must(gain===1998&&resolved.size===1998&&[...donors.keys()].every(k=>resolved.has(k))&&r.donor_proposals_started===starts.size,"accepted exhausted donor set");
 must(r.statistics.fresh_public_witnesses===1859&&r.statistics.fresh_native_witnesses===45490&&r.statistics.committed_originals===45490,"accepted fresh checks");
 const summary={accepted_candidate_run:pool.run,accepted_candidate_job:pool.job,accepted_candidate_head:pool.head,
  fresh_report:textMeta(rawRefs.report),historical_inputs:175,input_originals:45685,retained_originals:45490,covered:7153147,remaining_required:7087,
  remaining_by_flag:{"0":3962,"1":11,"2":3121,"3":4},positive_records:1859,positive_tip:positive.last_record_sha256,events_tip:events.last_record_sha256,
  old_outputs_modified:false,historical_search_reexecuted:false,saved_selector_or_retained_arrays_loaded:false,source_or_opening_completion_claim:false};
 return{inputs:current,summary,remaining:rem,bootstrap_raw:rawRefs.historical_bootstrap,bootstrap_pin:textMeta(rawRefs.historical_bootstrap),seed:s,seed_counts:counts.concat(1859),positive_pin:positive.full_pin};
}


function validateCensus(c,prior,data){
 scope(c,"MAIN33-TO-MAIN60-FRESH-BASELINE-CENSUS-V1","current census");
 must(same(c.indices,prior.remaining.indices)&&c.indices.length===7087&&same(c.indices,[...new Set(c.indices)].sort((a,b)=>a-b)),"current exact accepted zeros");
 must(same(c.remaining_by_flag,{"0":3962,"1":11,"2":3121,"3":4})&&c.target_records===7087&&c.source_rows===26020&&c.ranked_donor_proposals===46297,"current census counts");
 must(same(c.donor_catalog,data.catalog_pin)&&same(c.proposal_screen,data.screen_pin)&&c.ordering_only===true&&c.native_queries===0&&c.source_or_opening_completion_claim===false,"current proposal-only census");
 const targets=c.indices.map(index=>{const k=classification(index);must(k.kind!==1&&k.holes.length<=1,"required target");return{index,x:decodeIndex(index),hole:k.holes.length?k.holes[0]:null};});
 return{U:new Set(c.indices),indices:c.indices,targets,counts:{0:3962,2:3121,3:4}};
}
function validateJournals(j,events,census,data){
 const starts=new Map(),done=new Map(),tries=new Map(),phaseCounts={},proposalCache=new Map(),doneRows=new Set();
 const get=ordinal=>{let p=proposalCache.get(ordinal);if(!p){p=proposal(data,ordinal);proposalCache.set(ordinal,p);}return p;};
 for(const e of events.rows){
  if(e.kind==="START"){
   keys(e,["format","candidate_only","sequence","previous_sha256","lease_sha256","kind","phase","ordinal","motion","source_row","frequency_hint","row_sha256","targets","native_queries"],"START");
   const p=get(e.ordinal);must(integer(e.phase,1,3)&&e.native_queries===0&&e.motion===p.mi&&e.source_row===p.ri&&e.frequency_hint===p.frequency&&e.row_sha256===p.row_hash,"exact ranked START");
   must(!doneRows.has(p.row_hash),"resolved row cannot restart");
   const eligible=candidateTargets(p.row,p.mi,census.targets),position=new Map(eligible.map((i,k)=>[i,k]));
   must(Array.isArray(e.targets)&&e.targets.length<=4&&new Set(e.targets).size===e.targets.length&&e.targets.every(i=>integer(i,0,7160244)&&census.U.has(i)&&position.has(i)),"eligible actual targets");
   for(let k=1;k<e.targets.length;k++)must(position.get(e.targets[k-1])<position.get(e.targets[k]),"target order with native-zero omissions");
   starts.set(e.sequence,e);tries.set(e.sequence,[]);phaseCounts[e.phase]=(phaseCounts[e.phase]||0)+1;
  }else if(e.kind==="TRY"){
   keys(e,["format","candidate_only","sequence","previous_sha256","lease_sha256","kind","start","row_sha256","target","status"],"TRY");
   const s=starts.get(e.start),ts=tries.get(e.start);
   must(s&&!done.has(e.start)&&e.row_sha256===s.row_sha256&&s.targets.includes(e.target)&&["UNKNOWN","ACCEPTED"].includes(e.status),"TRY exact START");
   must(ts.length<s.targets.length&&e.target===s.targets[ts.length]&&!ts.some(z=>z.status==="ACCEPTED"),"TRY target prefix");
   ts.push(e);
  }else{
   keys(e,["format","candidate_only","sequence","previous_sha256","lease_sha256","kind","start","row_sha256","status"],"DONE");
   const s=starts.get(e.start);must(e.kind==="DONE"&&s&&!done.has(e.start)&&e.row_sha256===s.row_sha256&&["ACCEPTED","UNKNOWN","NO_CURRENT_TARGET"].includes(e.status),"DONE exact START");
   done.set(e.start,e);doneRows.add(s.row_sha256);
  }
 }
 must(starts.size<=384&&Object.values(phaseCounts).every(n=>n<=128),"persistent donor cap");
 const accepted=new Map(),allocations=new Set(),claimed=new Set();let gains=0,forced=0,forks=0,actualForced=0,actualForks=0,lastStart=-1;
 for(const z of j.rows){
  keys(z,["format","candidate_only","sequence","previous_sha256","lease_sha256","frame_sha256","row","witness","witness_x","candidate_gain","public_checked","origin"],"positive");
  const native=actualWitness(z),o=z.origin;
  keys(o,["kind","start","motion","source_row","catalog_row_sha256","actual_target","actual_target_x","actual_target_public_checked"],"positive origin");
  const s=starts.get(o.start);must(s&&o.kind==="main33_catalog"&&o.start>lastStart&&s.targets.includes(o.actual_target),"positive actual START");lastStart=o.start;
  const p=get(s.ordinal);must(o.motion===p.mi&&o.source_row===p.ri&&same(z.row,p.row)&&o.catalog_row_sha256===textMeta(pyencode(p.donor)).sha256,"exact transformed catalog allocation");
  must(same(transport(z.row,INVERSES[p.mi],INV_AXES[p.mi]),p.donor),"positive exact inverse donor");
  must(o.actual_target_public_checked===true&&same(o.actual_target_x,decodeIndex(o.actual_target)),"actual target binding");
  const priorTrials=tries.get(o.start),actualAt=s.targets.indexOf(o.actual_target);
  must(priorTrials.length===actualAt||priorTrials.length===actualAt+1,"durable positive TRY boundary");
  must(priorTrials.slice(0,actualAt).every(t=>t.status==="UNKNOWN")&&(priorTrials.length===actualAt||priorTrials[actualAt].status==="ACCEPTED"),"positive actual target cannot have UNKNOWN TRY");
  const actual=actualWitness({candidate_only:true,public_checked:true,frame_sha256:FRAME,row:z.row,witness:o.actual_target,witness_x:o.actual_target_x});
  must(integer(z.candidate_gain,1,7087)&&s.row_sha256===textMeta(pyencode(z.row)).sha256&&!accepted.has(s.row_sha256)&&!allocations.has(native.allocation),"new positive row/gain");
  must(census.U.has(z.witness)&&census.U.has(o.actual_target)&&!claimed.has(z.witness)&&!claimed.has(o.actual_target),"new actual/native zero witnesses");
  claimed.add(z.witness);claimed.add(o.actual_target);allocations.add(native.allocation);accepted.set(s.row_sha256,z);gains+=z.candidate_gain;
  if(native.kind===2)forced++;if(native.kind===3)forks++;if(actual.kind===2)actualForced++;if(actual.kind===3)actualForks++;
 }
 const resolved=new Set(accepted.keys());let unknownDone=0,noTargetDone=0,trialCount=0;
 for(const[k,e]of done){
  const s=starts.get(k),ts=tries.get(k);
  if(e.status==="ACCEPTED"){
   must(accepted.has(s.row_sha256)&&accepted.get(s.row_sha256).origin.start===k&&ts.length>0&&ts.at(-1).status==="ACCEPTED"&&ts.at(-1).target===accepted.get(s.row_sha256).origin.actual_target,"accepted DONE/positive/TRY");
  }else{
   must(!ts.some(z=>z.status==="ACCEPTED")&&!(accepted.has(s.row_sha256)&&accepted.get(s.row_sha256).origin.start===k),"unaccepted DONE has no positive");
   if(e.status==="NO_CURRENT_TARGET"){must(s.targets.length===0&&ts.length===0,"empty-target DONE");noTargetDone++;}
   else{must(s.targets.length>0&&same(ts.map(z=>z.target),s.targets),"UNKNOWN all chosen targets");unknownDone++;}
  }
  resolved.add(s.row_sha256);
 }
 for(const[k,ts]of tries){
  trialCount+=ts.length;
  for(const e of ts)if(e.status==="ACCEPTED"){
   const z=accepted.get(starts.get(k).row_sha256);
   must(z&&z.origin.start===k&&z.origin.actual_target===e.target,"accepted TRY exact positive");
  }
 }
 for(const[hash,z]of accepted)for(const s of starts.values())if(s.sequence>z.origin.start)must(s.row_sha256!==hash,"accepted row cannot restart");
 must(j.rows.length===accepted.size&&j.rows.length<=384&&gains<=7087&&trialCount<=1536,"actual bounded totals");
 return{starts,done,tries,phaseCounts,accepted,resolved,gains,forced,forks,actualForced,actualForks,claimed,trialCount,unknownDone,noTargetDone,
  pending_starts:[...starts.keys()].filter(k=>!done.has(k)&&![...accepted.values()].some(z=>z.origin.start===k))};
}


function cleanLine(line){return line.replace(/^\uFEFF(?=\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?Z )/,"").replace(/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?Z /,"").replace(/\r$/,"");}
function headerCheck(h){
 keys(h,["format","json","gzip","members","candidate_only","complete_source"],"envelope header");
 scope(h,"MAIN33-TO-MAIN60-LOG-ENVELOPE-V1","envelope header");pin(h.json);pin(h.gzip);
 must(integer(h.members,0,100)&&integer(h.json.bytes,1,64<<20)&&integer(h.gzip.bytes,18,65<<20),"envelope bounds");
}
function scan(log){
 must(typeof log==="string"&&codec.utf8Bytes(log).length<=64<<20,"original log bound");
 const complete=[],incomplete=[],transport_bom_lines=[],lines=log.split("\n");let active=null;
 function finish(reason,line){incomplete.push({start_line:active.start,last_line:line,reason,chunks:active.chunks.length,header:active.header});active=null;}
 for(let k=0;k<lines.length;k++){
  const raw=lines[k],n=k+1;
  if(/^\uFEFF(?=\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?Z )/.test(raw))transport_bom_lines.push(n);
  const line=cleanLine(raw);
  if(line.startsWith(BEGIN)){
   if(active)finish("restarted_before_END",n);
   const h=strictJson(line.slice(BEGIN.length));headerCheck(h);active={header:h,start:n,chunks:[]};continue;
  }
  if(line.startsWith(CHUNK)){
   must(active,"orphan numbered CHUNK");
   const m=/^(0|[1-9][0-9]*) ([A-Za-z0-9+/]+={0,2})$/.exec(line.slice(CHUNK.length));
   const expected=Math.ceil(4*Math.ceil(active.header.gzip.bytes/3)/4096);
   must(m&&Number(m[1])===active.chunks.length&&active.chunks.length<expected&&m[2].length>0&&m[2].length<=4096&&m[2].length%4===0,"chunk order/shape");
   if(active.chunks.length<expected-1)must(m[2].length===4096&&!m[2].includes("="),"intermediate chunk");
   active.chunks.push(m[2]);continue;
  }
  if(line.startsWith(END)){
   must(active&&line===END+active.header.gzip.sha256,"END binding");
   must(active.chunks.length===Math.ceil(4*Math.ceil(active.header.gzip.bytes/3)/4096),"complete chunk count");
   complete.push({...active,end:n});must(complete.length<=4,"bounded complete retries");active=null;continue;
  }
  if(line.startsWith("MAIN33_TO_MAIN60_"))must(false,"malformed envelope protocol");
  if(active&&line!=="")finish("diagnostic_boundary",n);
 }
 if(active)finish("log_ended_before_END",lines.length);
 return{complete,incomplete,transport_bom_lines,original_log:textMeta(log)};
}
function allowedName(name){
 safePath(name);must(!/[\x00-\x1f\x7f]/.test(name),"member control character");
 const fixed=["preparation.json","historical100/bootstrap.json","seed.json","catalog_authentication.json","preflight.json","preflight_positive.json","census.json","run_plan.json","run_result.json","progress.json","last_pass.json","latest.json","work/inputs.json","work/positive.jsonl","work/events.jsonl"];
 must(fixed.includes(name)||/^phase00[123](?:_resume\d{3})?\/report\.json$/.test(name)||/^check\d{3}\/(?:report|manifest|remaining)\.json$/.test(name)||/^work\/(?:positive|events)\.jsonl\.torn\.[0-9a-f]{64}$/.test(name)||/^logs\/[A-Za-z0-9_.-]+\.log\.tail$/.test(name),"unexpected recovery member");
}
function authenticateEnvelope(piece){
 const h=piece.header;headerCheck(h);
 const packed64=piece.chunks.join(""),packed=b64decode(packed64,65<<20);
 must(same(meta(packed),h.gzip),"gzip SHA/size");
 must(packed.length>=18&&packed[0]===31&&packed[1]===139&&packed[2]===8&&packed[3]===0&&packed.slice(4,8).every(x=>x===0),"deterministic gzip header");
 const raw=codec.gunzip64(packed64);must(same(meta(raw),h.json),"raw JSON SHA/size");
 const rawText=utf8(raw),v=strictJson(rawText);
 scope(v,"MAIN33-TO-MAIN60-EXPORT-V1","export");
 keys(v,["format","candidate_only","complete_source","source_run","source_attempt","source_head","output","inputs","files","diagnostics","latest_fresh_candidate","native_queries","all_partial_new_journals_included","large_selectors_and_retained_tables_in_artifact","source_or_opening_completion_claim"],"export fields");
 must(object(v.files)&&Object.keys(v.files).length===h.members&&object(v.diagnostics),"export members");
 const files={};let total=0;
 for(const[name,entry]of Object.entries(v.files)){
  allowedName(name);keys(entry,["bytes","sha256","encoding","content"],"member");
  must(entry.encoding==="base64"&&integer(entry.bytes,0,16<<20),"member encoding/size");
  const bytes=b64decode(entry.content,16<<20);must(same(meta(bytes),pin(entry)),"member SHA/size "+name);
  total+=bytes.length;must(total<=64<<20,"expanded member bound");
  if(name.includes(".torn."))must(name.endsWith(meta(bytes).sha256),"torn filename digest");
  files[name]={bytes,pin:meta(bytes),git_blob:git(bytes)};
 }
 return{header:h,start_line:piece.start,end_line:piece.end,gzip_base64:packed64,raw_json:rawText,files,value:v,expanded_member_bytes:total,transport_authenticated:true};
}
function decodeTransport(log){
 const parsed=scan(log),results=[];
 for(const piece of parsed.complete){
  const packed=piece.chunks.join(""),sameAt=results.findIndex(r=>same(r.header,piece.header)&&r.gzip_base64===packed);
  if(sameAt>=0)results.push({...results[sameAt],start_line:piece.start,end_line:piece.end,identical_payload_of:sameAt});
  else results.push(authenticateEnvelope(piece));
 }
 return{format:"MAIN33-TO-MAIN60-LOSSLESS-TRANSPORT-V1",original_log:parsed.original_log,
  transport_bom_lines:parsed.transport_bom_lines,incomplete_envelopes:parsed.incomplete,complete_envelopes:results.length,
  needs_artifact_or_complete_retry:results.length===0,envelopes:results,
  candidate_validity_checked:false,source_or_opening_completion_claim:false};
}


function preparedState(ctx,files,jsons){
 const {spec,fixed,prior,data,out}=ctx;let prepared=null;
 if(files["historical100/bootstrap.json"])must(utf8(files["historical100/bootstrap.json"].bytes)===prior.bootstrap_raw,"exact private historical bootstrap");
 if(jsons["catalog_authentication.json"])must(same(jsons["catalog_authentication.json"],data.catalogAuth),"catalog authentication record");
 if(jsons["preparation.json"]){
  const p=jsons["preparation.json"];scope(p,"MAIN33-TO-MAIN60-PREPARATION-V1","preparation");
  must(same(p.inputs,fixed)&&same(p.history_inputs,prior.inputs)&&same(p.accepted_pool,prior.summary),"preparation accepted history");
  const history={[out+"/historical100/bootstrap.json"]:prior.bootstrap_pin};
  must(same(p.history_bootstrap,history)&&files["historical100/bootstrap.json"]&&same(files["historical100/bootstrap.json"].pin,prior.bootstrap_pin),"private bootstrap binding");
  must(jsons["catalog_authentication.json"]&&same(p.catalog_authentication,files["catalog_authentication.json"].pin),"catalog preparation link");
  const copies=Object.fromEntries(Object.entries(spec.runtime_copies).map(([n,source])=>[out+"/runtime/"+n,pin(spec.files[source])]));
  copies[out+"/runtime/copied_inputs.json"]=textMeta(pyencode({format:"MAIN33-TO-MAIN60-PRIVATE-COPIES-V1",candidate_only:true,complete_source:false,mapping:spec.runtime_copies,source_inputs:fixed,old_runtime_or_lease_reused:false,Finder_is_not_instantiated:true}));
  must(Object.keys(copies).length===6&&same(p.copies,copies),"six private copies");
  const union=mergePins(fixed,prior.inputs);must(Object.keys(union).length===216,"173/175 union216");
  prepared=mergePins(union,history,copies,{[out+"/preparation.json"]:files["preparation.json"].pin});
  must(Object.keys(prepared).length===224,"224 current prepared inputs");
 }
 const seed=jsons["seed.json"];
 if(seed){
  must(prepared,"seed preparation");scope(seed,"MAIN33-TO-MAIN60-SEED-V1","seed");
  must(same(seed.inputs,prepared)&&seed.original_records===45685&&seed.duplicate_originals===0&&seed.positive_seed.bytes===18242818&&same(seed.checkpoints,spec.positive_checkpoints),"new exact seed counts/prefixes");
  pin(seed.positive_seed);
  must(seed.ordered_authenticated_piece_concatenation===true&&seed.saved_selector_or_worker_lease_seeded===false&&seed.attempts_seeded===false&&seed.native_queries===0&&seed.union_coverage_claim===false,"original-only seed boundary");
  must(same(seed.successful_fresh_receipt,pin(spec.files[spec.pool.report])),"accepted002 seed premise");
  must(Array.isArray(seed.pieces)&&seed.pieces.length===15&&same(seed.pieces.map(z=>z.path),spec.positive_pieces),"ordered15 seed pieces");
  for(let i=0;i<15;i++){const z=seed.pieces[i];keys(z,["path","pin","records"],"seed piece");must(z.records===prior.seed_counts[i]&&same(z.pin,prepared[z.path])&&same(z.pin,i<14?prior.seed.pieces[i].pin:prior.positive_pin),"exact seed piece");if(spec.files[z.path])must(same(z.pin,pin(spec.files[z.path])),"current static seed pin");}
  must(same(seed.pieces.slice(0,14),prior.seed.pieces)&&same(seed.pieces[14].pin,prior.positive_pin),"accepted journal concatenation");
 }
 let preflight=null;
 if(jsons["preflight.json"]){
  const r=jsons["preflight.json"];must(prepared&&seed,"preflight prerequisites");scope(r,"MAIN33-TO-MAIN60-PREFLIGHT-V1","preflight");
  must(same(r.inputs,prepared)&&same(r.seed,files["seed.json"].pin)&&same(r.positive_seed,seed.positive_seed)&&same(r.donor_catalog,data.catalog_pin)&&same(r.proposal_screen,data.screen_pin),"preflight exact links");
  geometry(r.geometry);
  must(r.public_axis_cell_bindings===375&&r.ranked_donor_proposals===46297&&same(r.negative_diagnostics,[
   "invalid_actual_certificate_remains_unknown_without_native_probe","accepted_replay_never_swallows_invalid_certificate",
   "public_valid_target_native_zero_is_hard_disagreement","memory_limit_cannot_be_converted_to_unknown","already_covered_target_is_not_admitted_again"]),"all preflight diagnostics");
  must(r.fresh_actual_target_checks===2&&r.fresh_native_witness_checks===1&&r.successful_actual_target_admissions===1&&r.successful_nonce_commit===true&&r.committed_actual_target_token===1&&r.diagnostic_row_is_not_seeded===true,"actual admission smoke");
  const z=jsons["preflight_positive.json"];must(z&&same(r.diagnostic_positive,files["preflight_positive.json"].pin),"diagnostic leaf pin");
  keys(z,["candidate_only","diagnostic_only","row","target","target_x","native_witness","gain","public_checked"],"preflight positive");
  must(z.candidate_only===true&&z.diagnostic_only===true&&z.public_checked===true&&integer(z.gain,1,7160234),"diagnostic scope");
  actualWitness({candidate_only:true,public_checked:true,frame_sha256:FRAME,row:z.row,witness:z.target,witness_x:z.target_x});
  actualWitness({candidate_only:true,public_checked:true,frame_sha256:FRAME,row:z.row,witness:z.native_witness,witness_x:decodeIndex(z.native_witness)});
  rss(r.before_clear);rss(r.after_clear);rss(r.final_rss);
  must(r.statistics.probes===3&&r.statistics.committed_originals===1&&r.statistics.fresh_native_witnesses===3&&r.statistics.fresh_public_witnesses===1,"smoke native/public counters");
  must(r.runtime_restored===true&&r.native_queries===0&&r.source_or_opening_completion_claim===false&&Number.isFinite(r.seconds)&&r.seconds>=0,"preflight boundary");
  preflight=r;
 }
 let census=null,lease=null;
 if(jsons["census.json"])census=validateCensus(jsons["census.json"],prior,data);
 if(jsons["work/inputs.json"]){
  must(prepared&&seed&&preflight&&census,"lease prerequisites");const l=jsons["work/inputs.json"];scope(l,"MAIN33-TO-MAIN60-LEASE-V1","lease");
  must(same(l.inputs,prepared)&&same(l.seed,files["seed.json"].pin)&&same(l.positive_seed,seed.positive_seed)&&same(l.census,files["census.json"].pin)&&same(l.preflight,files["preflight.json"].pin)&&same(l.limits,LIMITS),"new exact lease");
  must(l.original_only_reconstruction===true&&l.saved_selectors_used===false&&l.screen_used_as_acceptance===false&&l.native_queries===0,"lease admission boundary");
  lease=files["work/inputs.json"].pin.sha256;
 }
 return{prepared,seed,preflight,census,lease};
}
function journalPrefix(member,want,files,name){
 pin(want);must(want.bytes<=4<<20,"journal prefix bound");
 if(want.bytes<=member.bytes.length&&same(meta(member.bytes.subarray(0,want.bytes)),want))return true;
 for(const[n,f]of Object.entries(files))if(n.startsWith("work/"+name+".torn.")){
  const before=want.bytes-f.bytes.length;
  if(before<0||before>member.bytes.length||(before&&member.bytes[before-1]!==10))continue;
  const reconstructed=new Uint8Array(want.bytes);reconstructed.set(member.bytes.subarray(0,before));reconstructed.set(f.bytes,before);
  if(same(meta(reconstructed),want))return true;
 }
 return false;
}
function phases(ctx,state,files,jsons,journals){
 const reports=[];
 for(const name of Object.keys(jsons).filter(n=>/^phase/.test(n)).sort()){
  const p=jsons[name];scope(p,"MAIN33-TO-MAIN60-PASS-V1","phase");
  must(state.prepared&&same(p.inputs,state.prepared)&&integer(p.phase,1,3)&&name.startsWith("phase"+String(p.phase).padStart(3,"0")),"phase exact closure/path");
  must(p.native_queries===0&&p.proposal_cap===128&&p.actual_target_trial_cap===512&&p.proposal_seconds===170&&p.rss_ceiling_kib===245760&&p.runtime_restored===true&&p.screen_is_ordering_only===true&&p.source_or_opening_completion_claim===false,"phase fixed limits");
  must(integer(p.donor_proposals_this_pass,0,128)&&integer(p.actual_target_trials_this_pass,0,512)&&integer(p.new_originals_this_pass,0,p.donor_proposals_this_pass)&&integer(p.fresh_replayed_originals,0,384),"phase bounded counters");
  must(typeof p.setup_complete==="boolean"&&typeof p.budget_stopped==="boolean"&&typeof p.journal_native_commit_synchronized_at_exit==="boolean"&&(p.error===null||typeof p.error==="string"),"phase status types");
  if(p.setup_complete){
   must(state.census&&state.lease,"phase lease");baseReport(p.baseline);rss(p.before_clear);rss(p.after_clear);rss(p.after_replay);
   must(same(p.census,files["census.json"].pin)&&same(p.lease,files["work/inputs.json"].pin),"phase current links");
   loaded(p.loaded_repository_files,state.prepared);
   if(p.error===null)must(p.journal_native_commit_synchronized_at_exit===true,"successful phase synchronized");
  }else must(p.new_originals_this_pass===0&&p.donor_proposals_this_pass===0&&p.actual_target_trials_this_pass===0,"no proposals before baseline/replay");
  must(object(p.journals),"phase journals");
  for(const[n,want]of Object.entries(p.journals)){
   must(["positive.jsonl","events.jsonl"].includes(n)&&files["work/"+n],"phase journal name");
   must(journalPrefix(files["work/"+n],want,files,n),"lossless phase journal prefix/torn evidence");
  }
  reports.push({name,report:p,pin:files[name].pin});
 }
 if(jsons["last_pass.json"]){
  const p=jsons["last_pass.json"];must(typeof p.report==="string"&&p.report.startsWith(ctx.out+"/"),"last pass relative pointer");
  const name=p.report.slice(ctx.out.length+1);
  must(files[name]&&/^phase/.test(name)&&same(p.pin,files[name].pin)&&jsons[name].phase===p.phase,"last pass exact binding");
 }
 return reports;
}


function finalCandidate(ctx,state,files,jsons,journalState,positive,events,diagnostics){
 let latest=null,report=null;
 if(!jsons["latest.json"])return{latest,report};
 const point=jsons["latest.json"];must(typeof point.snapshot==="string"&&point.snapshot.startsWith(ctx.out+"/")&&/^check\d{3}$/.test(point.snapshot.slice(ctx.out.length+1)),"fresh snapshot path");
 const folder=point.snapshot.slice(ctx.out.length+1),m=jsons[folder+"/manifest.json"],r=jsons[folder+"/report.json"],rem=jsons[folder+"/remaining.json"];
 if(!(m||r||rem)){
  must(typeof diagnostics.fresh_snapshot_error==="string","incomplete snapshot diagnostic");
  return{latest,report};
 }
 must(m&&r&&rem&&journalState&&positive.torn_final_bytes===0&&events.torn_final_bytes===0,"complete fresh snapshot");
 scope(m,null,"manifest");scope(r,"MAIN33-TO-MAIN60-FRESH-RECONSTRUCTION-V1","fresh report");scope(rem,null,"fresh remaining");
 must(same(point.manifest,files[folder+"/manifest.json"].pin),"fresh manifest pointer");
 keys(m.files,["selector.bin","classification.bin","retained.json","remaining.json","report.json"],"fresh file map");shapePinMap(m.files);
 must(same(m.files["report.json"],files[folder+"/report.json"].pin)&&same(m.files["remaining.json"],files[folder+"/remaining.json"].pin),"actual fresh member pins");
 must(same(r.files,Object.fromEntries(Object.entries(m.files).filter(([n])=>n!=="report.json")))&&m.files["selector.bin"].bytes===28640980&&same(m.files["classification.bin"],FLAGS),"full selector/flags contract");
 must(same(r.inputs,state.prepared)&&same(r.seed,files["seed.json"].pin)&&same(r.preflight,files["preflight.json"].pin)&&same(r.census,files["census.json"].pin)&&same(r.lease,files["work/inputs.json"].pin),"fresh224 closure and links");
 must(same(r.journals,{"positive.jsonl":files["work/positive.jsonl"].pin,"events.jsonl":files["work/events.jsonl"].pin}),"fresh exact journals");
 baseReport(r.baseline);rss(r.before_clear);rss(r.after_clear);rss(r.final_rss);stream(r.stream);loaded(r.loaded_repository_files,state.prepared);
 must(r.runtime_restored===true&&r.rss_ceiling_kib===245760&&r.all_new_originals_freshly_rechecked===true&&r.actual_target_and_native_witness_both_checked===true&&r.saved_selectors_used===false&&r.screen_used_as_acceptance===false&&r.native_queries===0&&r.source_or_opening_completion_claim===false,"fresh admission boundary");
 const count=positive.rows.length;
 must(r.input_originals===45685+count&&r.retained_originals===45490+count&&r.new_originals===count&&r.covered===7153147+journalState.gains&&r.new_candidate_positions===journalState.gains,"fresh exact originals/gain");
 must(r.initial_required_zeros===7087&&r.source_catalog_rows===26020&&r.ranked_donor_proposals===46297&&r.ordering_resolved_rows===journalState.resolved.size&&r.donor_proposals_started===journalState.starts.size&&r.actual_target_trials_recorded===journalState.trialCount&&same(r.proposals_by_phase,journalState.phaseCounts),"fresh scheduling totals");
 keys(rem,["candidate_only","complete_source","indices","original_required_zero_count","ordering_resolved_rows","source_or_opening_completion_claim"],"fresh remaining fields");
 must(Array.isArray(rem.indices)&&same(rem.indices,[...new Set(rem.indices)].sort((a,b)=>a-b))&&rem.indices.every(i=>state.census.U.has(i)),"remaining sorted baseline subset");
 must(rem.original_required_zero_count===7087&&rem.ordering_resolved_rows===journalState.resolved.size&&rem.source_or_opening_completion_claim===false,"remaining scope");
 const last=new Set(rem.indices);must([...journalState.claimed].every(i=>!last.has(i)),"all admitted actual/native witnesses covered");
 must(r.remaining_required===rem.indices.length&&r.covered+rem.indices.length===7160234&&7087-rem.indices.length===journalState.gains,"complete required partition");
 const flags={1:11};for(const i of rem.indices){const k=classification(i).kind;must(k!==1,"no winning zero");flags[k]=(flags[k]||0)+1;}
 must(same(r.remaining_by_flag,flags),"independent final tactical flags");
 must(same(r.statistics,{Hall_rows:45685+count,committed_originals:45490+count,fallback_matchings:0,fresh_native_witnesses:45490+count,fresh_public_witnesses:count,probes:45685+count}),"fresh full native/public counters");
 must(Number.isFinite(r.seconds)&&r.seconds>=0,"fresh elapsed time");
 latest={covered:r.covered,retained_originals:r.retained_originals,new_originals:r.new_originals,remaining_by_flag:r.remaining_by_flag,new_candidate_positions:r.new_candidate_positions,actual_target_and_native_witness_both_checked:true,snapshot:point.snapshot,manifest:point.manifest};
 return{latest,report:r};
}
function validateEnvelope(piece,ctx){
 const {spec,fixed,prior,data,out,expected}=ctx,h=piece.header,v=piece.value,files=piece.files,jsons={};
 must(v.source_run===String(RUN.run)&&v.source_attempt===String(RUN.attempt)&&v.source_head===RUN.head&&v.output===out,"fixed source run/head/output");
 must(same(v.inputs,fixed)&&v.native_queries===0&&v.all_partial_new_journals_included===true&&v.large_selectors_and_retained_tables_in_artifact===true&&v.source_or_opening_completion_claim===false,"export exact static scope");
 for(const[n,f]of Object.entries(files))if(n.endsWith(".json"))jsons[n]=strictJson(utf8(f.bytes));
 const state=preparedState(ctx,files,jsons);let positive=null,events=null,journalState=null;
 if(files["work/positive.jsonl"]||files["work/events.jsonl"]){
  must(state.lease&&files["work/positive.jsonl"]&&files["work/events.jsonl"],"both leased current journals");
  positive=readJournal(utf8(files["work/positive.jsonl"].bytes),"positive",state.lease);
  events=readJournal(utf8(files["work/events.jsonl"].bytes),"event",state.lease);
  journalState=validateJournals(positive,events,state.census,data);
  for(const[n,j]of [["positive.jsonl",positive],["events.jsonl",events]]){
   const d=v.diagnostics[n];must(d&&same(d.full,j.full_pin)&&d.complete_records===j.complete_records&&d.torn_final_bytes===j.torn_final_bytes,"raw journal diagnostics");
  }
 }
 phases(ctx,state,files,jsons,journalState);
 const plan=jsons["run_plan.json"];
 if(plan){scope(plan,"MAIN33-TO-MAIN60-PLAN-V1","run plan");must(state.prepared&&state.seed&&state.preflight&&same(plan.inputs,state.prepared)&&same(plan.limits,LIMITS)&&same(plan.seed,files["seed.json"].pin)&&same(plan.preflight,files["preflight.json"].pin)&&plan.no_Finder===true,"bounded plan");}
 const final=finalCandidate(ctx,state,files,jsons,journalState,positive,events,v.diagnostics);
 must(same(v.latest_fresh_candidate,final.latest),"compact final summary");
 const rr=jsons["run_result.json"];
 if(rr){
  scope(rr,"MAIN33-TO-MAIN60-RUN-RESULT-V1","run result");
  must(rr.passes_requested===3&&integer(rr.passes_finished,0,3)&&Array.isArray(rr.passes)&&rr.passes.length===rr.passes_finished&&rr.native_queries===0&&same(rr.limits,LIMITS)&&(rr.error===null||typeof rr.error==="string")&&typeof rr.budget_stopped==="boolean","run result bounds");
  let proposals=0,actualTrials=0,positives=0,stoppedPhases=0;
  for(let i=0;i<rr.passes.length;i++){
   const p=rr.passes[i];must(p.phase===i+1&&typeof p.report==="string"&&p.report.startsWith(out+"/"),"ordered completed phase");
   const name=p.report.slice(out.length+1),r=jsons[name];
   must(r&&r.error===null&&r.phase===p.phase&&same(p.pin,files[name].pin),"completed phase exact report");
   must(p.donor_proposals===r.donor_proposals_this_pass&&p.actual_target_trials===r.actual_target_trials_this_pass&&p.new_originals===r.new_originals_this_pass&&p.setup_complete===r.setup_complete&&p.budget_stopped===r.budget_stopped,"phase compact counts");
   proposals+=p.donor_proposals;actualTrials+=p.actual_target_trials;positives+=p.new_originals;
   if(p.budget_stopped)stoppedPhases++;
  }
  if(jsons["progress.json"]){scope(jsons["progress.json"],null,"progress");must(same(jsons["progress.json"].passes,rr.passes),"progress equality");}
  must(rr.fresh_final_reconstruction_passed===!!final.report,"final availability");
  if(final.report&&rr.error===null){
   must(proposals===journalState.starts.size&&positives===positive.rows.length,"successful phase/journal totals");
   must(actualTrials>=journalState.trialCount&&actualTrials<=journalState.trialCount+stoppedPhases,"recorded TRY prefix under interruption");
  }
 }
 for(const[name,diag]of Object.entries(v.diagnostics))if(name.endsWith(".log")){
  const member=files["logs/"+name+".tail"];must(member&&diag.tail_bytes===member.bytes.length&&integer(diag.tail_bytes,0,65536),"bounded exact diagnostic tail");
  pin(diag.full);must(diag.full.bytes>=member.bytes.length,"full log length");
  if(diag.full.bytes<=65536)must(same(diag.full,member.pin),"whole small log bytes");
 }
 if(expected.requireSuccessful)must(expected.observedConclusion==="success"&&rr&&rr.error===null&&rr.fresh_final_reconstruction_passed===true&&final.report&&!v.diagnostics.fresh_snapshot_error,"successful candidate reconstruction");
 const compact=j=>j?{complete_records:j.complete_records,complete_bytes:j.complete_bytes,torn_final_bytes:j.torn_final_bytes,last_record_sha256:j.last_record_sha256,full_pin:j.full_pin}:null;
 return{...piece,semantic_candidate_check_passed:true,
  summary:{source_run:RUN.run,source_job:RUN.job,source_attempt:RUN.attempt,source_head:RUN.head,members:h.members,
   immutable_inputs:173,prepared_inputs:state.prepared?224:null,accepted_history_inputs:175,
   baseline_originals:45685,baseline_retained:45490,baseline_covered:7153147,initial_required_zeros:state.census?7087:null,
   source_catalog_rows:26020,ranked_donor_proposals:46297,
   new_originals:positive?positive.rows.length:null,donor_proposals:journalState?journalState.starts.size:null,
   actual_target_trials:journalState?journalState.trialCount:null,
   new_actual_four_targets:journalState?journalState.actualForced:null,new_actual_fork_targets:journalState?journalState.actualForks:null,
   new_native_four_witnesses:journalState?journalState.forced:null,new_native_fork_witnesses:journalState?journalState.forks:null,
   unresolved_started_proposals:journalState?journalState.pending_starts:null,
   latest_fresh_candidate:final.latest,measured_gain:final.report?final.report.new_candidate_positions:null,
   final_input_originals:final.report?final.report.input_originals:null,final_remaining:final.report?final.report.remaining_required:null,
   final_seconds:final.report?final.report.seconds:null,final_rss_kib:final.report?final.report.final_rss.current_rss_kib:null,
   passes_finished:rr?rr.passes_finished:null,run_error:rr?rr.error:null,
   journals:positive?{positive:compact(positive),events:compact(events)}:null,
   native_queries:0,raw_partial_evidence_preserved:true,coverage_recomputed_by_consumer:false,
   certificate_replay_by_consumer:false,historical_original_seed_bytes_replayed_by_consumer:false,
   source_completion:false,opening_completion:false},
  journal_records:positive?{positive:positive.rows,events:events.rows}:null};
}


function context(expected){
 must(object(expected)&&RUN&&expected.run===RUN.run&&expected.attempt===RUN.attempt&&expected.head===RUN.head&&expected.job===RUN.job,"observed fixed job identity");
 must(typeof expected.authorityRaw==="string"&&same(textMeta(expected.authorityRaw),pin(AUTH))&&git(expected.authorityRaw)===AUTH.blob,"exact current authority");
 must(typeof expected.workflowRaw==="string"&&same(textMeta(expected.workflowRaw),pin(WORKFLOW))&&git(expected.workflowRaw)===WORKFLOW.blob,"exact launch workflow");
 const spec=strictJson(expected.authorityRaw);
 scope(spec,"MAIN33-TO-MAIN60-AUTHORITY-V1","authority");
 must(spec.bound===true&&spec.repository==="vltanh/lean4-tic-tac-toe"&&spec.prefix===PREFIX&&spec.source_checkpoint==="12a41752e3cb5d1d96acf943a3686fe8bae5d62b","authority fixed context");
 must(Object.keys(spec.files).length===172&&spec.existing_files.length===164&&spec.new_files.length===8&&same(spec.limits,LIMITS),"authority static limits");
 must(spec.scope.static_inputs_including_authority===173&&spec.scope.historical_prepared_inputs===175&&spec.scope.prepared_inputs===224,"authority closures");
 must(same(spec.expected_rebuild,{records:45685,covered:7153147,retained_originals:45490})&&same(spec.expected_selector,SELECTOR)&&same(spec.expected_retained,RETAINED)&&same(spec.expected_classification,FLAGS)&&same(spec.expected_remaining_by_flag,{"0":3962,"1":11,"2":3121,"3":4}),"accepted exact pool");
 must(spec.expected_rows===45685&&spec.expected_duplicate_rows===0&&spec.expected_positive_bytes===18242818&&spec.positive_pieces.length===15&&Object.keys(spec.runtime_copies).length===5,"ordered seed contract");
 const fixed=mergePins(spec.files,{[PREFIX+"/authority.json"]:pin(AUTH)});must(Object.keys(fixed).length===173,"173 current static");
 const prior=priorAccepted(spec,expected.priorRaw),data=donors(spec,expected.donorRaw);
 return{spec,fixed,prior,data,expected,out:PREFIX+"/runs/actions-"+RUN.run+"-"+RUN.attempt};
}
function compareEnvelopes(a,b,from){
 const names=new Set([...Object.keys(a.files),...Object.keys(b.files)]),changed=[];
 for(const n of [...names].sort())if(!a.files[n]||!b.files[n]||!same(a.files[n].pin,b.files[n].pin))changed.push(n);
 for(const n of["preparation.json","historical100/bootstrap.json","seed.json","catalog_authentication.json","preflight.json","preflight_positive.json","census.json","work/inputs.json","run_plan.json"]){
  if(a.files[n]){must(b.files[n]&&same(a.files[n].pin,b.files[n].pin),"immutable recovery member changed: "+n);}
 }
 for(const[n,f]of Object.entries(a.files))if(n.includes(".torn."))must(b.files[n]&&same(f.pin,b.files[n].pin),"torn evidence lost");
 for(const n of["work/positive.jsonl","work/events.jsonl"])if(a.files[n]){
  must(b.files[n],"journal disappeared");const x=utf8(a.files[n].bytes),y=utf8(b.files[n].bytes),end=x.endsWith("\n")?x.length:x.lastIndexOf("\n")+1;
  must(y.startsWith(x.slice(0,end)),"later export lost complete journal records");
 }
 return{from,to:from+1,identical_gzip:same(a.header.gzip,b.header.gzip),identical_json:same(a.header.json,b.header.json),changed_members:changed};
}
function checkTransport(transport,expected){
 must(transport&&transport.format==="MAIN33-TO-MAIN60-LOSSLESS-TRANSPORT-V1"&&transport.complete_envelopes===transport.envelopes.length,"authenticated transport object");
 const ctx=context(expected),results=[];
 for(const piece of transport.envelopes){
  const at=results.findIndex(r=>same(r.header,piece.header)&&r.gzip_base64===piece.gzip_base64);
  if(at>=0)results.push({...results[at],start_line:piece.start_line,end_line:piece.end_line,identical_payload_of:at});
  else results.push(validateEnvelope(piece,ctx));
 }
 if(expected.expectedCompleteEnvelopes!==undefined)must(results.length===expected.expectedCompleteEnvelopes,"expected envelope count");
 const comparisons=[];for(let i=1;i<results.length;i++)comparisons.push(compareEnvelopes(results[i-1],results[i],i-1));
 if(expected.requireIdentical)must(comparisons.every(c=>c.identical_gzip&&c.identical_json&&!c.changed_members.length),"complete retry divergence");
 if(expected.requireSuccessful)must(results.length>0,"successful complete envelope");
 return{format:"MAIN33-TO-MAIN60-RECOVERY-V1",candidate_only:true,complete_source:false,
  original_log:transport.original_log,complete_envelopes:results.length,incomplete_envelopes:transport.incomplete_envelopes,transport_bom_lines:transport.transport_bom_lines,
  envelope_comparisons:comparisons,selected_envelope:results.length?results.length-1:null,
  envelopes:results,summary:results.length?results.at(-1).summary:null,
  source_or_opening_completion_claim:false};
}
function decode(log,expected){return checkTransport(decodeTransport(log),expected);}
return{decode,decodeTransport,checkTransport,authenticateEnvelope,validateEnvelope,context,compareEnvelopes,
 strictJson,b64decode,b64encode,utf8,scan,decodeIndex,indexOf,classification,actualWitness,
 image,transport,support,proposal,candidateTargets,geometry,donors,priorAccepted,validateCensus,
 readJournal,validateJournals,preparedState,finalCandidate,pyencode,independent_lines:LINES.map(e=>e.slice()),
 constants:{authority:AUTH,run:RUN,workflow:WORKFLOW,frame:FRAME,prefix:PREFIX,selector:SELECTOR,classification:FLAGS,retained:RETAINED,limits:LIMITS}};
})
