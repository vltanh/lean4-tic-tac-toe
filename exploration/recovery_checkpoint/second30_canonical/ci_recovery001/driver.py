#!/usr/bin/env python3
"""Fresh, read-only-reference Actions recovery for canonical second30/94.

The immutable completed research contracts are authenticated by the unchanged
recovery helper. This driver only schedules its gates and exports exact bytes.
It never changes a Git ref or publishes a result. Partial runs stay incomplete.
"""
if not __debug__:
    raise RuntimeError("Assertions required")

import argparse
import ast
import base64
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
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
BASE = "exploration/recovery_checkpoint/second30_canonical/"
CANONICAL = "ordinary-5x5x5/recovered_second_1_30/"
SEALED_SHA256 = "06e481f7016de672f7db5cd385566df863decb6604ea8178c042217549df8e58"
HELPER_BLOBS = {
    "recover_canonical.py": "32fa4065c6af4b7b51df4a19e35d4cd767695bbe",
    "gates.py": "c3566322e58881652a74a30263cfd1152250c082",
    "make_public_release.py": "1ff7d990132beceb91536c841400c7b3ac2f8e8d",
    "ci.py": "bf5ba024c2901c2c349383aba5071d6f0c9d1c3c",
}
NEW_GATES_SHA256 = "991e5d9813308c9c8888ed0b334df25c3e74cb640f389e757b63d0c9dd82072f"
DRAFT_SHA256 = "34af6694d629b48ff13787620b86a3815598cda515a0e16139f33ae3eb184dd5"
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
        self.helper_dir = work / "helper" / "replay003"
        self.helper = self.helper_dir / "recover_canonical.py"
        self.sealed = work / "sealed003.json"
        self.deadline = time.monotonic() + budget
        self.started = time.monotonic()
        self.log_dir = work / "driver_logs"
        self.log_dir.mkdir(parents=True)
        self.gates = []
        self.scheduled = []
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

    def materialize(self):
        assert sys.version_info[:2] == (3, 11), sys.version
        assert shutil.which("g++"), "g++ is required for the independent native gates"
        exact_ref(self.source_repo, DURABLE)
        exact_ref(self.source_repo, SOURCE)
        exact_ref(self.public_repo, PUBLIC)
        assert git(self.public_repo, "rev-parse", "HEAD").decode().strip() == PUBLIC
        inputs = {}
        for name, blob in HELPER_BLOBS.items():
            raw = git_read(self.source_repo, DURABLE, BASE + "replay002/" + name)
            assert meta(raw)["git_blob"] == blob, name
            inputs[name] = raw
        old = b"'args': [],\n  'complete_field': 'complete_ordinary_adapter'"
        new = b"'args': ['--report', '{receipt}'],\n  'complete_field': 'complete_ordinary_adapter'"
        assert inputs["gates.py"].count(old) == 1
        inputs["gates.py"] = inputs["gates.py"].replace(old, new)
        assert meta(inputs["gates.py"])["sha256"] == NEW_GATES_SHA256
        draft = git_read(self.source_repo, DURABLE, BASE + "plan_draft002.json")
        assert meta(draft)["sha256"] == DRAFT_SHA256
        write_new(self.helper_dir.parent / "plan_draft002.json", draft)
        for name, raw in inputs.items():
            compile(raw.decode("utf-8"), name, "exec")
            write_new(self.helper_dir / name, raw)
        tree = ast.parse(inputs["gates.py"].decode("utf-8"))
        node = next(n for n in tree.body if isinstance(n, ast.Assign)
                    and any(isinstance(t, ast.Name) and t.id == "GATES" for t in n.targets))
        self.gates = ast.literal_eval(node.value)
        assert len(self.gates) == len({g["id"] for g in self.gates}) == 39
        ordinary = next(g for g in self.gates if g["id"] == "early0_ordinary_union")
        assert ordinary["args"] == ["--report", "{receipt}"]
        assert all(g["mode"] == "file" for g in self.gates)
        provenance = {"format": "SECOND30-ACTIONS-RECOVERY-AUTHORITY-V1",
                      "durable_helper_commit": DURABLE, "completed_source_commit": SOURCE,
                      "public_base": PUBLIC, "expected_seal_sha256": SEALED_SHA256,
                      "helper_inputs": {name: meta(raw) for name, raw in inputs.items()},
                      "driver": meta(Path(__file__).read_bytes()), "python": sys.version,
                      "proof_gate_count": 39, "source_queues": 2,
                      "git_refs_or_publication_mutated": False}
        write_new(self.work / "authority.json", encode(provenance))

    def prepare(self):
        self.command("seal", [sys.executable, "-B", "-u", self.helper, "seal",
                             "--source-repo", self.source_repo, "--source-ref", SOURCE,
                             "--public-repo", self.public_repo, "--output", self.sealed])
        assert meta(self.sealed.read_bytes())["sha256"] == SEALED_SHA256
        plan = read_json(self.sealed.read_bytes())
        assert len(plan["files"]) == 172 and len(plan["shared_public_inputs"]) == 1719
        assert len(plan["gates"]) == 39 and plan["source_commit"] == SOURCE
        self.command("prepare", [sys.executable, "-B", "-u", self.helper, "prepare",
                                 "--source-repo", self.source_repo, "--source-ref", SOURCE,
                                 "--public-repo", self.public_repo, "--manifest", self.sealed,
                                 "--target", self.target, "--create-target"])
        assert (self.target / ".second30_recovery/plan.json").read_bytes() == self.sealed.read_bytes()
        state = read_json((self.target / ".second30_recovery/state.json").read_bytes())
        assert state["passed"] == {} and state["failed"] == {}

    def gate(self, gate):
        assert gate["id"] not in self.scheduled
        self.scheduled.append(gate["id"])
        timeout = min(7200.0, self.remaining(240))
        self.command("gate_" + gate["id"],
                     [sys.executable, "-B", "-u", self.helper, "run",
                      "--target", self.target, "--gates", gate["id"], "--timeout", str(timeout)],
                     limit=timeout + 30)

    def source_queue(self, gates):
        try:
            for gate in gates:
                if STOP.is_set():
                    return
                self.gate(gate)
        except BaseException:
            abort_active()
            raise

    def replay(self):
        leaves = [g for g in self.gates if not g["dependencies"]]
        rest = [g for g in self.gates if g["dependencies"]]
        assert len(leaves) == 30 and len(rest) == 9
        pool = ThreadPoolExecutor(max_workers=2)
        jobs = set()
        try:
            jobs = {pool.submit(self.source_queue, leaves[0::2]),
                    pool.submit(self.source_queue, leaves[1::2])}
            while jobs:
                done, pending = wait(jobs, timeout=30, return_when=FIRST_COMPLETED)
                with ACTIVE_LOCK:
                    names = sorted(ACTIVE)
                emit("SECOND30_HEARTBEAT", {"running": names,
                                          "elapsed_seconds": time.monotonic()-self.started})
                for future in done:
                    future.result()
                jobs = pending
        except BaseException:
            abort_active()
            for future in jobs:
                future.cancel()
            raise
        finally:
            pool.shutdown(wait=True, cancel_futures=True)
        assert not STOP.is_set()
        for gate in rest:
            self.gate(gate)
        assert set(self.scheduled) == {g["id"] for g in self.gates}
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
                   "public_base": PUBLIC, "historical_canonical_receipts_adopted": False,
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
                add_bytes("authority/sealed003.json", self.sealed.read_bytes())
                for name, pin in sorted(plan["shared_public_inputs"].items()):
                    raw = checked(safe_file(self.public_repo, name).read_bytes(), pin)
                    add_bytes("public-premises/" + name, raw)
            for folder in (self.work / "helper", self.log_dir, self.target / ".second30_recovery"):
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
            ]
            helper_root = self.work / "helper"
            if helper_root.is_dir():
                recovery_paths.extend(p for p in helper_root.rglob("*") if p.is_file())
            for path in sorted(set(recovery_paths)):
                if path.is_file() and not path.is_symlink():
                    raw = path.read_bytes()
                    name = path.relative_to(self.work).as_posix()
                    recovery[name] = {**meta(raw), "encoding": "utf-8",
                                      "content": raw.decode("utf-8")}
            bundle = encode({"format": "SECOND30-RECOVERY-TEXT-BUNDLE-V1",
                             "summary": summary, "files": items, "recovery_files": recovery})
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
