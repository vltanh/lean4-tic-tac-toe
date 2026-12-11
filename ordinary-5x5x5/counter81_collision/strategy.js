/* Self-contained exact ordinary-game helper. No filesystem, network, saved
   semantic answers, or ghost O-win shortcut. Cells are 25*x+5*y+z.
   Evaluating this file returns {start, startRetimed, advance, verify, sourceData}.
   Proof boundary: explicit finite component minimax and fresh matching;
   this is not a Lean theorem or a proof of the broader opening family. */
(function () {
  "use strict";
  function assert(p, message) { if (!p) throw new Error(message); }
  const BOARD = Array.from({length:125}, (_,i) => i);
  const C = [0,1,31,78,91,104], D = [4,20,33,43,62], SETUP = 81;
  const ENDS = [24,100], COUNTER = [24,43,62,81,100];
  const SOURCE = [
    {ghost:24, x:[0,1,24,31,78,91,104], o:[4,20,33,43,62,81,100],
     certificate:[0,[489920,19946525,20742777,14464149,6239170]]},
    {ghost:100, x:[0,1,31,78,91,100,104], o:[4,20,24,33,43,62,81],
     certificate:[0,[932800,24271889,28410744,30995732,30790606]]}
  ];
  const sort = a => [...a].sort((x,y) => x-y);
  const eq = (a,b) => JSON.stringify(sort(a)) === JSON.stringify(sort(b));
  const key = (x,o) => sort(x).join(",")+"|"+sort(o).join(",");
  const xyz = p => [Math.floor(p/25),Math.floor(p/5)%5,p%5];
  const cell = p => 25*p[0]+5*p[1]+p[2];
  const LINES = [];
  for (let a=-1;a<=1;a++) for (let b=-1;b<=1;b++) for (let c=-1;c<=1;c++) {
    const d=[a,b,c];
    if (d.find(v=>v)!==1) continue;
    for (const p of BOARD) {
      const s=xyz(p);
      if (s.every((v,i)=>v+4*d[i]>=0 && v+4*d[i]<5))
        LINES.push(Array.from({length:5},(_,t)=>cell(s.map((v,i)=>v+t*d[i]))));
    }
  }
  assert(LINES.length===109 && new Set(LINES.map(l=>sort(l).join(","))).size===109,"109 lines");
  const won = x => { const s=new Set(x); return LINES.some(l=>l.every(p=>s.has(p))); };
  function holes(x,o) {
    const X=new Set(x),O=new Set(o);
    return sort(new Set(LINES.filter(l=>l.every(p=>!O.has(p)) && l.filter(p=>X.has(p)).length===4)
      .map(l=>l.find(p=>!X.has(p)))));
  }
  function liveMax(x,o) {
    const X=new Set(x),O=new Set(o);
    return Math.max(0,...LINES.filter(l=>l.every(p=>!O.has(p))).map(l=>l.filter(p=>X.has(p)).length));
  }
  function free(x,o) { const occupied=new Set([...x,...o]);return BOARD.filter(p=>!occupied.has(p)); }
  function validate(x,o) {
    assert(new Set(x).size===x.length && new Set(o).size===o.length,"duplicates");
    assert([...x,...o].every(p=>Number.isInteger(p)&&p>=0&&p<125),"cells");
    assert(!x.some(p=>o.includes(p)) && x.length===o.length,"equal actual turn");
    assert(!won(x),"X already won");
  }
  const pop = n => { n-=n>>>1&0x55555555;n=(n&0x33333333)+(n>>>2&0x33333333);
    return (((n+(n>>>4))&0x0f0f0f0f)*0x01010101)>>>24; };
  const bits = n => {const r=[];while(n){const b=n&-n;r.push(b);n^=b;}return r;};
  const norm = es => [...new Set(es)].sort((a,b)=>a-b);
  const memo = new Map();
  let minimaxCalls=0, minimaxHits=0, certChecks=0;
  // Literal recurrence from four_round/verify.py, not the reduced search solver.
  function defender(es) {
    minimaxCalls++;
    if (!es.length) return true;
    if (es.some(e=>pop(e)<2)) return false;
    const k=es.join(",");
    if (memo.has(k)) {minimaxHits++;return memo.get(k);}
    let active=0;for (const e of es) active|=e;
    for (const x of bits(active)) {
      const short=es.map(e=>e&~x),threats=[...new Set(short.filter(e=>pop(e)===1))];
      if (threats.length>1) {memo.set(k,false);return false;}
      let ok=false;
      for (const y of threats.length?threats:bits(active&~x))
        if (defender(norm(short.filter(e=>!(e&y))))) {ok=true;break;}
      if (!ok) {memo.set(k,false);return false;}
    }
    memo.set(k,true);return true;
  }
  function mapped(p,axis) {
    const c=xyz(p),d=[0,1,2].filter(k=>k!==axis);
    return 25*c[d[0]]+5*c[d[1]]+c[axis];
  }
  function checkCert(x,o,cert) {
    validate(x,o);assert(Array.isArray(cert)&&cert.length===2,"flat pure certificate only");
    const [axis,H]=cert;
    assert(Number.isInteger(axis)&&axis>=0&&axis<3&&H.length===5,"axis/masks");
    assert(H.every(h=>Number.isInteger(h)&&h>=0&&h<2**25),"mask values");
    const X=new Set(x),O=new Set(o),local=new Set(),planar=Array.from({length:5},()=>[]),cross=[];
    for (const p of BOARD) {
      const z=mapped(p,axis);
      if (H[z%5]&(1<<Math.floor(z/5))) local.add(p);
    }
    assert(![...local].some(p=>X.has(p)||O.has(p)),"occupied local support");
    for (const l of LINES) {
      if (l.some(p=>O.has(p))) continue;
      const layer=mapped(l[0],axis)%5;
      if (l.every(p=>mapped(p,axis)%5===layer))
        planar[layer].push(H[layer]&l.reduce((m,p)=>m|(1<<Math.floor(mapped(p,axis)/5)),0));
      else cross.push(l);
    }
    for (const es of planar) assert(defender(norm(es)),"literal local minimax failed");
    const slots=cross.flatMap(l=>{const s=l.filter(p=>!X.has(p)&&!O.has(p)&&!local.has(p));return[s,s];});
    const owner=new Int16Array(125);owner.fill(-1);
    function place(i,seen) {
      for (const p of slots[i]) if (!seen[p]) {
        seen[p]=1;
        if (owner[p]<0||place(owner[p],seen)) {owner[p]=i;return true;}
      }
      return false;
    }
    assert(slots.every((_,i)=>place(i,new Uint8Array(125))),"fresh crossing matching");
    const assigned=Array(slots.length).fill(-1);
    for (const p of BOARD) if (owner[p]>=0) assigned[owner[p]]=p;
    const pairs=cross.map((l,i)=>[assigned[2*i],assigned[2*i+1]]);
    const used=new Set();
    pairs.forEach((pair,i)=>{assert(pair[0]!==pair[1] && pair.every(p=>cross[i].includes(p)),"pair incidence");
      for(const p of pair){assert(!X.has(p)&&!O.has(p)&&!local.has(p)&&!used.has(p),"pair disjointness");used.add(p);}});
    certChecks++;
    return {axis,H:H.slice(),local,planar,cross,pairs,unused:free(x,o).filter(p=>!local.has(p)&&!used.has(p))};
  }
  // Genuine pure Maker--Breaker response. Virtual O lines are deliberately ignored.
  function pureResponse(x,o,xp,cert) {
    const data=checkCert(x,o,cert);
    assert(free(x,o).includes(xp),"legal pure insertion");
    const xx=sort([...x,xp]);assert(!won(xx),"pure source allowed an X win");
    if(!free(xx,o).length)return {kind:"DRAW",reply:null,x:xx,o:o.slice()};
    let q=null;
    const inserted=mapped(xp,data.axis),insertedLayer=inserted%5,insertedBit=1<<Math.floor(inserted/5);
    if (data.local.has(xp) && data.planar[insertedLayer].some(e=>e&insertedBit)) {
      const z=inserted,k=insertedLayer,xb=insertedBit;
      const short=data.planar[k].map(e=>e&~xb);
      let active=0;for(const e of short)active|=e;
      const candidates=free(xx,o).filter(p=>{
        const y=mapped(p,data.axis);return y%5===k && (active&(1<<Math.floor(y/5)));});
      q=candidates.find(p=>{const y=1<<Math.floor(mapped(p,data.axis)/5);
        return defender(norm(short.filter(e=>!(e&y))));});
      assert(Number.isInteger(q),"local response exists");
    } else {
      const pair=data.pairs.find(pair=>pair.includes(xp));
      if(pair) q=pair.find(p=>p!==xp);
      else {
        // Two spare cells persist at all nine common-block boards.
        q=data.unused.find(p=>p!==xp);
        if(q===undefined)q=free(xx,o)[0];
        assert(Number.isInteger(q),"unused-cell response");
      }
    }
    assert(free(xx,o).includes(q),"legal pure reply");
    const H=data.H.slice();
    for(const p of [xp,q]){const z=mapped(p,data.axis);H[z%5]&=~(1<<Math.floor(z/5));}
    const oo=sort([...o,q]),result={kind:"handoff",reply:q,x:xx,o:oo,certificate:[data.axis,H]};
    checkCert(xx,oo,result.certificate);
    return result;
  }
  const certFor = g => SOURCE.find(s=>s.ghost===g).certificate.map((v,i)=>i?v.slice():v);
  function shadow(node,g) {
    assert(node.kind==="dual" && ENDS.every(p=>!node.x.includes(p)&&!node.o.includes(p)),"dual endpoints");
    const mate=ENDS.find(p=>p!==g),x=sort([...node.x,g]),o=sort([...node.o,mate]),certificate=certFor(g);
    checkCert(x,o,certificate);
    return {x,o,certificate};
  }
  function start(x6=C,o5=D) {
    assert(eq(x6,C)&&eq(o5,D),"exact initial source");
    assert(free(C,D).includes(SETUP),"legal actual O6");
    const node={kind:"dual",reply:SETUP,x:C.slice(),o:sort([...D,SETUP]),blocks:0};
    validate(node.x,node.o);assert(!won(node.o),"initial O win");
    for(const g of ENDS)shadow(node,g);
    return node;
  }
  function actualTerminal(node) {
    if(node.kind==="DRAW"){assert(node.reply===null && free(node.x,node.o).length===0 && !won(node.x),"actual full-board draw");return node;}
    validate(node.x,node.o);
    if(won(node.o))return{kind:"OWIN",reply:node.reply,x:node.x,o:node.o};
    return node;
  }
  function advance(node,xp) {
    validate(node.x,node.o);
    assert(!won(node.o) && free(node.x,node.o).includes(xp),"legal actual next move");
    const xx=sort([...node.x,xp]);assert(!won(xx),"actual X win");
    if(node.kind==="handoff")return actualTerminal(pureResponse(node.x,node.o,xp,node.certificate));
    if(node.kind==="counter") {
      assert(node.endpoint===100 && !node.x.includes(100)&&!node.o.includes(100),"counter endpoint");
      if(xp!==100) {
        const oo=sort([...node.o,100]);assert(won(oo),"actual O counter win");
        return {kind:"OWIN",reply:100,x:xx,o:oo};
      }
      const p=node.pending;
      assert(eq(p.x,xx) && eq(p.o,[...node.o,p.reply]),"actual forced endpoint adoption");
      checkCert(p.x,p.o,p.certificate);
      return actualTerminal({...p,x:p.x.slice(),o:p.o.slice(),certificate:[p.certificate[0],p.certificate[1].slice()]});
    }
    assert(node.kind==="dual" && node.blocks<=2,"dual bound");
    if(ENDS.includes(xp)) {
      const mate=ENDS.find(p=>p!==xp),s=shadow(node,xp);
      assert(eq(s.x,xx)&&eq(s.o,[...node.o,mate]),"actual direct endpoint adoption");
      return actualTerminal({kind:"handoff",reply:mate,x:xx,o:s.o,certificate:s.certificate});
    }
    const hs=holes(xx,node.o);assert(hs.length<=1,"unique current four");
    if(hs.length) {
      const h=hs[0];assert(!ENDS.includes(h),"outside four");
      for(const g of ENDS) {
        const s=shadow(node,g),out=pureResponse(s.x,s.o,xp,s.certificate);
        assert(out.reply===h,"common pure forced reply");
        assert(JSON.stringify(out.certificate)===JSON.stringify(s.certificate),"common block preserves masks");
        assert(eq(out.x,[...xx,g])&&eq(out.o,[...node.o,ENDS.find(p=>p!==g),h]),"forced shadow sets");
      }
      const result={kind:"dual",reply:h,x:xx,o:sort([...node.o,h]),blocks:node.blocks+1};
      assert(result.blocks<=2,"at most two common blocks");
      return actualTerminal(result);
    }
    assert(liveMax(xx,node.o)<=3,"quiet decline cannot win immediately");
    const s=shadow(node,100),pending=pureResponse(s.x,s.o,xp,s.certificate);
    const result={kind:"counter",reply:24,x:xx,o:sort([...node.o,24]),endpoint:100,pending,blocks:node.blocks};
    assert(COUNTER.every(p=>result.o.includes(p)||p===100),"real O counter");
    assert(eq(pending.x,[...xx,100])&&eq(pending.o,[...result.o,pending.reply]),"quiet response order");
    return actualTerminal(result);
  }
  function startRetimed(x7,o6) {
    x7=sort(x7);o6=sort(o6);
    assert(x7.length===7&&new Set(x7).size===7&&C.every(p=>x7.includes(p)),"exact retimed X7");
    assert(o6.length===6&&new Set(o6).size===6&&D.every(p=>o6.includes(p))&&!x7.some(p=>o6.includes(p)),"exact retimed O6");
    const extra=x7.find(p=>!C.includes(p)),h=o6.find(p=>!D.includes(p));
    const node=advance(start(),extra);
    assert(node.kind==="dual"&&node.reply===h&&free(x7,o6).includes(SETUP),"forced reverse-order adoption");
    assert(eq(node.x,x7)&&eq(node.o,[...o6,SETUP]),"retimed actual final sets");
    return {...node,reply:SETUP};
  }
  function retimings() {
    const result=[];
    for(const extra of BOARD.filter(p=>!C.includes(p)&&!D.includes(p)))
      for(const inserted of [31,78,104]) {
        const x7=sort([...C,extra]),x6=x7.filter(p=>p!==inserted),hs=holes(x6,D);
        if(!hs.length)continue;
        assert(hs.length===1 && !won(x6),"retiming unique forced sixth");
        const h=hs[0];assert(!x7.includes(h)&&!D.includes(h),"retiming block legal");
        assert(extra!==SETUP,"setup interception absent");
        const virtual=advance(start(),extra);
        assert(virtual.kind==="dual"&&virtual.reply===h,"virtual seventh forced");
        const actualO6=sort([...D,h]);
        assert(free(x6,actualO6).includes(inserted) && free(x7,actualO6).includes(SETUP),"actual reversed-order legality");
        assert(eq(virtual.x,x7)&&eq(virtual.o,[...actualO6,SETUP]),"exact retimed final state");
        const adopted=startRetimed(x7,actualO6);assert(adopted.reply===SETUP&&eq(adopted.x,virtual.x)&&eq(adopted.o,virtual.o),"executable retimed API");
        result.push({x6,h,actual_x7:inserted,virtual_x7:extra,x7,o7:virtual.o,actual_reply7:SETUP});
      }
    assert(result.length===6 && new Set(result.map(r=>key(r.x7,r.o7))).size===4,"six retimings/four boards");
    return result;
  }
  function verify() {
    memo.clear();minimaxCalls=0;minimaxHits=0;certChecks=0;
    assert(COUNTER.some(p=>p===24)&&LINES.some(l=>eq(l,COUNTER)),"counter is a genuine line");
    const sourceChecks=SOURCE.map(s=>{
      const d=checkCert(s.x,s.o,s.certificate);
      assert(!won(s.o)&&d.unused.length>=2,"pure source/spares");
      assert([[26,52],[61,121]].every(pair=>d.pairs.some(q=>eq(pair,q))),"two persistent forced pairs");
      return {ghost:s.ghost,x:s.x,o:s.o,certificate:s.certificate,local_support:s.certificate[1].reduce((n,h)=>n+pop(h),0),
        crossing_slots:2*d.pairs.length,unused_cells:d.unused,pairs:d.pairs};
    });
    const queue=[start()],unique=new Map();let commonBindings=0;
    for(let qi=0;qi<queue.length;qi++) {
      const node=queue[qi],k=key(node.x,node.o);
      if(unique.has(k))continue;unique.set(k,node);
      for(const xp of free(node.x,node.o)) {
        if(ENDS.includes(xp))continue;
        if(holes([...node.x,xp],node.o).length) {
          const child=advance(node,xp);assert(child.kind==="dual","common block actual nonterminal");
          commonBindings++;queue.push(child);
        }
      }
    }
    assert(unique.size===9&&commonBindings===12,"nine common-block boards/twelve edges");
    const counts={dual_boards:unique.size,common_block_edges:commonBindings,endpoint_handoffs:0,quiet_handoffs:0,
      actual_counter_wins:0,actual_calls:0,maximum_round:0,continued_handoffs:0};
    const boardChecks=[];
    for(const node of unique.values()) {
      const sourceRows=ENDS.map(g=>{const s=shadow(node,g),d=checkCert(s.x,s.o,s.certificate);
        assert(d.unused.length>=2,"persistent spare pair");
        return{ghost:g,crossing_slots:2*d.pairs.length,unused:d.unused};});
      let localQuiet=0,localEnds=0;
      for(const xp of free(node.x,node.o)) {
        const child=advance(node,xp);counts.actual_calls++;
        assert(eq(child.x,[...node.x,xp]) && eq(child.o,[...node.o,child.reply]),"first actual response");
        if(ENDS.includes(xp)) {
          assert(child.kind==="handoff","pure direct endpoint");counts.endpoint_handoffs++;localEnds++;
          checkCert(child.x,child.o,child.certificate);counts.maximum_round=Math.max(counts.maximum_round,child.o.length);
        } else if(holes([...node.x,xp],node.o).length) {
          assert(child.kind==="dual" && unique.has(key(child.x,child.o)),"all common transitions in closure");
        } else {
          assert(child.kind==="counter","quiet actual counter");localQuiet++;counts.quiet_handoffs++;
          for(const yp of free(child.x,child.o)) {
            const leaf=advance(child,yp);counts.actual_calls++;
            assert(eq(leaf.x,[...child.x,yp])&&eq(leaf.o,[...child.o,leaf.reply]),"second actual response");
            counts.maximum_round=Math.max(counts.maximum_round,leaf.o.length);
            if(yp===100){assert(leaf.kind==="handoff","quiet endpoint pure handoff");checkCert(leaf.x,leaf.o,leaf.certificate);}
            else{assert(leaf.kind==="OWIN"&&won(leaf.o),"actual decline O win");counts.actual_counter_wins++;}
          }
        }
      }
      boardChecks.push({x:node.x,o:node.o,blocks:node.blocks,quiet:localQuiet,endpoints:localEnds,sources:sourceRows});
    }
    assert(counts.quiet_handoffs===963&&counts.endpoint_handoffs===18&&counts.actual_counter_wins===103362&&counts.actual_calls===105318&&counts.maximum_round===10,"exact bounded handoff domain");
    // All ordered block histories reduce to the exact boards just replayed.
    let orderedNodes=0,orderedQuiet=0,orderedEnds=0,orderedBlocks=0;
    function ordered(node) {
      orderedNodes++;assert(unique.has(key(node.x,node.o)),"ordered board is checked");
      for(const xp of free(node.x,node.o)) {
        if(ENDS.includes(xp)){orderedEnds++;continue;}
        const hs=holes([...node.x,xp],node.o);
        if(hs.length){orderedBlocks++;ordered(advance(node,xp));}else orderedQuiet++;
      }
    }
    ordered(start());
    assert(orderedNodes===13&&orderedQuiet===1391&&orderedEnds===26&&orderedBlocks===12,"all ordered block histories");
    const swaps=retimings();assert(swaps.every(r=>unique.has(key(r.x7,r.o7))),"retimed child bound to checked state");
    // Exercise executable continuation, in addition to the pure certificate theorem.
    for(const g of ENDS){const h=advance(start(),g),p=free(h.x,h.o)[0],out=advance(h,p);
      assert(out.kind==="handoff"||out.kind==="OWIN","continued actual pure policy");counts.continued_handoffs++;}
    const tails={virtual_paths:0,advances:0,inactive_local_insertions:0,draws:0};
    for(const source of SOURCE){let node={kind:"handoff",x:source.x.slice(),o:source.o.slice(),certificate:[source.certificate[0],source.certificate[1].slice()]};
      while(true){const d=checkCert(node.x,node.o,node.certificate),legal=free(node.x,node.o);
        const inactive=legal.filter(p=>{const z=mapped(p,d.axis),k=z%5,b=1<<Math.floor(z/5);return d.local.has(p)&&!d.planar[k].some(e=>e&b);});
        const p=inactive.length?inactive[0]:legal[0];assert(Number.isInteger(p),"pure tail legal X");
        if(inactive.length)tails.inactive_local_insertions++;
        const next=pureResponse(node.x,node.o,p,node.certificate);tails.advances++;
        if(next.kind==="DRAW"){assert(next.x.length===63&&next.o.length===62&&!won(next.x),"full pure tail");tails.draws++;break;}node=next;
      }tails.virtual_paths++;
    }
    assert(tails.virtual_paths===2&&tails.advances===112&&tails.draws===2&&tails.inactive_local_insertions>0,"continuation edge-case probes");
    const playouts=[];
    for(const fixture of [{prefix:[],mode:"smallest"},{prefix:[24],mode:"smallest"},{prefix:[100],mode:"largest"},{prefix:[26,61,100],mode:"permuted"}]){
      let node=start(),steps=0;const history=[];
      while(node.kind!=="OWIN"&&node.kind!=="DRAW"){
        const legal=free(node.x,node.o);let p;
        if(steps<fixture.prefix.length)p=fixture.prefix[steps];
        else if(fixture.mode==="smallest")p=legal[0];
        else if(fixture.mode==="largest")p=legal[legal.length-1];
        else p=legal.slice().sort((a,b)=>((a*37+steps*11)%127)-((b*37+steps*11)%127)||a-b)[0];
        assert(legal.includes(p),"playout legal X");node=advance(node,p);history.push([p,node.reply]);steps++;
        assert(steps<=57,"complete ordinary playout");
      }
      assert(node.kind==="DRAW"||won(node.o),"ordinary terminal");
      playouts.push({mode:fixture.mode,prefix:fixture.prefix,plies:steps,terminal:node.kind,history});
    }
    return {format:"COUNTER81-COLLISION-VERIFIED-V1",complete_exact_helper:true,complete_earlier_family:false,
      lean_kernel_checked:false,local_solver:"literal first-player-first minimax",fresh_crossing_matchings:true,
      ghost_OWIN_shortcuts:0,initial_x6:C,before_o5:D,actual_reply6:SETUP,counter_line:COUNTER,
      source_checks:sourceChecks,counts,pure_continuation_probes:tails,ordinary_playouts:playouts,ordered:{nodes:orderedNodes,quiet_handoffs:orderedQuiet,
        endpoint_handoffs:orderedEnds,common_blocks:orderedBlocks},boards:boardChecks,retimings:swaps,
      literal_minimax:{calls:minimaxCalls,hits:minimaxHits,memo_states:memo.size},certificate_checks:certChecks};
  }
  const api={start,startRetimed,advance,verify,sourceData:SOURCE};
  if(typeof module!=="undefined"&&module.exports){module.exports=api;if(typeof require==="function"&&require.main===module)process.stdout.write(JSON.stringify(verify(),null,2)+"\n");}
  return api;
})()

