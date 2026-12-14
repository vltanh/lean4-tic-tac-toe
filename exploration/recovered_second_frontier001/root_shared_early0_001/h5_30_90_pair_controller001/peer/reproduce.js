function replayPairPeer(u,git,inputAuditor,geometryFactory,rareVerifier,inputs) {
  const audit=inputAuditor(u,git,inputs.audit_inputs);
  u.ok(u.encoded(audit)===inputs.expected_audit,"Exact strengthened input audit reproduction");
  const late=u.parse(inputs.narrow_late),policies=inputs.nested_policies.trim().split(/\n/).map(u.parse),plan=u.parse(inputs.fixture_plan);
  u.ok(policies.length===1&&policies[0].index===4022,"Exact nested finite supplier");
  const rare=rareVerifier(u,geometryFactory(),late,policies[0],plan);
  u.ok(u.encoded(rare)===inputs.expected_rare,"Exact independent finite-prefix reproduction");
  return {format:"H5-30-90-PAIR-PEER-REPLAY-V1",passed:true,
    production_freeze:"cb70f92bd73b7745db2628b85e4a7a40c5a88b05",
    authority:"a611df4520a2fce7ca1d8b2abacf405c9feed815",
    strengthened_input_audit_git:git.gitBlob(u.encoded(audit)),
    independent_rare_result_git:git.gitBlob(u.encoded(rare)),
    first_interfaces:audit.first_interfaces,geometric_X7_interfaces:audit.geometric_X7_interfaces,
    finite_nodes:rare.finite_tree_counts.nodes,finite_callbacks:rare.finite_tree_counts.callbacks,
    finite_pure_handoffs:rare.finite_tree_counts.pure,finite_OWIN:rare.finite_tree_counts.OWIN,
    rare_prefix_fixtures:rare.prefixes.length,
    Python_or_native_executed:false,full_pure_tails_replayed_here:false,
    original_endpoint_reads:0,source_execution_claimed:false,ordinary_source_accepted:false};
}
