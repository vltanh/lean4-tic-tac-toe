function rootVerifyRegularO92(u,geometry,independentVerifier,residual,chunks){
const rows=chunks.flatMap(c=>c.results),B=Array.from({length:125},(_,i)=>i),c2=x=>x*(x-1)/2,c3=x=>x*(x-1)*(x-2)/6,sort=a=>a.slice().sort((a,b)=>a-b);
u.ok(rows.length===70&&new Set(rows.map(r=>r.H8)).size===70,"Unique70 targets");
const mask=u.b64decode(residual.target_mask.base64),frame=residual.frame;
function triple(n,vars){let c=2;while(c3(c+1)<=n)c++;let rem=n-c3(c),b=1;while(c2(b+1)<=rem)b++;return[vars[rem-c2(b)],vars[b],vars[c]];}
const expected=[];for(let n=0;n<frame.raw;n++)if(mask[n>>3]&(1<<(n&7))){const vs=triple(n,frame.variables);if(!residual.hard_pair.every(v=>vs.includes(v)))expected.push(n);}
u.ok(u.same(expected,rows.map(r=>r.H8).sort((a,b)=>a-b)),"Exact current residual regular domain");
const O6=[4,30,31,33,62,91],O7=sort([...O6,32]),vars=B.filter(p=>![0,1,60,120,...O6].includes(p));
let x8timings=0;
for(const r of rows){const vs=triple(r.H8,frame.variables),x8=sort([...frame.base_x,...vs]),ix=vs.map(v=>vars.indexOf(v)).sort((a,b)=>a-b),H7=ix[0]+c2(ix[1])+c3(ix[2]);u.ok(u.same(vs,r.variables)&&u.same(x8,r.X8)&&H7===r.H7&&r.O8===92,"Exact literal address and frame");
const x7=x8.filter(p=>p!==34);u.ok(!geometry.won(x7)&&!geometry.won(O6)&&!geometry.won(O7)&&new Set([...x7,...O7]).size===14,"Live disjoint H7 frame");
for(const t of B.filter(p=>!x7.includes(p)&&!O7.includes(p))){u.ok(!geometry.won([...x7,t]),"X8 before O8 safe");if(t!==34)u.ok(geometry.won([...O7,34]),"Offhole O8 actual win");else u.ok(!x8.includes(92)&&!geometry.won([...O7,92]),"Exact live O8=92");x8timings++;}
for(const cb of r.callbacks){u.ok(u.same(cb.branches.map(b=>b.O9),[2,122]),"Both endpoint branches exactly once");u.ok(cb.preferred_O9===(cb.safe_O9.length?cb.safe_O9[0]:null),"Preferred safe branch or explicit fallback");}
u.ok(u.same(r.endpoint_fallback_X9,[2,122])&&r.safe_counter_X9===r.callbacks.filter(c=>!c.fallback_required).length,"Exact root fallback counts");}
const independent=independentVerifier(u,rows);u.ok(x8timings===7770,"Complete first counter timing count");
return{format:"REGULAR70-O92-ROOT-DOMAIN-AND-PREFLIGHT-V1",current_residual_count:residual.target_count,exact_regular_targets:70,complete_H7_prefix_timings:x8timings,independent,complete_regular_controller:false,source_admission:false,forced_tail_certificates:0,fallback_certificates:0};
}