/* Reuse complete ordinary sources at earlier third-move positions.
 * This file checks exact occupied-set bindings. It does not replay the
 * finite source books, whose complete policy theorems are explicit premises.
 */
"use strict";
const fs = require("node:fs"), path = require("node:path"), crypto = require("node:crypto");
const {buildUniformEndpointPrefixReuse} = require("./uniform_endpoint_prefix_reuse.cjs");

const INPUTS_SHA256 = "acdbb4a1e2bde08d16aa93a501e45cdb89329aee50403122fe8422caaaad4620";

function buildEarlyThirdBypass() {
  const assert = (condition, message) => { if (!condition) throw new Error(message); };
  const sort = values => [...values].sort((a,b) => a-b);
  const key = values => sort(values).join(",");
  const same = (a,b) => key(a) === key(b);
  const subset = (a,b) => a.every(p => b.includes(p));
  const sha = raw => crypto.createHash("sha256").update(raw).digest("hex");
  const setHash = roots => sha(roots.map(key).sort().join("\n"));
  const caseRoot = path.dirname(__dirname);
  const inputBytes = fs.readFileSync(path.join(__dirname,"early_third_bypass.inputs.json"));
  assert(sha(inputBytes) === INPUTS_SHA256, "Frozen complete-source inputs");
  const inputs = JSON.parse(inputBytes);
  assert(inputs.format === "early-third-bypass-inputs-v1", "Input manifest format");
  const recheck = () => {
    for (const [name, meta] of Object.entries(inputs.files)) {
      assert(!path.isAbsolute(name) && !name.split("/").includes(".."), "Relative source name");
      const raw = fs.readFileSync(path.join(caseRoot,name));
      assert(raw.length === meta.bytes && sha(raw) === meta.sha256, "Source bytes: "+name);
    }
  };
  recheck();
  const base = buildUniformEndpointPrefixReuse();
  assert(base.report.fourth.complete === 45242 && base.thirdRoots.length === 21,
    "Frozen earlier selector");
  const endpointReport = JSON.parse(fs.readFileSync(path.join(__dirname,"endpoint_third_bypass_replay.json"),"utf8"));
  assert(endpointReport.format === "endpoint-third-move-order-bypass-v1"
    && endpointReport.complete_third_continuation && endpointReport.legal_X4_moves===119
    && endpointReport.retimed_fifth_bindings===13806 && endpointReport.exceptional_X5_X6_histories===13455
    && endpointReport.actual_source_X7_handoffs===25990 && endpointReport.ordinary_handoff_or_win_by_O===10,
    "Complete new endpoint third-source premise");

  const board = Array.from({length:125}, (_,p) => p);
  const O2 = [33,62], oldO3 = [33,62,91], earlyO3 = [4,33,62];
  const linesByKey = new Map();
  for (let first=0; first<125; first++) for (let last=first+1; last<125; last++) {
    const a = [Math.floor(first/25),Math.floor(first/5)%5,first%5];
    const b = [Math.floor(last/25),Math.floor(last/5)%5,last%5];
    const d = b.map((p,i) => p-a[i]);
    if (d.some(p => ![-4,0,4].includes(p))) continue;
    const line = sort(Array.from({length:5}, (_,t) =>
      25*(a[0]+t*d[0]/4)+5*(a[1]+t*d[1]/4)+a[2]+t*d[2]/4));
    linesByKey.set(key(line),line);
  }
  const lines = [...linesByKey.values()];
  assert(lines.length === 109, "All winning carriers");
  const won = x => lines.some(line => subset(line,x));
  const permutations = a => a.length ? a.flatMap((p,i) =>
    permutations(a.filter((_,j) => i!==j)).map(rest => [p,...rest])) : [[]];
  const maps = new Map();
  for (const ranks of permutations([0,1,2,3,4]).filter(r => r.every((p,i) => r[4-i]===4-p)))
    for (const axes of permutations([0,1,2])) for (let flips=0; flips<8; flips++) {
      const mapping = board.map(p => {
        const c = [Math.floor(p/25),Math.floor(p/5)%5,p%5];
        const q = axes.map((a,i) => (flips>>i)&1 ? 4-ranks[c[a]] : ranks[c[a]]);
        return 25*q[0]+5*q[1]+q[2];
      });
      if (!maps.has(mapping.join(","))) {
        const inverse = []; mapping.forEach((p,i) => { inverse[p]=i; });
        maps.set(mapping.join(","),{mapping,inverse,ranks,axes,flips});
      }
    }
  const motions = [...maps.values()];
  assert(motions.length === 192, "Generated carrier-preserving motion group");
  for (const m of motions) assert(new Set(m.mapping).size === 125
    && lines.every(line => linesByKey.has(key(line.map(p => m.mapping[p])))), "Checked carrier transport");
  const image = (x,m) => sort(x.map(p => m.mapping[p]));
  const pull = (x,m) => sort(x.map(p => m.inverse[p]));
  const thirdDomain = x => Array.isArray(x) && x.length===3 && new Set(x).size===3
    && x.includes(1) && x.every(p => Number.isInteger(p) && board.includes(p) && !O2.includes(p));

  const earlyMotions = motions.filter(m => same(image(earlyO3,m),earlyO3));
  const e124Motions = motions.filter(m => same(image([0,31,62],m),earlyO3));
  function earlyBinding(x4) {
    assert(x4.length===4 && new Set(x4).size===4 && !x4.some(p => earlyO3.includes(p)),
      "Exact early fourth domain");
    for (const m of earlyMotions) {
      const sx = pull(x4,m);
      if (!subset([1,57,91],sx)) continue;
      const extra = sx.find(p => ![1,57,91].includes(p));
      const exceptional = extra===31, sourceReply = exceptional ? 83 : 31;
      assert(!sx.includes(sourceReply), "Legal early91 source reply");
      const reply = m.mapping[sourceReply];
      return {kind:"transported_source_binding", source:exceptional ? "early91_exception" : "early91",
        target:sort(x4), o_before:[...earlyO3], reply, o_after:sort([...earlyO3,reply]),
        source_x4:sx, source_o3:[...earlyO3], source_reply:sourceReply,
        source_extra:extra, mapping:m.mapping, inverse:m.inverse,
        maximum_ordinary_round:exceptional ? 9 : 10,
        complete_source_policy_required:true, actual_game_policy_exported:false};
    }
    for (const m of e124Motions) {
      const sx = pull(x4,m);
      if (!subset([1,121,124],sx) || sx.includes(120)) continue;
      const reply = m.mapping[120];
      return {kind:"transported_source_binding", source:"early124_121",
        target:sort(x4), o_before:[...earlyO3], reply, o_after:sort([...earlyO3,reply]),
        source_x4:sx, source_o3:[0,31,62], source_reply:120,
        mapping:m.mapping, inverse:m.inverse, maximum_ordinary_round:8,
        policy_module:"early124_121.strategy", initial_entry:"start", advance_entry:"advance",
        complete_source_policy_required:true, actual_game_policy_exported:false};
    }
    return null;
  }

  // Swap the order of O's two replies, retaining the exact post-O4 game.
  const bypass = new Map();
  const nearest = base.report.nearest_frontier.roots.filter(row => same(row.missing,[4]));
  assert(nearest.length === 697, "Exact one-child frontier");
  for (const row of nearest) {
    const x3 = sort(row.x3), early = earlyBinding([...x3,91]);
    if (!early) continue;
    assert(!x3.includes(4) && !x3.includes(91), "Both reordered O replies are initially free");
    bypass.set(key(x3),{kind:"early_four_bypass",target:x3,reply:4,exception:early});
  }
  assert(bypass.size === 236, "Exact source-only bypass union");

  // Two additional roots start directly in the complete early91 family.
  const directEarly = new Map();
  for (const m of earlyMotions) {
    const x3 = image([1,57,91],m);
    if (!thirdDomain(x3)) continue;
    directEarly.set(key(x3),{kind:"direct_early91",target:x3,reply:4});
  }
  assert(directEarly.size === 2, "Both early91 roots containing actual cell1");

  // The endpoint theorem closes the two already-X4 third roots directly.
  const endpoint = new Map();
  for (const m of motions.filter(m => same(image(oldO3,m),oldO3))) {
    const x3 = image([1,4,57],m);
    if (!thirdDomain(x3)) continue;
    endpoint.set(key(x3),{kind:"endpoint_third",target:x3,reply:91,motion:m});
  }
  assert(endpoint.size === 2, "Both endpoint thirds containing actual cell1");

  // A source may start with two of the actual three X marks. No assumption
  // about which one was physically X1 is needed once occupied sets agree.
  const pairFrames = [];
  for (const [source,b,o] of [["two_round",[1,57],[33,62]],["two_round_121",[1,121],[31,62]]])
    for (const m of motions.filter(m => same(image(o,m),O2))) {
      const mappedPair = image(b,m);
      if (pairFrames.some(row => row.source===source && same(row.mappedPair,mappedPair))) continue;
      pairFrames.push({source,base:b,source_o2:o,mappedPair,motion:m});
    }
  assert(pairFrames.filter(row => row.source==="two_round").length===12
    && pairFrames.filter(row => row.source==="two_round_121").length===3, "All transported pair frames");
  const pairEntries = new Map();
  for (const frame of pairFrames) {
    const candidates = frame.mappedPair.includes(1)
      ? board.filter(p => !frame.mappedPair.includes(p) && !O2.includes(p)) : [1];
    for (const p of candidates) {
      const target = sort([...frame.mappedPair,p]);
      assert(thirdDomain(target), "Actual post-X3 source domain");
      const sourceThird = frame.motion.inverse[p];
      const sourceReply = frame.source==="two_round" ? (sourceThird===91 ? 4 : 91)
        : ({0:4,124:120,120:124}[sourceThird] ?? 0);
      const reply = frame.motion.mapping[sourceReply], sx = sort([...frame.base,sourceThird]);
      assert(!target.includes(reply) && !O2.includes(reply) && same(image(sx,frame.motion),target),
        "Exact legal transported third source");
      if (!pairEntries.has(key(target))) pairEntries.set(key(target),{
        kind:"transported_two_round",source:frame.source,target,reply,
        source_x2:frame.base,source_o2:frame.source_o2,source_third:sourceThird,
        source_x3:sx,source_reply:sourceReply,motion:frame.motion});
    }
  }
  assert(pairEntries.size === 248, "245 two_round images plus three pair121 images");

  const oldKeys = new Set(base.thirdRoots.map(key));
  const added = new Map();
  for (const table of [bypass,directEarly,endpoint,pairEntries]) for (const [id,row] of table)
    if (!oldKeys.has(id) && !added.has(id)) added.set(id,row);
  assert(added.size === 245, "236 bypass roots, four direct roots and five pair roots");
  const endpointThird = [1,4,120];
  assert(!oldKeys.has(key(endpointThird)) && !added.has(key(endpointThird)), "Distinct new endpoint source");
  added.set(key(endpointThird),{kind:"endpoint_zero_bypass",target:endpointThird,reply:0});
  const thirdRoots = [...base.thirdRoots,...[...added.values()].map(row => row.target)];
  const allKeys = new Set(thirdRoots.map(key));
  assert(allKeys.size===267 && thirdRoots.length===267, "Exact third-source union");
  const containing = thirdRoots.filter(x => x.includes(37) || x.includes(57));
  assert(containing.length===241, "Complete old two_round families are visible");

  function thirdSource(points) {
    assert(thirdDomain(points), "Physical post-X3 domain: X contains1, O owns33/62");
    const target = sort(points), row = added.get(key(target));
    if (!row) return oldKeys.has(key(target)) ? base.thirdSource(target) : {source:"unresolved",target};
    return {source:"early_third_bypass",kind:row.kind,target,o_before:[...O2],reply:row.reply,
      o_after:sort([...O2,row.reply]),maximum_ordinary_round:10,
      policy_module:row.kind==="endpoint_zero_bypass" ? "endpoint_third_bypass" : null,
      controller_class:row.kind==="endpoint_zero_bypass" ? "Family" : null,
      initial_entry:row.kind==="endpoint_zero_bypass" ? "start" : null,
      advance_entry:row.kind==="endpoint_zero_bypass" ? "advance" : null,
      actual_game_policy_exported:false,complete_source_policy_required:true};
  }

  function thirdChildSource(points, move) {
    const entry = thirdSource(points), row = added.get(key(points));
    assert(entry.source!=="unresolved" && Number.isInteger(move) && board.includes(move)
      && !entry.target.includes(move) && !entry.o_after.includes(move), "Legal actual X4");
    if (!row) return base.thirdChildSource(points,move);
    const target = sort([...points,move]);
    if (row.kind==="endpoint_zero_bypass") {
      assert(same(points,endpointThird) && same(entry.o_after,[0,33,62]), "New endpoint source frame");
      const reply=move===91 ? 124 : 91;
      assert(!target.includes(reply), "Legal endpoint fourth reply");
      return {kind:"complete_third_controller_binding",source:"endpoint_third_bypass",target,
        o_before:entry.o_after,reply,o_after:sort([...entry.o_after,reply]),source_x3:endpointThird,
        source_o2:[...O2],source_third_reply:0,source_move:move,
        policy_module:"endpoint_third_bypass",controller_class:"Family",initial_entry:"start",advance_entry:"advance",
        preserves_uniform_inner_state:move!==91,maximum_ordinary_round:10,
        complete_source_policy_required:true};
    }
    if (row.kind==="early_four_bypass") {
      if (move===91) return earlyBinding(target);
      const inner = base.fourthSource(target);
      assert(inner.source!=="unresolved" && inner.reply===4 && same(inner.target,target),
        "Complete original O4=4 source");
      const final = [4,33,62,91];
      assert(same([...entry.o_after,91],final) && same([...oldO3,inner.reply],final)
        && !target.includes(91) && !target.includes(4) && !won(target), "Exact post-O4 move commutation");
      return {kind:"commuted_fourth_binding",source:"early_third_bypass",target,
        o_before:[...earlyO3],reply:91,o_after:final,source_o3:[...oldO3],source_reply:4,
        inner_source_binding:inner,inner_policy_state_unchanged:true,
        maximum_ordinary_round:10,complete_source_policy_required:true};
    }
    if (row.kind==="direct_early91") {
      const result = earlyBinding(target); assert(result, "All direct early91 children"); return result;
    }
    if (row.kind==="endpoint_third") {
      const m = row.motion, sx = pull(target,m), extra = sx.find(p => ![1,4,57].includes(p));
      const q = extra===0 ? 3 : 0, reply = m.mapping[q];
      assert(subset([1,4,57],sx) && !sx.includes(q), "Endpoint source contract");
      return {kind:"transported_source_binding",source:"endpoint_four",target,
        o_before:[...oldO3],reply,o_after:sort([...oldO3,reply]),source_x4:sx,
        source_o3:[...oldO3],source_reply:q,mapping:m.mapping,inverse:m.inverse,
        maximum_ordinary_round:9,complete_source_policy_required:true};
    }
    assert(row.kind==="transported_two_round", "Named complete two-round source");
    const m = row.motion, sx = pull(target,m), sourceMove = m.inverse[move];
    let q, route, kind=0;
    if (row.source==="two_round") {
      if (row.source_third===91) { q=sourceMove===31 ? 83 : 31; route=sourceMove===31 ? "early91_exception" : "early91"; }
      else if (sx.includes(4)) { q=sx.includes(0) ? 3 : 0; route="endpoint_four"; }
      else { q=4; route="generic_four"; }
    } else {
      const a=row.source_third, b=sourceMove, rho=p => {
        const r=[4,1,2,3,0]; return 25*r[Math.floor(p/25)]+5*r[Math.floor(p/5)%5]+r[p%5];
      };
      route="normal";
      if (a===0 || a===124) {
        kind=Number(a===0); const sourceX=kind ? sx.map(rho) : sx;
        if (sourceX.includes(0)) { q=kind ? rho(4) : 4; route="opposite"; }
        else { q=kind ? rho(0) : 0; route="early124"; }
      } else if (a===120) {
        if (b===0) { q=4; kind=1; route="early124"; } else q=0;
      } else if (b===124) { q=120; route="early124"; }
      else q=124;
    }
    const sourceO3=sort([...row.source_o2,row.source_reply]), reply=m.mapping[q];
    assert(same(image(sourceO3,m),entry.o_after) && !sx.includes(q) && !sourceO3.includes(q)
      && !target.includes(reply) && !entry.o_after.includes(reply), "Transported fourth reply legality");
    return {kind:"transported_source_binding",source:row.source,target,o_before:entry.o_after,
      reply,o_after:sort([...entry.o_after,reply]),source_x3:row.source_x3,source_x4:sx,
      source_o3:sourceO3,source_third:row.source_third,source_move:sourceMove,source_reply:q,
      source_route:route,source_internal_motion:kind,mapping:m.mapping,inverse:m.inverse,
      policy_module:row.source==="two_round_121" ? "two_round_121.strategy" : null,
      initial_entry:row.source==="two_round_121" ? "start" : null,
      advance_entry:row.source==="two_round_121" ? "advance" : null,
      maximum_ordinary_round:10,complete_source_policy_required:true};
  }

  // A client which has actually called a checked original fourth controller
  // may replace only its returned move. Its opaque continuation is retained
  // by object identity, including every private controller field.
  function retimeFourthAnswer(points, move, sourceAnswer) {
    const binding = thirdChildSource(points,move);
    assert(binding.kind==="commuted_fourth_binding" && Array.isArray(sourceAnswer)
      && sourceAnswer.length===2 && sourceAnswer[0]===4, "Checked original fourth answer required");
    const state=sourceAnswer[1];
    assert(state && same(state.x,binding.target) && same(state.o,binding.o_after), "Exact inner policy state");
    return [91,state];
  }

  const counts={}, sources={}, replyCounts={}, newRoots=[];
  let bindings=0, retimed=0, early=0;
  for (const x of thirdRoots) {
    const selected=thirdSource(x); replyCounts[selected.reply]=(replyCounts[selected.reply]||0)+1;
    if (added.has(key(x))) { const row=added.get(key(x)); counts[row.kind]=(counts[row.kind]||0)+1; newRoots.push(x); }
    const legal=board.filter(p => !x.includes(p) && !selected.o_after.includes(p));
    assert(legal.length===119 && !won([...selected.o_after]), "All legal fourth moves, no earlier terminal O");
    for (const move of legal) {
      const child=thirdChildSource(x,move);
      assert(child && child.source!=="unresolved" && same(child.target,[...x,move])
        && Number.isInteger(child.reply) && !child.target.includes(child.reply)
        && !selected.o_after.includes(child.reply), "Complete legal actual fourth binding");
      if (added.has(key(x))) {
        sources[child.source]=(sources[child.source]||0)+1;
        if (child.kind==="commuted_fourth_binding") retimed++;
        else early++;
      }
      bindings++;
    }
  }
  assert(bindings===31773 && retimed===27848 && early===1426, "Every selected third/fourth history");
  assert(counts.early_four_bypass===236 && counts.direct_early91===2 && counts.endpoint_third===2
    && counts.transported_two_round===5 && counts.endpoint_zero_bypass===1, "Exact source partition");
  assert(replyCounts[4]===241 && replyCounts[91]===25 && replyCounts[0]===1, "Actual third replies");

  const report={format:"early-third-bypass-v1",baseline_selector:"uniform_endpoint_prefix_reuse.cjs",
    source_manifest:"early_third_bypass.inputs.json",source_manifest_sha256:INPUTS_SHA256,
    source_input_files:Object.keys(inputs.files).length,generated_lines:109,generated_motions:192,
    physical_third_domain:{fixed_X:[1],O2:[33,62],roots:7381},
    fifth:{...base.report.fifth,added_here:0},fourth:{...base.report.fourth,added_here:0},
    third:{baseline_complete:21,added:246,complete:267,roots:thirdRoots,new_roots:newRoots,
      exact_set_sha256:setHash(thirdRoots),actual_X4_bindings:bindings,actual_O3_replies:replyCounts,
      new_root_modes:counts,new_child_sources:sources,retimed_O4_bindings:retimed,
      direct_source_O4_bindings:early,old_pair37_or57_roots:241},
    logical_bypass:{candidate_one_child_roots:697,source_only_completions:236,
      unchanged_post_O4:[4,33,62,91],retained_inner_policy_state:true},
    new_endpoint_source:{X3:endpointThird,O2:[...O2],O3:0,legal_X4_moves:119,
      source:"endpoint_third_bypass",maximum_ordinary_round:10},
    complete_two_round_images:pairFrames.map(row=>({source:row.source,X2:row.mappedPair,O2:[33,62]})),
    source_archives_replayed_here:false,complete_source_policies_are_explicit_premises:true,
    source_premises_bound_by_bytes:true,actual_game_policy_exported:false,
    opaque_retimed_state_adapter_exported:true,all_prior_selected_roots_retained:true,
    newly_independent_game_classes_claimed:false,maximum_ordinary_round:10,
    lean_source_policy_bridge_proved:false,empty_board_solution_claimed:false};
  recheck();
  return {report,thirdRoots,thirdSource,thirdChildSource,retimeFourthAnswer,
    fourthRoots:base.fourthRoots,fourthSource:base.fourthSource,fifthSource:base.fifthSource,
    fifthContinuation:base.fifthContinuation};
}

module.exports={buildEarlyThirdBypass};
if (require.main===module) console.log(JSON.stringify(buildEarlyThirdBypass().report,null,2));
