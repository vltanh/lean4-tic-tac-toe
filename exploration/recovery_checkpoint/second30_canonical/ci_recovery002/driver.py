#!/usr/bin/env python3
"""Continue canonical second30/94 from 31 authenticated fresh Actions receipts.

The 31 receipts from run 48951337010 are adopted only after exact current
input and semantic revalidation. The other eight gates run freshly here.
No research receipt is adopted and no Git ref or publication is changed.
"""
if not __debug__:
    raise RuntimeError("Assertions required")

import argparse
import ast
import base64
from contextlib import ExitStack
import copy
import importlib.util
import gzip
import hashlib
import io
import json
import os
from pathlib import Path, PurePosixPath
import shutil
import signal
import subprocess
import sys
import tarfile
import threading
import time
import traceback

DURABLE = "5279888b1570ea6da9961609257b2dcfebdc423f"
SOURCE = "99c73aaf4c3cfc9dada65033abebb178c1456e94"
PUBLIC = "c7c2b073bb0961c805b8a913c720519af96573ab"
BUNDLE_COMMIT = "7ccff0e68eaf1484e34ffa0e33b20d48ec52175a"
BUNDLE_PATH = "exploration/recovery_checkpoint/progress045/canonical31_fresh_bundle.json.gz"
BUNDLE_PIN = {"bytes": 3824296, "sha256": "05239eb0707dc9fd1f3b9f6279c62763a46bc3b5c35739b70a74c6c387e4bbdb",
              "git_blob": "8e701b040227b55f2345654143a05df50c8f853c"}
RAW_BUNDLE_PIN = {"bytes": 15106252, "sha256": "6bcbb16dfeb95e1c76e0fbc564c7462b9b7269836dfe098ac83c80ae0e8e3761"}
PRIOR_RUN = 48951337010
BASE = "exploration/recovery_checkpoint/second30_canonical/"
CANONICAL = "ordinary-5x5x5/recovered_second_1_30/"
OLD_SEALED_PIN = {"bytes": 1668930, "sha256": "06e481f7016de672f7db5cd385566df863decb6604ea8178c042217549df8e58",
                  "git_blob": "a6ce8f602a82fa3f3af4a487908d106ea5e64ea3"}
SEALED_PIN = {"bytes": 1669006, "sha256": "4a492105f39e5d5ec22bc521234760f91d97c494f4b2d86e15c0e041ede925d4"}
HELPER_PINS = {
    "recover_canonical.py": {
        "bytes": 33517,
        "sha256": "9f0c3ecac2968e2811fef126ae6d238777d6aed72922291ba81aa3f43c65d23c",
        "git_blob": "0ede54e03a7e0f490f9c299c3d80ae2a761be64d"
    },
    "gates.py": {
        "bytes": 27776,
        "sha256": "deb8251141701a730e773103928a8230bfdaf9c9db31abc5e481dd4e2fafe5e6",
        "git_blob": "daed7b48446fb99f3df5fe5aa72c22a09a3e5fd6"
    },
    "ci.py": {
        "bytes": 3148,
        "sha256": "84cc7c4ee9d37f3787f825b1d87c0f4a1cb18b196cee682cf0d82e10fcce47c3",
        "git_blob": "3d18814625d69e17789f6ebc489eb84634e6d440"
    },
    "make_public_release.py": {
        "bytes": 5798,
        "sha256": "7d3f04a84a8f72275709dae15ea7034f45265a61ad554d72a46f4ca14eceda72",
        "git_blob": "1ff7d990132beceb91536c841400c7b3ac2f8e8d"
    }
}
DRAFT_SHA256 = "34af6694d629b48ff13787620b86a3815598cda515a0e16139f33ae3eb184dd5"
EARLY33_MODULE = "recovered_second_1_30.winning_attack.early33_controller.verify"
PENDING = ("early33_controller", "early91_controller", "normal_prefix",
           "collision_controller", "early0_controller", "second30", "second94", "inventory659")
PRINT_LOCK = threading.Lock()
STOP = threading.Event()
ACTIVE = {}
ACTIVE_LOCK = threading.Lock()


def encode(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"),
                       ensure_ascii=False, allow_nan=False) + "\n").encode("utf-8")


def read_json(raw):
    def pairs(items):
        value = dict(items)
        assert len(value) == len(items), "Duplicate JSON keys"
        return value
    def bad(value):
        raise ValueError(value)
    return json.loads(raw, object_pairs_hook=pairs, parse_constant=bad)


