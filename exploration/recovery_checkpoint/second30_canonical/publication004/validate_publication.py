#!/usr/bin/env python3
"""Read-only publication check for the conditional second30/94 documentation.

No proof replay, Git mutation, file installation or completed-game claim occurs
here. The reviewed canonical release must already contain all 39 fresh gates.
"""
if not __debug__:
    raise RuntimeError("Assertions required")

import argparse
import hashlib
import json
from pathlib import Path

DRAFT_SHA256 = "d4124177a4583e9e2ab0cd61631b63513c11523b3e6eaae73c17a50eb6417ca1"
PUBLIC_BASE = "c7c2b073bb0961c805b8a913c720519af96573ab"


def read_json(raw):
    def unique(pairs):
        result = dict(pairs)
        assert len(result) == len(pairs), "Duplicate JSON key"
        return result
    def bad(value):
        raise ValueError(value)
    return json.loads(raw, object_pairs_hook=unique, parse_constant=bad)


def metadata(path):
    path = Path(path)
    assert path.is_file() and not path.is_symlink(), str(path)
    size = path.stat().st_size
    sha = hashlib.sha256()
    git = hashlib.sha1(b"blob " + str(size).encode() + b"\0")
    total = 0
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1 << 20), b""):
            total += len(block)
            sha.update(block)
            git.update(block)
    assert total == size and path.stat().st_size == size, "File changed while reading"
    return {"bytes": size, "sha256": sha.hexdigest(), "git_blob": git.hexdigest()}


