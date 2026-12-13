function summarizeDirect008(p,tokens,selection,digest,b64){
"use strict";if(tokens.length!==246905||tokens.some(t=>!Number.isInteger(t)||t<0||t>1651))throw Error("tokens");const bit=new Uint8Array(30864),raw=new Uint8Array(tokens.length*2);let covered=0;
for(let i=0;i<tokens.length;i++){const n=tokens[i];raw[2*i]=n&255;raw[2*i+1]=n>>8;if(n){bit[i>>3]|=1<<(i&7);covered++;}}
const res=new Uint8Array(29267),counter=new Uint8Array(29267),primary=new Uint8Array(29267),alternate=new Uint8Array(29267);let nr=0,nc=0,np=0,na=0,index=0;
const W=selection.variables,V=Array.from({length:125},(_,i)=>i).filter(i=>!p.base.includes(i)&&!p.before.includes(i)),ranks=new Map(V.map((p,i)=>[p,i])),fourSet=new Set(p.fours.map(r=>r[0]));
for(let z=2;z<W.length;z++)for(let y=1;y<z;y++)for(let x=0;x<y;x++){const extra=[W[x],W[y],W[z]],v=extra.map(p=>ranks.get(p)),j=v[0]+v[1]*(v[1]-1)/2+v[2]*(v[2]-1)*(v[2]-2)/6;if(!tokens[j]&&!extra.includes(90)&&!fourSet.has(j)){counter[index>>3]|=1<<(index&7);nc++;const m=selection.primary[index>>3]&(1<<(index&7))?primary:alternate;m[index>>3]|=1<<(index&7);if(m===primary)np++;else na++;}index++;}
for(const[i,j]of p.residual)if(!tokens[i]){res[j>>3]|=1<<(j&7);nr++;}
const pack=(b,n,universe)=>({encoding:"LSB0-COLEX-BITSET-V1",universe,bytes:b.length,sha256:digest(b),set_bits:n,base64:b64(b)});

const groups={forced:{total:0,covered:0},owned90:{total:0,covered:0},endpoint_no90:{total:0,covered:0},counter_no90:{total:0,covered:0}};
for(let i=0;i<tokens.length;i++){const e=p.targets[i],key=fourSet.has(i)?"forced":e.includes(90)?"owned90":e.includes(32)||e.includes(34)?"endpoint_no90":"counter_no90";groups[key].total++;if(tokens[i])groups[key].covered++;}
const forced=p.fours.filter(([i])=>tokens[i]).map(([i,q])=>{if(p.rows[tokens[i]-1].reply!==q)throw Error("forced reply");return{H7_index:i,reply:q,token:tokens[i]};});
const report={format:"ALTERNATE30-DIRECT008-FRESH-MATCHING-CENSUS-V1",candidate_only:true,complete_source:false,raw:246905,covered,unknown:246905-covered,used_rows:new Set(tokens.filter(Boolean)).size,groups,forced_matches:forced,owned90_unknown:p.owner90.filter(i=>!tokens[i]),prior_counter_residual:{total:84239,covered:84239-nr,unknown:nr},pending_counter:{total:nc,primary:np,alternate:na,prior_primary_proposals:np-nr,prior_alternate_proposals:na},all_selected_injective_witnesses_recomputed:true,geometry_nonwinning:"Every live O6 line has at most one fixed X; three variable X cells cannot complete it.",saved_selectors_used:false,local_games_replayed:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
return{report,covered_mask:pack(bit,covered,246905),remaining_prior_counter:pack(res,nr,234136),pending_counter:pack(counter,nc,234136),pending_primary:pack(primary,np,234136),pending_alternate:pack(alternate,na,234136),selector:{encoding:"UINT16LE-COLEX-CANDIDATE-TOKEN-V1",universe:246905,bytes:raw.length,sha256:digest(raw),base64:b64(raw)}};
}
