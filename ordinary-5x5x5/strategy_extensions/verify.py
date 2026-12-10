"""Replay logical extensions and small complete ordinary continuations.

Success proves only the explicitly scoped statements in README.md. In
particular, this is not a verifier for a complete empty-board strategy.
"""

from pathlib import Path
import subprocess
import sys


HERE = Path(__file__).resolve().parent
CHECKS = (
    "residual_slice_transport.py",
    "initial0_outer_forks.py",
    "initial0_outer_forced.py",
    "initial0_outer_six_forks.py",
    "square_buffer.py",
    "square_crossing_hall.py",
    "outer20_crossing_hall.py",
    "dynamic_crossing_core.py",
    "dynamic_slice_defense.py",
    "theta_port_defense.py",
    "initial0_prefix_reduction.py",
    "initial0_residual_roots.py",
    "initial0_square_prefix_reduction.py",
    "initial0_square_source.py",
    "endpoint20_opposite_source.py",
    "endpoint20_interception.py",
    "endpoint20_prefix.py",
    "degree_two_rank_three.py",
    "degree_two_crossing_check.py",
    # The earlier third-position controller freshly replays the complete
    # uniform endpoint family and both new one-block source families.
    "endpoint_third_bypass.py",
    "inner_counter_extension.py",
    "general_normal_prefix.py",
    "normal_fifth_complete.py",
    "../opening_closure_prefix.py",
    "forcing_clean.py",
    "forcing_anticipation.py",
    "forcing_rays.py",
    "forcing_q3.py",
    "center_gadgets.py",
    "center_global_dense.py",
    "center_global_counter.py",
    "global_kernel_budget.py",
    "global_kernel_exact.py",
    "center_gateflow.py",
    "center_corner_gateflow.py",
    "transfer_base_stars.py",
    "transfer_forced57_complete.py",
    "threat_closure_geometry.py",
    "threat_closure_corners.py",
    "threat_closure_replay.py",
    "threat_closure_early124_nonstar.py",
    "opening_outer_reuse_verify.py",
    "threat_closure_quiet_setup.py",
    "opening_transversal_forks.py",
    "opening_transversal_screened.py",
    "opening_transversal_ordinary.py",
    "opening_transversal_roots.py",
    "threat_closure_inner_body.py",
    "threat_closure_outer_transfer.py",
    "../alternate_corner_normal/round_bound.py",
    "threat_closure_x0.py",
    "threat_closure_x124.py",
    "threat_closure_h6.py",
    "threat_closure_h11.py",
    "opening_reset_interceptions_h21.py",
    "opening_reset_interceptions_h45.py",
    "opening_reset_interceptions_h48.py",
    "opening_reset_interceptions_h70.py",
    "opening_reset_interceptions_h72.py",
    "opening_reset_interceptions_h95.py",
    "opening_reset_interceptions_h96.py",
    "opening_reset_interceptions.py",
    "opening_reset_interceptions_erasure.py",
    "opening_reset_interceptions_reorder.py",
    "opening_transport.py",
    "opening_transport_forced.py",
    "opening_transport_double.py",
    "global_quiet_double.py",
    "global_quiet_double_support.py",
    "global_quiet_double_five.py",
    "global_quiet_double_four.py",
    "global_quiet_double_endpoint_first.py",
    "global_quiet_double_endpoint_second.py",
    "global_quiet_double_predecessor.py",
    "planar_buffer.py",
    "global_response_cubic.py",
    "global_response_ports.py",
    "global_response_port_policy.py",
)


def main():
    if not __debug__:
        raise SystemExit("Run this verifier with Python assertions enabled.")
    for filename in CHECKS:
        result = subprocess.run(
            [sys.executable, "-B", str(HERE / filename)],
            text=True, capture_output=True,
        )
        if result.returncode:
            print(result.stdout, end="")
            print(result.stderr, end="", file=sys.stderr)
            raise SystemExit(f"FAILED {filename}: exit {result.returncode}")
        print(f"PASS {filename}", flush=True)
    print("VERIFIED logical checks and small continuations; optional core-game and large coverage replays are separate.")
    print("The empty-board outcome remains unresolved.")


if __name__ == "__main__":
    main()
