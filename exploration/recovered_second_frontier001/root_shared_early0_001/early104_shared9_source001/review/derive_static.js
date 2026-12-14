function deriveShared9Static(u,g,c){
const values=[41,61,64,79,81,84,93,121,123],shared=[0,1,20,60,120],o5=[4,31,33,62,91],o6=g.sort([...o5,104]),o7=g.sort([...o6,30]);
const bases=[shared,g.sort([...shared,90,32]),g.sort([...shared,90,34])],befores=[o6,g.sort([...o7,34]),g.sort([...o7,32])],frameNames=["early104_shared44_h7","early104_shared44_virtual_x32","early104_shared44_virtual_x34"],names=["h7","virtual_x32","virtual_x34"];
const frames=[],pairs=[],selected=[];const valueSet=new Set(values);
for(let f=0;f<3;f++){
 const variables=g.B.filter(p=>!bases[f].includes(p)&&!befores[f].includes(p)),pp=[];
 for(let z=1;z<variables.length;z++)for(let a=0;a<z;a++)pp.push([variables[a],variables[z]]);
 const ss=pp.map((p,i)=>[p,i]).filter(([p])=>p.some(v=>valueSet.has(v))&&!(f===0&&p.includes(90))).map(([,i])=>i);
 const frame={name:frameNames[f],base_x:bases[f],before_o:befores[f],degree:2,variables,raw:pp.length};
 u.ok(u.same(frame,c.frames[String(f)].frame)&&c.frames[String(f)].name===names[f],"Literal shared frame");
 frames.push(frame);pairs.push(pp);selected.push(ss);
}
u.ok(u.same(selected.map(x=>x.length),[972,945,945]),"Selected shared domain");
const hvars=g.B.filter(v=>![0,1,120,...o5].includes(v)),h6id=xx=>{const a=xx.filter(v=>![0,1,120].includes(v)).map(v=>hvars.indexOf(v)).sort((a,b)=>a-b);u.ok(a.length===3&&a[0]>=0,"H6 coordinates");return a[0]+a[1]*(a[1]-1)/2+a[2]*(a[2]-1)*(a[2]-2)/6;};
const families=values.map(value=>{
 const xx=g.sort([...shared,value]),xy=g.sort(xx.map(g.xy)),i=c.families.find(r=>r.family_value===value);
 const row={family_value:value,H6_index:h6id(xx),x6:xx,before_o5:o5,reply_O6:104,
  XY_companion:{H6_index:h6id(xy),x6:xy,before_o5:o5,reply_O6:24,mapping:"coordinate_xy_swap"}};
 u.ok(i&&u.same(i.X6,xx)&&u.same(i.XY_X6,xy)&&i.canonical_H6_index===row.H6_index&&i.XY_H6_index===row.XY_companion.H6_index&&i.O6===104&&i.XY_O6===24,"Literal family origin");
 return row;
});
u.ok(u.same(c.family_values,values)&&families.length===9&&new Set(families.flatMap(x=>[x.H6_index,x.XY_companion.H6_index])).size===18,"Exact18 roots");
const scope={family_values:values,families,frames,selected_indices:selected,special_X7:90,special_O7:30,counter_endpoints:[32,34],rank_semantics:"actual_free_cells",max_start_remaining:113,supported_H6_roots:18,unique_selected_shared_boards:2862,per_family_selected_bindings:2970,shared_degree:2};
const statistics={H6_roots:18,canonical_H6_roots:9,mirrored_H6_roots:9,H7_interfaces:2034,canonical_H7_interfaces:1017,mirrored_H7_interfaces:1017,direct_H7_bindings:1008,virtual_left_bindings:981,virtual_right_bindings:981,pure_bindings:2862,family_pure_bindings:2970,mirrored_pure_bindings:2862,unique_frame_bindings:[972,945,945],candidate_rows:540,frame_rows:[188,195,157],row_fixtures:540,initial_counter_interfaces:999,initial_endpoint_adoptions:18,initial_equal_previews:558,initial_unequal_previews:423,initial_unequal_safeNext_checks:46530,pending_callbacks:46107,pending_OWIN:45684,max_start_remaining:113,rank_semantics:"actual_free_cells",public_batches:5,runtime_batches:9};
const forced=[];let first=0;
for(const family of families){
 const xx=family.x6;u.ok(!g.won(xx)&&!g.won(o5)&&!g.won(o6)&&g.status(xx,o5).holes.length===0,"Root quiet");
 const moves=g.B.filter(p=>!xx.includes(p)&&!o6.includes(p));u.ok(moves.length===113,"113 initial moves");
 for(const p of moves){u.ok(!g.won([...xx,p]),"Initial X quiet");first++;}
 for(let f=0;f<3;f++)u.ok(selected[f].filter(i=>pairs[f][i].includes(family.family_value)).length===(f===0?112:109),"Full family selected domain");
}
for(let f=0;f<3;f++)for(const i of selected[f]){
 const xx=g.sort([...bases[f],...pairs[f][i]]);u.ok(!g.won(xx),"Selected X quiet");
 const h=g.status(xx,befores[f]).holes;u.ok(h.length<=1,"Selected holes");if(h.length)forced.push([f,i,pairs[f][i],h]);
}
u.ok(first===1017&&forced.length===9&&forced.every(([f,i,p,h])=>f===0&&p[0]===30&&h.length===1&&h[0]===90),"Exact forced geometry");
return {scope,statistics,census:{scope,statistics,forced_bindings:forced,all_initial_X7_nonwinning:true,all_selected_leaf_X_nonwinning:true,special_forced_reply:30,actual_two_endpoint_counter:true},pairs};
}