function checkExceptional3PeerTraces(u,rows,index,pure,ordinary){
 "use strict";
 const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[p/25|0,(p/5|0)%5,p%5]),L=[],sort=a=>[...a].sort((a,b)=>a-b);
 for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
  const v=C[b].map((x,j)=>(x-C[a][j])/4);if(v.some(x=>!Number.isInteger(x)||Math.abs(x)>1))continue;
  L.push(Array.from({length:5},(_,t)=>25*(C[a][0]+t*v[0])+5*(C[a][1]+t*v[1])+C[a][2]+t*v[2]));
 }
 ok(L.length===109&&new Set(L.map(x=>sort(x).join(","))).size===109,"Independent endpoint line generator");
 const won=s=>L.some(l=>l.every(p=>s.has(p))),free=(x,o)=>B.filter(p=>!x.has(p)&&!o.has(p));
 const bases=[[0,1,30,60,91,120],[0,1,32,60,91,120],[0,1,34,60,91,120]],before=[[4,20,31,33,62,90],[4,20,30,31,33,62],[4,20,30,31,33,62]],vars=bases.map((x,f)=>free(new Set(x),new Set(before[f])));
 ok(pure.plays.length===112&&pure.steps.length===6272&&ordinary.plays.length===339,"Exact fixture ranges");
 let pc=0,oc=0,after=0,paired=0;const initial=[],ordinaryKinds={},pairedKinds={},books=[];
 for(let k=0;k<339;k++){
  const f=k/113|0,i=k%113,first=vars[f][i],p=ordinary.plays[k],x=new Set(bases[f]),o=new Set(before[f]);
  ok(p.frame===f&&p.initial_X7===first,"Exact ordinary root order");
  ok(Number.isInteger(p.ordinary_steps)&&p.ordinary_steps>=1&&p.ordinary_steps<=57,"Ordinary finite fixture bound");
  let rank=113,terminal=false;
  for(let count=0;count<p.ordinary_steps;count++){
   ok(!terminal&&!won(x)&&!won(o),"No ordinary step after terminal");
   const s=ordinary.steps[oc++];ok(Array.isArray(s)&&s.length===7,"Ordinary step shape");
   eq(s.slice(0,3),[f,first,count],"Ordinary step address");
   const[, , ,xp,q,kind,nextRank]=s,e=free(x,o),expected=count===0?first:((f+i)%2?e[e.length-1]:e[0]);
   ok(xp===expected&&Number.isInteger(xp)&&e.includes(xp),"Ordinary exact X fixture move");x.add(xp);
   ok(!won(x),"Ordinary X checked before O");
   if(q===null){
    ok(free(x,o).length===0&&x.size===63&&o.size===62&&!won(o),"Ordinary pass iff full nonwinning board");
    ok(kind==="DRAW"&&nextRank===0&&rank===1,"Ordinary exact final draw rank");terminal=true;
   }else{
    ok(Number.isInteger(q)&&free(x,o).includes(q),"Ordinary O move free");o.add(q);
    const terminalNow=won(o);
    ok(kind===(terminalNow?"OWIN":"single"),"Ordinary truthful terminal timing");
    ok(nextRank===(terminalNow?0:free(x,o).length),"Ordinary actual-cell rank");
    if(!terminalNow)ok(nextRank===rank-2,"Ordinary live decrease by two");
    terminal=terminalNow;
   }
   ok(nextRank<rank,"Ordinary rank decreases");rank=nextRank;
   if(count===0){
    const binding=index.bindings[k];ok(q===binding.reply&&kind==="single"&&nextRank===111,"Initial handoff matches selected pure leaf");
    initial.push([f,first,q,kind,nextRank,binding.token]);
   }
  }
  ok(terminal&&rank===0&&!won(x),"Ordinary fixture reaches actual terminal");
  eq(sort(x),p.final_x,"Ordinary final X");eq(sort(o),p.final_o,"Ordinary final O");
  ok(p.result===(won(o)?"OWIN":"DRAW"),"Ordinary summary result");
  if(p.result==="OWIN")ok(p.ordinary_steps<=56&&x.size===o.size,"Ordinary OWIN before last X turn");
  else ok(p.ordinary_steps===57,"Ordinary DRAW on turn57");
  ordinaryKinds[p.result]=(ordinaryKinds[p.result]||0)+1;
 }
 ok(oc===ordinary.steps.length,"No extra ordinary transitions");
 for(let token=1;token<=112;token++){
  const p=pure.plays[token-1],w=index.row_witnesses[token-1],[f,row]=rows[token-1],x=new Set([...bases[f],w.cell]),o=new Set(row[0]);
  for(const key of["token","frame","index","cell"])ok(p[key]===w[key],"Exact pure witness "+key);
  ok(!won(x)&&!won(o),"Pure witness starts actual nonterminal");
  let firstWin=null;
  for(let count=0;count<56;count++){
   const s=pure.steps[pc++];ok(Array.isArray(s)&&s.length===5,"Pure step shape");
   const[t,c,xp,q,kind]=s;ok(t===token&&c===count,"Exact pure step address");
   const e=free(x,o),expected=token%2?e[e.length-1]:e[0];ok(xp===expected&&e.includes(xp),"Pure exact X fixture move");x.add(xp);
   ok(!won(x),"Pure X checked before O even after virtual O wins");
   if(q===null){ok(count===55&&kind==="DRAW"&&!free(x,o).length&&x.size===63&&o.size===62,"Pure full-board pass only");}
   else{ok(count<55&&kind==="pure"&&Number.isInteger(q)&&free(x,o).includes(q),"Pure legal live response");o.add(q);if(firstWin===null&&won(o))firstWin=count+1;}
  }
  const real=firstWin===null?56:firstWin,result=firstWin===null?"DRAW":"OWIN";
  ok(p.virtual_steps===56&&p.virtual_result==="DRAW"&&p.ordinary_result===result&&p.ordinary_steps===real&&p.virtual_steps_after_actual_terminal===56-real,"Pure versus ordinary terminal accounting");
  paired+=real;after+=56-real;pairedKinds[result]=(pairedKinds[result]||0)+1;
 }
 ok(pc===pure.steps.length,"No extra pure transitions");
 const digest=a=>u.sha(u.bytes(a.map(u.encoded).join("")));
 for(let f=0;f<3;f++){
  const p=ordinary.plays.slice(113*f,113*(f+1)),s=ordinary.steps.filter(v=>v[0]===f);
  books.push({frame:f,fixtures:p.length,steps:s.length,min_steps:Math.min(...p.map(x=>x.ordinary_steps)),max_steps:Math.max(...p.map(x=>x.ordinary_steps)),transcript_sha256:digest(s)});
 }
 return{format:"EXCEPTIONAL3-SEMANTIC-PEER-TRACE-AUDIT-V1",ordinary_fixtures:339,ordinary_fixture_steps:oc,ordinary_terminal_counts:ordinaryKinds,pure_fixtures:112,pure_fixture_steps:pc,paired_ordinary_steps:paired,paired_ordinary_terminal_counts:pairedKinds,virtual_steps_after_actual_terminal:after,initial_H7_records:initial,initial_H7_sha256:digest(initial),pure_fixture_sha256:digest(pure.steps),ordinary_fixture_sha256:digest(ordinary.steps),per_book:books,all_X_before_O_checked:true,all_move_legality_checked:true,all_actual_rank_steps_checked:true,all_actual_terminal_stops_checked:true,all_exact_fixture_choices_checked:true,V8_reference_only:true,native_or_Python_executed:false,ordinary_source_accepted:false,original_endpoint_reads:0,refs_changed:false};
}
