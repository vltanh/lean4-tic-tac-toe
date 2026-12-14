function verifyH591Counter40(u,g,localFactory,row){
"use strict";
const ok=u.ok,sort=g.sort,B=g.B,x5=[0,1,60,91,120],o5=[4,20,31,33,62],o6=[4,20,30,31,33,62],x7=[0,1,40,60,91,93,120],o7=[4,20,30,31,32,33,62],x8=[0,1,34,40,60,91,93,120],o8=[4,20,30,31,32,33,41,62];
for(const[a,b]of[[40,93],[93,40]]){const x6=sort([...x5,a]);ok(!g.won(x6)&&!g.won(o5)&&!x6.includes(30),"Actual O5=20 X6 prefix");ok(u.same(sort([...x6,b]),x7)&&!g.won(x7)&&!g.won(o6),"Actual X7 prefix");}
ok(u.same(row[0],o8)&&!g.won(o7)&&!g.won(o8),"Exact counter O sets");
const children=B.filter(p=>!x7.includes(p)&&!o7.includes(p));ok(children.length===111&&children.includes(34),"Counter111 domain");
const timing=children.map(p=>{const xx=sort([...x7,p]);ok(!g.won(xx),"X8 win checked before O8");const q=p===34?41:34;ok(!xx.includes(q)&&!o7.includes(q),"Actual O8 legal");const oo=sort([...o7,q]),terminal=g.won(oo);ok(terminal===(p!==34),"Exact actual terminal timing");return[p,q,terminal?"OWIN":"PURE",terminal?0:109];});
const axis=row[1],masks=row[2],C=g.C,project=p=>{const c=C[p],d=c.filter((_,k)=>k!==axis);return[c[axis],1<<(5*d[0]+d[1])];},support=B.filter(p=>{const[h,b]=project(p);return!!(masks[h]&b);});
ok(support.every(p=>!x8.includes(p)&&!o8.includes(p)),"New forced board disjoint support");
const local=localFactory(32768,30000000,45000),games=[];
for(let h=0;h<5;h++){const edges=[...new Set(g.L.filter(l=>!l.some(p=>o8.includes(p))&&l.every(p=>C[p][axis]===h)).map(l=>l.reduce((s,p)=>s|project(p)[1],0)&masks[h]))].sort((a,b)=>a-b);ok(local.solve(edges),"Fresh literal local win");games.push({plane:h,edges,defender_wins:true});}
const liveCross=g.L.filter(l=>!l.some(p=>o8.includes(p))&&!l.every(p=>C[p][axis]===C[l[0]][axis])),slots=liveCross.flatMap(l=>[l,l]),owner=new Int16Array(125),matched=new Int16Array(slots.length);owner.fill(-1);matched.fill(-1);
for(let start=0;start<slots.length;start++){const seenP=new Uint8Array(125),seenS=new Uint8Array(slots.length),parentP=new Int16Array(125),queue=[start];seenS[start]=1;let end=-1;for(let at=0;at<queue.length&&end<0;at++){const s=queue[at];for(const p of slots[s]){if(x8.includes(p)||o8.includes(p)||support.includes(p)||seenP[p])continue;seenP[p]=1;parentP[p]=s;if(owner[p]<0){end=p;break;}if(!seenS[owner[p]]){seenS[owner[p]]=1;queue.push(owner[p]);}}}ok(end>=0,"Fresh independent matching");while(end>=0){const s=parentP[end],old=matched[s];matched[s]=end;owner[end]=s;end=old;}}
ok(new Set(matched).size===slots.length,"Distinct44 matching cells");const matching=liveCross.map((line,i)=>({line,cells:[matched[2*i],matched[2*i+1]]}));for(const r of matching)ok(r.cells.every(p=>r.line.includes(p)&&!x8.includes(p)&&!o8.includes(p)&&!support.includes(p)),"Matching witness checks");
const stats=local.stats();delete stats.millis;
return{format:"H591-NEW-COUNTER-40-93-PEER-AUDIT-V1",candidate_only:true,complete_source:false,new_source_admission_required:true,existing_counter_callback_reused:false,pair:[40,93],both_initial_X_orders_checked:true,actual_O5:20,actual_O6:30,O7:32,forced_X8:34,forced_O8:41,ordinary_OWIN_children:110,pure_children:1,actual_x7:x7,actual_o7:o7,forced_x8:x8,forced_o8:o8,all111_X_before_O_checked:true,timing,row,support_cells:support.length,local_games:games,literal_solver:stats,crossing_lines:liveCross.length,matching,remaining:109};
}
