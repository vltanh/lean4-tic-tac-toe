#!/usr/bin/env python3
"""Audit a completed canonical recovery and emit its exact publication whitelist.

This is release bookkeeping, never a strategy or proof premise. The twenty
fresh source/composition receipts remain the authority for their stated scopes.
"""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess

PUBLIC = "f7232aa80ceda17f7f09c7cc878d995440cc6618"
RESEARCH = "7ae28e5bcd44ee88c5459d77542f06d1328eec0b"
SECOND = "b0c69ec64d0b2f520dd5dc46602696de5f301496"
PREFIX = "ordinary-5x5x5/recovered_third_1_91_120/"
OLD_PREFIX = "exploration/recovered_third_1_91_120/"


def encode(x):
    return (json.dumps(x, indent=2, sort_keys=True) + "\n").encode()


def metadata(raw):
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest(),
            "git_blob": hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\0" + raw).hexdigest()}


def read_at(repo, ref, path):
    return subprocess.check_output(["git", "-C", str(repo), "show", ref + ":" + path])


def validate(raw, pin, path):
    current = metadata(raw)
    for key in ("bytes", "sha256", "git_blob"):
        if key in pin:
            assert current[key] == pin[key], ("Changed file", path, key)
    return current


def relocated(path):
    if path.startswith(OLD_PREFIX):
        return PREFIX + path[len(OLD_PREFIX):]
    old = "exploration/recovered_next_global/owned124_lifts/"
    if path.startswith(old):
        return "ordinary-5x5x5/owned124_openings/" + path[len(old):]
    return path


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--public", type=Path, required=True)
    parser.add_argument("--research", type=Path, required=True)
    parser.add_argument("--plan-output", type=Path, required=True)
    args = parser.parse_args()
    root, repo = args.public.resolve(), args.research.resolve()
    plan = json.loads((root / ".third31_recovery/plan.json").read_bytes())
    state = json.loads((root / ".third31_recovery/state.json").read_bytes())
    selected = json.loads((root / ".third31_recovery/selected_files.json").read_bytes())
    assert plan["public_base"] == PUBLIC and selected["public_base"] == PUBLIC
    assert selected["complete"] is True and not selected["gates_pending"]
    assert not state["failed"] and len(state["passed"]) == 20
    assert len(selected["files"]) == 117
    selected_map = {entry["path"]: entry for entry in selected["files"]}
    assert len(selected_map) == 117
    base = {}
    raw_tree = subprocess.check_output(["git", "-C", str(repo), "ls-tree", "-rz", PUBLIC])
    for row in raw_tree.split(b"\0"):
        if row:
            head, path = row.split(b"\t", 1)
            mode, kind, blob = head.decode().split()
            assert kind == "blob"
            base[path.decode()] = blob
    for path, pin in selected_map.items():
        validate((root / path).read_bytes(), pin, path)

    comparisons, external, all_inputs = [], {}, {}
    for gate in plan["gates"]:
        name, path = gate["id"], gate["receipt"]
        raw = (root / path).read_bytes()
        now = json.loads(raw)
        assert now[gate["complete_field"]] is True
        validate(raw, state["passed"][name]["receipt"], path)
        old_path = OLD_PREFIX + path[len(PREFIX):]
        ref = SECOND if name == "seconds" else RESEARCH
        old_raw = read_at(repo, ref, old_path)
        old = json.loads(old_raw)
        assert old[gate["complete_field"]] is True
        assert set(now) == set(old), (name, set(now) ^ set(old))
        diffs = []
        for key in sorted(now):
            if now[key] == old[key]:
                continue
            change = {"field": key}
            if key == "proof_inputs":
                change["reason"] = "Fresh canonical input paths and byte pins"
            elif key in ("loaded_repository_python_modules", "loaded_repository_python_inputs"):
                if isinstance(now[key], list):
                    before = {relocated(p) for p in old[key]}
                    after = set(now[key])
                    assert before <= after, (name, key, before - after)
                    added = sorted(after - before)
                    assert all(p.startswith(PREFIX) and p.endswith("/__init__.py") for p in added)
                    assert all(p in now["proof_inputs"] for p in after)
                    change["added_initializers"] = added
                else:
                    assert name in ("third", "seconds")
                    assert isinstance(now[key], int) and now[key] == old[key] + 1
                    assert PREFIX + "__init__.py" in now["proof_inputs"]
                    change.update(before=old[key], after=now[key],
                                  added_initializer=PREFIX + "__init__.py")
                change["reason"] = "Canonical module paths and inert package initializer"
            elif key == "generic_theorem":
                assert name in ("owned_controller", "early_controller")
                assert old[key] == "FiveCube.CounterDefenseGeneral.two_endpoint_nonloss_of_books"
                assert now[key] == "FiveCube.CounterDefense.two_endpoint_nonloss_of_books"
                change.update(before=old[key], after=now[key], reason="Qualified theorem label correction")
            else:
                raise AssertionError(("Unexpected semantic difference", name, key, old[key], now[key]))
            diffs.append(change)
        for input_path, pin in now["proof_inputs"].items():
            assert input_path.startswith(("ordinary-5x5x5/", "TicTacToe/")), input_path
            actual = validate((root / input_path).read_bytes(), pin, input_path)
            if input_path not in selected_map:
                assert actual["git_blob"] == base.get(input_path), ("Not in public base", input_path)
                external[input_path] = actual
            if input_path in all_inputs:
                assert all_inputs[input_path] == actual
            all_inputs[input_path] = actual
        comparisons.append({"gate": name, "complete_field": gate["complete_field"],
                            "canonical_receipt": {"path": path, **metadata(raw)},
                            "research_receipt": {"path": old_path, "ref": ref, **metadata(old_raw)},
                            "explicit_metadata_differences": diffs, "all_other_fields_exact": True})

    ingredient_path = PREFIX + "ingredients_release.json"
    ingredients = json.loads((root / ingredient_path).read_bytes())
    assert ingredients["complete_ingredients"] is True and ingredients["file_count"] == 89
    for entry in ingredients["files"]:
        # The ingredient manifest uses an exact path-to-pin map.
        if isinstance(ingredients["files"], dict):
            path, pin = entry, ingredients["files"][entry]
        else:
            path, pin = entry["path"], entry
        assert path in selected_map
        validate((root / path).read_bytes(), pin, path)

    release = {"format": "THIRD31-CANONICAL-PUBLIC-RELEASE-V1",
               "complete_canonical_replay": True, "public_base": PUBLIC,
               "research_source": RESEARCH, "completed_second_reference": SECOND,
               "source_recovery_plan": plan,
               "selected_proof_files": selected["files"],
               "proof_file_count": len(selected_map),
               "all_twenty_receipts_fresh": True,
               "historical_receipts_installed": False,
               "all_proof_inputs_public": True,
               "external_inputs_unchanged_from_public_base": external,
               "semantic_relocation_comparisons": comparisons,
               "scope": {"new_third": [1, 91, 120], "O2": [33, 62], "O3": 31,
                         "complete_second_choices": [120, 124],
                         "known_second_choices": [0, 4, 37, 57, 67, 87, 120, 121, 124],
                         "fixed_O2_thirds": 545, "fixed_O3_91_thirds": 425,
                         "standard_fourths": 52749},
               "proof_boundary": {"external_python_cpp_certificates": True,
                                  "new_concrete_Lean_instances": False,
                                  "complete_first_move_class_claimed": False,
                                  "empty_board_claimed": False,
                                  "uniform_early_permanent_handoff_claimed": False}}
    release_path = PREFIX + "release.json"
    (root / release_path).write_bytes(encode(release))
    extras = ["README.md", "ordinary-5x5x5/README.md", "ordinary-5x5x5/CURRENT_FRONTIER.md",
              PREFIX + "README.md", ".github/workflows/third31_composition.yml",
              PREFIX + "ci.py", PREFIX + "gate_manifest.json", ingredient_path, release_path]
    files = {}
    for path in sorted(set(selected_map) | set(extras)):
        pin = metadata((root / path).read_bytes())
        if base.get(path) != pin["git_blob"]:
            files[path] = pin
    assert len(files) == 126, len(files)
    result = {"repository_full_name": "vltanh/lean4-tic-tac-toe",
              "branch_name": "research/ordinary-five-cube", "parent_sha": PUBLIC,
              "base_tree_sha": subprocess.check_output(["git", "-C", str(repo), "rev-parse", PUBLIC + "^{tree}"]).decode().strip(),
              "files": files, "total_bytes": sum(x["bytes"] for x in files.values()),
              "scope": release["scope"], "complete_canonical_replay": True,
              "all_twenty_semantic_comparisons_passed": True,
              "external_input_count": len(external), "unique_proof_input_count": len(all_inputs)}
    args.plan_output.parent.mkdir(parents=True, exist_ok=True)
    args.plan_output.write_bytes(encode(result))
    print(json.dumps({k: v for k, v in result.items() if k != "files"}, sort_keys=True))


if __name__ == "__main__":
    main()
