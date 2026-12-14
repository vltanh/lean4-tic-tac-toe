function auditPrimary011Geometry(u,g,refs,pins){
"use strict";const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),meta=s=>u.rawMeta(u.bytes(s));
for(const[k,p]of Object.entries(pins))u.checked(u.bytes(refs[k]),p,1<<20);
const a=u.parse(refs.authority),d=u.parse(refs.domain),c=u.parse(refs.candidates),r=u.parse(refs.residual),old=u.parse(refs.historical),bindings=u.parse(refs.bindings),e=u.parse(refs.expected_data);
function indices(m){const b=u.b64decode(m.base64);eq(u.rawMeta(b),u.pin(m),"Exact mask bytes");const out=[];for(let i=0;i<b.length*8;i++)if((b[i>>3]>>(i&7))&1){ok(i<m.universe,"Zero padding");out.push(i);}return out;}
function choose(n,k){let v=1;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return v;}
function decode(i,f){let v=i,max=f.variables.length,p=[];for(let k=3;k>0;k--){let j=max-1;while(choose(j,k)>v)j--;ok(j>=k-1,"Colex");p.push(f.variables[j]);v-=choose(j,k);max=j;}ok(v===0,"Exact colex");return g.sort([...f.base_x,...p]);}
const exclude=a.accepted009010_exclusion,removed=[113711,113716,114616,115012,115292,115597,115927,116662,116984,180784];
eq(exclude.H8_indices,removed,"Exact ten accepted removals");eq(r.removed_H8_indices,removed,"Residual removal roster");
eq(r.accepted_sources,exclude.accepted_sources,"Accepted-summary pins");ok(exclude.source_validity_inherited===false&&exclude.accepted_positions_used_only_for_exclusion===true,"Exclusion only");
const oldSet=indices(old.target_mask),current=indices(r.target_mask);ok(oldSet.length===170&&current.length===160,"Exact residual sizes");ok(removed.every(i=>oldSet.includes(i)),"Every removed leaf was residual");eq(current,oldSet.filter(i=>!removed.includes(i)),"Exactly historical170 minus accepted10");
eq([old.accepted_primary_positions,r.accepted_primary_positions],[60225,60235],"Accepted provenance counts");
const H7=[122405,165812],H8=[114401,156029],token=[2,1],reply=[104,24],last=[49,109];
eq(indices(d.H7_mask),H7,"Exact two H7 roots");eq(indices(d.H8_mask),H8,"Exact two H8 leaves");
eq(g.transform(c.supports[0]),c.supports[1],"Exact canonical/XY row pair");const prepared=c.supports.map(row=>g.prepare(row,d.child_frame.base_x,d.child_frame.before_o));ok(prepared.every(Boolean),"All rows valid shapes");
const matrix=[],cover=[[],[]],selected=[];
let regular=0,hard=0;
for(const index of current){const x=decode(index,d.child_frame);if(x.includes(20)&&x.includes(100))hard++;else regular++;const bits=prepared.map((p,i)=>{const b=g.match(p,x);if(b)cover[i].push(index);return b;});matrix.push([index,...bits]);if(bits.some(Boolean))selected.push({index,token:bits.findIndex(Boolean)+1});}
eq([regular,hard],[70,90],"Current hard/regular partition");eq(selected,H8.map((index,i)=>({index,token:token[i]})),"Exact320 first-fit matrix");
const firstCompatible=[H8.find((h,i)=>token[i]===1),H8.find((h,i)=>token[i]===2)];eq(firstCompatible,[156029,114401],"First selected token witnesses");
const timing=[],hist7=[0,0,0,0,0],hist8=[0,0,0,0,0];let wins=0,pure=0;
for(let i=0;i<2;i++){
 const x7=decode(H7[i],d.frame),x8=decode(H8[i],d.child_frame),before=d.frame.before_o,o7=d.child_frame.before_o;
 eq(x7,g.sort([0,1,20,60,100,120,last[i]]),"Literal H7 board");eq(x8,g.sort([...x7,34]),"Forced H8 board");
 ok(!g.won(x7)&&!g.won(before)&&!x7.includes(32),"Live pre-O7 source");eq(o7,g.sort([...before,32]),"Actual O7=32");ok(!g.won(o7),"Live pending source");
 hist7[g.status(x7,before).live_max]++;hist8[g.status(x8,o7).live_max]++;
 const free=g.B.filter(p=>!x7.includes(p)&&!o7.includes(p));ok(free.length===111,"Actual111 X8 choices");
 for(const xp of free){const xx=g.sort([...x7,xp]);ok(!g.won(xx),"X-before-O nonwinning");
  const q=xp===34?reply[i]:34,oo=g.sort([...o7,q]);ok(!xx.includes(q)&&!o7.includes(q),"Legal actual O reply");
  if(xp===34){eq(oo,c.supports[token[i]-1][0],"Exact forced row board");ok(!g.won(oo)&&g.match(prepared[token[i]-1],xx),"Live matched forced handoff");pure++;}
  else{ok(g.won(oo),"Actual immediate OWIN");wins++;}
  timing.push([H7[i],xp,q,xp===34?"pure":"OWIN",xp===34?109:0]);
 }
}
eq(bindings,H7.map((index,i)=>({index,H8_index:H8[i],token:token[i],reply:reply[i]})),"Independent first-fit bindings");eq(hist7,e.H7_live_max,"H7 histogram");eq(hist8,e.H8_live_max,"H8 histogram");ok(wins===220&&pure===2&&timing.length===222,"Exact actual timing domain");
return{format:"PRIMARY011-RECEIVER-INDEPENDENT-GEOMETRY-V1",passed:true,direction_lines:g.L.length,current_residual:160,regular:70,hard:90,removed_accepted:10,row_board_checks:320,coverage_by_token:cover,first_compatible_H8_witnesses:firstCompatible,H7:H7,H8:H8,tokens:token,replies:reply,actual_X8_callbacks:222,actual_OWIN:220,pure_handoffs:2,finite_source_rank:[1,0],actual_free_cells:[111,109],H7_live_max:hist7,H8_live_max:hist8,matrix_sha256:u.sha(u.bytes(matrix.map(u.encoded).join(""))),timing_sha256:u.sha(u.bytes(timing.map(u.encoded).join(""))),source_completion_claimed:false,source_execution_claimed:false,original_source_outputs_read:false};
}