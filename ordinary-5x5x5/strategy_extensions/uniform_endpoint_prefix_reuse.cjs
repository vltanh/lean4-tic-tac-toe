/* Add the complete 118-root endpoint family to the current opening union.
 * This selector reconstructs occupied-set bindings; the pinned Python
 * controllers remain explicit premises for the continuing ordinary policies.
 */
"use strict";
const fs = require("node:fs"), path = require("node:path"), crypto = require("node:crypto");
const {buildOpeningPrefixUnion} = require("./opening_prefix_union.cjs");

// Populated only after the independently replayed source files are frozen.
const PINNED = {
  "../four_round/verify.py": "08d0ae06d430af7c75d29b39a78379e920b67d8678399000d34b69effe0119a4",
  "../three_round/verify.py": "395580c0c80ce5918a63f90ee990f8b359717214ac7159ec9d95862eb2519b78",
  "endpoint20_interception.json": "556283ee101757ece0be66e3cf258d953f02dcc820f53d88eab4b7d417484219",
  "endpoint20_interception.py": "257ba1a4b25a56d2fa63d2cba7469790df3f423548ec78607c81ae23b9b2e61f",
  "endpoint20_opposite_source.py": "06ca8f6f6ac1601ebc307b56d3b597cc3861d5683fcfb103c39ec796ff6ff3f7",
  "global_quiet_double_complete.coverage.gz": "e7042788e653f41becdad9a4e3f5c10c7316e095b31a6ca3ffaeb86cb66045d0",
  "global_quiet_double_complete.cpp": "cc85da7b265f827d77c0caa23e53f64679bcabf82ac338ce90286e0bfb529bad",
  "global_quiet_double_complete.json.gz": "66a84fa8714e5b4967fc3bb2b7d58cfbe8817082f744dcba93717a2183ff30d8",
  "global_quiet_double_complete.manifest.json": "3550e04cdfdf26b01a555b7c934cdae14917e99f146336961cf872a2317f9fbf",
  "global_quiet_double_complete.py": "f1eb91c094142bf1f9ace180437939fb2e82afa02a1c110fa3cce99d2e28276c",
  "global_quiet_double_counter_pair.py": "cbe37a8f24795854133952b5f6682a128f6537e1b94ad7b3b2bc417f822819b3",
  "opening_prefix_union.cjs": "83f9789835c60198c290a1b71176d8acf49349444019fcc945462f49a181edb7",
  "opening_prefix_union.json": "4e56fcf4fe0b0f22cd46f6993fb7ea89336b253201e19ae721d219d8c2055812",
  "opening_transport_double.py": "d8e06482fd169dedd5cd6df660d157a9b413440d0ad4c30e9fc7bad8c389a929",
  "opposite_general_collision.json": "b38fb714b8408211a85ade141c054b8be1d2f212feb7e9a0c37f1696339e151b",
  "opposite_general_collision.md": "a4fb1a9d8150679208ea85330b01fafb16b02e8c85ef0d64ba29838f8af00851",
  "opposite_general_collision.py": "849cdb76bfd133b0e27bf4dfe93265a64f917c5f1f5f174511f19b01c40a5cab",
  "opposite_general_collision_replay.json": "8b723d279a15f887088e6daa4bb65dd7728f878bcbc850cb180331b73486394a",
  "opposite_general_source.coverage.gz": "d583c93d85319478b3b0626271721a74073ea6eaeacc7cde024f7664fd49eec7",
  "opposite_general_source.cpp": "894827c09fb4c0987c92120a733b7a4c092209cb0d69fbca5b3335cd020a3c0e",
  "opposite_general_source.json.gz": "3d48cd602879b642d0ccc88f2840fdb0ab7d46a9b0b022c0233979e9117dc216",
  "opposite_general_source.manifest.json": "679246771b3572965d47af75382e36a8ddcd861d6ec15025cde3e63f8cd4a0fb",
  "opposite_general_source.md": "5fd9ce5810fe37fed13391d702297915fbd7d64f22ea43d1141e37286c2b63e7",
  "opposite_general_source.py": "6114e8e6d52d80b93f655565c048292e88efb1bdc4437ab80c1a833a2270135d",
  "opposite_general_source_replay.json": "33b89864871806535b9ab24b4d69d660ef93b2f398fba51ecac7fde79792f0f2",
  "opposite_normal_prefix.md": "5e6903abbdaa8f192a7f9fdded6aabb6e1bf173aaa2904fe7b8dc76c1d804929",
  "opposite_normal_prefix.py": "e92137d73b53da80e26243e1caa60cdd5b74e33b9ea5fd9f3d2bc01a7946aee6",
  "opposite_normal_prefix_replay.json": "b155418c688a0a200bddbab9b837e9e4d6e43c483bd862bf8aae2f59431b500d",
  "threat_closure_geometry.py": "565e80bd07caa405dded4d461b4c40d9489876f1f070d43b54e32eb533ca3cd4",
  "threat_closure_replay.py": "cdb120d67a1614db1d02182632e6460db3ac3f375c3021448131a10aba1195a2",
  "uniform_endpoint_exception.json": "dd7cea8cb73b8f9a41e93820f9a214ae1d110836b4a8b11c214ed6c03afd646b",
  "uniform_endpoint_exception.md": "d671eb4c1fb5d3971358c32e534dd754190f8e8a0f2170bcfcea7a64295dfef7",
  "uniform_endpoint_exception.py": "6426062652ad301a262241c1fc0973ec30914553b46773ec7e579cb67f5a8b9c",
  "uniform_endpoint_exception_replay.json": "387f746c54fdff0d1b944f0ed5a99a5da4fda1035a03da0c5e611bda80814bb4",
  "uniform_endpoint_prefix.md": "ac52c8caf8562a49a15e32574bcc39fb45abc61ce2a8f9d6963234c7dff1a41c",
  "uniform_endpoint_prefix.py": "07191b633afe53a9f2339ae6ad8fb7992d4779fc5751b2d3944f386940bd8580",
  "uniform_endpoint_prefix_replay.json": "d427d9494b3cadc8b3eeed5f2b3cc359b2c5f821e7f48f774e064367ac49f269"
};

