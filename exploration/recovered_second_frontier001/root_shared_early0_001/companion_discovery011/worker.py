"""Bounded forced-H8 continuation with compact progress output."""
if not __debug__:
    raise RuntimeError("Assertions required")

import argparse
import base64
from math import gcd
from collections import Counter
from contextlib import ExitStack, contextmanager
import gc
import hashlib
import importlib.util
import json
import os
import signal
from pathlib import Path
import sys
import time

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
GENERIC = ROOT/"exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive"
CAPACITY = HERE/"seeds/reply_hints.json"
SEEDS = HERE/"seeds/candidates.json"
MASK_HINTS = HERE/"seeds/global_mask_hints.json"
PRESERVED_PATH = HERE/"seeds/finite_candidates.json"


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False)+"\n").encode()


def meta(path):
    path = Path(path)
    h = hashlib.sha256()
    with path.open("rb") as stream:
        for part in iter(lambda: stream.read(1 << 20), b""):
            h.update(part)
    return {"bytes": path.stat().st_size, "sha256": h.hexdigest()}


def read(path, cap=4 << 20):
    path = Path(path)
    assert path.stat().st_size <= cap
    def pairs(items):
        result = {}
        for key, value in items:
            assert key not in result
            result[key] = value
        return result
    def bad(value):
        raise ValueError(value)
    return json.loads(path.read_text(), object_pairs_hook=pairs, parse_constant=bad)


PINS = read(HERE/"pins.json")
assert PINS["format"] == "COMPANION-DISCOVERY-INPUTS-V1"
assert PINS["candidate_only"] is True and PINS["complete_source"] is False


def check_inputs():
    for name, pin in PINS["files"].items():
        assert not name.startswith("/") and ".." not in Path(name).parts
        path = ROOT/name
        assert path.is_file() and not path.is_symlink()
        assert meta(path) == {k: pin[k] for k in ("bytes", "sha256")}, name


check_inputs()
sys.path[:0] = [str(GENERIC/"candidate"), str(GENERIC)]
import common as r
from marking import Coverage, native_inputs, build as coverage_build

d = r.d
spec = importlib.util.spec_from_file_location("companion_discovery_engine", GENERIC/"candidate/engine/engine.py")
engine = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = engine
spec.loader.exec_module(engine)


def emit(path, value, immutable=False):
    caps = {"inputs.json": 2 << 10, "state.json": 2 << 10, "report.json": 4 << 10,
            "candidates.json": 16 << 10, "partial_child.json": 16 << 10,
            "build.json": 8 << 10, "finite_candidates.json": 1 << 20}
    assert path.name in caps and len(r.encoded(value)) <= caps[path.name]
    r.atomic(path, value, immutable=immutable)


def check_loaded():
    for module in tuple(sys.modules.values()):
        raw = getattr(module, "__file__", None)
        if not raw:
            continue
        path = Path(raw).resolve()
        if path.is_relative_to(ROOT) and path.suffix == ".py":
            assert str(path.relative_to(ROOT)) in PINS["files"], str(path)


check_loaded()
for name, pin in {**r.inputs(), **native_inputs()}.items():
    assert pin == {k: PINS["files"][name][k] for k in ("bytes", "sha256")}


