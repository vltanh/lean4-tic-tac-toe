function rootCounterGeometry(u){
const Q=Array.from({length:125},(_,i)=>i),B=[0,1,60,120],O=[4,30,31,33,62,91],V=Q.filter(p=>!B.includes(p)&&!O.includes(p)),W=V.filter(p=>p!==32&&p!==34),rank=new Map(V.map((p,i)=>[p,i])),L=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const x=[Math.floor(a/25),Math.floor(a/5)%5,a%5],y=[Math.floor(z/25),Math.floor(z/5)%5,z%5],delta=y.map((v,j)=>v-x[j]);if(delta.some(v=>v%4))continue;const d=delta.map(v=>v/4);if(d.some(v=>Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(x[0]+k*d[0])+5*(x[1]+k*d[1])+x[2]+k*d[2]));}
u.ok(L.length===109&&V.length===115&&W.length===113,"Independent line and domain counts");
const X=new Uint8Array(125),Y=new Uint8Array(125);B.forEach(p=>X[p]=1);O.forEach(p=>Y[p]=1);
const live=()=>{let mx=0;for(const e of L){let n=0,blocked=false;for(const p of e){if(Y[p]){blocked=true;break;}n+=X[p];}if(!blocked)mx=Math.max(mx,n);}return mx;};
const flags=new Uint8Array(246905),routes=new Uint8Array(234136),switched=[],excluded=[];let primary=0,alternate=0,own90=0;
const C2=n=>n*(n-1)/2,C3=n=>n*(n-1)*(n-2)/6;
for(let k=2;k<W.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){const a=W[i],b=W[j],c=W[k],index=i+C2(j)+C3(k),parent=rank.get(a)+C2(rank.get(b))+C3(rank.get(c));if(a===90||b===90||c===90){own90++;continue;}X[a]=X[b]=X[c]=1;if(live()>=4){excluded.push(index);X[a]=X[b]=X[c]=0;continue;}Y[32]=1;X[34]=1;let q=32;if(live()>=4){q=34;Y[32]=0;X[34]=0;Y[34]=1;X[32]=1;u.ok(live()<4,"Alternate is quiet");switched.push([parent,index]);}const forced=q===32?34:32;u.ok([30,31,32,33,34].every(p=>Y[p]||p===forced),"Actual off-counter O win");u.ok(routes[index]===0&&flags[parent]===0,"Unique handoff");routes[index]=flags[parent]=q;q===32?primary++:alternate++;Y[q]=0;X[forced]=0;X[a]=X[b]=X[c]=0;}
u.ok(primary===227856&&alternate===8&&own90===6216&&excluded.length===56,"Exact counter selection");
return {format:"ROOT-ALTERNATE30-COUNTER-GEOMETRY-V1",primary,alternate,excluded,switched,parent_flags:u.rawMeta(flags),H8_routes:u.rawMeta(routes),interfaces:(primary+alternate)*111,off_counter_OWIN:(primary+alternate)*110,all_admitted_H7_quiet:true,all_selected_H8_quiet:true,native_execution:false};
}
