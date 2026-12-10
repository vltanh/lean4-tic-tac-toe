#!/bin/sh
# Run with the pinned Lean toolchain, C++20, Python 3.10+ and Node.js.
set -eu
cd "$(dirname "$0")"
LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-1} lake build
work=$(mktemp -d)
trap 'rm -rf "$work"' 0
compile() {
    "${CXX:-c++}" -std=c++20 -O3 "$1.cpp" -o "$work/${1##*/}"
}
compile eleven/plane_census
"$work/plane_census"
compile eleven/planar_policy
"$work/planar_policy" 0
"$work/planar_policy" 1
compile eleven/fork_patterns
"$work/fork_patterns"
for checker in center_bound reply_bound reply_packing noncentral_bound
do
    compile "slices/$checker"
    "$work/$checker"
done
python3 -B four_round/verify.py
python3 -B three_round/verify.py
python3 -B center_frontier/verify.py
python3 -B center_five/verify.py
python3 -B center_fork102/verify.py
python3 -B critical_five/verify.py
python3 -B forced_fifth121/verify.py
python3 -B forced_fifth_neighbors/verify.py
python3 -B forced_fifth_face/verify.py
python3 -B swapped_four/verify.py
compile matching_reduction/test_hall_components
"$work/test_hall_components"
python3 -B matching_reduction/check_sixth.py
python3 -B two_round/verify.py
python3 -B normal_expansion/verify.py
python3 -B normal_diverse/verify.py
python3 -B normal_transfer/verify.py
python3 -B normal_seven/verify.py
python3 -B normal_universal/verify.py
python3 -B normal_companion/verify.py
# These extensions use the complete source theorem freshly replayed above.
python3 -B normal_seventh/verify.py
python3 -B inner_seventh/verify.py
python3 -B both_inner/verify.py
python3 -B endpoint93/verify.py
python3 -B three_or94/verify.py
python3 -B nonstar_companions/verify.py
# The universal source has already passed above; replay the remaining composition.
python3 -B clean_forced_companions/verify.py --composition-only
# The complete clean source has passed above; replay all twenty earlier roots.
python3 -B forced_fifth_clean/verify.py --composition-only
# All source theorems have passed above; check their complete normal-O6 dispatch.
python3 -B normal_six/verify.py
# This package freshly checks its three narrow corner sources and their controller.
python3 -B corner_normal/verify.py
# Replays the normal dependency and every earlier both-corner interception.
python3 -B corner_prefix/verify.py
# The larger corner family includes its complete sources and ordinary controller.
python3 -B alternate_corner_normal/verify.py
# Replays the complete initially-owned-124 predecessor and both dependencies.
python3 -B alternate_corner_prefix/verify.py
# Regenerates the distinct fixed-X24 geometry and fully replays its own sources.
python3 -B initial0_normal/verify.py
python3 -B strategy_extensions/global_quiet_double_complete.py
# The extensions bind to the complete source theorems replayed above.
python3 -B strategy_extensions/verify.py
# This composition replays all five constituents and the delayed-counter dependency.
python3 -B two_round_121/verify.py
# Exact source selection, fourth-move predecessors, and actual entry audit.
node strategy_extensions/main_prefix_reuse.cjs
python3 -B strategy_extensions/main_prefix_reuse_audit.py
# Complete small row/outer books, followed by their earlier opening census.
python3 -B seven_fifth_roots/verify.py
node strategy_extensions/main_prefix_seven.cjs
# Exact O3 transports and complete third-position predecessors.
node --max-old-space-size=256 strategy_extensions/opening_symmetry_reuse.cjs
# Reconstructed startup source and every physical fifth-root continuation.
python3 -B initial0_startup_small/verify.py
# Three remaining corner roots and their complete opening source union.
python3 -B initial0_corner_roots/verify.py
node --max-old-space-size=256 strategy_extensions/corner_prefix_reuse.cjs
# Complete outer-pair source and its earlier ordinary continuations.
python3 -B initial0_outer_pair/verify.py
node --max-old-space-size=256 strategy_extensions/outer_pair_prefix_reuse.cjs
# Small residual-slice sources passed in the extension gate above.
node --max-old-space-size=256 strategy_extensions/initial0_residual_reuse.cjs
# Complete square source and physical prefix passed in the extension gate above.
node --max-old-space-size=256 strategy_extensions/initial0_square_reuse.cjs
# Complete initially-owned-zero source, actual prefixes and cumulative selector.
python3 -B initial0_prefix/verify.py
node --max-old-space-size=256 strategy_extensions/initial0_prefix_reuse.cjs
# The endpoint controller freshly replays both restricted counter sources.
node --max-old-space-size=256 strategy_extensions/endpoint20_prefix_reuse.cjs
# Join the independently completed endpoint and initial0 branches.
node --max-old-space-size=256 strategy_extensions/opening_prefix_union.cjs
# Exact reuse of other completed source theorems and actual next-move bindings.
python3 -B strategy_extensions/opening_known_sources.py
# Fresh new sources, full fourth-position play, and four third-root corollaries.
python3 -B fourth_24_45/verify.py
# Fresh endpoint-zero sources and every ordinary continuation through O9.
python3 -B endpoint0_120/verify.py
# Complete uniform endpoint source passed in the extension gate above.
node --max-old-space-size=256 strategy_extensions/uniform_endpoint_prefix_reuse.cjs
# Move-order bypasses into the complete early and two-round source policies.
node --max-old-space-size=256 strategy_extensions/early_third_bypass.cjs
python3 -B strategy_extensions/early_third_bypass_check.py
# Preserve all concurrent completed sources in one exact occupied-set union.
python3 -B strategy_extensions/opening_frontier_union.py
# Preserve both concurrent inventories, including alternate O3 replies.
python3 -B strategy_extensions/opening_complete_union.py
# Add the completed endpoint-zero fourth root and its new third predecessor.
python3 -B strategy_extensions/endpoint0_120_reuse.py
# Fresh source replay and the complete ordinary row-cut controller.
python3 -B strategy_extensions/row_public_reuse_verify.py
python3 -B isolated_four/verify.py
python3 -B core_structure/verify.py
python3 -B -m slices.noncenter_six
compile slices/two_rounds
python3 -B -m slices.two_rounds "$work/two_rounds"