BASE = frozenset((0, 1, 60, 120))
BEFORE = frozenset((4, 30, 31, 33, 62, 91))
BROAD = d.Frame("alternate30_h7", BASE, BEFORE)
assert BROAD.degree == 3 and BROAD.total == 246905
RAW = 111
MAX_SUPPORTS = 111
STEP = 17
assert gcd(STEP, RAW) == 1
seed_data = read(SEEDS)
assert seed_data["format"] == "ALTERNATE30-FORCED52-H8-CANDIDATES-V1"
assert seed_data["candidate_only"] is True and seed_data["complete_source"] is False
assert seed_data["total_frames"] == 52 and seed_data["total_targets"] == 5772
KNOWN_COMPLETE = (494, 897, 55798, 108053, 127881, 203837)
SEED_COMPLETE = (317, 494, 897, 902, 51129, 55798, 108053, 127881, 127903, 203837)
assert seed_data["finite_entries"] == [] and seed_data["complete_roots"] == list(SEED_COMPLETE)
assert set(KNOWN_COMPLETE) <= set(SEED_COMPLETE)
entries = seed_data["entries"]
assert len(entries) == 52
assert [e["H7_index"] for e in entries] == sorted({e["H7_index"] for e in entries})
FRAMES, ENTRIES, COUNTS, SELECTION = {}, {}, {}, {}
for entry in entries:
    index, q = entry["H7_index"], entry["forced_O7"]
    assert type(index) is int and 0 <= index < 246905 and type(q) is int
    name = "forced_"+str(index)
    raw = entry["frame"]
    f = d.Frame("alternate30_forced_h8_"+str(index), frozenset(raw["base_x"]), frozenset(raw["before_o"]))
    assert raw == f.spec() and f.nx == 8 and f.degree == 1 and f.total == RAW
    assert len(f.base) == len(f.before) == 7 and len(f.variables) == RAW
    assert BASE <= f.base and f.before == BEFORE | {q} and q not in f.base | BEFORE
    assert BROAD.index(f.base) == index
    assert not r.v.won(f.base) and not r.v.won(f.before)
    assert set(d.status(f.base, BEFORE)["holes"]) == {q}
    assert all(d.status(f.decode(i), f.before)["kind"] == 0 for i in range(RAW))
    assert len(entry["supports"]) <= 39
    FRAMES[name], ENTRIES[name] = f, entry
    COUNTS[name], SELECTION[name] = RAW, {"mode": "all"}
assert sum(len(e["supports"]) for e in entries) == 1450
NAMES = tuple(FRAMES)
SHARDS = {f"shard{i}": NAMES[i*13:(i+1)*13] for i in range(4)}
assert all(len(names) == 13 for names in SHARDS.values())

def targeted(name, index):
    assert name in FRAMES and type(index) is int and 0 <= index < RAW
    return True

MASK_DATA = read(MASK_HINTS, 16 << 10)
assert MASK_DATA["format"] == "FORCED-H8-GLOBAL-LOCAL-MASK-HINTS-V1"
assert MASK_DATA["candidate_only"] is True and MASK_DATA["complete_source"] is False
GLOBAL_MASKS = tuple(MASK_DATA["masks"])
assert len(GLOBAL_MASKS) == MASK_DATA["mask_count"] == 544
assert list(GLOBAL_MASKS) == sorted(set(GLOBAL_MASKS))
assert all(type(h) is int and 0 <= h < 1 << 25 for h in GLOBAL_MASKS)

PRESERVED = read(PRESERVED_PATH, 64 << 10)
PRESERVED_RAW = PRESERVED_PATH.read_bytes()
assert len(PRESERVED_RAW) <= 64 << 10
assert PRESERVED["format"] == "ALTERNATE30-FORCED-FINITE-CANDIDATES-V1"
assert PRESERVED["candidate_only"] is True and PRESERVED["complete_source"] is False
assert PRESERVED["frame"] == BROAD.spec()
assert [item["index"] for item in PRESERVED["entries"]] == list(KNOWN_COMPLETE)
assert PRESERVED["target_indices"] == [e["H7_index"] for e in entries]
assert PRESERVED["unknown"] == [e["H7_index"] for e in entries if e["H7_index"] not in KNOWN_COMPLETE]
for item in PRESERVED["entries"]:
    f = FRAMES["forced_"+str(item["index"])]
    assert item["reply"] == ENTRIES["forced_"+str(item["index"])]["forced_O7"]
    node = item["node"]
    assert node["x"] == sorted(f.base) and node["o"] == sorted(f.before) and node["unknown"] == []
    assert set(node["book"]) == {str(p) for p in f.variables}
    for raw_p, pair in node["book"].items():
        assert isinstance(pair, list) and len(pair) == 2
        q, cert = pair
        assert type(q) is int and q not in f.base | f.before | {int(raw_p)}
        assert isinstance(cert, list) and len(cert) == 2
        r.normalize([sorted(f.before | {q}), *cert], f)


def preserve_candidates(output):
    path = output/"preserved_finite_candidates.json"
    with path.open("xb") as stream:
        assert stream.write(PRESERVED_RAW) == len(PRESERVED_RAW)
        stream.flush()
        os.fsync(stream.fileno())
    assert meta(path) == meta(PRESERVED_PATH)


