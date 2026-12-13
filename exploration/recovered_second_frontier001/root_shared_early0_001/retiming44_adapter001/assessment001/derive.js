function retiming44MoveExchange(censusRaw,geometryRaw,noncounterRaw,u) {
 const eq=(a,b,m)=>u.ok(u.same(a,b),m);
 eq(u.rawMeta(u.bytes(censusRaw)),{bytes:54215,sha256:"1b0995794b64e19f38091270e2bab2ff64b964c71683303adcde38ee9fed90ef"},"Exact H6 census");
 eq(u.rawMeta(u.bytes(geometryRaw)),{bytes:41991,sha256:"fc9993c4b411b825d638427243d9abae560d1d43c9dc64411140fce59eeff04b"},"Exact accepted H6 geometry");
 eq(u.rawMeta(u.bytes(noncounterRaw)),{"bytes":649793,"sha256":"5799d66878f60625e7988618d8f8ed2dcc3cc07f8a6f2b0cead02cdfe6511412"},"Exact broad noncounter candidate screen");
 const census=u.parse(censusRaw),geo=u.parse(geometryRaw),screen=u.parse(noncounterRaw);
 const B=[0,1,120],O5=[4,31,33,62,91],O60=O5.concat(60).sort((a,b)=>a-b),O30=O5.concat(30).sort((a,b)=>a-b),board=Array.from({length:125},(_,i)=>i),coords=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],lines=[];
 for(let start=0;start<125;start++)for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
  const ds=[dx,dy,dz];if(ds.find(v=>v)!==1)continue;const a=coords(start);if(a.some((v,i)=>v+4*ds[i]<0||v+4*ds[i]>4))continue;
  lines.push(Array.from({length:5},(_,k)=>25*(a[0]+k*dx)+5*(a[1]+k*dy)+a[2]+k*dz));
 }
 u.ok(lines.length===109,"Independent109 lines");
 const sort=a=>a.slice().sort((a,b)=>a-b),won=x=>lines.some(l=>l.every(p=>x.includes(p)));
 function holes(x,o){return sort([...new Set(lines.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))))]);}
 function index(x,base,o){const vs=board.filter(p=>!base.includes(p)&&!o.includes(p)),r=x.filter(p=>!base.includes(p)).map(p=>vs.indexOf(p)).sort((a,b)=>a-b);u.ok(r.every(i=>i>=0),"Index domain");let sum=0;for(let k=0;k<r.length;k++){let v=1;for(let j=1;j<=k+1;j++)v=v*(r[k]-j+1)/j;sum+=v;}return Math.round(sum);}
 const mainVars=board.filter(p=>!B.includes(p)&&!O60.includes(p)),regular=[],exceptional=[],parents=[],qhist={},chosen=new Map(screen.selected_pairs),pending=new Set(screen.unknown_indices);
 const beforeScreen=u.rawMeta(u.bytes(noncounterRaw));
 const censusParents=census.h6.retiming;u.ok(censusParents.length===44&&geo.retiming_parents.length===44,"44 exact retiming parents");
 let regularCount=0,exceptionCount=0;
 for(const row of censusParents){
  const x=row.x,q=row.holes[0],hi=index(x,B,O5);u.ok(x.length===6&&!won(x)&&!x.includes(60)&&!x.includes(30)&&!x.includes(90),"Retimed X6 frame");
  eq(holes(x,O5),[q],"Unique forced O6");u.ok(q!==30&&q!==60&&q!==90&&!x.includes(q)&&!O5.includes(q),"Forced reply legal for both exchanges");
  const after=sort(O5.concat(q));u.ok(!won(after),"Actual O6 nonwinning");
  const bound=geo.retiming_parents.find(p=>p.index===hi);u.ok(bound&&bound.missing_X7===q,"Accepted retiming record");eq(sort(B.concat(bound.extra)),x,"Accepted retiming X6");
  qhist[q]=(qhist[q]||0)+1;let n=0;const ids=[];
  for(const xp of board.filter(p=>!x.includes(p)&&!after.includes(p))){
   const xx=sort(x.concat(xp));u.ok(!won(xx),"Actual X7 cannot win after forced block");n++;
   if(xp!==60){
    u.ok(!xx.some(p=>O60.includes(p))&&xx.length===7&&B.every(p=>xx.includes(p)),"Virtual main60 membership");eq(holes(xx,O60),[q],"Main60 reply must be q");
    u.ok(!holes(O60,xx).length,"No virtual O7 win can bypass q");
    const child=index(xx,B,O60);u.ok(!geo.multiplicity.zero_indices.includes(child),"Excluded11 wins unreachable");
    eq(sort(O60.concat(q)),sort(after.concat(60)),"Exact ordinary/virtual post-O7 board");
    regular.push([hi,xp,child,q,60]);ids.push(child);regularCount++;
   }else{
    const base=[0,1,60,120];u.ok(base.every(p=>xx.includes(p))&&!xx.some(p=>O30.includes(p)),"Virtual broad30 membership");eq(holes(xx,O30),[q],"Broad30 reply must be q");
    u.ok(!holes(O30,xx).length,"No virtual broad O7 win bypass");
    const child=index(xx,base,O30);u.ok(census.new_H7.unsafe.some(p=>p.index===child&&u.same(p.x,xx)&&u.same(p.holes,[q])),"One of56 current-four broad parents");
    eq(sort(O30.concat(q)),sort(after.concat(30)),"Exact exceptional post-O7 board");
    const proposed=chosen.get(child);u.ok((proposed!==undefined)!==pending.has(child),"Exact residual partition");
    exceptional.push({H6_index:hi,x6:x,forced_O6:q,X7_move:60,x7:xx,broad_H7_index:child,actual_O7:30,virtual_O7:q,post_O7:sort(after.concat(30)),candidate_row:proposed===undefined?null:proposed,new_search_obligation:proposed===undefined?"already_in_broad52_forced_residuals":"none_beyond_cold_admission"});
    exceptionCount++;
   }
  }
  u.ok(n===113&&ids.length===112,"113 actual X7 interfaces per retimed root");parents.push({H6_index:hi,x6:x,forced_O6:q,main60_handoffs:112,broad30_handoffs:1,regular_main60_indices:ids});
 }
 eq(sort(parents.map(p=>p.H6_index)),geo.flags.three_indices,"All accepted44 retiming flags");
 eq(sort(regular.map(r=>r[2])),geo.multiplicity.three_indices,"Exactly4928 omitted nonwinning main60 predecessor interfaces");
 u.ok(new Set(regular.map(r=>r[2])).size===4928&&regularCount===4928&&exceptionCount===44,"Unique complete interface census");
 const actualCovered=exceptional.filter(r=>r.candidate_row!==null).map(r=>[r.broad_H7_index,r.candidate_row]);
 eq(actualCovered.map(r=>r[0]),[243,48873],"Exact2 matched exceptional proposals");
 return{format:"RETIMING44-MOVE-EXCHANGE-CENSUS-V1",candidate_only:true,complete_source:false,before_o5:O5,base_x6:B,parents:44,actual_X7_interfaces:4972,interfaces_into_completed_main60:4928,conditional_broad30_interfaces:44,regular_main60_indices_exactly_accepted_multiplicity3:true,all_actual_and_virtual_X7_nonwinning:true,all_forced_replies_unique:true,all_handoff_boards_identical:true,all_earlier_O_boards_nonwinning:true,q_histogram:qhist,parent_records:parents,exceptional,regular_transcript:{encoding:"Canonical JSON array of[H6_colex_index,actual_X7_move,main60_H7_colex_index,virtual_O7_q,actual_O7_60]",...u.rawMeta(u.bytes(u.encoded(regular)))},broad_current_four_subset:44,matching_only_proposals:actualCovered,broad_finite_residual_subset:42,additional_search_outside_broad_residual:false,noncounter_input:beforeScreen,source_obligation:"Main60 Family is already complete. The44 exceptional paths remain conditional on a completed broad O6=30 H7 provider (or separately cold-gated exact leaves). Runtime reply/state handoffs have not been executed here.",python_or_native_replayed:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}

