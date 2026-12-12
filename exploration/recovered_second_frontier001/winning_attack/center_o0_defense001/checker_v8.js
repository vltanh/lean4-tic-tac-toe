// Standalone positive ordinary O-nonloss DAG checker. Pure JavaScript; no search,
// file/network/native access or external proof imports. eval(source) returns the API.
(() => {
"use strict";
const need=(p,m)=>{if(!p)throw Error(m);};
const dict=v=>v!==null&&typeof v==="object"&&!Array.isArray(v);
function keys(v,expected,label){need(dict(v),label+" object");need(Object.keys(v).sort().join("|")===expected.slice().sort().join("|"),label+" fields");}
function parse(text) {
 need(typeof text==="string"&&text.length<=67108864,"JSON size");
 let i=0;
 const ws=()=>{while(i<text.length&&/[ \r\n\t]/.test(text[i]))i++;};
 function str(){
  const start=i;need(text[i++]==='"',"JSON string");
  while(i<text.length){
   if(text[i]==='"'){i++;return JSON.parse(text.slice(start,i));}
   if(text[i]==="\\"){i++;need(i<text.length,"JSON escape");if(text[i]==="u"){need(/^[0-9a-fA-F]{4}$/.test(text.slice(i+1,i+5)),"JSON unicode");i+=5;}else{need('"\\/bfnrt'.includes(text[i]),"JSON escape");i++;}}
   else{need(text.charCodeAt(i)>=32,"JSON control");i++;}
  }throw Error("Unterminated JSON string");
 }
 function val(depth){
  need(depth<=512,"JSON depth");ws();
  if(text[i]==='"')return str();
  if(text[i]==="{"){
   i++;ws();const out=Object.create(null);
   if(text[i]==="}"){i++;return out;}
   while(true){ws();const k=str();need(!Object.prototype.hasOwnProperty.call(out,k),"Duplicate JSON key");ws();need(text[i++]===":","JSON colon");out[k]=val(depth+1);ws();if(text[i]==="}"){i++;return out;}need(text[i++]===",","JSON comma");}
  }
  if(text[i]==="["){
   i++;ws();const out=[];if(text[i]==="]"){i++;return out;}
   while(true){out.push(val(depth+1));ws();if(text[i]==="]"){i++;return out;}need(text[i++]===",","JSON comma");}
  }
  for(const [s,v]of [["true",true],["false",false],["null",null]])if(text.slice(i,i+s.length)===s){i+=s.length;return v;}
  const m=text.slice(i).match(/^-?(?:0|[1-9][0-9]*)(?:\.[0-9]+)?(?:[eE][+-]?[0-9]+)?/);
  need(m,"JSON value");i+=m[0].length;const n=Number(m[0]);need(Number.isFinite(n),"JSON finite");return n;
 }
 const out=val(0);ws();need(i===text.length,"Trailing JSON data");return out;
}
const BOARD=Array.from({length:125},(_,p)=>p),LINES=[];
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const d=[dx,dy,dz];if(d.find(v=>v!==0)!==1)continue;
 for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
  const a=[x,y,z];if(a.some((p,k)=>p+4*d[k]<0||p+4*d[k]>=5))continue;
  LINES.push(Array.from({length:5},(_,k)=>25*(x+k*dx)+5*(y+k*dy)+z+k*dz).sort((a,b)=>a-b));
 }
}
LINES.sort((a,b)=>{for(let i=0;i<5;i++)if(a[i]!==b[i])return a[i]-b[i];return 0;});
const LINE_KEYS=new Set(LINES.map(a=>a.join(",")));
need(LINES.length===109&&LINE_KEYS.size===109,"109 exact lines");
function cells(a,label) {
 need(Array.isArray(a)&&a.length<=125,label+" array");
 for(let i=0;i<a.length;i++)need(Number.isInteger(a[i])&&a[i]>=0&&a[i]<125&&(i===0||a[i-1]<a[i]),label+" sorted cells");
 return new Set(a);
}
const same=(a,b)=>a.length===b.length&&a.every((p,i)=>p===b[i]);
const added=(a,p)=>a.concat(p).sort((a,b)=>a-b);
const wins=s=>LINES.some(l=>l.every(p=>s.has(p)));
function finishers(x,o) {
 const hs=new Set();
 for(const l of LINES)if(!l.some(p=>o.has(p))){
  const free=l.filter(p=>!x.has(p));if(free.length===1)hs.add(free[0]);
 }
 return hs;
}
function board(node) {
 const x=cells(node.x,"X"),o=cells(node.o,"O");
 need(!node.x.some(p=>o.has(p)),"overlapping board");
 need(node.turn==="X"||node.turn==="O","turn");
 need(node.turn==="X"?x.size===o.size:x.size===o.size+1,"turn cardinality");
 return {x,o,free:BOARD.filter(p=>!x.has(p)&&!o.has(p)),xwin:wins(x),owin:wins(o)};
}
function motion(m) {
 need(Array.isArray(m)&&m.length===125&&new Set(m).size===125&&m.every(p=>Number.isInteger(p)&&p>=0&&p<125),"motion permutation");
 need(LINES.every(l=>LINE_KEYS.has(l.map(p=>m[p]).sort((a,b)=>a-b).join(","))),"motion line preservation");
 return m;
}
function pairing(node) {
 const b=board(node);need(node.turn==="X"&&!b.xwin&&!b.owin,"pairing actual nonterminal X turn");
 const live=LINES.map((l,i)=>[l,i]).filter(([l])=>!l.some(p=>b.o.has(p))).map(([,i])=>i);
 need(Array.isArray(node.pairs)&&node.pairs.length===live.length,"pairing live count");
 const used=new Set();
 for(let k=0;k<live.length;k++){
  const row=node.pairs[k];need(Array.isArray(row)&&row.length===3,"pairing row");
  const [i,a,c]=row;need(Number.isInteger(i)&&i===live[k],"pairing exact sorted live line");
  need(Number.isInteger(a)&&Number.isInteger(c)&&0<=a&&a<c&&c<125,"pairing cells");
  for(const p of [a,c]){need(LINES[i].includes(p)&&!b.x.has(p)&&!b.o.has(p)&&!used.has(p),"pairing free/disjoint/on-line");used.add(p);}
 }
 return {live_lines:live.length,pairs:node.pairs.length};
}
const REPS=[1,2,4,6,7,8,9,12,14,24,31,32,33,34,37,38,39,44,49,64,74,124];
function rootGeometry(tasks,motions) {
 need(Array.isArray(tasks)&&tasks.length===22,"22 root tasks retained");
 const all=new Set();let certified=0,witnessCount=0;
 for(let i=0;i<tasks.length;i++){
  const t=tasks[i],known=t.status==="CERTIFIED_O_NONLOSS";
  keys(t,["x2","x","o","turn","orbit","witnesses","status","search_performed"].concat(known?["node"]:[]),"root task");
  need(t.x2===REPS[i]&&same(t.x,[...new Set([62,t.x2])].sort((a,b)=>a-b))&&same(t.o,[0])&&t.turn==="O","exact root board");
  need(t.status==="UNKNOWN"||known,"root status");
  need(typeof t.search_performed==="boolean","search metadata");
  cells(t.orbit,"root orbit");
  need(t.orbit.includes(t.x2)&&Array.isArray(t.witnesses)&&t.witnesses.length===t.orbit.length,"orbit witnesses");
  const got=[];
  for(const w of t.witnesses){
   keys(w,["cell","motion"],"witness");need(Number.isInteger(w.cell),"witness cell");
   const m=motions[String(w.motion)];need(m&&m[0]===0&&m[62]===62&&m[t.x2]===w.cell,"actual root motion");
   need(w.cell!==0&&w.cell!==62&&!all.has(w.cell),"root partition");
   all.add(w.cell);got.push(w.cell);witnessCount++;
  }
  got.sort((a,b)=>a-b);need(same(got,t.orbit),"orbit exact equality");
  if(known)certified++;
 }
 need(all.size===123&&BOARD.filter(p=>p!==0&&p!==62).every(p=>all.has(p)),"all legal X2 covered");
 return {tasks:22,witnesses:witnessCount,certified,unknown:22-certified};
}
function verify(proof) {
 keys(proof,["format","motions","root_tasks","nodes","claims"],"proof");
 need(proof.format==="CENTER-O0-POSITIVE-DEFENSE-DAG-V1","proof format");
 need(dict(proof.motions),"motions map");
 for(const [id,m]of Object.entries(proof.motions)){need(/^[A-Za-z0-9_.-]{1,80}$/.test(id),"motion id");motion(m);}
 const geometry=rootGeometry(proof.root_tasks,proof.motions);
 need(dict(proof.nodes)&&Object.keys(proof.nodes).length<=200000,"node dictionary bound");
 need(Array.isArray(proof.claims)&&proof.claims.length<=10000,"claims bound");
 const count={},states=new Map(),done=new Set(),active=new Set(),names=new Set();
 let edgeCount=0,pairCount=0,maxDepth=0;
 function state(id) {
  need(typeof id==="string"&&/^[A-Za-z][A-Za-z0-9_.-]{0,79}$/.test(id)&&Object.prototype.hasOwnProperty.call(proof.nodes,id),"node id");
  if(states.has(id))return states.get(id);
  const n=proof.nodes[id];need(dict(n),"node object");
  const b=board(n);states.set(id,b);return b;
 }
 function exact(id,x,o,turn) {
  state(id);const c=proof.nodes[id];
  need(c.turn===turn&&same(c.x,x)&&same(c.o,o),"edge exact actual board");
 }
 function visit(id,depth) {
  state(id);need(!active.has(id),"cyclic proof");if(done.has(id))return;
  need(depth<=256,"DAG depth bound");maxDepth=Math.max(maxDepth,depth);active.add(id);
  const n=proof.nodes[id],b=states.get(id),base=["kind","x","o","turn"];
  need(!b.xwin,"ordinary X win cannot prove O nonloss");
  if(n.kind==="o_win"){
   keys(n,base,"O win");need(n.turn==="X"&&b.owin,"actual O win");
  }else if(n.kind==="draw"){
   keys(n,base,"draw");need(n.turn==="O"&&!b.owin&&b.free.length===0&&n.x.length===63&&n.o.length===62,"full-board ordinary draw");
  }else{
   need(!b.owin&&b.free.length>0,"nonterminal node");
   if(n.kind==="pairing"){
    keys(n,base.concat("pairs"),"pairing");pairCount+=pairing(n).pairs;
   }else if(n.kind==="choose_o"){
    keys(n,base.concat(["reply","child"]),"O choice");need(n.turn==="O"&&Number.isInteger(n.reply)&&b.free.includes(n.reply),"legal O reply");
    exact(n.child,n.x,added(n.o,n.reply),"X");edgeCount++;visit(n.child,depth+1);
   }else if(n.kind==="all_x"){
    keys(n,base.concat("children"),"all X");need(n.turn==="X"&&dict(n.children),"all X turn/map");
    need(Object.keys(n.children).sort().join("|")===b.free.map(String).sort().join("|"),"every legal X child");
    for(const p of b.free){const child=n.children[p];exact(child,added(n.x,p),n.o,"O");edgeCount++;visit(child,depth+1);}
   }else if(n.kind==="transport"){
    keys(n,base.concat(["motion","child"]),"transport");const mk=String(n.motion);need(Object.prototype.hasOwnProperty.call(proof.motions,mk),"known motion");const m=proof.motions[mk];
    state(n.child);const c=proof.nodes[n.child];need(c.turn===n.turn,"transport turn");
    need(same(c.x.map(p=>m[p]).sort((a,b)=>a-b),n.x)&&same(c.o.map(p=>m[p]).sort((a,b)=>a-b),n.o),"exact transported X/O");
    edgeCount++;visit(n.child,depth+1);
   }else throw Error("Unknown defense rule");
  }
  count[n.kind]=(count[n.kind]||0)+1;active.delete(id);done.add(id);
 }
 for(const claim of proof.claims){
  keys(claim,["name","node"],"claim");need(typeof claim.name==="string"&&claim.name.length>0&&claim.name.length<=160&&!names.has(claim.name),"claim name");
  names.add(claim.name);visit(claim.node,0);
 }
 for(const t of proof.root_tasks)if(t.status==="CERTIFIED_O_NONLOSS"){
  exact(t.node,t.x,t.o,"O");visit(t.node,0);
 }
 need(done.size===Object.keys(proof.nodes).length,"unused proof nodes forbidden");
 return {format:"CENTER-O0-POSITIVE-DEFENSE-CHECKED-V1",positive_nodes:done.size,node_kinds:count,explicit_edges:edgeCount,pair_occurrences:pairCount,max_dag_depth:maxDepth,late_or_fixture_claims:proof.claims.length,root_tasks:geometry.tasks,root_motion_witnesses:geometry.witnesses,certified_opening_tasks:geometry.certified,unknown_opening_tasks:geometry.unknown,central_o0_nonloss:geometry.certified===22,whole_game_claimed:false,all_actual_terminals_and_edges_checked:true,all_X_children_exhausted:true};
}
return {parse,verify,checkPairing:pairing,validateMotion:motion,lines:LINES,rootRepresentatives:REPS};
})()