def run(target, draft_path, expected_release_sha256):
    target = target.resolve()
    assert target.is_dir()
    assert len(expected_release_sha256) == 64 and set(expected_release_sha256) <= set("0123456789abcdef")
    raw = draft_path.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == DRAFT_SHA256, "Wrong draft authority"
    draft = read_json(raw)
    assert draft["format"] == "SECOND30-CONDITIONAL-PUBLICATION-DRAFT-V1"
    assert draft["draft_only"] is True
    assert draft["canonical_replay_complete_claimed"] is False
    assert draft["installation_requires_all_39_fresh_canonical_receipts"] is True
    assert draft["public_base"] == PUBLIC_BASE
    assert draft["authenticated_research_commit"] == "99c73aaf4c3cfc9dada65033abebb178c1456e94"
    assert len(draft["gates"]) == 39 and len(draft["files"]) == 7

    def local(name):
        assert isinstance(name, str) and name and not Path(name).is_absolute()
        assert ".." not in Path(name).parts
        path = target / name
        assert path.resolve().is_relative_to(target), ("Path escapes target", name)
        return path

    cache = {}
    def check(name, pin):
        if name not in cache:
            cache[name] = metadata(local(name))
        actual = cache[name]
        for key in ("bytes", "sha256", "git_blob"):
            if key in pin:
                assert actual[key] == pin[key], ("Changed input", name, key)
        assert "bytes" in pin and "sha256" in pin
        return actual

    release_path = local(draft["required_release"])
    assert release_path.is_file(), "All 39 canonical gates and the reviewed release are still required"
    release_pin = metadata(release_path)
    assert release_pin["sha256"] == expected_release_sha256, "Release differs from the trusted successful Actions record"
    release = read_json(release_path.read_bytes())
    assert release["format"] == draft["required_release_format"]
    assert release["public_base"] == PUBLIC_BASE
    assert release["complete_canonical_replay"] is True
    assert release["all_39_receipts_fresh"] is True
    assert release["historical_receipts_installed"] is False
    assert release["all_proof_inputs_public"] is True
    assert release["initializer_presence_and_absence_frozen"] is True
    assert release["authenticated_research_outer"] == draft["authenticated_research_outer"]
    boundary = release["proof_boundary"]
    assert boundary["external_Python_CPP_checks"] is True
    assert boundary["old_public_source_contracts_are_explicit_premises"] is True
    assert boundary["old_large_source_archives_replayed_here"] is False
    assert boundary["new_concrete_Lean_instances"] is False

    scope = release["scope"]
    assert scope["X2"] == [1, 30] and scope["O2"] == [31, 62]
    assert scope["additional_second_X2"] == [1, 94]
    assert scope["additional_second_O2"] == [62, 91]
    assert scope["fixed_O2_thirds"] == 659
    assert scope["known_second_choices"] == [0, 4, 30, 37, 57, 67, 87, 94, 120, 121, 123, 124]
    assert scope["complete_second_position"] is True
    assert scope["third_entry_bindings"] == 121 and scope["fourth_interface_bindings"] == 14399
    assert scope["complete_first_position_claimed"] is False
    assert scope["empty_board_claimed"] is False
    assert scope["uniform_early_handoff_round_claimed"] is False

    public_inputs = set()
    for name, pin in release["proof_files"].items():
        assert name.startswith(draft["canonical_prefix"])
        check(name, pin)
        public_inputs.add(name)
    assert len(release["proof_files"]) == release["proof_file_count"]
    for name, pin in release["external_inputs_unchanged_from_public_base"].items():
        assert not name.startswith("exploration/"), ("Research runtime premise", name)
        check(name, pin)
        public_inputs.add(name)

    comparisons = release["semantic_relocation_comparisons"]
    assert len(comparisons) == 39
    by_gate = {item["gate"]: item for item in comparisons}
    assert len(by_gate) == 39 and set(by_gate) == set(draft["gates"])
    reports = {}
    for name, gate in draft["gates"].items():
        item = by_gate[name]
        assert item["mode"] == gate["mode"]
        if name == "early33_controller":
            assert gate["mode"] == "module"
            assert gate["module"] == "recovered_second_1_30.winning_attack.early33_controller.verify"
            assert gate["entry"] == "ordinary-5x5x5/" + gate["module"].replace(".", "/") + ".py"
        else:
            assert gate["mode"] == "file" and "module" not in gate
        assert item["complete_field"] == gate["complete_field"]
        assert item["all_other_semantic_fields_exact"] is True
        pin = item["canonical_receipt"]
        assert pin["path"] == gate["receipt"]
        check(gate["receipt"], pin)
        report = read_json(local(gate["receipt"]).read_bytes())
        assert report[gate["complete_field"]] is True
        assert report.get("unresolved", []) == []
        assert isinstance(report["proof_inputs"], dict) and report["proof_inputs"]
        for path, proof_pin in report["proof_inputs"].items():
            assert not path.startswith("exploration/"), ("Research runtime premise", path)
            check(path, proof_pin)
            public_inputs.add(path)
        public_inputs.add(gate["entry"])
        public_inputs.add(gate["receipt"])
        reports[name] = report

    inventory = reports["inventory659"]
    assert inventory["complete_inventory_union"] is True
    assert inventory["complete_new_third_transport"] is True
    assert (inventory["prior_thirds"], inventory["new_thirds"], inventory["thirds"]) == (654, 5, 659)
    assert inventory["third_entry_bindings"] == 5 and inventory["fourth_interface_bindings"] == 595
    assert inventory["second_entry_bindings"] == {"30": 121, "94": 121}
    assert inventory["known_second_choices"] == scope["known_second_choices"]
    assert inventory["fixed_O2_third_inventory_and_separate_second_contracts_distinguished"] is True
    assert inventory["complete_first_position_claimed"] is False and inventory["empty_board_claimed"] is False
    assert inventory["concrete_Lean_source_theorem_claimed"] is False

    changed = set(draft["files"])
    assert not changed & public_inputs, ("Publication draft touches a proof input", sorted(changed & public_inputs))
    assert not local(draft["canonical_prefix"] + "__init__.py").exists(), "Namespace initializer must stay absent"
    for name, pin in draft["files"].items():
        assert not name.endswith("/__init__.py")
        path = local(name)
        previous = pin["previous_public_pin"]
        assert pin["new_path"] is (previous is None)
        if path.exists():
            current = metadata(path)
            proposed = {key: pin[key] for key in ("bytes", "sha256", "git_blob")}
            assert current == proposed or (previous is not None and current == previous), ("Unreviewed target bytes", name)
        else:
            assert previous is None, ("Missing prior public overview", name)

    # Recheck the complete closure after all release/receipt parsing.
    for name, pin in cache.items():
        assert metadata(local(name)) == pin, ("Input changed during validation", name)
    assert metadata(release_path) == release_pin, "Release changed during validation"
    return {"format": "SECOND30-PUBLICATION-DRAFT-PREREQUISITES-VERIFIED-V1",
            "all_39_fresh_canonical_receipts_checked": True,
            "all_current_public_proof_inputs_checked": len(cache),
            "release": release_pin,
            "draft_manifest_sha256": DRAFT_SHA256,
            "documentation_and_ci_files": len(draft["files"]),
            "proof_inputs_untouched_by_draft": True,
            "ready_for_root_publication_review": True,
            "files_installed": False, "git_refs_changed": False,
            "new_source_replay_performed": False}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--target", type=Path, required=True)
    parser.add_argument("--draft", type=Path, required=True)
    parser.add_argument("--expected-release-sha256", required=True,
                        help="Exact release hash from the trusted successful 39-gate Actions record")
    args = parser.parse_args()
    print(json.dumps(run(args.target, args.draft, args.expected_release_sha256), sort_keys=True), flush=True)
