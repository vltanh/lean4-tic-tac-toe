(function inspect(input) {
"use strict";
const assert=(b,m)=>{if(!b)throw Error(m||"geometry");};
const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b),sort=a=>[...a].sort((x,y)=>x-y);
const B=new Set([0,1,120]), O=new Set([4,31,33,60,62,91]), U=Array.from({length:125},(_,i)=>i);
const C=(n,k)=>{if(k>n)return 0;let v=1;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return Math.round(v);};
const vars=U.filter(p=>!B.has(p)&&!O.has(p)),rank=new Map(vars.map((p,i)=>[p,i]));
const lines=[];
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const x=[Math.floor(a/25),Math.floor(a/5)%5,a%5],y=[Math.floor(b/25),Math.floor(b/5)%5,b%5];
 const d=y.map((v,j)=>v-x[j]);if(d.some(v=>v%4||Math.abs(v)>4))continue;
 lines.push(Array.from({length:5},(_,i)=>25*(x[0]+i*d[0]/4)+5*(x[1]+i*d[1]/4)+x[2]+i*d[2]/4));
}
assert(lines.length===109);const holes=(x,o)=>new Set(lines.filter(l=>!l.some(p=>o.has(p))&&l.filter(p=>x.has(p)).length===4).map(l=>l.find(p=>!x.has(p))));
const won=x=>lines.some(l=>l.every(p=>x.has(p)));
const quiet=(x,o)=>{if(won(x)||holes(x,o).size)return false;const tails=lines.filter(l=>!l.some(p=>o.has(p))&&l.filter(p=>x.has(p)).length===3).map(l=>l.filter(p=>!x.has(p)));return !tails.some((a,j)=>tails.slice(j+1).some(b=>a.some(p=>b.includes(p))));};
const index=x=>sort([...x].filter(p=>!B.has(p))).reduce((n,p,k)=>n+C(rank.get(p),k+1),0);
const flat=c=>Array.isArray(c)&&c.length===2&&Number.isInteger(c[0])&&c[0]>=0&&c[0]<3&&Array.isArray(c[1])&&c[1].length===5&&c[1].every(v=>Number.isInteger(v)&&v>=0&&v<2**25);
const {candidate,targets,receipt,report,seed_map}=input;
assert(candidate.format==="MAIN60-FORCING-FANOUT-CANDIDATES-V1");
assert(eq(candidate.base_x,sort(B))&&eq(candidate.before_o6,sort(O)));
const ids=targets.targets.map(t=>t.index);assert(ids.length===128&&eq(ids,candidate.target_indices));
assert(eq(sort(Object.keys(candidate.entries).map(Number)),ids));
let known=0,finite=0;const complete=[],partial=[],all=new Set(),groups=new Map();
for(const task of targets.targets){
 const x=new Set(task.x7),q=task.reply,o=new Set([...O,q]),entry=candidate.entries[task.index],node=entry.node;
 assert(x.size===7&&[...B].every(p=>x.has(p))&&![...x].some(p=>O.has(p))&&index(x)===task.index);
 assert(!won(x)&&eq(sort(holes(x,O)),[q])&&eq(task.before_o6,sort(O)));
 assert(entry.reply===q&&eq(node.x,sort(x))&&eq(node.o,sort(o)));
 const legal=U.filter(p=>!x.has(p)&&!o.has(p));assert(legal.length===111);
 assert(eq(sort([...Object.keys(node.book).map(Number),...node.unknown]),legal));
 assert(new Set([...Object.keys(node.book).map(Number),...node.unknown]).size===111);
 (node.unknown.length?partial:complete).push(task.index);
 for(const xp of legal){
  const xx=new Set([...x,xp]),key=sort(xx).join(",")+"|"+sort(o).join(",");all.add(key);assert(quiet(xx,o));
  if(Object.hasOwn(node.book,xp)){
   const value=node.book[xp];assert(Array.isArray(value)&&value.length===2);
   const [q8,c]=value;assert(Number.isInteger(q8)&&q8>=0&&q8<125&&!xx.has(q8)&&!o.has(q8));
   finite+=!flat(c);known++;
  }else{
   if(!groups.has(key))groups.set(key,{key,x8:sort(xx),before_o7:sort(o),bindings:[],tactics:{xwin:false,forced_replies:[],quiet_fork_moves:[]}});
   groups.get(key).bindings.push([task.index,xp]);
  }
 }
}
assert(known===14202&&finite===0&&all.size===13529);
assert(eq(partial,[2459,2817,2903,2908,6478,6480])&&complete.length===122);
assert(eq(receipt.complete_indices,complete)&&eq(receipt.unknown_indices,partial));
assert(receipt.root_count===122&&receipt.actual_callbacks===13542&&receipt.actual_terminal_occurrences===13542);
assert(report.complete_H8_bindings===known&&report.unresolved_H8_bindings===6&&report.distinct_unresolved_H8===4);
const result=[...groups.values()].sort((a,b)=>a.bindings[0][0]-b.bindings[0][0]||a.bindings[0][1]-b.bindings[0][1]);
assert(result.length===4&&result.reduce((s,g)=>s+g.bindings.length,0)===6);
const normal=gs=>gs.map(g=>({group_key:g.key||g.group_key,x8:g.x8,before_o7:g.before_o7,bindings:g.bindings})).sort((a,b)=>a.group_key.localeCompare(b.group_key));
assert(eq(normal(result),normal(seed_map.actual_missing_groups)));
const selectedKnown=partial.reduce((s,i)=>s+Object.keys(candidate.entries[i].node.book).length,0);
assert(selectedKnown===660);
return {format:"MAIN60-FANOUT-H8-REPAIR-GEOMETRY-V1",lines:109,base_x:sort(B),before_o6:sort(O),seed_parent_count:128,seed_known_bindings:known,seed_finite_H8_children:finite,all_H8_bindings:14208,all_distinct_H8:all.size,all_H8_quiet:true,complete_seed_parents:complete,partial_seed_parents:partial,selected_old_siblings:selectedKnown,unknown_bindings:6,unknown_boards:4,targets:result,native_or_certificate_replay:false};
})
