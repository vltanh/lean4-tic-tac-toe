function boundedPlanarVerifier(g,{maxStates=500000,maxMillis=15000}={}){
const memo=new Map(),started=Date.now(),STOP=Symbol("budget");let states=0,hits=0,games=0;
function pop(v){let n=0;for(;v;v&=v-1)n++;return n;}
function norm(a){return Array.from(new Set(a)).sort((a,b)=>a-b);}
function solve(edges){const key=edges.join(",");if(memo.has(key)){hits++;return memo.get(key);}if(++states>maxStates||Date.now()-started>maxMillis)throw STOP;
if(!edges.length){memo.set(key,true);return true;}if(edges.some(e=>pop(e)<2)){memo.set(key,false);return false;}
let active=0;for(const e of edges)active|=e;
for(let left=active;left;left&=left-1){const x=left&-left,short=edges.map(e=>e&~x),threats=norm(short.filter(e=>pop(e)===1));if(threats.length>1){memo.set(key,false);return false;}
let good=false;if(threats.length){good=solve(norm(short.filter(e=>!(e&threats[0]))));}else for(let opts=active&~x;opts;opts&=opts-1){const y=opts&-opts;if(solve(norm(short.filter(e=>!(e&y))))){good=true;break;}}
if(!good){memo.set(key,false);return false;}}
memo.set(key,true);return true;}
function check(row){const[o,a,masks]=row,os=new Set(o),planes=Array.from({length:5},()=>[]);
for(const line of g.L){if(line.some(p=>os.has(p)))continue;const layer=g.C[line[0]][a];if(!line.every(p=>g.C[p][a]===layer))continue;let bits=0;for(const p of line){const ij=g.C[p].filter((_,k)=>k!==a);bits|=1<<(5*ij[0]+ij[1]);}planes[layer].push(masks[layer]&bits);}
try{for(let layer=0;layer<5;layer++){games++;if(!solve(norm(planes[layer])))return {result:"FALSE",layer};}return{result:"TRUE"};}catch(e){if(e===STOP)return{result:"UNKNOWN"};throw e;}}
return{check,stats:()=>({states,memo_entries:memo.size,hits,games,elapsed_ms:Date.now()-started,maxStates,maxMillis})};
}