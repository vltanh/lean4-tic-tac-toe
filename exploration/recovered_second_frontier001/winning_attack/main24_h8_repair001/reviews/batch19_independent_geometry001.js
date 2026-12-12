(function(seed,assessment){
const need=(x,m)=>{if(!x)throw Error(m)},num=(a)=>[...a].sort((x,y)=>x-y);
const canon=x=>Array.isArray(x)?x.map(canon):x&&typeof x==="object"?Object.fromEntries(Object.keys(x).sort().map(k=>[k,canon(x[k])])):x;
const eq=(a,b)=>JSON.stringify(canon(a))===JSON.stringify(canon(b));
const board=Array.from({length:125},(_,i)=>i),B=[1,91,93],O=[0,24,31,33,62,124],V=board.filter(x=>!B.includes(x)&&!O.includes(x)),lines=[];
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
const d=[dx,dy,dz];if(!d.some(Boolean)||d.find(x=>x!==0)<0)continue;
for(const a of board){const s=[Math.floor(a/25),Math.floor(a/5)%5,a%5];if(s.some((v,j)=>v+4*d[j]<0||v+4*d[j]>4))continue;
lines.push(Array.from({length:5},(_,i)=>25*(s[0]+i*dx)+5*(s[1]+i*dy)+s[2]+i*dz));}}
need(lines.length===109,"109 lines");
function cells(a){need(Array.isArray(a)&&a.every(x=>Number.isInteger(x)&&x>=0&&x<125)&&new Set(a).size===a.length,"cells");return new Set(a);}
function comb(n,k){if(n<k)return 0;let c=1;for(let i=1;i<=k;i++)c=c*(n-k+i)/i;return c;}
function index(x){need(x.size===7&&B.every(q=>x.has(q))&&!O.some(q=>x.has(q)),"root");return num([...x].filter(q=>!B.includes(q))).reduce((n,q,j)=>n+comb(V.indexOf(q),j+1),0);}
function tactics(x,o){need(![...x].some(p=>o.has(p)),"disjoint");let win=false;const h=new Set(),tails=[];
for(const l of lines){if(l.some(q=>o.has(q)))continue;const n=l.filter(q=>x.has(q)).length,t=l.filter(q=>!x.has(q));if(n===5)win=true;if(n===4)h.add(t[0]);if(n===3)tails.push(t);}
const pairs=[];for(let i=0;i<tails.length;i++)for(let j=i+1;j<tails.length;j++)if(tails[i].some(p=>tails[j].includes(p)))pairs.push([tails[i],tails[j]]);
let safe=win||h.size>1?[]:h.size?[...h]:board.filter(q=>!x.has(q)&&!o.has(q));for(const [a,b] of pairs)safe=safe.filter(q=>a.includes(q)||b.includes(q));
return {win,holes:num(h),forks:num(new Set(pairs.map(([a,b])=>a.find(q=>b.includes(q))))),safe};}
const flat=v=>Array.isArray(v)&&v.length===2&&Number.isInteger(v[0])&&v[0]>=0&&v[0]<=2&&Array.isArray(v[1])&&v[1].length===5&&v[1].every(h=>Number.isInteger(h)&&h>=0&&h<33554432);
let known=0,finite=0,terminals=0;const complete=[],partial=[],groups=new Map();
function child(n,x,o,budget){need(x.size===o.size&&!tactics(x,o).win,"actual child");if(flat(n)){terminals++;return;}
need(budget===1&&eq(n.x,num(x))&&eq(n.o,num(o))&&eq(n.unknown,[]),"finite identity");
const legal=board.filter(p=>!x.has(p)&&!o.has(p));need(legal.length===109&&eq(Object.keys(n.book).map(Number).sort((a,b)=>a-b),legal),"109 exhaustive children");
for(const p of legal){const [q,c]=n.book[String(p)],xx=new Set([...x,p]);need(Number.isInteger(q)&&tactics(xx,o).safe.includes(q)&&flat(c),"finite actual reply");child(c,xx,new Set([...o,q]),0);}}
need(eq(seed.base_x,B)&&eq(seed.before_o6,O)&&seed.target_indices.length===122,"seed frame");
need(eq(seed.target_indices,[...new Set(seed.target_indices)].sort((a,b)=>a-b))&&eq(Object.keys(seed.entries).map(Number).sort((a,b)=>a-b),seed.target_indices),"root indices");
for(const i of seed.target_indices){const e=seed.entries[String(i)],n=e.node,x=cells(n.x),o=cells(n.o),q=e.reply;
need(index(x)===i&&Number.isInteger(q)&&![90,92,94].includes(q)&&eq(num(o),num([...O,q]))&&eq(tactics(x,new Set(O)).holes,[q]),"forced actual root");
const legal=board.filter(p=>!x.has(p)&&!o.has(p)),present=Object.keys(n.book).map(Number);
need(legal.length===111&&eq(n.unknown,[...new Set(n.unknown)].sort((a,b)=>a-b))&&!present.some(p=>n.unknown.includes(p))&&eq(num([...present,...n.unknown]),legal),"111 partition");
(n.unknown.length?partial:complete).push(i);
for(const p of present){const [q,c]=n.book[String(p)],xx=new Set([...x,p]);need(Number.isInteger(q)&&tactics(xx,o).safe.includes(q),"known reply");known++;if(!flat(c))finite++;child(c,xx,new Set([...o,q]),1);}
for(const p of n.unknown){const xx=num([...x,p]),oo=num(o),k=xx.join(",")+"|"+oo.join(",");if(!groups.has(k))groups.set(k,{key:k,x8:xx,before_o7:oo,bindings:[]});groups.get(k).bindings.push([i,p]);}}
const target=[...groups.values()].map(t=>{t.bindings.sort((a,b)=>a[0]-b[0]||a[1]-b[1]);const s=tactics(new Set(t.x8),new Set(t.before_o7));need(!s.win&&s.holes.length<=1&&!s.forks.length&&s.safe.length,"feasible unknown");return {...t,tactics:{xwin:s.win,forced_replies:s.holes,quiet_fork_moves:s.forks}};}).sort((a,b)=>a.bindings[0][0]-b.bindings[0][0]||a.bindings[0][1]-b.bindings[0][1]);
need(eq(target,assessment.targets)&&eq(complete,assessment.complete_seed_parents)&&eq(partial,assessment.partial_seed_parents),"assessment exact");
const forced=target.filter(t=>t.tactics.forced_replies.length);
need(known===13449&&finite===1&&terminals===13557&&groups.size===93&&target.reduce((n,t)=>n+t.bindings.length,0)===93&&forced.length===4&&complete.length===78&&partial.length===44,"totals");
need(!flat(seed.entries["3020966"].node.book["90"][1]),"finite continuation fixture");
return {independent_lines:109,parents:122,complete_seed_parents:78,partial_seed_parents:44,known_H8_bindings:known,retained_finite_children:finite,retained_actual_terminal_shapes:terminals,missing_bindings:93,distinct_missing_boards:93,quiet_missing:89,forced_missing:forced,all_actual_root_child_sets_checked:true,certificate_replay:false};
})