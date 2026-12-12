(function(data) {
const assert=(v,m)=>{if(!v)throw Error(m||"assert")};
const B=Array.from({length:125},(_,i)=>i),K=[4,33,62,91], before=[0,31,62], actual=[1,33,63,124];
const key=a=>[...a].sort((a,b)=>a-b).join(",");
function perm(a){if(!a.length)return[[]];return a.flatMap((x,i)=>perm(a.filter((_,j)=>i!==j)).map(b=>[x,...b]));}
const motionsMap=new Map();
for(const r of perm([0,1,2,3,4])){if(!r.every((x,i)=>r[4-i]===4-x))continue;
for(const axes of perm([0,1,2]))for(let flip=0;flip<8;flip++){
const m=B.map(p=>{const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5],q=axes.map((a,j)=>(flip>>j)&1?4-r[xyz[a]]:r[xyz[a]]);return 25*q[0]+5*q[1]+q[2];}); motionsMap.set(m.join(","),m);
}}
const motions=[...motionsMap.values()].sort((a,b)=>{for(let i=0;i<125;i++)if(a[i]!==b[i])return a[i]-b[i];return 0;});assert(motions.length===192);
const bits64=data.baseline_fifths.bits;
const chars="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", bytes=[];let acc=0,n=0;
for(const c of bits64){if(c==="=")break;const v=chars.indexOf(c);assert(v>=0);acc=(acc<<6)|v;n+=6;if(n>=8){n-=8;bytes.push((acc>>n)&255);}}
const vars=data.baseline_fifths.variables,rank=new Map(vars.map((p,i)=>[p,i]));
assert(key(vars)===key(B.filter(p=>![1,120,...K].includes(p)))&&vars.length===119);
assert(data.baseline_fifths.total===119*118*117/6 && bytes.length===Math.ceil(data.baseline_fifths.total/8));
assert(bytes.reduce((n,x)=>n+x.toString(2).replace(/0/g,"").length,0)===41821);
const choose=(n,k)=>k===1?n:k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
function fifth(x){if(x.length!==5||!x.includes(1)||!x.includes(120)||x.some(p=>K.includes(p)))return false;
const ext=x.filter(p=>p!==1&&p!==120).sort((a,b)=>a-b).map(p=>rank.get(p));assert(ext.every(Number.isInteger));
const i=ext.reduce((s,p,j)=>s+choose(p,j+1),0);return !!(bytes[i>>3]&(1<<(i&7)));}
const lines=[];for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
const u=[Math.floor(a/25),Math.floor(a/5)%5,a%5],v=[Math.floor(b/25),Math.floor(b/5)%5,b%5],d=v.map((x,i)=>x-u[i]);if(!d.every(x=>[-4,0,4].includes(x)))continue;
lines.push(Array.from({length:5},(_,i)=>25*(u[0]+i*d[0]/4)+5*(u[1]+i*d[1]/4)+u[2]+i*d[2]/4));}
assert(lines.length===109);
const linekeys=new Set(lines.map(key));
assert(motions.every(m=>new Set(m).size===125&&m[62]===62&&lines.every(e=>linekeys.has(key(e.map(p=>m[p]))))));
const quiet=(x,o)=>!lines.some(e=>!e.some(p=>o.includes(p))&&e.filter(p=>x.includes(p)).length>=4);
const bindings=[],screened={};function check(mi,name,sourceX,sourceO,q,ok){
screened[name]=(screened[name]||0)+1;if(!ok||!quiet(sourceX,sourceO))return;
const m=motions[mi],post=sourceO.map(p=>m[p]).sort((a,b)=>a-b);
if(!before.every(p=>post.includes(p))||post.length!==4||actual.some(p=>post.includes(p)))return;
const actualq=post.find(p=>!before.includes(p));assert(Number.isInteger(actualq));
bindings.push({source:name,motion:mi,source_x4:sourceX,source_post_o4:sourceO,source_reply:q,actual_reply:actualq,transported_historical_reply:m[q],O4_order_commuted:actualq!==m[q],actual_post_o4:post});
}
for(let mi=0;mi<motions.length;mi++){
const m=motions[mi],inv=[];m.forEach((v,i)=>inv[v]=i);const sx=actual.map(p=>inv[p]).sort((a,b)=>a-b);
const baseline=quiet(sx,K)&&sx.includes(1)&&!sx.some(p=>K.includes(p))&&(!sx.includes(120)?fifth([...sx,120]):B.filter(p=>!sx.includes(p)&&!K.includes(p)).every(p=>fifth([...sx,p])));
check(mi,"baseline_old_fourth",sx,K,4,baseline);
check(mi,"generic_four",sx,K,4,sx.includes(1)&&sx.includes(57)&&!sx.includes(4));
const eq=sx.includes(0)?3:0;
check(mi,"endpoint_four",sx,[33,62,91,eq],eq,[1,4,57].every(p=>sx.includes(p)));
check(mi,"two_round121_normal_fifth",sx,[0,31,62,124],124,[1,121].every(p=>sx.includes(p)));
check(mi,"early124_121",sx,[0,31,62,120],120,[1,121,124].every(p=>sx.includes(p))&&!sx.includes(120));
const e91=sx.includes(31)?83:31;
check(mi,"early91_old",sx,[4,33,62,e91],e91,[1,57,91].every(p=>sx.includes(p)));
check(mi,"swapped_endpoint91",sx,[0,31,33,62],31,key(sx)===key([1,4,57,91]));
check(mi,"opposite121",sx,[4,31,62,120],120,key(sx)===key([0,1,121,124]));
check(mi,"midpoint117_proposed",sx,[0,31,62,124],124,key(sx)===key([1,33,63,93]));
}
return {format:"MIDPOINT117-REMAINING-FOURTH-LEGACY-SCREEN-V1",geometry_only:true,source_completion_inferred:false,actual_x4:actual,before_o3:before,motions:192,independent_lines:109,baseline_original_fifths:data.baseline_fifths.count,screened,bindings,limitations:["Screened only the named exact completed-frame contracts; no absence of all possible reuse is claimed.","Bindings are candidate transports requiring source receipt, exact ordinary entry and fresh composition gate; no source policy is executed."]};
})
