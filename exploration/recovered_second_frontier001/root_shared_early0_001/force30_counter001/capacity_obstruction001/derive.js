(() => {
"use strict";
function check(value, message) { if (!value) throw new Error(message); }
function pop(n) { let out = 0; while (n) { n &= n - 1; out++; } return out; }
function coord(p) { return [Math.floor(p / 25), Math.floor(p / 5) % 5, p % 5]; }
function lines() {
  const out = [];
  for (let a = 0; a < 125; a++) for (let b = a + 1; b < 125; b++) {
    const aa = coord(a), bb = coord(b), step = bb.map((v, j) => (v - aa[j]) / 4);
    if (!step.every(v => v === -1 || v === 0 || v === 1)) continue;
    out.push(Array.from({length:5}, (_,k) =>
      25*(aa[0]+k*step[0])+5*(aa[1]+k*step[1])+aa[2]+k*step[2]));
  }
  check(out.length === 109, "109 independently generated board lines");
  check(new Set(out.map(row => row.join(","))).size === 109, "Unique lines");
  return out;
}
function embeddings(table, receipt, review) {
  check(review.format === "FORCE30-FIXED-ENDPOINT-FLAT-CAPACITY-INDEPENDENT-REVIEW-V1", "Witness schema");
  const square = Array(12).fill(0);
  for (let r=0;r<5;r++) for (let c=0;c<5;c++) {
    const bit=1<<(5*r+c); square[r]|=bit; square[5+c]|=bit;
    if(r===c)square[10]|=bit; if(r+c===4)square[11]|=bit;
  }
  const result=[], seen=new Set();
  for (const w of review.explicit_template_embeddings) {
    const t=receipt.templates[w.template];
    check(t && t.blocked===w.template_blocked && t.lower===w.lower && t.fresh_pass===true, "Exact completed template");
    for(const p of [w.rows,w.columns])check(Array.isArray(p) && p.length===5 &&
      JSON.stringify([...p].sort((a,b)=>a-b))==="[0,1,2,3,4]", "Cell permutation");
    check(typeof w.transpose==="boolean" && Number.isSafeInteger(w.target_blocked) &&
      w.target_blocked>=0 && w.target_blocked<4096 && !seen.has(w.target_blocked), "Pattern");
    seen.add(w.target_blocked);
    const mapped=[];
    for(let i=0;i<12;i++)if(!(t.blocked&(1<<i))) {
      let edge=0;
      for(let p=0;p<25;p++)if(square[i]&(1<<p)) {
        let r=w.rows[Math.floor(p/5)],c=w.columns[p%5];
        if(w.transpose)[r,c]=[c,r];
        edge|=1<<(5*r+c);
      }
      mapped.push(edge);
    }
    const target=square.filter((_,i)=>!(w.target_blocked&(1<<i)));
    check(JSON.stringify(mapped.sort((a,b)=>a-b))===JSON.stringify(target.sort((a,b)=>a-b)), "Exact live target-family image");
    check(table[w.target_blocked]===w.lower, "Pinned table agrees with explicit witness");
    result.push({pattern:w.target_blocked,template:w.template,lower:w.lower,
      rows:w.rows,columns:w.columns,transpose:w.transpose,mapped_target_count:mapped.length});
  }
  check(JSON.stringify([...seen].sort((a,b)=>a-b))==="[0,1057,1090,1123,1354,2120,2561,3204,3270]", "All needed patterns");
  for(const pattern of [3554,3938]) {
    const rows=Array.from({length:5},(_,i)=>i).filter(i=>!(pattern&(1<<i)));
    check(JSON.stringify(rows)==="[0,2,3,4]", "Four disjoint live rows");
    for(let i=0;i<rows.length;i++)for(let j=0;j<i;j++)check(!(square[rows[i]]&square[rows[j]]), "Disjoint rows");
  }
  return result;
}
function derive(table, receipt, review) {
  check(Array.isArray(table) && table.length === 4096 &&
    table.every(v => Number.isSafeInteger(v) && v >= 0 && v <= 25), "Planar table");
  check(receipt.format === "EARLY104-FRESH-SLICE-CAPACITY-V1" &&
    receipt.complete_capacity_check === true && receipt.template_count === 24 &&
    receipt.templates.length === 24 && receipt.templates.every((v,i) =>
      v.template === i && v.fresh_pass === true), "Existing exhaustive template receipt");
  const checked_embeddings = embeddings(table, receipt, review);
  const all = lines(), base = [0,1,60,90,120], before = [4,30,31,33,62,91];
  const excluded = new Set([...base,...before,32,34]);
  const variables = Array.from({length:125},(_,i)=>i).filter(p=>!excluded.has(p));
  check(variables.length === 112, "112 regular variables");
  const frames = [];
  for (const endpoint of [32,34]) {
    const reply = 66 - endpoint, o = [...before,reply].sort((a,b)=>a-b), os = new Set(o);
    check(o.length === 7 && os.size === 7, "Seven O marks");
    check(!all.some(row=>row.every(p=>os.has(p))), "No OWIN alternative");
    const positions = variables.map(v => [...base,endpoint,v].sort((a,b)=>a-b));
    check(positions.every(x=>x.length===7 && new Set(x).size===7 &&
      x.every(p=>!os.has(p)) && !all.some(row=>row.every(p=>x.includes(p)))), "Actual X7 boards");
    const axes = [];
    for (let axis = 0; axis < 3; axis++) {
      const other = [0,1,2].filter(a=>a!==axis), blocked = Array(5).fill(0);
      for (const p of o) {
        const xyz = coord(p), r = xyz[other[0]], c = xyz[other[1]];
        blocked[xyz[axis]] |= (1<<r)|(1<<(5+c))|(r===c?1<<10:0)|(r+c===4?1<<11:0);
      }
      const live = all.filter(row=>row.every(p=>!os.has(p)));
      const crossing = live.filter(row=>new Set(row.map(p=>coord(p)[axis])).size>1);
      const layers = blocked.map((mask,layer) => {
        const rows = Array.from({length:5},(_,i)=>i).filter(i=>!(mask&(1<<i)));
        const columns = Array.from({length:5},(_,i)=>i).filter(i=>!(mask&(1<<(5+i))));
        const row_bound = 2*rows.length, column_bound = 2*columns.length;
        return {layer,blocked:mask,table_bound:table[mask],
          disjoint_live_rows:rows,disjoint_live_columns:columns,
          disjoint_bound:Math.max(row_bound,column_bound),
          required:Math.max(table[mask],row_bound,column_bound)};
      });
      const local = layers.reduce((n,row)=>n+row.required,0), total = local+2*crossing.length;
      axes.push({axis,live_lines:live.length,crossing_lines:crossing.length,
        crossing_pairs:2*crossing.length,layers,local_required:local,
        total_required:total,free_cells:111,excluded:total>111});
    }
    check(JSON.stringify(axes.map(a=>a.total_required)) === "[114,114,116]", "Expected exact bounds");
    frames.push({name:"endpoint"+endpoint,endpoint_x:endpoint,reply_o:reply,o7:o,
      x7_count:positions.length,axes});
  }
  return {checked_embeddings,line_count:all.length,actual_positions:224,free_cells:111,frames,
    every_axis_excluded:frames.every(f=>f.axes.every(a=>a.excluded))};
}
return {derive,lines};
})()
