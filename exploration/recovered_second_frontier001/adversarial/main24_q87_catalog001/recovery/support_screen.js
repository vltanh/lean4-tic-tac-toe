(function(){
"use strict";
const check=(x,m)=>{if(!x)throw Error(m)},stable=x=>JSON.stringify(x),cell=a=>25*a[0]+5*a[1]+a[2],xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5];
const orient=(p,a)=>{const v=xyz(p),ax=[0,1,2].filter(x=>x!==a).concat(a);return cell(ax.map(d=>v[d]))};
return function(catalogText,geometryText,codec){
check(codec.sha256Bytes(codec.utf8Bytes(catalogText))==="bf39bff104cbb3aba1006e3f75965868c69541b16cdc30a0992f001c25e353dd","catalog pin");
check(codec.sha256Bytes(codec.utf8Bytes(geometryText))==="24ac2910d1457eeed436371a5bd6005840b3dcb6a0c18c9c4a1296588ca1bfcb","literal geometry pin");
const catalog=JSON.parse(catalogText),geometry=JSON.parse(geometryText);
check(catalog.format==="MAIN24-Q87-ORDERED-CATALOG-V1"&&catalog.row_count===357,"catalog");
const sourceO=[0,24,31,33,62,87,124],before=[4,31,33,60,62,91],p=[1,4,2,0,3],axesList=[[1,2,0],[2,1,0]];
const transforms=axesList.map(axes=>Array.from({length:125},(_,n)=>{const v=xyz(n);return cell(axes.map((d,j)=>j<2?4-p[v[d]]:p[v[d]]))}));
const out=[],summaries=[];
for(let mi=0;mi<2;mi++){const motion=transforms[mi];check(new Set(motion).size===125,"bijection");const O=sourceO.map(q=>motion[q]).sort((a,b)=>a-b),q=mi===0?24:104;
check(stable(O)===stable([...before,q].sort((a,b)=>a-b))&&motion[87]===60,"exact O");
let hits=0;const targets=geometry.tasks.map(t=>({index:t.index,x7:t.x7}));
for(let ri=0;ri<catalog.rows.length;ri++){const row=catalog.rows[ri];check(stable(row[0])===stable(sourceO),"source row");
const targetAxis=axesList[mi].indexOf(row[1]),masks=[0,0,0,0,0],reserved=[];
for(let n=0;n<125;n++){const v=orient(n,row[1]);if((row[2][v%5]>>>Math.floor(v/5))&1){const np=motion[n],w=orient(np,targetAxis);masks[w%5]|=1<<Math.floor(w/5);reserved.push(np)}}
check(reserved.every(n=>!O.includes(n)),"source O disjointness");
for(const t of targets){if(reserved.some(n=>t.x7.includes(n)))continue;hits++;out.push({index:t.index,x7:t.x7,before_o6:before,reply:q,certificate:[targetAxis,masks],source_row:ri,motion:mi,source_origin:catalog.provenance[ri]});}
}summaries.push({motion:mi,p,axes:axesList[mi],flips:3,actual_reply:q,source_rows:357,row_target_trials:1428,support_avoiding_trials:hits});}
return{format:"MAIN24-Q87-TO-FOUR-QUIET-SUPPORT-CENSUS-V1",candidate_only:true,complete_source:false,geometry_only:true,source_rows:357,motions:summaries,actual_targets:4,total_trials:2856,support_avoiding_trials:out.length,target_hits:geometry.tasks.map(t=>({index:t.index,trials:out.filter(r=>r.index===t.index).length})),proposals:out,actual_public_certificate_checks:0,native_queries:0,new_coverage_claim:false};
};
})()
