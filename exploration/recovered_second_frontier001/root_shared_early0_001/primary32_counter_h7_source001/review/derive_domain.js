function derivePrimary32Domain(poolRaw,targetRaw,u,g){
"use strict";
const {ok}=u;
u.checked(u.bytes(poolRaw),{bytes:659974,sha256:"dbd63df9509ac7798d43cf471e488dbbc943e02faef459451001c0b56bee8b58"},1<<20);
u.checked(u.bytes(targetRaw),{bytes:81393,sha256:"d4a9a83e53ca81d75deeb2288d0e398bc355ec216af1f2d3e507009906cb45e6"},1<<20);
const pool=u.parse(poolRaw),target=u.parse(targetRaw);
ok(pool.candidate_only===true&&pool.complete_source===false&&pool.supports.length===3800,"Fixed proposal pool");
const selected=u.b64decode(target.target_mask.base64),unknown=u.b64decode(pool.unknown_bitset.base64);
u.checked(selected,target.target_mask,29267);u.checked(unknown,pool.unknown_bitset,29267);
const mask=new Uint8Array(29267);let count=0;for(let i=0;i<mask.length;i++){ok(!(unknown[i]&~selected[i]),"Unknown within declared prior targets");mask[i]=selected[i]&~unknown[i];for(let n=mask[i];n;n&=n-1)count++;}
ok(count===53262,"Literal selected count only");
const B=g.B,base=[0,1,60,120],before=[4,30,31,33,62,91],h8base=[0,1,34,60,120],h8before=[4,30,31,32,33,62,91],
 vars=B.filter(p=>!h8base.includes(p)&&!h8before.includes(p)),broadVars=B.filter(p=>!base.includes(p)&&!before.includes(p)),rank=new Map(broadVars.map((p,i)=>[p,i]));
const choose=(n,k)=>k===2?n*(n-1)/2:n*(n-1)*(n-2)/6,rows=[],h7mask=new Uint8Array(Math.ceil(246905/8)),hist=[0,0,0,0,0],x7hist=[0,0,0,0,0];let lastH7=-1;
for(let k=2;k<113;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){
 const index=i+choose(j,2)+choose(k,3);if(!(mask[index>>3]&(1<<(index&7))))continue;
 const extra=[vars[i],vars[j],vars[k]],x7=g.sort([...base,...extra]),x8=g.sort([...h8base,...extra]),r=extra.map(p=>rank.get(p)),h7=r[0]+choose(r[1],2)+choose(r[2],3);
 ok(h7>lastH7,"Monotonic actual H7 mapping");lastH7=h7;
 ok(!x7.includes(32)&&!x7.includes(34)&&!x7.includes(90),"Selected parent exclusions");
 const s7=g.status(x7,before),s8=g.status(x8,h8before);ok(s7.live_max<4&&s8.live_max<4,"Quiet actual counter frames");
 ok(!g.won(h8before)&&g.won([...h8before,34]),"Actual counter O8 winning line");
 x7hist[s7.live_max]++;hist[s8.live_max]++;h7mask[h7>>3]|=1<<(h7&7);rows.push([h7,index,...extra]);
}
ok(rows.length===53262,"Exact selected mapping");
const domain={format:"PRIMARY32-53262-COUNTER-DOMAIN-V1",selected_positions:53262,
 frame:{name:"alternate30_h7",base_x:base,before_o:before,degree:3,variables:broadVars,raw:246905},child_frame:target.frame,
 H7_mask:{encoding:"LSB0-COLEX-BITSET-V1",universe:246905,...u.rawMeta(h7mask),base64:u.b64encode(h7mask)},
 H8_mask:{encoding:"LSB0-COLEX-BITSET-V1",universe:234136,...u.rawMeta(mask),base64:u.b64encode(mask)},
 counter_O7:32,forced_X8:34,max_reply_remaining:1,
 geometry:{H7_live_max:x7hist,H8_live_max:hist,actual_X8_interfaces:53262*111,actual_OWIN_deviations:53262*110,pure_handoffs:53262},
 candidate_domain_only:true,complete_source:false,whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
return{domain,mapping:rows,domain_pin:u.rawMeta(u.bytes(u.encoded(domain))),mapping_pin:u.rawMeta(u.bytes(u.encoded(rows))),
 candidate_selection_validity_inherited:false,local_games_checked:false,public_runtime_executed:false};
}
