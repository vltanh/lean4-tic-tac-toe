function verifyFamily19FortyEightyCapacity(u,g,literalFactory,comparison,table,templateReceipt){
 const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),X=[0,1,19,20,34,60,100,120],before=[4,30,31,32,33,62,91],P=[];
 for(let r=0;r<5;r++)P.push(Array.from({length:5},(_,c)=>5*r+c));for(let c=0;c<5;c++)P.push(Array.from({length:5},(_,r)=>5*r+c));P.push([0,6,12,18,24],[4,8,12,16,20]);
 const pc=n=>{let v=0;for(;n;n&=n-1)v++;return v;},solver=literalFactory(32768,30000000,45000),actualGames=new Map(),cases=[];
 const scope=comparison.scopes.find(s=>s.frame.name==="alternate30_counter32_h8");ok(scope,"Pinned capacity frame");
 for(const q of[40,80])for(let axis=0;axis<3;axis++){
  const o=g.sort([...before,q]);ok(!X.includes(q)&&!before.includes(q)&&!g.won(X)&&!g.won(o),"Live hard leaf");
  const cross=g.L.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>g.C[p][axis]===g.C[l[0]][axis])),planes=[];
  for(let h=0;h<5;h++){
   const project=p=>{const c=g.C[p].filter((_,i)=>i!==axis);return 5*c[0]+c[1];},xo=X.filter(p=>g.C[p][axis]===h).map(project),oo=o.filter(p=>g.C[p][axis]===h).map(project),blocked=P.reduce((m,l,i)=>m|(l.some(p=>oo.includes(p))?1<<i:0),0);
   const ev=comparison.template_evidence.patterns[blocked];let lower=table[blocked],mapped=0;
   if(lower){ok(ev&&ev.template,"Exact template witness");const t=ev.template,receipt=templateReceipt.templates.find(v=>v.template===t.template);ok(receipt&&receipt.fresh_pass===true&&receipt.lower===lower&&receipt.blocked===t.template_blocked,"Pinned exhaustive template premise");
    eq(g.sort(t.rows),[0,1,2,3,4],"Template row bijection");eq(g.sort(t.columns),[0,1,2,3,4],"Template column bijection");
    for(let i=0;i<12;i++)if(!(t.template_blocked&(1<<i))){const image=P[i].map(p=>{let r=t.rows[p/5|0],c=t.columns[p%5];if(t.transpose)[r,c]=[c,r];return 5*r+c;}).sort((a,b)=>a-b),j=P.findIndex(l=>u.same(l,image));ok(j>=0,"Mapped template target is planar");mapped|=1<<j;}
    eq(mapped,t.mapped_live,"Exact live template image");ok((mapped&(4095^blocked))===mapped,"Template image contained in actual live game");
   }
   let actual=null;
   if(axis!==2&&h===1){
    ok(blocked===3562||blocked===3554,"Two actual plane patterns");const k=blocked===3562?7:8,live=P.filter((_,i)=>!(blocked&(1<<i))),available=g.sort([...new Set(live.flat())].filter(p=>!xo.includes(p)&&!oo.includes(p))),key=JSON.stringify([blocked,xo,oo,k]);
    if(!actualGames.has(key)){
     const masks=live.map(l=>l.reduce((m,p)=>m|(1<<p),0)),stats={blocked,fixed_x:xo,fixed_o:oo,live_targets:live,available,support_size:k,enumerated:0,immediate_losing:0,literal_losing:0,winning:0};
     function enumerate(pos,left,mask){if(!left){stats.enumerated++;const edges=masks.map(e=>e&mask);if(edges.some(e=>pc(e)<2)){stats.immediate_losing++;return;}ok(solver.solve(edges)===false,"Every maximum-size actual support loses");stats.literal_losing++;return;}for(let i=pos;i<=available.length-left;i++)enumerate(i+1,left-1,mask|(1<<available[i]));}
     enumerate(0,k,0);ok(stats.enumerated===stats.immediate_losing+stats.literal_losing,"Complete exhaustive support domain");stats.proven_lower=k+1;actualGames.set(key,stats);
    }
    actual=actualGames.get(key);lower=Math.max(lower,actual.proven_lower);
   }
   planes.push({plane:h,blocked,local_x:xo,local_o:oo,pinned_template_lower:table[blocked],template_image:mapped,actual_exhaustive_lower:actual?actual.proven_lower:null,lower});
  }
  const recorded=scope.replies.find(r=>r.reply===q).axes[axis];eq(recorded.blocked,planes.map(p=>p.blocked),"Independent blocked patterns");eq(recorded.crossing,cross.length,"Independent crossing count");
  const total=2*cross.length+planes.reduce((n,p)=>n+p.lower,0);ok(total>109,"Exact flat-format capacity exclusion");
  cases.push({reply:q,axis,planes,crossing_pairs:cross.length,crossing_cells:2*cross.length,necessary_cells:total,actual_free_cells:109,excluded_flat_five_plane_pair_format:true});
 }
 const stats=solver.stats();delete stats.millis;
 return{format:"FAMILY19-FORTY-EIGHTY-CAPACITY-REVIEW-V1",status:"EXCLUDED_IN_FLAT_FIVE_PLANE_PLUS_DISJOINT_PAIRS_FORMAT",X8:X,before_O8:before,cases,actual_plane_exhaustive_games:[...actualGames.values()],literal_stats:stats,inherited_planar_template_floors:true,inherited_template_core_exhaustive_enumeration_replayed_here:false,template_images_and_crossing_counts_rederived:true,actual_plane_enumerations_replayed_here:true,smaller_supports_excluded_by_monotonic_extension:true,ordinary_strategy_impossibility_claimed:false,source_admission:false,original_endpoints_read:false,refs_mutated:false};
}