function buildUniformEndpointPrefixReuse() {
  const assert = (condition, message) => { if (!condition) throw new Error(message); };
  const sort = values => [...values].sort((a,b) => a-b);
  const key = values => sort(values).join(",");
  const digest = name => crypto.createHash("sha256")
    .update(fs.readFileSync(path.join(__dirname, name))).digest("hex");
  const setHash = roots => crypto.createHash("sha256")
    .update(roots.map(key).sort().join("\n")).digest("hex");
  const required = ["opening_prefix_union.cjs", "opening_prefix_union.json",
    "uniform_endpoint_prefix.py", "uniform_endpoint_prefix_replay.json",
    "uniform_endpoint_exception.py", "uniform_endpoint_exception.json",
    "uniform_endpoint_exception_replay.json", "opposite_normal_prefix.py",
    "opposite_normal_prefix_replay.json", "endpoint20_interception.py",
    "endpoint20_interception.json"];
  assert(required.every(name => Object.hasOwn(PINNED, name)), "Unfinalized source pins");
  function recheck() {
    for (const [name, sha] of Object.entries(PINNED))
      assert(/^[0-9a-f]{64}$/.test(sha) && digest(name) === sha, "Source bytes: "+name);
  }
  recheck();
  const read = name => JSON.parse(fs.readFileSync(path.join(__dirname, name), "utf8"));
  const prefix = read("uniform_endpoint_prefix_replay.json");
  const normal = read("opposite_normal_prefix_replay.json");
  const exception = read("uniform_endpoint_exception_replay.json");
  assert(prefix.format === "uniform-endpoint-prefix-v1" && prefix.complete_fourth_roots === 118
    && prefix.legal_fifth_histories === 13806 && prefix.actual_O4 === 0
    && prefix.ordinary_handoff_or_win_by_O === 10 && prefix.fresh_child_source_replays,
    "Complete uniform prefix premise");
  assert(normal.complete_normal_fifth_family && normal.normal_fifth_roots === 6786
    && normal.latest_handoff_or_actual_win === 8, "Complete normal premise");
  assert(exception.complete_exceptional_fifth_roots === 117
    && exception.latest_ordinary_handoff_or_actual_win === 10
    && exception.source_later_responses === 1665, "Complete exceptional premise");

  const base = buildOpeningPrefixUnion();
  assert(base.report.fifth.complete === 41821 && base.report.fourth.complete === 45126
    && base.report.third.complete === 18, "Current published opening baseline");
  const board = Array.from({length:125}, (_,p) => p), O3 = [33,62,91], O4 = [0,...O3];
  const fixed = [1,4,120], identity = [...board];
  const sourceCells = board.filter(p => !fixed.includes(p) && !O4.includes(p));
  assert(sourceCells.length === 118 && key(prefix.allowed_fourth_X_cells) === key(sourceCells),
    "Exact source root domain");
  assert(key(prefix.root_fixed_X) === key(fixed) && key(prefix.root_O3) === key(O3), "Source frame");

  // Reconstruct straight carriers independently from pairs of extreme cells.
  const lineMap = new Map();
  for (let first=0; first<125; first++) for (let last=first+1; last<125; last++) {
    const a=[Math.floor(first/25),Math.floor(first/5)%5,first%5];
    const b=[Math.floor(last/25),Math.floor(last/5)%5,last%5], d=b.map((v,i)=>v-a[i]);
    if (d.some(v => ![-4,0,4].includes(v))) continue;
    const line=sort(Array.from({length:5}, (_,t) =>
      25*(a[0]+t*d[0]/4)+5*(a[1]+t*d[1]/4)+a[2]+t*d[2]/4));
    lineMap.set(key(line), line);
  }
  const lines = [...lineMap.values()];
  assert(lines.length === 109, "Independent winning carriers");
  const won = x => lines.some(line => line.every(p => x.includes(p)));
  const quiet = (x,o) => lines.every(line => line.some(p => o.includes(p))
    || line.filter(p => x.includes(p)).length < 4);
  assert(lines.every(line => line.some(p=>O4.includes(p))
    || line.filter(p=>fixed.includes(p)).length <= 1), "Uniform fixed-point incidence");

  const sourceEntries = new Map();
  for (const a of sourceCells) {
    const target = sort([...fixed,a]);
    assert(!won(target) && !target.includes(0) && quiet(target,O4), "Safe legal O4=0");
    sourceEntries.set(key(target), {kind:"source_entry", source:"uniform_endpoint_prefix",
      target, reply:0, source_x4:[...target], source_o3:[...O3], source_reply:0,
      mapping:identity, inverse:identity, maximum_ordinary_round:10,
      policy_module:"uniform_endpoint_prefix", controller_class:"Family",
      initial_entry:"start", advance_entry:"advance", requires_checked_family:true});
  }

  // Check that the line-preserving O3 stabilizer adds no omitted orientation.
  const permutations = a => a.length ? a.flatMap((p,i) =>
    permutations(a.filter((_,j)=>i!==j)).map(rest=>[p,...rest])) : [[]];
  const motions = new Map();
  for (const ranks of permutations([0,1,2,3,4]).filter(r=>r.every((v,i)=>r[4-i]===4-v)))
    for (const axes of permutations([0,1,2])) for (let flips=0; flips<8; flips++) {
      const mapping = board.map(p => {
        const c=[Math.floor(p/25),Math.floor(p/5)%5,p%5];
        const q=axes.map((a,i)=>(flips>>i)&1 ? 4-ranks[c[a]] : ranks[c[a]]);
        return 25*q[0]+5*q[1]+q[2];
      });
      motions.set(mapping.join(","),mapping);
    }
  assert(motions.size === 192, "Complete motion group");
  for (const mapping of motions.values())
    assert(new Set(mapping).size === 125 && lines.every(line => lineMap.has(key(line.map(p=>mapping[p])))),
      "Carrier-preserving motion");
  const stabilizer = [...motions.values()].filter(m=>key(O3.map(p=>m[p]))===key(O3));
  assert(stabilizer.length === 24, "O3 stabilizer");
  const imageKeys = new Set();
  for (const row of sourceEntries.values()) for (const mapping of stabilizer) {
    const target = row.target.map(p=>mapping[p]);
    if (target.includes(1)) imageKeys.add(key(target));
  }
  assert(imageKeys.size === 118 && [...imageKeys].every(id=>sourceEntries.has(id)), "Exact physical orbit union");

  const oldKeys = new Set(base.fourthRoots.map(key)), added = new Map();
  for (const [id,row] of sourceEntries) {
    const old = base.fourthSource(row.target);
    assert((old.source !== "unresolved") === oldKeys.has(id), "Baseline selector agrees with its census");
    if (!oldKeys.has(id)) added.set(id,row);
  }
  assert(added.size === 116 && sourceEntries.size-added.size === 2, "Exact fourth additions");
  const fourthRoots = [...base.fourthRoots, ...[...added.values()].map(row=>row.target)];
  const fourthKeys = new Set(fourthRoots.map(key));
  assert(fourthKeys.size === fourthRoots.length && fourthRoots.length === 45242, "Complete fourth union");
  assert(setHash(fourthRoots) === "5b4d586eb28e786c0183879d05361d5bc67e25ecd099d81a82a570c9495b2b3d",
    "Independently recounted fourth set");
  function fourthSource(points) {
    assert(Array.isArray(points) && points.length === 4 && new Set(points).size === 4
      && points.includes(1) && points.every(p=>Number.isInteger(p)&&board.includes(p)&&!O3.includes(p)),
      "Fourth source domain");
    return added.get(key(points)) || base.fourthSource(points);
  }
  const fifthSource = points => base.fifthSource(points);

  function uniformFifthBinding(points, move) {
    const row = sourceEntries.get(key(points));
    assert(row && Number.isInteger(move) && board.includes(move)
      && !row.target.includes(move) && !O4.includes(move), "Legal uniform X5 move");
    const target = sort([...row.target,move]), exceptional = target.includes(124);
    const a = exceptional ? target.find(p=>![...fixed,124].includes(p)) : null;
    const reply = exceptional ? (a===20 ? 24 : 20) : 124;
    const after = sort([...O4,reply]);
    assert(quiet(target,O4) && !won(target) && !won(after)
      && !target.includes(reply) && !O4.includes(reply), "Safe legal actual O5");
    return {kind:"source_binding", source:exceptional ? "uniform_endpoint_exception" : "opposite_normal_prefix",
      target, o_before:[...O4], reply, o_after:after, source_x5:[...target], source_o5:[...after],
      source_x4:[...row.target], source_move:move, exceptional_extra:a,
      mapping:identity, inverse:identity, policy_module:"uniform_endpoint_prefix",
      controller_class:"Family", advance_entry:"advance", requires_checked_family:true,
      maximum_ordinary_round:exceptional ? 10 : 8};
  }
  function fifthContinuation(points, move) {
    return added.has(key(points)) ? uniformFifthBinding(points,move) : base.fifthContinuation(points,move);
  }
  let allHistories=0, allNormal=0, allExceptional=0, newHistories=0, newNormal=0, newExceptional=0;
  const normalRoots = new Set(), exceptionRoots = new Set();
  for (const row of sourceEntries.values()) {
    const legal = board.filter(p=>!row.target.includes(p)&&!O4.includes(p));
    assert(legal.length === 117, "Complete legal fifth domain");
    for (const move of legal) {
      const entry = uniformFifthBinding(row.target,move);
      allHistories++;
      if (entry.source === "opposite_normal_prefix") { allNormal++; normalRoots.add(key(entry.target)); }
      else { allExceptional++; exceptionRoots.add(key(entry.target)); }
      if (added.has(key(row.target))) {
        const selected = fifthContinuation(row.target,move);
        assert(key(selected.target) === key(entry.target) && selected.reply === entry.reply
          && selected.source === entry.source, "Actual selected fifth binding");
        newHistories++;
        if (entry.source === "opposite_normal_prefix") newNormal++; else newExceptional++;
      }
    }
  }
  assert(allHistories===13806 && allNormal===13572 && allExceptional===234
    && normalRoots.size===6786 && exceptionRoots.size===117, "Full source fifth partition");
  assert(newHistories===13572 && newNormal===13340 && newExceptional===232, "New physical fifth bindings");

  // Recount every predecessor from its completed fourth children.
  const childCounts = new Map();
  for (const x of fourthRoots) for (const p of x.filter(p=>p!==1)) {
    const id=key(x.filter(q=>q!==p)); childCounts.set(id,(childCounts.get(id)||0)+1);
  }
  const thirdRoots = [...childCounts].filter(([,n])=>n===119)
    .map(([id])=>id.split(",").map(Number)).sort((a,b)=>key(a).localeCompare(key(b)));
  const thirdKeys = new Set(thirdRoots.map(key)), oldThird = new Set(base.thirdRoots.map(key));
  assert(base.thirdRoots.every(x=>thirdKeys.has(key(x))), "Every previous third root is retained");
  const newThird = thirdRoots.filter(x=>!oldThird.has(key(x)));
  assert(thirdRoots.length===21 && newThird.length===3
    && ["1,37,120","1,57,120","1,120,124"].every(id=>newThird.some(x=>key(x)===id)), "Exact new third roots");
  function thirdSource(points) {
    assert(Array.isArray(points) && points.length===3 && new Set(points).size===3 && points.includes(1)
      && points.every(p=>Number.isInteger(p)&&board.includes(p)&&!O3.includes(p)), "Third source domain");
    const target=sort(points);
    if (!thirdKeys.has(key(target))) return {source:"unresolved",target};
    return {source:"uniform_endpoint_prefix_reuse", target, o_before:[33,62], reply:91, o_after:[...O3],
      maximum_ordinary_round:10, actual_game_policy:false,
      children:board.filter(p=>!target.includes(p)&&!O3.includes(p))
        .map(p=>({X4:p,...fourthSource([...target,p])}))};
  }
  function thirdChildSource(points, move) {
    const row=thirdSource(points);
    assert(row.source!=="unresolved" && Number.isInteger(move) && board.includes(move)
      && !row.target.includes(move) && !O3.includes(move), "Legal complete third-child binding");
    const result=fourthSource([...row.target,move]);
    assert(result.source!=="unresolved", "Complete actual fourth continuation");
    return result;
  }
  let thirdBindings=0;
  for (const x of thirdRoots) for (const move of board.filter(p=>!x.includes(p)&&!O3.includes(p))) {
    const entry=thirdChildSource(x,move);
    assert(key(entry.target)===key([...x,move]), "Exact third-child occupied sets");
    thirdBindings++;
  }
  assert(thirdBindings===2499, "All twenty-one third roots");
  const oneChildGaps=[], missingCounts={};
  for (const [id,n] of childCounts) if (n===118) {
    const x=id.split(",").map(Number), missing=board.filter(p=>!x.includes(p)&&!O3.includes(p)
      && !fourthKeys.has(key([...x,p])));
    assert(missing.length===1, "Exact nearest-third complement");
    oneChildGaps.push({x3:x,missing}); missingCounts[missing[0]]=(missingCounts[missing[0]]||0)+1;
  }
  assert(oneChildGaps.length===722 && missingCounts[4]===697 && missingCounts[120]===24
    && missingCounts[0]===1, "Independently recounted nearest-third frontier");
  const selectedFrontier = [[1,4,20],[1,4,100],[1,4,120]].map(x=>({x3:x,
    missing:board.filter(p=>!x.includes(p)&&!O3.includes(p)&&!fourthKeys.has(key([...x,p])))}));
  assert(key(selectedFrontier[2].missing)==="0", "The remaining zero interception is explicit");

  const report = {format:"uniform-endpoint-prefix-reuse-v1", baseline_selector:"opening_prefix_union.cjs",
    source_hashes:{...PINNED}, generated_lines:109, generated_motions:192, O3_stabilizer:24,
    fifth:{...base.report.fifth, baseline_complete:base.report.fifth.complete, added:0},
    fourth:{baseline_complete:45126, added:116, complete:fourthRoots.length,
      regular_reply4:42525, reply120:2599, reply0:118,
      new_roots:[...added.values()].map(row=>row.target),
      legal_fifth_histories:base.report.fourth.legal_fifth_histories+newHistories,
      actual_O5_wins:base.report.fourth.actual_O5_wins,
      exact_fifth_source_entries:base.report.fourth.exact_fifth_source_entries+newHistories,
      exact_set_sha256:setHash(fourthRoots), new_legal_fifth_histories:newHistories,
      new_normal_fifth_bindings:newNormal, new_exceptional_fifth_bindings:newExceptional},
    uniform_source:{fourth_roots:118, legal_fifth_histories:allHistories,
      normal_fifth_bindings:allNormal, exceptional_fifth_bindings:allExceptional,
      distinct_normal_fifth_roots:normalRoots.size, distinct_exceptional_fifth_roots:exceptionRoots.size},
    third:{baseline_complete:18, added:newThird.length, complete:thirdRoots.length,
      roots:thirdRoots, new_roots:newThird, actual_X4_bindings:thirdBindings, selected_frontier:selectedFrontier},
    nearest_frontier:{one_missing_fourth_child:oneChildGaps.length, missing_child_counts:missingCounts, roots:oneChildGaps},
    maximum_ordinary_round:10, all_prior_public_roots_retained:true,
    source_archives_replayed_here:false, complete_source_policies_are_explicit_premises:true,
    source_premises_bound_by_bytes:true, actual_game_policy_exported:false,
    lean_source_policy_bridge_proved:false, empty_board_solution_claimed:false};
  assert(report.fourth.legal_fifth_histories===5293314
    && report.fourth.exact_fifth_source_entries===146162, "Complete physical fifth-history totals");
  recheck();
  return {report,fifthSource,fourthRoots,fourthSource,fifthContinuation,uniformFifthBinding,
    thirdRoots,thirdSource,thirdChildSource};
}

module.exports={buildUniformEndpointPrefixReuse};
if (require.main===module) console.log(JSON.stringify(buildUniformEndpointPrefixReuse().report,null,2));
