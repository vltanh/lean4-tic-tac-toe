"""Bounded candidate-only repair of immutable shared91 forced-parent books.

Imported leaves are hints until the independent whole-source cold gate. Every
new or resumed actual H8 admission is publicly checked. No selector is read.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter, defaultdict
from contextlib import contextmanager
from copy import deepcopy
from pathlib import Path
import argparse
import ast
import base64
import fcntl
import gc
import gzip
import hashlib
import importlib.util
import io
import json
import os
import runpy
import signal
import sys
import tarfile
import time

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
PACKAGE = HERE.parent
ROOT = next(p for p in HERE.parents
            if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
BASELINE = HERE/"baseline.json"
s = engine = None


def unique(pairs):
    out = {}
    for key, value in pairs:
        assert key not in out, ("Duplicate JSON key", key)
        out[key] = value
    return out


def bad_constant(value):
    raise ValueError("Nonfinite JSON: "+value)


def loads(raw):
    return json.loads(raw, object_pairs_hook=unique, parse_constant=bad_constant)


def read(path):
    raw = Path(path).read_bytes()
    assert len(raw) <= 64 << 20
    return loads(raw)


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"),
                       allow_nan=False)+"\n").encode()


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def meta(path):
    h, size = hashlib.sha256(), 0
    with Path(path).open("rb") as stream:
        for part in iter(lambda: stream.read(1 << 20), b""):
            h.update(part)
            size += len(part)
    return {"bytes": size, "sha256": h.hexdigest()}


def relative(path):
    path = Path(path).resolve()
    assert path.is_relative_to(ROOT)
    return str(path.relative_to(ROOT))


def input_path(raw):
    path = (ROOT/Path(raw)).resolve()
    assert path.is_relative_to(ROOT) and path.is_file()
    return path


def exact_write(path, raw):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    assert path.resolve().is_relative_to(ROOT) and not path.is_symlink()
    if path.exists():
        assert path.is_file() and path.read_bytes() == raw
    else:
        with path.open("xb") as stream:
            assert stream.write(raw) == len(raw)
            stream.flush()
            os.fsync(stream.fileno())


def atomic(path, value):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    assert path.resolve().is_relative_to(HERE) and not path.is_symlink()
    raw = encoded(value)
    tmp = path.with_name(path.name+".next")
    with tmp.open("wb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())
    tmp.replace(path)


def append(path, value):
    raw = encoded(value)
    with Path(path).open("ab", buffering=0) as stream:
        assert stream.write(raw) == len(raw)
        os.fsync(stream.fileno())


class BudgetStop(Exception):
    pass


@contextmanager
def deadline(seconds):
    assert 0 < seconds <= 600
    old = signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL) == (0.0, 0.0)
    def stop(*_):
        raise BudgetStop()
    signal.signal(signal.SIGALRM, stop)
    try:
        signal.setitimer(signal.ITIMER_REAL, seconds)
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL, 0)
        signal.signal(signal.SIGALRM, old)


@contextmanager
def protected():
    old = signal.pthread_sigmask(signal.SIG_BLOCK, {signal.SIGALRM})
    try:
        yield
    finally:
        signal.pthread_sigmask(signal.SIG_SETMASK, old)


def journal(path):
    """Under the writer lease: preserve an incomplete suffix before truncating."""
    path = Path(path)
    if not path.exists():
        return []
    raw = path.read_bytes()
    if raw and not raw.endswith(b"\n"):
        end = raw.rfind(b"\n")+1
        suffix = raw[end:]
        exact_write(path.with_name(path.name+".partial."+digest(suffix)), suffix)
        with path.open("r+b") as stream:
            stream.truncate(end)
            stream.flush()
            os.fsync(stream.fileno())
        raw = raw[:end]
    return [loads(line) for line in raw.splitlines() if line]


def baseline():
    b = read(BASELINE)
    assert b["format"] == "SHARED91-FOUR-BOOK-RECOVERY-BASELINE-V1"
    assert b["candidate_only"] is True and b["complete_source"] is False
    assert b["lost_later_55_of_64_payload_recovered"] is False
    for name, pin in b["fixed_inputs"].items():
        assert meta(input_path(name)) == pin, ("Changed fixed input", name)
    return b


def prepare():
    b = baseline()
    helper = input_path(b["restore_helper"])
    api = runpy.run_path(str(helper), run_name="_shared91_four_restore")
    restored = api["restore_archive"]()
    assert restored["candidate_only"] is True and restored["file_count"] == 72
    for name, item in b["engine"].items():
        raw = input_path(item["path"]).read_bytes()
        assert {"bytes": len(raw), "sha256": digest(raw)} == {
            k: item[k] for k in ("bytes", "sha256")}
        exact_write(HERE/"engine"/name, raw)
    for path in (Path(__file__), HERE/"engine/engine.py"):
        ast.parse(path.read_text(), filename=str(path))
    for name in ("source_report", "source_catalog", "original_table"):
        assert meta(input_path(b[name])) == b[name+"_pin"]
    assert baseline() == b
    print(json.dumps({"phase": "prepared", "candidate_only": True,
                      "complete_source": False, "restored_members": 72}), flush=True)


def modules():
    global s, engine
    b = baseline()  # Authenticate proof/public bytes before importing them.
    sys.path.insert(0, str(PACKAGE))
    from source_proof import source as proof_source
    s = proof_source
    assert s.ROOT == ROOT
    for name, pin in s.code_inputs().items():
        assert b["fixed_inputs"].get(name) == pin, ("Unbound proof code", name)
    spec = importlib.util.spec_from_file_location(
        "_shared91_four_candidate_engine", HERE/"engine/engine.py")
    engine = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = engine
    spec.loader.exec_module(engine)
    for name, item in b["engine"].items():
        assert meta(HERE/"engine"/name) == {k: item[k] for k in ("bytes", "sha256")}
    return b


def loaded_pins(pins):
    missing = []
    for module in tuple(sys.modules.values()):
        path = getattr(module, "__file__", None)
        if not path:
            continue
        path = Path(path).resolve()
        if path.suffix == ".py" and path.is_relative_to(ROOT):
            name = relative(path)
            if pins.get(name) != meta(path):
                missing.append(name)
    assert not missing, ("Unbound loaded Python inputs", sorted(set(missing)))


def flat(cert):
    s.flat(cert)
    return cert


def actual(x, before, q, cert, *, fresh):
    assert len(x) == 8 and len(before) == 7 and not x & before
    assert not s.d.won(x)
    assert type(q) is int and q in s.BOARD-x-before
    holes = s.d.holes(x, before)
    assert len(holes) <= 1 and (not holes or holes == {q})
    flat(cert)
    if fresh:
        s.v.check_cert(set(x), set(before|{q}), cert)


def state_key(x, o):
    return digest(encoded({"x": sorted(x), "before_o7": sorted(o)}))


def structural_root(frame, index, value):
    assert isinstance(value, dict) and set(value) == {"reply", "node"}
    x = frame.decode(index)
    assert not s.d.won(x) and len(x & s.d.H) <= 1
    h, = s.d.holes(x, frame.before)
    assert value["reply"] == h and type(h) is int
    o = frame.before|{h}
    node = value["node"]
    assert isinstance(node, dict) and set(node) == {"x", "o", "book", "unknown"}
    assert node["x"] == sorted(x) and node["o"] == sorted(o)
    legal = s.BOARD-x-o
    assert len(legal) == 111
    book = node["book"]
    assert isinstance(book, dict)
    keys = set()
    for key, entry in book.items():
        assert str(int(key)) == key and int(key) in legal
        keys.add(int(key))
        assert isinstance(entry, list) and len(entry) == 2
        q, child = entry
        xx = x|{int(key)}
        assert not s.d.won(xx)
        assert type(q) is int and q in s.BOARD-xx-o
        holes = s.d.holes(xx, o)
        assert len(holes) <= 1 and (not holes or holes == {q})
        if isinstance(child, dict):
            s.check_node(child, xx, o|{q}, {})
        else:
            flat(child)
    assert node["unknown"] == sorted(legal-keys)
    if not node["unknown"]:
        s.check_node(node, x, o, {})
    return x, o


def all_masks(value):
    if isinstance(value, dict):
        for child in value.get("book", {}).values():
            yield from all_masks(child[1])
    else:
        flat(value)
        yield from value[1]


def selection(a, report):
    ordered = sorted(int(i) for i in report["root_files"])
    assert len(ordered) == len(report["root_files"])
    assert all(str(i) in report["root_files"] for i in ordered)
    selected = sorted(a.indices) if a.indices else ordered[a.start:a.start+a.limit]
    assert selected and len(selected) == len(set(selected)) <= 256
    assert set(selected) <= set(ordered)
    return selected


def load_data(a, b):
    frame = s.d.Frame("main24")
    assert frame.base == {1, 91, 93} and frame.before == {0, 24, 31, 33, 62, 124}
    assert frame.total == 7160245 and frame.required == 7141138
    report_path = input_path(a.source_report or b["source_report"])
    report = s.read(report_path)
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["frame"] == frame.record()
    assert isinstance(report["root_files"], dict)
    selected = selection(a, report)
    pins = dict(b["fixed_inputs"])
    pins.update(s.code_inputs())
    for path in (Path(__file__), BASELINE, HERE/"README.md",
                 HERE/"engine/engine.py", HERE/"engine/native_finder.cpp", report_path):
        pins[relative(path)] = meta(path)
    for path in (Path(__file__), HERE/"engine/engine.py"):
        for parent in path.parents:
            if parent == ROOT:
                break
            initializer = parent/"__init__.py"
            if initializer.is_file():
                pins[relative(initializer)] = meta(initializer)
    roots, initial, tasks, hints, masks = {}, {}, {}, [], set()
    # All declared roots are authenticated; only the requested subset is loaded.
    for key, pin in report["root_files"].items():
        assert key == str(int(key))
        path = report_path.parent/"roots"/(key+".json")
        assert path.resolve().is_relative_to(report_path.parent.resolve())
        assert meta(path) == pin
        pins[relative(path)] = pin
    for index in selected:
        path = report_path.parent/"roots"/(str(index)+".json")
        value = s.read(path)
        x, o = structural_root(frame, index, value)
        roots[index] = value
        initial[index] = deepcopy(value)
        for xp in sorted(s.BOARD-x-o):
            xx = x|{xp}
            if str(xp) in value["node"]["book"]:
                q, child = value["node"]["book"][str(xp)]
                masks.update(all_masks(child))
                if isinstance(child, list):
                    hints.append((xx, o, q, child))
            else:
                key = state_key(xx, o)
                task = tasks.setdefault(key, {"x": xx, "o": o, "bindings": []})
                assert task["x"] == xx and task["o"] == o
                task["bindings"].append([index, xp])
    table_path = input_path(a.original_table or b["original_table"])
    if relative(table_path) == b["original_table"]:
        assert meta(table_path) == b["original_table_pin"]
    table = s.read(table_path)
    assert table["candidate_only"] is True and table["frame"] == frame.record()
    for row in table["supports"]:
        row = s.normalize_row(frame, row)
        masks.update(row[2])
    if relative(table_path) == b["original_table"]:
        assert len(table["supports"]) == b["original_rows"] == 17283
    del table
    pins[relative(table_path)] = meta(table_path)
    baseline_catalog = None
    if relative(report_path) == b["source_report"]:
        assert meta(report_path) == b["source_report_pin"]
        baseline_catalog = input_path(b["source_catalog"])
        assert meta(baseline_catalog) == b["source_catalog_pin"]
        pins[relative(baseline_catalog)] = b["source_catalog_pin"]
        catalog = s.read(baseline_catalog)
        assert catalog["candidate_only"] is True and catalog["complete_source"] is False
        assert len(catalog["entries"]) == 11
        if len(selected) == 64:
            expected = b["expected_default"]
            counts = {
                "parents": len(roots),
                "complete_parents": sum(not v["node"]["unknown"] for v in roots.values()),
                "legal_bindings": sum(len(v["node"]["book"])+len(v["node"]["unknown"]) for v in roots.values()),
                "known_bindings": sum(len(v["node"]["book"]) for v in roots.values()),
                "unknown_bindings": sum(len(v["node"]["unknown"]) for v in roots.values()),
            }
            assert counts == expected
            assert catalog["entries"] == {str(i): v for i, v in roots.items()
                                          if not v["node"]["unknown"]}
    lease = {
        "format": "SHARED91-FOUR-BOOK-REPAIR-INPUTS-V1",
        "candidate_only": True, "complete_source": False,
        "frame": frame.record(), "source_report": relative(report_path),
        "selected_indices": selected, "original_table": relative(table_path),
        "inputs": dict(sorted(pins.items())),
        "baseline_known_leaves_are_untrusted_hints": True,
        "all_new_actual_H8_admissions_public_checked": True,
    }
    loaded_pins(pins)
    return frame, roots, initial, tasks, hints, masks, lease, baseline_catalog


class Hints:
    def __init__(self):
        self.rows = defaultdict(dict)
        self.frequency = defaultdict(Counter)
        self.geometry = {}

    def add(self, o, q, cert):
        flat(cert)
        assert q in s.BOARD-o
        key = (q, cert[0], tuple(cert[1]))
        bucket = self.rows[tuple(sorted(o))]
        if key not in bucket:
            bucket[key] = [q, [cert[0], list(cert[1])]]
            self.frequency[tuple(sorted(o))][q] += 1

    def proposals(self, x, o):
        bucket = self.rows[tuple(sorted(o))]
        freq = self.frequency[tuple(sorted(o))]
        forced = s.d.holes(x, o)
        if len(forced) > 1:
            return
        for key in sorted(bucket, key=lambda k: (-freq[k[0]], k)):
            q, cert = bucket[key]
            if q in x or (forced and forced != {q}):
                continue
            gkey = (tuple(sorted(o)), key)
            if gkey not in self.geometry:
                oo = o|{q}
                mapped = s.v.ORIENTED[cert[0]]
                local = frozenset(p for p in s.BOARD
                                  if cert[1][mapped[p] % 5] >> (mapped[p]//5) & 1)
                cross = tuple(line for line in s.v.LINES if oo.isdisjoint(line)
                              and len({mapped[p] % 5 for p in line}) > 1)
                self.geometry[gkey] = (local, cross)
            local, cross = self.geometry[gkey]
            oo = o|{q}
            if local & (x|oo):
                continue
            # Geometry-only proposal filtering. No local minimax is inferred.
            if not s.v.covers_twice(cross, s.BOARD-x-oo-local):
                continue
            yield q, cert


def reply_choices(x, o, hint_book, preferred):
    forced = s.d.holes(x, o)
    if forced:
        return sorted(forced) if len(forced) == 1 else []
    choices = set(s.BOARD-x-o)
    tails = [line-x for line in s.d.LINES if not line & o and len(line & x) == 3]
    for i, tail in enumerate(tails):
        for other in tails[:i]:
            if tail != other and tail & other:
                choices &= tail|other
    frequency = hint_book.frequency[tuple(sorted(o))]
    order = list(dict.fromkeys([*preferred, *[q for q, _ in frequency.most_common()]]))
    rank = {q: i for i, q in enumerate(order)}
    return sorted(choices, key=lambda q: (rank.get(q, len(rank)),
        -sum((len(line & x)+1)**3 for line in s.d.LINES if not line & o and q in line), q))


def valid_output(path):
    path = Path(path).resolve()
    assert path.is_relative_to(HERE/"runs") and path != HERE/"runs"
    path.mkdir(parents=True, exist_ok=True)
    return path


def preflight(a):
    b = modules()
    engine.build()
    old = s.runtime.state()
    with s.runtime.bounded_runtime():
        data = load_data(a, b)
        frame, roots, initial, tasks, hints, masks, lease, catalog = data
        checked = 0
        # Fresh actual samples are an acceptance smoke, not baseline certification.
        chosen = {}
        for x, o, q, cert in hints:
            chosen.setdefault(tuple(sorted(o)), (x, o, q, cert))
        for x, o, q, cert in list(chosen.values())[:8]:
            actual(x, o, q, cert, fresh=True)
            checked += 1
        assert checked
        diagnostics = s.runtime.collect_and_check()
        loaded_pins(lease["inputs"])
    assert s.runtime.state() == old
    assert baseline() == b
    assert all(meta(ROOT/n) == p for n, p in lease["inputs"].items())
    report = {
        "format": "SHARED91-FOUR-BOOK-PREFLIGHT-V1",
        "candidate_only": True, "complete_source": False,
        "inputs": lease, "parents": len(roots),
        "known_bindings": sum(len(v["node"]["book"]) for v in roots.values()),
        "unknown_bindings": sum(len(v["node"]["unknown"]) for v in roots.values()),
        "distinct_unknown_actual_boards": len(tasks),
        "baseline_complete_parents": sum(not v["node"]["unknown"] for v in roots.values()),
        "flat_hint_occurrences": len(hints), "mask_count": len(masks),
        "fresh_actual_smoke_checks": checked, "runtime_restored": True,
        "loaded_repository_python_inputs_bound": True, "resources": diagnostics,
        "native_compilation_passed": True, "saved_selectors_read": False,
        "all_baseline_local_games_replayed": False,
    }
    exact_write(a.report, encoded(report))
    print(json.dumps({"phase": "preflight", **{k: report[k] for k in
          ("parents", "known_bindings", "unknown_bindings", "distinct_unknown_actual_boards",
           "fresh_actual_smoke_checks", "candidate_only", "complete_source")}}), flush=True)


def run(a):
    b = modules()
    pre = read(a.preflight)
    assert pre["format"] == "SHARED91-FOUR-BOOK-PREFLIGHT-V1"
    assert pre["candidate_only"] is True and pre["complete_source"] is False
    assert pre["runtime_restored"] is True and pre["native_compilation_passed"] is True
    engine.build()
    frame, roots, initial, tasks, raw_hints, masks, lease, catalog = load_data(a, b)
    assert pre["inputs"] == lease
    pins = {**lease["inputs"], relative(a.preflight): meta(a.preflight)}
    identity = {**lease, "preflight": {"path": relative(a.preflight), **meta(a.preflight)}}
    input_hash = digest(encoded(identity))
    output = valid_output(a.output)
    exact_write(output/"inputs.json", encoded(identity))
    if catalog is not None:
        exact_write(output/"preserved_baseline_catalog.json", catalog.read_bytes())
    positive_path, attempt_path = output/"positive.jsonl", output/"attempts.jsonl"
    counters = Counter()
    attempts = Counter()
    history = journal(attempt_path)
    for item in history:
        assert item["inputs_sha256"] == input_hash and item["candidate_only"] is True
        key = item["actual_key"]
        assert key in tasks and item["x"] == sorted(tasks[key]["x"])
        assert item["before_o7"] == sorted(tasks[key]["o"])
        assert item["result"] in ("UNKNOWN", "POSITIVE")
        attempts[key] += 1
    del history
    saved = journal(positive_path)
    remaining = set(tasks)
    hint_book = Hints()
    for x, o, q, cert in raw_hints:
        actual(x, o, q, cert, fresh=False)
        hint_book.add(o, q, cert)
    raw_hints.clear()
    elapsed_start = time.monotonic()
    old = s.runtime.state()
    stopped = False
    failure = None

    def install(key, q, cert):
        task = tasks[key]
        for index, xp in task["bindings"]:
            node = roots[index]["node"]
            if str(xp) not in node["book"]:
                node["book"][str(xp)] = [q, deepcopy(cert)]
                node["unknown"].remove(xp)
        remaining.discard(key)
        hint_book.add(task["o"], q, cert)
        masks.update(cert[1])

    def admit(key, q, cert, origin):
        if key not in remaining:
            return False
        task = tasks[key]
        try:
            actual(task["x"], task["o"], q, cert, fresh=True)
        except AssertionError:
            counters["rejected_proposals"] += 1
            return False
        item = {"format": "SHARED91-ACTUAL-H8-CANDIDATE-V1",
                "inputs_sha256": input_hash, "actual_key": key,
                "x": sorted(task["x"]), "before_o7": sorted(task["o"]),
                "reply": q, "certificate": cert, "origin": origin,
                "public_checked": True, "candidate_only": True,
                "complete_source": False, "bindings": task["bindings"]}
        with protected():
            append(positive_path, item)
            install(key, q, cert)
            counters["new_actual_boards"] += 1
            counters["new_bindings"] += len(task["bindings"])
        return True

    def snapshot():
        folder = output/"snapshots"
        folder.mkdir(exist_ok=True)
        number = 1
        while (folder/f"pass{number:03d}").exists():
            number += 1
        folder = folder/f"pass{number:03d}"
        folder.mkdir()
        (folder/"roots").mkdir()
        complete, unknown, root_pins = [], {}, {}
        for index, value in sorted(roots.items()):
            structural_root(frame, index, value)
            if not initial[index]["node"]["unknown"]:
                assert value == initial[index], "Changed a complete baseline candidate"
            if value["node"]["unknown"]:
                unknown[str(index)] = list(value["node"]["unknown"])
            else:
                complete.append(index)
            path = folder/"roots"/(str(index)+".json")
            exact_write(path, encoded(value))
            root_pins[str(index)] = meta(path)
        candidate = {"candidate_only": True, "complete_source": False,
                     "entries": {str(i): roots[i] for i in complete}}
        exact_write(folder/"catalog.json", encoded(candidate))
        missing = [{"actual_key": key, "x": sorted(tasks[key]["x"]),
                    "before_o7": sorted(tasks[key]["o"]),
                    "bindings": tasks[key]["bindings"], "result": "UNKNOWN"}
                   for key in sorted(remaining)]
        exact_write(folder/"missing.json", encoded(missing))
        report = {"format": "SHARED91-FOUR-BOOK-REPAIR-CANDIDATES-V1",
                  "candidate_only": True, "complete_source": False,
                  "frame": frame.record(), "selected_indices": sorted(roots),
                  "complete_indices": complete, "unknown": unknown,
                  "root_files": root_pins, "input_pins": pins,
                  "inputs_sha256": input_hash, "statistics": dict(counters),
                  "unknown_children": sum(map(len, unknown.values())),
                  "distinct_unknown_actual_boards": len(remaining),
                  "baseline_local_games_replayed": False,
                  "new_and_resumed_actual_boards_public_checked": True,
                  "whole_main24_cold_gate_required": True,
                  "budget_stopped": stopped, "failure": failure,
                  "seconds": time.monotonic()-elapsed_start,
                  "parameters": {"seed": a.seed, "seconds": a.seconds,
                      "queries": a.queries, "per_query": a.per_query, "growth": a.growth,
                      "options": a.options, "local_calls": a.local_calls,
                      "nodes": a.nodes, "axes": a.axes, "preferred": a.preferred},
                  "catalog": meta(folder/"catalog.json"),
                  "missing": meta(folder/"missing.json")}
        exact_write(folder/"report.json", encoded(report))
        atomic(output/"latest.json", {"snapshot": relative(folder),
                                     "report": meta(folder/"report.json")})
        print(json.dumps({"phase": "snapshot", "path": relative(folder),
                          "complete_parents": len(complete), "parents": len(roots),
                          "unknown_children": report["unknown_children"],
                          "distinct_unknown_actual_boards": len(remaining),
                          "statistics": dict(counters), "candidate_only": True,
                          "complete_source": False}), flush=True)

    try:
        with s.runtime.bounded_runtime():
            with deadline(a.reconstruct_seconds):
                for item in saved:
                    assert item["format"] == "SHARED91-ACTUAL-H8-CANDIDATE-V1"
                    assert item["inputs_sha256"] == input_hash
                    assert item["candidate_only"] is True and item["complete_source"] is False
                    assert item["public_checked"] is True
                    key = item["actual_key"]
                    assert key in tasks and item["bindings"] == tasks[key]["bindings"]
                    task = tasks[key]
                    assert item["x"] == sorted(task["x"])
                    assert item["before_o7"] == sorted(task["o"])
                    actual(task["x"], task["o"], item["reply"], item["certificate"], fresh=True)
                    install(key, item["reply"], item["certificate"])
                    counters["fresh_resume_checks"] += 1
            saved.clear()
            gc.collect()
            snapshot()
            with engine.Finder(sorted(masks), seed=a.seed,
                               local_calls=a.local_calls, options=a.options) as finder:
                with deadline(a.seconds):
                    agenda = sorted(remaining, key=lambda key: (
                        attempts[key], -len(tasks[key]["bindings"]),
                        int(key[:16], 16) ^ a.seed))
                    for key in agenda:
                        if key not in remaining:
                            continue
                        task = tasks[key]
                        for q, cert in hint_book.proposals(task["x"], task["o"]):
                            counters["matching_hint_proposals"] += 1
                            if admit(key, q, cert, {"kind": "same_O7_geometry_hint"}):
                                counters["hint_positives"] += 1
                                break
                        if key not in remaining:
                            continue
                        if counters["native_queries"] >= a.queries:
                            continue
                        choices = reply_choices(task["x"], task["o"], hint_book, a.preferred)
                        if not choices:
                            counters["no_safe_reply_proposal"] += 1
                            continue
                        q = choices[attempts[key] % len(choices)]
                        cert = finder.fixed(task["x"], task["o"]|{q},
                            seconds=a.per_query, growth=a.growth, nodes=a.nodes,
                            axes=tuple(a.axes), check=False)
                        event = {"inputs_sha256": input_hash, "actual_key": key,
                                 "x": sorted(task["x"]), "before_o7": sorted(task["o"]),
                                 "reply": q, "axes": a.axes, "growth": a.growth,
                                 "result": "UNKNOWN", "candidate_only": True,
                                 "statistics": dict(finder.statistics)}
                        if cert is not None:
                            assert admit(key, q, cert, {"kind": "native"}), "Invalid native positive"
                            event["result"] = "POSITIVE"
                            counters["native_positives"] += 1
                        with protected():
                            append(attempt_path, event)
                            attempts[key] += 1
                            counters["native_queries"] += 1
                        if counters["native_queries"] % 16 == 0:
                            s.runtime.collect_and_check()
                        if counters["native_queries"] % 64 == 0:
                            with protected():
                                snapshot()
            loaded_pins(pins)
            s.runtime.collect_and_check()
    except BudgetStop:
        stopped = True
    except BaseException as exc:
        failure = type(exc).__name__+": "+str(exc)[:1000]
        raise
    finally:
        assert s.runtime.state() == old
        assert baseline() == b
        assert all(meta(ROOT/n) == pin for n, pin in pins.items())
        snapshot()


def export(a):
    """Lossless candidate trees and journals, even after a failed bounded pass."""
    output = valid_output(a.output)
    destination = Path(a.destination).resolve()
    assert destination.is_relative_to(HERE/"exports") and destination != HERE/"exports"
    assert not destination.exists()
    destination.mkdir(parents=True)
    files = {}
    for path in sorted(output.rglob("*")):
        if path.is_file() and not path.is_symlink() and path.name != "writer.lock":
            assert path.resolve().is_relative_to(output)
            assert path.stat().st_size <= 64 << 20
            files[relative(path)] = path
    for path in (Path(__file__), BASELINE, HERE/"README.md",
                 HERE/"engine/engine.py", HERE/"engine/native_finder.cpp"):
        if path.is_file():
            files[relative(path)] = path
    assert files and sum(p.stat().st_size for p in files.values()) <= 192 << 20
    bundle = {"format": "SHARED91-FOUR-BOOK-RECOVERY-EXPORT-V1",
              "candidate_only": True, "complete_source": False,
              "lost_later_55_of_64_payload_recovered": False,
              "all_finite_payloads_and_unknowns_preserved": True,
              "output": relative(output), "files": {}}
    tar_buffer = io.BytesIO()
    with tarfile.open(fileobj=tar_buffer, mode="w", format=tarfile.PAX_FORMAT) as tar:
        for name, path in sorted(files.items()):
            raw = path.read_bytes()
            pin = {"bytes": len(raw), "sha256": digest(raw)}
            bundle["files"][name] = {**pin, "encoding": "base64",
                                     "content": base64.b64encode(raw).decode()}
            info = tarfile.TarInfo(name)
            info.size, info.mtime, info.mode = len(raw), 0, 0o644
            tar.addfile(info, io.BytesIO(raw))
    archive = gzip.compress(tar_buffer.getvalue(), compresslevel=9, mtime=0)
    exact_write(destination/"candidates.tar.gz", archive)
    raw = encoded(bundle)
    packed = gzip.compress(raw, compresslevel=9, mtime=0)
    exact_write(destination/"bundle.json.gz", packed)
    manifest = {"format": "SHARED91-FOUR-BOOK-RECOVERY-EXPORT-MANIFEST-V1",
                "candidate_only": True, "complete_source": False,
                "files": {n: {k: v[k] for k in ("bytes", "sha256")}
                          for n, v in bundle["files"].items()},
                "archive": meta(destination/"candidates.tar.gz"),
                "bundle_gzip": meta(destination/"bundle.json.gz"),
                "bundle_json": {"bytes": len(raw), "sha256": digest(raw)}}
    exact_write(destination/"manifest.json", encoded(manifest))
    print("SHARED91_FOUR_BOOK_BUNDLE_BEGIN "+json.dumps({
          "gzip": manifest["bundle_gzip"], "json": manifest["bundle_json"],
          "file_count": len(files), "candidate_only": True, "complete_source": False},
          sort_keys=True), flush=True)
    text = base64.b64encode(packed).decode()
    for start in range(0, len(text), 4096):
        print(text[start:start+4096], flush=True)
    print("SHARED91_FOUR_BOOK_BUNDLE_END", flush=True)


def main():
    parser = argparse.ArgumentParser()
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("prepare")
    for command in ("preflight", "run"):
        p = sub.add_parser(command)
        p.add_argument("--source-report", type=Path)
        p.add_argument("--original-table", type=Path)
        p.add_argument("--indices", type=int, nargs="*")
        p.add_argument("--start", type=int, default=0)
        p.add_argument("--limit", type=int, default=64)
        if command == "preflight":
            p.add_argument("--report", type=Path, required=True)
        else:
            p.add_argument("--preflight", type=Path, required=True)
            p.add_argument("--output", type=Path, required=True)
            p.add_argument("--seconds", type=float, default=170)
            p.add_argument("--reconstruct-seconds", type=float, default=600)
            p.add_argument("--queries", type=int, default=512)
            p.add_argument("--per-query", type=float, default=1)
            p.add_argument("--growth", type=int, default=0)
            p.add_argument("--options", type=int, default=256)
            p.add_argument("--local-calls", type=int, default=500000)
            p.add_argument("--nodes", type=int, default=200000)
            p.add_argument("--seed", type=int, default=9164)
            p.add_argument("--axes", type=int, nargs="+", default=[0, 1, 2])
            p.add_argument("--preferred", type=int, nargs="*", default=[])
    p = sub.add_parser("export")
    p.add_argument("--output", type=Path, required=True)
    p.add_argument("--destination", type=Path, required=True)
    a = parser.parse_args()
    if a.command in ("preflight", "run"):
        assert a.start >= 0 and 1 <= a.limit <= 256
        assert not a.indices or len(a.indices) == len(set(a.indices)) <= 256
    if a.command == "prepare":
        prepare()
    elif a.command == "preflight":
        a.report = a.report.resolve()
        assert a.report.is_relative_to(HERE) and not a.report.exists()
        preflight(a)
    elif a.command == "run":
        assert 0 < a.seconds <= 170 and 0 < a.reconstruct_seconds <= 600
        assert 0 <= a.queries <= 1024 and 0 < a.per_query <= 12
        assert 0 <= a.growth <= 128 and 1 <= a.options <= 2048
        assert 0 < a.local_calls <= 1000000 and 0 < a.nodes <= 1000000
        assert a.axes and set(a.axes) <= {0, 1, 2}
        assert len(a.axes) == len(set(a.axes))
        assert len(a.preferred) == len(set(a.preferred)) and set(a.preferred) <= set(range(125))
        a.preflight = a.preflight.resolve()
        a.output = valid_output(a.output)
        with (a.output/"writer.lock").open("a") as lock:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            run(a)
    else:
        a.output = valid_output(a.output)
        with (a.output/"writer.lock").open("a") as lock:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            export(a)


if __name__ == "__main__":
    main()