def meta(raw):
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest(),
            "git_blob": hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\0" + raw).hexdigest()}


def checked(raw, pin):
    found = meta(raw)
    for key in ("bytes", "sha256", "git_blob"):
        if key in pin:
            assert found[key] == pin[key], (key, found[key], pin[key])
    return raw


def emit(tag, value):
    with PRINT_LOCK:
        print(tag + " " + encode(value).decode().rstrip("\n"), flush=True)


def write_new(path, raw):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("xb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())


def safe_file(root, name):
    rel = PurePosixPath(name)
    assert str(rel) == name and not rel.is_absolute() and ".." not in rel.parts
    path = (root / Path(*rel.parts)).resolve()
    assert path.is_relative_to(root) and path.relative_to(root).as_posix() == name
    return path


def git(repo, *arguments):
    return subprocess.check_output(["git", "-C", str(repo), *arguments], timeout=120)


def exact_ref(repo, ref):
    actual = git(repo, "rev-parse", "--verify", ref + "^{commit}").decode().strip()
    assert actual == ref, (ref, actual)


def git_read(repo, ref, path):
    safe_file(repo, path)
    return git(repo, "show", ref + ":" + path)


def descendants(pid):
    """Linux-only emergency cleanup; ordinary gate timeout is in the helper."""
    parents = {}
    for item in Path("/proc").iterdir():
        if not item.name.isdigit():
            continue
        try:
            data = (item / "status").read_text()
            parents[int(item.name)] = int(next(line.split()[1] for line in data.splitlines()
                                               if line.startswith("PPid:")))
        except (OSError, ValueError, StopIteration):
            continue
    result = {pid}
    while True:
        extra = {child for child, parent in parents.items() if parent in result}
        if extra <= result:
            return result
        result |= extra


def stop_process(proc):
    if proc.poll() is not None:
        return
    ids = descendants(proc.pid)
    groups = set()
    for pid in ids:
        try:
            groups.add(os.getpgid(pid))
        except ProcessLookupError:
            pass
    for group in groups - {os.getpgrp()}:
        try:
            os.killpg(group, signal.SIGKILL)
        except ProcessLookupError:
            pass
    for pid in ids:
        try:
            os.kill(pid, signal.SIGKILL)
        except ProcessLookupError:
            pass
    try:
        proc.wait(timeout=30)
    except subprocess.TimeoutExpired:
        pass


def abort_active():
    STOP.set()
    with ACTIVE_LOCK:
        processes = list(ACTIVE.values())
    for proc in processes:
        stop_process(proc)


class Runner:
    def __init__(self, source_repo, public_repo, work, artifact, budget):
        self.source_repo = source_repo
        self.public_repo = public_repo
        self.work = work
        self.artifact = artifact
        self.target = work / "canonical"
        self.helper_dir = work / "helper" / "replay004"
        self.helper = self.helper_dir / "recover_canonical.py"
        self.sealed = work / "sealed004.json"
        self.deadline = time.monotonic() + budget
        self.started = time.monotonic()
        self.log_dir = work / "driver_logs"
        self.log_dir.mkdir(parents=True)
        self.gates = []
        self.scheduled = []
        self.adopted = []
        self.bundle = None
        self.complete = False

    def remaining(self, reserve=0):
        value = self.deadline - time.monotonic() - reserve
        assert value > 0, "Driver wall-clock budget exhausted"
        return value

    def command(self, label, arguments, limit=900, export_phase=False):
        if STOP.is_set() and not export_phase:
            raise RuntimeError("A source queue failed; no further gates started")
        limit = min(float(limit), self.remaining(120 if not export_phase else 0))
        assert limit > 1
        path = self.log_dir / (label + ".log")
        assert not path.exists()
        env = dict(os.environ)
        env.update(PYTHONNOUSERSITE="1", PYTHONDONTWRITEBYTECODE="1", PYTHONHASHSEED="0")
        env.pop("PYTHONOPTIMIZE", None)
        emit("SECOND30_RUN", {"label": label, "command": list(map(str, arguments)),
                              "timeout_seconds": limit})
        with path.open("xb") as stream:
            proc = subprocess.Popen(list(map(str, arguments)), cwd=self.work, env=env,
                                    stdout=stream, stderr=subprocess.STDOUT, start_new_session=True)
            with ACTIVE_LOCK:
                ACTIVE[label] = proc
                cancelled = STOP.is_set() and not export_phase
            try:
                if cancelled:
                    raise RuntimeError("Queue cancelled while registering subprocess")
                result = proc.wait(timeout=limit + 90)
                assert result == 0, ("Command failed", label, result)
            except BaseException:
                stop_process(proc)
                stream.flush()
                tail = path.read_bytes()[-65536:]
                emit("SECOND30_COMMAND_FAILURE_LOG", {
                    "label": label, "encoding": "base64",
                    "tail": meta(tail), "base64": base64.b64encode(tail).decode("ascii")})
                raise
            finally:
                with ACTIVE_LOCK:
                    ACTIVE.pop(label, None)
                stream.flush()
        # The helper already emits exact UTF-8 file records after every success.
        # Preserve them immediately in the Actions log as well as in the artifact.
        with path.open("r", encoding="utf-8", errors="replace") as stream:
            for line in stream:
                if line.startswith(("FIVECUBE_CANONICAL_FILE ", "FIVECUBE_CANONICAL_PROGRESS ",
                                    "FIVECUBE_CANONICAL_SEALED ", "FIVECUBE_CANONICAL_PUBLICATION ")):
                    with PRINT_LOCK:
                        print(line, end="", flush=True)
        emit("SECOND30_COMMAND_PASSED", {"label": label, "log": path.name})

    def bundle_record(self, name):
        record = self.bundle["recovery_files"][name]
        assert record["encoding"] == "utf-8"
        return checked(record["content"].encode("utf-8"), record)

    def load_bundle(self):
        compressed = checked(git_read(self.source_repo, BUNDLE_COMMIT, BUNDLE_PATH), BUNDLE_PIN)
        raw = checked(gzip.decompress(compressed), RAW_BUNDLE_PIN)
        bundle = read_json(raw)
        assert bundle["format"] == "SECOND30-RECOVERY-TEXT-BUNDLE-V1"
        assert set(bundle) == {"format", "summary", "files", "recovery_files"}
        self.bundle = bundle
        old_plan = self.bundle_record("sealed003.json")
        checked(old_plan, OLD_SEALED_PIN)
        assert self.bundle_record("canonical/.second30_recovery/plan.json") == old_plan
        self.old_plan = read_json(old_plan)
        self.old_state = read_json(self.bundle_record("canonical/.second30_recovery/state.json"))
        self.old_selected = read_json(self.bundle_record("canonical/.second30_recovery/selected_files.json"))
        assert self.old_plan["source_commit"] == SOURCE and self.old_plan["public_base"] == PUBLIC
        assert self.old_plan["complete_research_outer_receipt_authenticated"] is True
        assert self.old_plan["canonical_receipts_complete"] is False
        assert len(self.old_plan["files"]) == 172 and len(self.old_plan["shared_public_inputs"]) == 1719
        expected_passed = {g["id"] for g in self.gates} - set(PENDING)
        assert len(expected_passed) == 31
        assert expected_passed == {g["id"] for g in self.gates if not g["dependencies"]} | {"normal_controller"}
        assert self.old_state["format"] == self.old_plan["format"]
        assert set(self.old_state["passed"]) == expected_passed
        assert set(self.old_state["failed"]) == {"early33_controller"}
        assert "loaded_repository_python_count" in self.old_state["failed"]["early33_controller"]["error"]
        summary = bundle["summary"]
        assert summary["format"] == "SECOND30-ACTIONS-RECOVERY-EXPORT-V1"
        assert summary["completed_source_commit"] == SOURCE and summary["public_base"] == PUBLIC
        assert summary["durable_helper_commit"] == DURABLE
        assert summary["complete_canonical_replay"] is False and summary["gates_expected"] == 39
        assert set(summary["gates_passed"]) == expected_passed
        assert summary["gates_failed"] == self.old_state["failed"]
        assert summary["historical_canonical_receipts_adopted"] is False
        assert summary["git_refs_or_publication_mutated"] is False
        assert summary["omitted_changed_or_unavailable_files"] == {}
        assert self.old_selected["complete"] is False
        assert set(self.old_selected["gates_passed"]) == expected_passed
        assert set(self.old_selected["gates_pending"]) == set(PENDING)
        self.bundle_files = {}
        for item in bundle["files"]:
            name = item["path"]
            assert name.startswith(CANONICAL) and name not in self.bundle_files
            safe_file(self.target, name)
            assert item["encoding"] in ("utf-8", "base64")
            value = item["content"].encode("utf-8") if item["encoding"] == "utf-8" else base64.b64decode(item["content"], validate=True)
            self.bundle_files[name] = checked(value, item)
            checked(value, summary["files"][name])
        by_id = {g["id"]: g for g in self.gates}
        expected_files = set(self.old_plan["files"]) | {by_id[i]["receipt"] for i in expected_passed}
        assert set(self.bundle_files) == set(summary["files"]) == expected_files
        selected_files = {item["path"]: item for item in self.old_selected["files"]}
        assert len(selected_files) == len(self.old_selected["files"]) and set(selected_files) == expected_files
        for name, raw_file in self.bundle_files.items():
            checked(raw_file, selected_files[name])
        for name, item in self.old_plan["files"].items():
            checked(self.bundle_files[name], item["canonical_pin"])
        for ident, record in self.old_state["passed"].items():
            assert record["mode"] == "file" and by_id[ident]["mode"] == "file"
            checked(self.bundle_files[by_id[ident]["receipt"]], record["receipt"])
        for ident in PENDING:
            assert by_id[ident]["receipt"] not in self.bundle_files
        old_authority = read_json(self.bundle_record("authority.json"))
        assert old_authority["format"] == "SECOND30-ACTIONS-RECOVERY-AUTHORITY-V1"
        assert old_authority["durable_helper_commit"] == DURABLE
        assert old_authority["completed_source_commit"] == SOURCE and old_authority["public_base"] == PUBLIC
        assert old_authority["expected_seal_sha256"] == OLD_SEALED_PIN["sha256"]
        assert old_authority["proof_gate_count"] == 39 and old_authority["git_refs_or_publication_mutated"] is False
        for name, pin in old_authority["helper_inputs"].items():
            checked(self.bundle_record("helper/replay003/" + name), pin)
        draft = self.bundle_record("helper/plan_draft002.json")
        assert meta(draft)["sha256"] == DRAFT_SHA256
        # Preserve the previous run's exact authority and state, never as new proof.
        for name in ("authority.json", "sealed003.json",
                     "canonical/.second30_recovery/state.json",
                     "canonical/.second30_recovery/selected_files.json"):
            write_new(self.work / "prior_run" / name, self.bundle_record(name))
        write_new(self.work / "prior_run" / "summary.json", encode(summary))
        emit("SECOND30_PRIOR_BUNDLE_AUTHENTICATED", {
            "actions_run": PRIOR_RUN, "compressed": BUNDLE_PIN, "raw": RAW_BUNDLE_PIN,
            "fresh_canonical_receipts_available": 31, "receipts_adopted_yet": 0,
            "failed_receipt_excluded": "early33_controller", "complete": False})

    def materialize(self):
        assert sys.version_info[:2] == (3, 11), sys.version
        assert shutil.which("g++"), "g++ is required for independent native gates"
        for ref in (DURABLE, SOURCE, BUNDLE_COMMIT):
            exact_ref(self.source_repo, ref)
        exact_ref(self.public_repo, PUBLIC)
        assert git(self.public_repo, "rev-parse", "HEAD").decode().strip() == PUBLIC
        inputs = {}
        for name, pin in HELPER_PINS.items():
            path = safe_file(self.source_repo, BASE + "replay004/" + name)
            raw = checked(path.read_bytes(), pin)
            compile(raw.decode("utf-8"), name, "exec")
            write_new(self.helper_dir / name, raw)
            inputs[name] = raw
        draft = git_read(self.source_repo, DURABLE, BASE + "plan_draft002.json")
        assert meta(draft)["sha256"] == DRAFT_SHA256
        write_new(self.helper_dir.parent / "plan_draft002.json", draft)
        tree = ast.parse(inputs["gates.py"].decode("utf-8"))
        node = next(n for n in tree.body if isinstance(n, ast.Assign)
                    and any(isinstance(t, ast.Name) and t.id == "GATES" for t in n.targets))
        self.gates = ast.literal_eval(node.value)
        assert len(self.gates) == len({g["id"] for g in self.gates}) == 39
        assert [(g["id"], g.get("module")) for g in self.gates if g["mode"] == "module"] == [
            ("early33_controller", EARLY33_MODULE)]
        assert sum(g["mode"] == "file" for g in self.gates) == 38
        assert [g for g in self.gates if g["id"] == "early0_ordinary_union"][0]["args"] == ["--report", "{receipt}"]
        self.load_bundle()
        expected_gates = copy.deepcopy(self.old_plan["gates"])
        old_gate = next(g for g in expected_gates if g["id"] == "early33_controller")
        assert old_gate["mode"] == "file" and "module" not in old_gate
        old_gate.update(mode="module", module=EARLY33_MODULE)
        assert self.gates == expected_gates, "Only the single documented module invocation may change"
        provenance = {"format": "SECOND30-ACTIONS-CONTINUATION-AUTHORITY-V1",
                      "completed_source_commit": SOURCE, "public_base": PUBLIC,
                      "durable_helper_commit": DURABLE, "prior_bundle_commit": BUNDLE_COMMIT,
                      "prior_fresh_actions_run": PRIOR_RUN, "prior_bundle": BUNDLE_PIN,
                      "prior_bundle_raw": RAW_BUNDLE_PIN, "prior_seal": OLD_SEALED_PIN,
                      "expected_new_seal": SEALED_PIN, "helper_inputs": HELPER_PINS,
                      "driver": meta(Path(__file__).read_bytes()), "python": sys.version,
                      "prior_fresh_receipts_to_revalidate": 31, "new_gates_to_run": list(PENDING),
                      "historical_research_receipts_adopted": False,
                      "all_39_replayed_in_this_run": False,
                      "git_refs_or_publication_mutated": False,
                      "actions_run_id": os.environ.get("GITHUB_RUN_ID"),
                      "actions_run_attempt": os.environ.get("GITHUB_RUN_ATTEMPT")}
        write_new(self.work / "authority.json", encode(provenance))

    def prepare(self):
        self.command("seal", [sys.executable, "-B", "-u", self.helper, "seal",
                             "--source-repo", self.source_repo, "--source-ref", SOURCE,
                             "--public-repo", self.public_repo, "--output", self.sealed])
        plan_raw = checked(self.sealed.read_bytes(), SEALED_PIN)
        plan = read_json(plan_raw)
        expected = copy.deepcopy(self.old_plan)
        expected["gates"] = self.gates
        for name in ("gates.py", "recover_canonical.py"):
            expected["helper_inputs"][name] = HELPER_PINS[name]
        assert encode(expected) == plan_raw, "Unexpected sealed-plan delta"
        self.command("prepare", [sys.executable, "-B", "-u", self.helper, "prepare",
                                 "--source-repo", self.source_repo, "--source-ref", SOURCE,
                                 "--public-repo", self.public_repo, "--manifest", self.sealed,
                                 "--target", self.target, "--create-target"])
        assert (self.target / ".second30_recovery/plan.json").read_bytes() == plan_raw
        state = read_json((self.target / ".second30_recovery/state.json").read_bytes())
        assert state["passed"] == {} and state["failed"] == {}
        for name, item in plan["files"].items():
            assert checked(safe_file(self.target, name).read_bytes(), item["canonical_pin"]) == self.bundle_files[name]
        self.plan = plan
        # Import only the authenticated helper after all helper bytes were checked.
        sys.path.insert(0, str(self.helper_dir))
        assert "gates" not in sys.modules and "recover_canonical" not in sys.modules
        spec = importlib.util.spec_from_file_location("recover_canonical", self.helper)
        module = importlib.util.module_from_spec(spec)
        sys.modules["recover_canonical"] = module
        spec.loader.exec_module(module)
        self.r = module
        assert self.r.GATES == self.gates
        self.r.validate_manifest(plan)
        self.r.validate_inputs(self.target, plan)

    def adopt_prior_receipts(self):
        """Revalidate proof closures and every semantic field before committing state."""
        r = self.r
        base = r.state_path(self.target)
        state = {"format": self.plan["format"], "passed": {}, "failed": {}}
        installed = []
        records = {}
        with ExitStack() as stack:
            for gate in self.gates:
                stack.enter_context(r.lock(base / (gate["id"] + ".lock")))
            stack.enter_context(r.lock(base / "state.lock"))
            assert r.read_state(self.target) == state
            assert (base / "plan.json").read_bytes() == self.sealed.read_bytes()
            r.validate_inputs(self.target, self.plan)
            try:
                for gate in self.gates:
                    ident = gate["id"]
                    if ident not in self.old_state["passed"]:
                        continue
                    assert set(gate["dependencies"]) <= set(state["passed"])
                    path = r.local(self.target, gate["receipt"])
                    assert not path.exists()
                    raw = checked(self.bundle_files[gate["receipt"]],
                                  self.old_state["passed"][ident]["receipt"])
                    write_new(path, raw)
                    installed.append(path)
                    actual = r.validate_receipt(self.target, gate, self.plan, state)
                    assert actual == self.old_state["passed"][ident]["receipt"]
                    state["passed"][ident] = copy.deepcopy(self.old_state["passed"][ident])
                    records[ident] = {"receipt": actual, "path": gate["receipt"],
                                      "prior_fresh_actions_run": PRIOR_RUN,
                                      "exact_input_and_semantic_revalidation_passed": True}
                assert len(records) == 31 and set(records) == set(self.old_state["passed"])
                r.validate_inputs(self.target, self.plan)
                for gate in self.gates:
                    if gate["id"] in records:
                        assert r.validate_receipt(self.target, gate, self.plan, state) == records[gate["id"]]["receipt"]
                adoption = {"format": "SECOND30-FRESH-CANONICAL-RECEIPT-ADOPTION-V1",
                            "prior_fresh_actions_run": PRIOR_RUN, "prior_bundle": BUNDLE_PIN,
                            "old_seal": OLD_SEALED_PIN, "new_seal": meta(self.sealed.read_bytes()),
                            "adopted_fresh_canonical_receipts": records,
                            "historical_research_receipts_adopted": False,
                            "pending_fresh_gates": list(PENDING), "complete_canonical_replay": False,
                            "numeric_semantic_counts_unchanged": True}
                r.atomic(base / "adoption.json", encode(adoption))
                r.atomic(base / "state.json", encode(state))
            except BaseException:
                for path in installed:
                    path.unlink(missing_ok=True)
                raise
        self.adopted = sorted(records)
        emit("SECOND30_FRESH_RECEIPTS_ADOPTED", {
            "actions_run": PRIOR_RUN, "adopted": self.adopted,
            "each_current_input_and_semantic_field_revalidated": True,
            "pending_fresh_gates": list(PENDING), "complete": False})

    def gate(self, gate):
        assert gate["id"] not in self.scheduled
        self.scheduled.append(gate["id"])
        timeout = min(7200.0, self.remaining(240))
        self.command("gate_" + gate["id"],
                     [sys.executable, "-B", "-u", self.helper, "run",
                      "--target", self.target, "--gates", gate["id"], "--timeout", str(timeout)],
                     limit=timeout + 30)

    def replay(self):
        assert len(self.adopted) == 31
        pending = [g for g in self.gates if g["id"] in PENDING]
        assert [g["id"] for g in pending] == list(PENDING)
        for gate in pending:
            assert set(gate["dependencies"]) <= set(self.adopted) | set(self.scheduled)
            self.gate(gate)
        assert self.scheduled == list(PENDING)
        state = read_json((self.target / ".second30_recovery/state.json").read_bytes())
        assert len(state["passed"]) == 39 and not state["failed"]
        self.command("final_manifest", [sys.executable, "-B", "-u", self.helper,
                                       "emit", "--target", self.target], limit=600)
        self.command("public_release",
                     [sys.executable, "-B", "-u", self.helper_dir / "make_public_release.py",
                      "--target", self.target, "--public-repo", self.public_repo,
                      "--output", self.work / "publication_files.json"], limit=600)
        release = read_json((self.work / "publication_files.json").read_bytes())
        assert release["complete_canonical_replay"] is True and release["gates"] == 39
        self.complete = True

    def export(self, error, emit_log_bundle):
        """Export known files even after failure; completion comes only from all gates."""
        self.artifact.mkdir(parents=True, exist_ok=True)
        publication = self.work / "publication_files.json"
        selected = self.target / ".second30_recovery/selected_files.json"
        entries = {}
        if publication.is_file() and self.complete:
            entries = read_json(publication.read_bytes())["files"]
        elif selected.is_file():
            data = read_json(selected.read_bytes())
            entries = {x["path"]: x for x in data["files"]}
        elif self.sealed.is_file() and self.target.is_dir():
            data = read_json(self.sealed.read_bytes())
            entries = {name: value["canonical_pin"] for name, value in data["files"].items()
                       if safe_file(self.target, name).is_file()}
        state_path = self.target / ".second30_recovery/state.json"
        state = read_json(state_path.read_bytes()) if state_path.is_file() else {"passed": {}, "failed": {}}
        by_id = {gate["id"]: gate for gate in self.gates}
        # A wrapper can fail before its finally-emitted selected manifest. Retain
        # only exact fresh receipts recorded by the unchanged helper's state.
        for ident, record in state["passed"].items():
            assert ident in by_id
            name = by_id[ident]["receipt"]
            assert name.startswith(CANONICAL)
            entries[name] = record["receipt"]
        payload, omitted = {}, {}
        for name, pin in sorted(entries.items()):
            assert name.startswith(CANONICAL)
            try:
                raw = checked(safe_file(self.target, name).read_bytes(), pin)
            except (OSError, AssertionError) as exc:
                omitted[name] = str(exc)
                continue
            payload[name] = {"raw": raw, "pin": meta(raw)}
        complete = self.complete and not error and not omitted and len(state["passed"]) == 39 and not state["failed"]
        summary = {"format": "SECOND30-ACTIONS-RECOVERY-EXPORT-V1",
                   "complete_canonical_replay": complete, "gates_expected": 39,
                   "gates_passed": sorted(state["passed"]), "gates_failed": state["failed"],
                   "durable_helper_commit": DURABLE, "completed_source_commit": SOURCE,
                   "public_base": PUBLIC, "historical_research_receipts_adopted": False,
                   "prior_fresh_actions_run": PRIOR_RUN,
                   "prior_fresh_canonical_receipts_revalidated": self.adopted,
                   "new_gates_scheduled_here": self.scheduled,
                   "new_gates_passed_here": sorted(set(state["passed"]) - set(self.adopted)),
                   "all_39_replayed_in_this_run": False, "prior_bundle": BUNDLE_PIN,
                   "git_refs_or_publication_mutated": False, "error": error,
                   "elapsed_seconds": time.monotonic()-self.started,
                   "files": {name: value["pin"] for name, value in payload.items()},
                   "omitted_changed_or_unavailable_files": omitted}
        write_new(self.artifact / "summary.json", encode(summary))
        # Full artifact includes every current public premise as well as new inputs.
        tar_path = self.artifact / "second30_recovery.tar.gz"
        with tarfile.open(tar_path, "w:gz", compresslevel=6) as archive:
            def add_bytes(name, raw):
                info = tarfile.TarInfo(name); info.size = len(raw); info.mode = 0o644; info.mtime = 0
                archive.addfile(info, io.BytesIO(raw))
            add_bytes("summary.json", encode(summary))
            for name, value in payload.items():
                add_bytes("new-files/" + name, value["raw"])
            if self.sealed.is_file():
                plan = read_json(self.sealed.read_bytes())
                add_bytes("authority/sealed004.json", self.sealed.read_bytes())
                for name, pin in sorted(plan["shared_public_inputs"].items()):
                    raw = checked(safe_file(self.public_repo, name).read_bytes(), pin)
                    add_bytes("public-premises/" + name, raw)
            for folder in (self.work / "helper", self.work / "prior_run", self.log_dir, self.target / ".second30_recovery"):
                if folder.is_dir():
                    for path in sorted(folder.rglob("*")):
                        if path.is_file() and not path.is_symlink():
                            add_bytes("diagnostics/" + str(path.relative_to(self.work)), path.read_bytes())
            for name in ("authority.json", "publication_files.json"):
                path = self.work / name
                if path.is_file():
                    add_bytes("diagnostics/" + name, path.read_bytes())
        emit("SECOND30_ARTIFACT", {**meta(tar_path.read_bytes()), "complete": complete,
                                  "files": len(payload), "gates_passed": len(state["passed"])})
        if emit_log_bundle:
            # New files only: existing public premises remain authenticated by the
            # immutable public commit and the exported sealed input map.
            items = []
            for name, value in payload.items():
                raw = value["raw"]
                try:
                    content, encoding = raw.decode("utf-8"), "utf-8"
                except UnicodeDecodeError:
                    content, encoding = base64.b64encode(raw).decode("ascii"), "base64"
                items.append({"path": name, **value["pin"], "encoding": encoding, "content": content})
            recovery = {}
            recovery_paths = [
                self.work / "authority.json", self.work / "publication_files.json",
                self.sealed, self.target / ".second30_recovery/plan.json",
                self.target / ".second30_recovery/state.json",
                self.target / ".second30_recovery/selected_files.json",
                self.target / ".second30_recovery/adoption.json",
            ]
            prior_root = self.work / "prior_run"
            if prior_root.is_dir():
                recovery_paths.extend(p for p in prior_root.rglob("*") if p.is_file())
            helper_root = self.work / "helper"
            if helper_root.is_dir():
                recovery_paths.extend(p for p in helper_root.rglob("*") if p.is_file())
            for path in sorted(set(recovery_paths)):
                if path.is_file() and not path.is_symlink():
                    raw = path.read_bytes()
                    name = path.relative_to(self.work).as_posix()
                    recovery[name] = {**meta(raw), "encoding": "utf-8",
                                      "content": raw.decode("utf-8")}
            diagnostic_logs = {}
            for folder in (self.log_dir, self.target / ".second30_recovery/logs"):
                if folder.is_dir():
                    for path in sorted(folder.rglob("*.log")):
                        if path.is_file() and not path.is_symlink():
                            raw_log = path.read_bytes()
                            tail = raw_log[-524288:]
                            diagnostic_logs[path.relative_to(self.work).as_posix()] = {
                                "full_file": meta(raw_log), "exported_tail": meta(tail),
                                "truncated_to_last_bytes": len(tail) != len(raw_log),
                                "encoding": "base64", "content": base64.b64encode(tail).decode("ascii")}
            bundle = encode({"format": "SECOND30-CONTINUATION-TEXT-BUNDLE-V1",
                             "summary": summary, "files": items, "recovery_files": recovery,
                             "diagnostic_logs": diagnostic_logs})
            compressed = gzip.compress(bundle, compresslevel=9, mtime=0)
            write_new(self.artifact / "text_bundle.json.gz", compressed)
            compressed_pin = meta(compressed)
            text = base64.b64encode(compressed).decode("ascii")
            chunks = [text[i:i+16384] for i in range(0, len(text), 16384)]
            emit("FIVECUBE_CANONICAL_ARCHIVE", {"encoding": "gzip+base64",
                                              "raw": meta(bundle), "compressed": compressed_pin,
                                              "chunks": len(chunks), "complete": complete})
            for index, chunk in enumerate(chunks):
                emit("FIVECUBE_CANONICAL_ARCHIVE_CHUNK", {"index": index, "total": len(chunks),
                                                       "compressed_sha256": compressed_pin["sha256"],
                                                       "base64": chunk})
        return complete


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source-repo", type=Path, required=True)
    parser.add_argument("--public-repo", type=Path, required=True)
    parser.add_argument("--work-root", type=Path, required=True)
    parser.add_argument("--artifact-dir", type=Path, required=True)
    parser.add_argument("--budget-seconds", type=int, default=9600)
    parser.add_argument("--emit-log-bundle", action="store_true")
    args = parser.parse_args()
    source, public, work, artifact = [p.resolve() for p in
                                    (args.source_repo, args.public_repo, args.work_root, args.artifact_dir)]
    assert source.is_dir() and public.is_dir() and source != public
    assert not work.exists() and not artifact.exists(), "Fresh isolated outputs required"
    assert not work.is_relative_to(source) and not work.is_relative_to(public)
    assert not artifact.is_relative_to(source) and not artifact.is_relative_to(public)
    assert 600 <= args.budget_seconds <= 9600
    work.mkdir(parents=True)
    runner = Runner(source, public, work, artifact, args.budget_seconds)
    error = None
    try:
        runner.materialize()
        runner.prepare()
        runner.adopt_prior_receipts()
        runner.replay()
    except BaseException as exc:
        error = repr(exc)
        STOP.set()
        traceback.print_exc()
    finally:
        with ACTIVE_LOCK:
            active = list(ACTIVE.values())
        for proc in active:
            stop_process(proc)
        try:
            complete = runner.export(error, args.emit_log_bundle)
        except BaseException:
            traceback.print_exc()
            artifact.mkdir(parents=True, exist_ok=True)
            emergency = {"complete_canonical_replay": False, "export_error": traceback.format_exc(),
                         "original_error": error}
            (artifact / "export_failure.json").write_bytes(encode(emergency))
            complete = False
    raise SystemExit(0 if complete else 1)


if __name__ == "__main__":
    main()