HINTS = read(CAPACITY)
assert HINTS["format"] == "ALTERNATE30-FORCED52-H8-CAPACITY-HINTS-V1"
assert HINTS["candidate_only"] is True and HINTS["complete_source"] is False
assert len(HINTS["O7_replies"]) == 44
RANKING, AXES, AXIS_COST = {}, {}, {}
for name, f in FRAMES.items():
    scope = HINTS["O7_replies"][str(ENTRIES[name]["forced_O7"])]
    assert scope["before_o7"] == sorted(f.before)
    assert scope["available_free_cells"] == 109 and scope["global_replies"] == 118
    ranking, excluded = scope["ranking"], scope["excluded"]
    all_rows = ranking+excluded
    assert {row["reply"] for row in all_rows} == d.BOARD-f.before
    assert len(all_rows) == 118
    assert all(type(row["reply"]) is int and len(row["totals"]) == 3
               and all(type(n) is int and n >= 0 for n in row["totals"]) for row in all_rows)
    assert all(row["axes"] == [a for a in range(3) if row["totals"][a] <= 109]
               and row["axes"] and row["minimum"] == min(row["totals"]) for row in ranking)
    assert all(min(row["totals"]) > 109 for row in excluded)
    RANKING[name] = ranking
    AXES[name] = {row["reply"]: row["axes"] for row in ranking}
    AXIS_COST[name] = {row["reply"]: row["totals"] for row in ranking}


def journals(path):
    if not path.exists():
        return []
    caps = {"positive.jsonl": 128 << 10, "attempts.jsonl": 256 << 10,
            "public_check_unknown.jsonl": 32 << 10}
    assert path.name in caps and path.stat().st_size <= caps[path.name]
    raw = path.read_bytes()
    if raw and not raw.endswith(b"\n"):
        end = raw.rfind(b"\n")+1
        with path.open("r+b") as stream:
            stream.truncate(end)
            stream.flush()
            os.fsync(stream.fileno())
        raw = raw[:end]
    return [json.loads(line, object_pairs_hook=r.v.unique_object) for line in raw.splitlines() if line]


def append_limited(path, event):
    caps = {"positive.jsonl": (128 << 10, 1024),
            "attempts.jsonl": (256 << 10, 2048),
            "public_check_unknown.jsonl": (32 << 10, 1024)}
    cap, row_cap = caps[path.name]
    size = len(r.encoded(event))
    assert size <= row_cap
    if (path.stat().st_size if path.exists() else 0)+size > cap:
        raise r.BudgetStop()
    r.append(path, event)


def proposals(name, originals):
    # Lifted rows are proposals only. Normalize and admit each on the actual frame.
    f = FRAMES[name]
    rows = {}
    for original in originals:
        row = r.normalize(original, f)
        rows.setdefault(r.encoded(row), row)
    assert len(rows) <= 39
    return sorted(rows.values(), key=lambda row: (sum(h.bit_count() for h in row[2]), row))

def replies(name, x, rotation=0):
    f = FRAMES[name]
    status = d.status(x, f.before)
    assert status["kind"] != 1
    allowed = AXES[name]
    if status["holes"]:
        return [q for q in status["holes"] if q in allowed] if len(status["holes"]) == 1 else []
    preferred = [row["reply"] for row in RANKING[name]
                 if row["reply"] in allowed and row["reply"] not in x | f.before]
    if not preferred:
        return []
    rotation %= len(preferred)
    return preferred[rotation:]+preferred[:rotation]


class PublicCheckUnknown(Exception):
    """A stopped exact check has no truth value."""


@contextmanager
def public_check_budget(seconds=3.0):
    # Read the time before the remaining outer timer. This is conservative:
    # restoration can shorten the outer deadline by this tiny read interval,
    # but can never restart or extend its 10-second allowance.
    started = time.monotonic()
    remaining, interval = signal.getitimer(signal.ITIMER_REAL)
    old_handler = signal.getsignal(signal.SIGALRM)
    assert remaining > 0 and interval == 0
    deadline = started+remaining
    outer_expires_first = remaining <= seconds

    def expired(*_):
        if outer_expires_first or time.monotonic() >= deadline:
            raise r.BudgetStop()
        raise PublicCheckUnknown()

    signal.signal(signal.SIGALRM, expired)
    signal.setitimer(signal.ITIMER_REAL, max(0.000001, min(seconds, deadline-time.monotonic())))
    try:
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL, 0)
        signal.signal(signal.SIGALRM, old_handler)
        # A spent outer deadline escapes once, without a second pending alarm.
        left = deadline-time.monotonic()
        if left <= 0:
            raise r.BudgetStop()
        signal.setitimer(signal.ITIMER_REAL, left)



