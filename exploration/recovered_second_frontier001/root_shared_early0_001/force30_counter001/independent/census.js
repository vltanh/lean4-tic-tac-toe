function checkForce30H6Reduction(){
 const B=[0,1,60,90,120],O5=[4,31,33,62,91],O=[4,30,31,33,62,91],board=Array.from({length:125},(_,i)=>i),a=32,b=34;
 const add=(x,...p)=>[...new Set([...x,...p])].sort((a,b)=>a-b),eq=(x,y)=>JSON.stringify(x)===JSON.stringify(y),free=(x,o,p)=>!x.includes(p)&&!o.includes(p),lines=[];
 for(let p=0;p<125;p++)for(let q=p+1;q<125;q++){
  const x=[Math.floor(p/25),Math.floor(p/5)%5,p%5],y=[Math.floor(q/25),Math.floor(q/5)%5,q%5],s=y.map((v,j)=>(v-x[j])/4);
  if(s.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;
  lines.push(Array.from({length:5},(_,k)=>25*(x[0]+k*s[0])+5*(x[1]+k*s[1])+x[2]+k*s[2]));
 }
 if(lines.length!==109)throw Error("lines");
 const win=x=>lines.some(l=>l.every(p=>x.includes(p))),holes=(x,o)=>[...new Set(lines.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))))];
 const live=lines.filter(l=>!l.some(p=>O.includes(p))),V=board.filter(p=>!B.includes(p)&&!O.includes(p)),regular=V.filter(v=>![a,b].includes(v));
 if(live.length!==71||Math.max(...live.map(l=>l.filter(p=>B.includes(p)).length))!==1||V.length!==114||regular.length!==112||!win(add(O,a,b)))throw Error("base counter");
 const tasks=[],book=new Map();for(const v of regular)for(const endpoint of[a,b]){const reply=endpoint===a?b:a,t={v,endpoint_x:endpoint,reply_o:reply,x7:add(B,v,endpoint),o7:add(O,reply)};tasks.push(t);book.set(v+":"+endpoint,t);}
 const c={H6:0,regular:0,exceptional:0,X7:0,immediate_endpoint:0,delayed:0,O8_wins:0,delayed_book_steps:0,exceptional_endpoint:0,collision:0},delayed=new Set(),rows=[];
 for(const v of V){const x6=add(B,v),max=Math.max(...live.map(l=>l.filter(p=>x6.includes(p)).length));
  if(max>2||!eq(holes(x6,O5),[30])||win(x6)||!free(x6,O5,30))throw Error("H6 guard");rows.push({v,max_live_X6:max});c.H6++;
  if(v===a||v===b)c.exceptional++;else c.regular++;
  for(const p of board){if(!free(x6,O,p))continue;const x7=add(x6,p);if(win(x7))throw Error("X7 win");c.X7++;
   if(v===a||v===b){const other=v===a?b:a;if(p===other){if(!eq(x7,add(B,a,b)))throw Error("collision");c.collision++;}
    else {const t=book.get(p+":"+v);if(!t||!eq(t.x7,x7)||!eq(t.o7,add(O,other)))throw Error("exceptional book");c.exceptional_endpoint++;}continue;}
   if(p===a||p===b){const t=book.get(v+":"+p);if(!eq(t.x7,x7)||!free(x7,O,t.reply_o))throw Error("endpoint");c.immediate_endpoint++;continue;}
   const o7=add(O,a),t=book.get(v+":"+b);if(!free(x7,O,a)||!eq(t.o7,o7)||!free(t.x7,t.o7,p))throw Error("delayed legality");c.delayed++;
   let legal=0;for(const xp of board){if(!free(x7,o7,xp))continue;legal++;if(max+2>=5)throw Error("safeTwo");
    if(xp===b){const x8=add(x7,xp);if(!eq(x8,add(t.x7,p)))throw Error("same board replay");c.delayed_book_steps++;delayed.add(x8.join(","));}
    else{if(xp===b||!free(x7,o7,b))throw Error("O8 legality");c.O8_wins++;}}
   if(legal!==111)throw Error("legal X8");
  }
 }
 const expected={H6:114,regular:112,exceptional:2,X7:12882,immediate_endpoint:224,delayed:12432,O8_wins:1367520,delayed_book_steps:12432,exceptional_endpoint:224,collision:2};
 if(!eq(c,expected)||delayed.size!==6216||tasks.length!==224)throw Error("census");
 return {format:"FORCE30-H6-COUNTER-INDEPENDENT-AUDIT-V1",geometry_only:true,complete_controller:false,base_x:B,before_o5:O5,after_o6:O,endpoints:[a,b],lines:109,live_lines:71,base_live_max:1,H6_live_max:2,two_future_X_max:4,counts:c,distinct_delayed_X8:6216,endpoint_tasks:tasks,root_bounds:rows,collision:{x7:add(B,a,b),before_o6:O},scope:"224 genuine endpoint LocalBooks plus one collision continuation remain explicit premises; no concrete Lean instance or completed ordinary controller."};
}