def frame_main(a, name):
    f = FRAMES[name]
    entry = ENTRIES[name]
    imports = proposals(name, entry["supports"])
    all_masks = set(GLOBAL_MASKS)
    all_masks.update(h for row in imports for h in row[2])
    folder = a.output/name
    folder.mkdir(exist_ok=True)
    identity = {"candidate_only": True, "complete_source": False, "frame": f.spec(),
                "fixed_reply": None, "inputs": meta(HERE/"pins.json"),
                "target_selection": SELECTION[name], "target_count": COUNTS[name],
                "seed_file": meta(SEEDS), "H7_index": entry["H7_index"],
                "forced_O7": entry["forced_O7"], "import_pool_sha256": r.digest(r.encoded(imports))}
    lease = folder/"inputs.json"
    if lease.exists():
        assert read(lease) == identity
    else:
        emit(lease, identity, immutable=True)
    saved = journals(folder/"positive.jsonl")
    history = journals(folder/"attempts.jsonl")
    frame_hash = r.digest(r.encoded(f.spec()))
    attempts, tried = Counter(), {}
    for event in history:
        assert event["frame_sha256"] == frame_hash and targeted(name, event["index"])
        assert event["x"] == sorted(f.decode(event["index"]))
        assert event["result"] in ("UNKNOWN", "POSITIVE", "NO_LEGAL_SINGLE_BLOCK")
        attempts[event["index"]] += 1
        if type(event["reply"]) is int:
            tried.setdefault(event["index"], set()).add(event["reply"])
    assert len(history) <= 128
    old = []
    for event in saved:
        assert event["candidate_only"] is True and event["public_checked"] is True
        assert event["frame_sha256"] == frame_hash
        assert event["witness_x"] == sorted(f.decode(event["witness"]))
        old.append(r.normalize(event["row"], f))
    assert len(old) <= MAX_SUPPORTS
    cursor = 0
    if (folder/"state.json").exists():
        state = read(folder/"state.json")
        assert state["identity"] == identity
        cursor = state["import_cursor"]
        assert type(cursor) is int and 0 <= cursor <= len(imports)
    frames = {name: {"f": f, "folder": folder, "imports": imports, "identity": identity,
                    "frame_hash": frame_hash, "attempts": attempts, "tried": tried, "old": old,
                    "cursor": cursor, "supports": [], "seen": set(), "rejected": 0,
                    "journal_replayed": False, "public_check_unknowns": 0,
                    "last_admission_unknown": False, "covered_domain": 0}}
    t = frames[name]
    started = time.monotonic()
    queries = positive_queries = 0
    stopped = False
    limit_queries, seconds_per_query = 64, 1.5
    old_runtime = r.runtime.state()

    def targets_done():
        return "cover" in t and t["covered_domain"] == RAW

    def snapshot(frame_name):
        assert frame_name == name
        if "cover" not in t:
            return
        cover = t["cover"]
        values, covered = cover.copy()
        assert covered == t["covered_domain"]
        unknown = bytearray((RAW+7)//8)
        missing = 0
        sample = []
        indices = range(RAW)
        for index in indices:
            if not targeted(name, index):
                continue
            assert cover.flags[index] != 1
            if not values[index]:
                unknown[index >> 3] |= 1 << (index & 7)
                missing += 1
                if len(sample) < 32:
                    sample.append(index)
        assert sum(v.bit_count() for v in unknown) == missing
        raw = bytes(unknown)
        unknown_pin = {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}
        bitset = {"encoding": "LSB0-COLEX-UNKNOWN-BITSET-V1", "universe": RAW,
                  **unknown_pin, "set_bits": missing, "base64": base64.b64encode(raw).decode("ascii")}
        table = {"format": "COMPANION-PURE-COMPACT-CANDIDATES-V1", "candidate_only": True,
                 "complete_source": False, "frame": f.spec(), "fixed_reply": None,
                 "supports": t["supports"], "target_count": COUNTS[name],
                 "target_selection": SELECTION[name], "seed_file": meta(SEEDS),
                 "H7_index": entry["H7_index"], "forced_O7": entry["forced_O7"],
                 "domain_coverage": {"raw": RAW, "required": RAW-cover.flags.count(1), "covered": covered},
                 "candidate_covered_targets": COUNTS[name]-missing,
                 "unknown_bitset": bitset, "inputs": meta(HERE/"pins.json"),
                 "saved_selectors_used": False, "proposal_selector": list(values),
                 "finite_books_materialized": missing == 0}
        report = {"candidate_only": True, "complete_source": False, "pass": a.pass_number,
                  "frame": name, "target_count": COUNTS[name],
                  "candidate_covered_targets": COUNTS[name]-missing,
                  "all_targets_have_candidates": missing == 0, "unknown": missing,
                  "unknown_sample": sample, "unknown_bitset": unknown_pin,
                  "target_selection_sha256": r.digest(r.encoded(SELECTION[name])),
                  "journal_replayed": t["journal_replayed"], "raw": RAW,
                  "excluded_actual_x_wins": cover.flags.count(1),
                  "retained_originals": len(t["supports"]), "queries_this_pass": queries,
                  "positive_queries_this_pass": positive_queries,
                  "rejected_actual_proposals": t["rejected"],
                  "public_check_unknowns": t["public_check_unknowns"],
                  "import_slice_seconds": 3, "frame_deadline_seconds": 10,
                  "public_check_cap_seconds": 3, "global_local_mask_count": len(GLOBAL_MASKS),
                  "query_cap_per_frame_pass": 64, "attempt_history_cap": 128,
                  "import_cursor": t["cursor"], "import_rows": len(t["imports"]),
                  "support_cap": MAX_SUPPORTS, "budget_stopped": stopped,
                  "seconds": time.monotonic()-started, "statistics": dict(cover.statistics),
                  "finite_books_materialized": missing == 0}
        book, unknown_cells = {}, []
        for index, token in enumerate(values):
            xp, = f.decode(index)-f.base
            if not token:
                unknown_cells.append(xp)
                continue
            assert 1 <= token <= len(t["supports"])
            row = t["supports"][token-1]
            q, = frozenset(row[0])-f.before
            assert q not in f.decode(index) | f.before
            book[str(xp)] = [q, row[1:]]
        assert len(book)+len(unknown_cells) == RAW and len(unknown_cells) == missing
        node = {"x": sorted(f.base), "o": sorted(f.before),
                "book": book, "unknown": sorted(unknown_cells)}
        partial = {"format": "ALTERNATE30-FORCED52-PARTIAL-CHILD-V1",
                   "candidate_only": True, "complete_source": False,
                   "H7_index": entry["H7_index"], "forced_O7": entry["forced_O7"],
                   "frame": f.spec(), "node": node, "all_children_have_candidates": missing == 0,
                   "inputs": meta(HERE/"pins.json"), "saved_selectors_used": False}
        emit(folder/"partial_child.json", partial)
        emit(folder/"candidates.json", table)
        emit(folder/"state.json", {"identity": identity, "import_cursor": t["cursor"]})
        emit(folder/"report.json", report)
        progress = {"phase": "snapshot", "frame": name, "pass": a.pass_number,
                    "covered": COUNTS[name]-missing, "unknown": missing,
                    "supports": len(t["supports"]), "queries": queries,
                    "budget_stopped": stopped}
        line = json.dumps(progress, sort_keys=True)
        assert len(line.encode("utf-8")) <= 256
        print(line, flush=True)

    def admit(name, row, origin, saved=False):
        t = frames[name]
        t["last_admission_unknown"] = False
        row = r.normalize(row, t["f"])
        key = r.encoded(row)
        if key in t["seen"]:
            return False
        if len(t["supports"]) >= MAX_SUPPORTS:
            raise r.BudgetStop()
        ticket = t["cover"].probe(row)
        if not ticket["gain"]:
            t["cover"].discard(ticket)
            return False
        try:
            with public_check_budget():
                t["cover"].check(ticket)
        except PublicCheckUnknown:
            t["cover"].discard(ticket)
            t["public_check_unknowns"] += 1
            t["last_admission_unknown"] = True
            with r.commit_section():
                append_limited(t["folder"]/"public_check_unknown.jsonl",
                         {"candidate_only": True, "result": "UNKNOWN",
                          "frame_sha256": t["frame_hash"], "row_sha256": ticket["row_sha256"],
                          "witness": ticket["witness"], "origin": origin,
                          "reason": "public_check_time_cap"})
            if saved:
                raise r.BudgetStop()
            return False
        except AssertionError:
            t["cover"].discard(ticket)
            if saved:
                raise
            t["rejected"] += 1
            return False
        event = {"candidate_only": True, "public_checked": True, "frame_sha256": t["frame_hash"],
                 "row": row, "witness": ticket["witness"],
                 "witness_x": sorted(t["f"].decode(ticket["witness"])),
                 "candidate_gain": ticket["gain"], "origin": origin}
        with r.commit_section():
            if not saved:
                append_limited(t["folder"]/"positive.jsonl", event)
            token = t["cover"].commit(ticket)
            t["covered_domain"] += ticket["gain"]
            t["supports"].append(row)
            t["seen"].add(key)
            assert token == len(t["supports"])
        return True

    with ExitStack() as stack:
        try:
            stack.enter_context(engine.limits(512))
            stack.enter_context(r.runtime.bounded_runtime())
            stack.enter_context(r.deadline(10))
            t["cover"] = stack.enter_context(Coverage(f))
            assert all(flag != 1 for i, flag in enumerate(t["cover"].flags) if targeted(name, i))
            for row in t["old"]:
                admit(name, row, {"kind": "journal_replay"}, saved=True)
            t["journal_replayed"] = True
            import_until = time.monotonic()+3.0
            while time.monotonic() < import_until and not targets_done():
                position = t["cursor"]
                if position == len(imports):
                    break
                admit(name, imports[position], {"kind": "one_extra_O_lift_proposal", "index": position})
                t["cursor"] = position+1
                if t["cursor"] % 64 == 0:
                    with r.commit_section():
                        snapshot(name)
                    r.runtime.collect_and_check()
            with r.commit_section():
                snapshot(name)

            all_masks.update(h for row in t["supports"] for h in row[2])
            finder = stack.enter_context(engine.Finder(sorted(all_masks),
                        seed=101+110*a.pass_number+entry["H7_index"],
                        local_calls=200000, options=128))
            scan_cursor = 0
            offset = (a.pass_number*29+entry["H7_index"]) % RAW

            def next_target():
                nonlocal scan_cursor
                for _ in range(RAW):
                    index = (offset+scan_cursor*STEP) % RAW
                    scan_cursor += 1
                    if not t["cover"].get(index):
                        return index
                return None

            while queries < limit_queries and not targets_done():
                index = next_target()
                if index is None:
                    break
                x = f.decode(index)
                n = attempts[index]
                choices = replies(name, x, (a.pass_number-1)*64+queries)
                seen_replies = tried.get(index, set())
                fresh = [q for q in choices if q not in seen_replies]
                q = fresh[0] if fresh else choices[n % len(choices)] if choices else None
                event = {"candidate_only": True, "frame_sha256": frame_hash, "index": index,
                         "x": sorted(x), "reply": q, "result": "UNKNOWN", "pass": a.pass_number}
                if q is None:
                    event["result"] = "NO_LEGAL_SINGLE_BLOCK"
                else:
                    growth = 0 if n == 0 and a.pass_number == 1 else min(8, max(2, 2*n))
                    axes = sorted(AXES[name][q],
                                  key=lambda axis: (AXIS_COST[name][q][axis],
                                                    (axis-n-a.pass_number) % 3))
                    cert = finder.fixed(x, f.before | {q}, seconds=seconds_per_query,
                                        growth=growth, nodes=200000, axes=axes, check=False)
                    event.update(growth=growth, axes=axes, statistics=dict(finder.statistics))
                    if cert is not None:
                        try:
                            with public_check_budget():
                                r.check_certificate(x, f.before | {q}, cert)
                        except PublicCheckUnknown:
                            t["public_check_unknowns"] += 1
                            event["public_check_time_cap"] = True
                        else:
                            row = [sorted(f.before | {q}), *cert]
                            accepted = admit(name, row, {"kind": "native_search", "index": index, "reply": q})
                            if accepted:
                                event["result"] = "POSITIVE"
                                positive_queries += 1
                            else:
                                assert t["last_admission_unknown"]
                                event["public_check_time_cap"] = True
                with r.commit_section():
                    append_limited(folder/"attempts.jsonl", event)
                    attempts[index] += 1
                    if q is not None:
                        tried.setdefault(index, set()).add(q)
                    queries += 1
                    if queries % 8 == 0:
                        snapshot(name)
                if queries % 8 == 0:
                    r.runtime.collect_and_check()
        except r.BudgetStop:
            stopped = True
        finally:
            signal.setitimer(signal.ITIMER_REAL, 0)
            snapshot(name)
    assert r.runtime.state() == old_runtime
    check_inputs()
    check_loaded()
    gc.collect()
    print(json.dumps({"phase": "frame_done", "task": a.task, "frame": name, "pass": a.pass_number,
                      "candidate_only": True, "complete_source": False, "queries": queries,
                      "positive_queries": positive_queries, "budget_stopped": stopped,
                      **r.runtime.collect_and_check()}, sort_keys=True), flush=True)


def finalize(output):
    assert meta(output/"preserved_finite_candidates.json") == meta(PRESERVED_PATH)
    completed, unknown, absent = [], [], []
    for name in NAMES:
        f, entry = FRAMES[name], ENTRIES[name]
        folder = output/name
        if not (folder/"candidates.json").is_file() or not (folder/"partial_child.json").is_file():
            absent.append(entry["H7_index"])
            unknown.append(entry["H7_index"])
            continue
        table, partial = read(folder/"candidates.json"), read(folder/"partial_child.json")
        assert table["candidate_only"] is True and table["complete_source"] is False
        assert partial["candidate_only"] is True and partial["complete_source"] is False
        assert table["frame"] == partial["frame"] == f.spec()
        assert table["inputs"] == partial["inputs"] == meta(HERE/"pins.json")
        assert table["H7_index"] == partial["H7_index"] == entry["H7_index"]
        assert table["forced_O7"] == partial["forced_O7"] == entry["forced_O7"]
        assert table["saved_selectors_used"] is False and partial["saved_selectors_used"] is False
        rows = [r.normalize(row, f) for row in table["supports"]]
        assert len(rows) <= MAX_SUPPORTS
        values = table["proposal_selector"]
        assert len(values) == RAW and all(type(v) is int and 0 <= v <= len(rows) for v in values)
        book, missing = {}, []
        for i, token in enumerate(values):
            xp, = f.decode(i)-f.base
            if not token:
                missing.append(xp)
                continue
            row = rows[token-1]
            q, = frozenset(row[0])-f.before
            assert q not in f.decode(i) | f.before
            book[str(xp)] = [q, row[1:]]
        node = {"x": sorted(f.base), "o": sorted(f.before), "book": book, "unknown": sorted(missing)}
        assert partial["node"] == node
        assert partial["all_children_have_candidates"] == (not missing)
        assert table["candidate_covered_targets"] == RAW-len(missing)
        if missing:
            unknown.append(entry["H7_index"])
        else:
            completed.append({"index": entry["H7_index"], "reply": entry["forced_O7"], "node": node})
    result = {"format": "ALTERNATE30-FORCED-FINITE-CANDIDATES-V1",
              "candidate_only": True, "complete_source": False,
              "frame": BROAD.spec(), "target_indices": [e["H7_index"] for e in entries],
              "entries": completed, "unknown": unknown, "absent_frames": absent,
              "inputs": meta(HERE/"pins.json"), "saved_selectors_used": False,
              "preserved_candidate_file": meta(PRESERVED_PATH),
              "preserved_candidate_roots": list(KNOWN_COMPLETE),
              "ordinary_opening_complete": False, "concrete_Lean_instance": False}
    assert len(completed)+len(unknown) == 52
    emit(output/"finite_candidates.json", result)
    print(json.dumps({"phase": "candidate_assembly", "complete_candidate_roots": len(completed),
                      "unknown_roots": len(unknown), "absent_frames": len(absent),
                      "candidate_only": True, "complete_source": False}), flush=True)

def main(a):
    a.output.mkdir(parents=True, exist_ok=True)
    if a.task == "prepare":
        preserve_candidates(a.output)
        libraries = [coverage_build(), engine.build()]
        check_inputs()
        check_loaded()
        emit(a.output/"build.json", {"candidate_only": True, "complete_source": False,
                 "inputs": meta(HERE/"pins.json"),
                 "compiled": {str(p.relative_to(ROOT)): meta(p) for p in libraries}})
        print(json.dumps({"phase": "prepared", "libraries": len(libraries)}), flush=True)
        return
    if a.task == "finalize":
        finalize(a.output)
    else:
        for name in SHARDS[a.task]:
            frame_main(a, name)
    check_inputs()
    check_loaded()

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--task", choices=("prepare", "finalize", *SHARDS), required=True)
    parser.add_argument("--pass-number", type=int, choices=(1, 2), default=1)
    parser.add_argument("--output", type=Path, required=True)
    main(parser.parse_args())
