"""Bounded earlier-parent116 proposals: O6=104 and two pure virtual books."""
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
SEEDS = HERE/"seeds/proposals.json"
TARGETS = HERE/"seeds/targets.json"
MASK_HINTS = HERE/"seeds/global_mask_hints.json"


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
            "candidates.json": 32 << 10, "partial_child.json": 32 << 10,
            "build.json": 8 << 10, "route_candidates.json": 64 << 10}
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


X6 = frozenset((0, 1, 20, 60, 116, 120))
O5 = frozenset((4, 31, 33, 62, 91))
BEFORE = O5 | {104}
SPECIAL_X7, SPECIAL_O7 = 90, 30
MAX_SUPPORTS, STEP = 113, 17
seed_data, target_data = read(SEEDS), read(TARGETS)
assert seed_data["format"] == "EARLIER-PARENT116-EARLY104-PROPOSAL-SEEDS-V1"
assert target_data["format"] == "EARLIER-PARENT116-EARLY104-TARGETS-V1"
for value in (seed_data, target_data):
    assert value["candidate_only"] is True and value["complete_source"] is False
assert target_data["parent_variable"] == 116 and target_data["X6"] == sorted(X6)
assert target_data["before_O5"] == sorted(O5) and target_data["O6"] == 104
assert target_data["all_X7_interfaces"] == 113
assert target_data["special_X7"] == SPECIAL_X7 and target_data["mandatory_O7"] == SPECIAL_O7
assert target_data["post_O7_x"] == sorted(X6 | {90})
assert target_data["post_O7_o"] == sorted(BEFORE | {30})
assert target_data["counter_endpoints"] == [32, 34]
assert target_data["all_virtual_X9_interfaces"] == 218
assert target_data["source_strategy_claimed"] is False
entries = seed_data["frames"]
assert [e["name"] for e in entries] == ["h7", "virtual_x32", "virtual_x34"]
FRAMES, ENTRIES, COUNTS, SELECTION, SELECTED, SEED_PATHS, ROLES = {}, {}, {}, {}, {}, {}, {}
for entry, expected_raw, expected_rows in zip(entries, (113, 109, 109), (23, 22, 32)):
    name, raw = entry["name"], entry["frame"]
    f = d.Frame(raw["name"], frozenset(raw["base_x"]), frozenset(raw["before_o"]))
    assert raw == f.spec() and f.degree == 1 and f.total == expected_raw
    assert not f.base & f.before and not r.v.won(f.base) and not r.v.won(f.before)
    if name == "h7":
        assert f.base == X6 and f.before == BEFORE and f.nx == 7
        assert f.spec() == target_data["H7_frame"]
        special = f.variables.index(SPECIAL_X7)
        assert special == target_data["special_H7_index"]
        chosen = tuple(i for i in range(f.total) if i != special)
        assert list(chosen) == target_data["direct_selected_indices"]
        role = "H7_DIRECT"
    else:
        endpoint = 32 if name == "virtual_x32" else 34
        opposite = 34 if endpoint == 32 else 32
        assert f.base == X6 | {90, endpoint} and f.before == BEFORE | {30, opposite}
        assert f.nx == 9 and len(f.base) == len(f.before) == 8
        assert f.spec() == target_data["pure_virtual_frames"][0 if endpoint == 32 else 1]
        chosen, role = tuple(range(f.total)), "PURE_VIRTUAL_X"+str(endpoint)
    assert entry["selected_indices"] == list(chosen) and entry["required"] == len(chosen)
    assert entry["candidate_only"] is True and entry["complete_source"] is False
    assert len(entry["supports"]) == expected_rows
    assert all(not r.v.won(f.decode(i)) and len(d.holes(f.decode(i), f.before)) <= 1
               for i in range(f.total))
    FRAMES[name], ENTRIES[name], ROLES[name], SEED_PATHS[name] = f, entry, role, SEEDS
    SELECTED[name], COUNTS[name] = frozenset(chosen), len(chosen)
    SELECTION[name] = {"mode": "only", "indices": list(chosen)} if name == "h7" else {"mode": "all"}
    assert gcd(STEP, f.total) == 1
assert sum(COUNTS.values()) == 330 and [COUNTS[n] for n in FRAMES] == [112, 109, 109]
NAMES = tuple(FRAMES)
FRAME_SECONDS = {"h7": 170, "virtual_x32": 170, "virtual_x34": 170}
QUERY_CAPS = {"h7": 128, "virtual_x32": 128, "virtual_x34": 128}
IMPORT_SECONDS = {"h7": 40, "virtual_x32": 40, "virtual_x34": 40}
FRAME_SEEDS = {"h7": 116001, "virtual_x32": 116032, "virtual_x34": 116034}

def targeted(name, index):
    assert name in FRAMES and type(index) is int and 0 <= index < FRAMES[name].total
    return index in SELECTED[name]

MASK_DATA = read(MASK_HINTS, 16 << 10)
assert MASK_DATA["format"] == "EARLIER-PARENT116-EARLY104-MASK-HINTS-V1"
assert MASK_DATA["candidate_only"] is True and MASK_DATA["complete_source"] is False
GLOBAL_MASKS = tuple(MASK_DATA["masks"])
assert len(GLOBAL_MASKS) == MASK_DATA["mask_count"] == 1030
assert list(GLOBAL_MASKS) == sorted(set(GLOBAL_MASKS))
assert all(type(h) is int and 0 <= h < 1 << 25 for h in GLOBAL_MASKS)

# The virtual books have different O sets; no inherited capacity exclusion is used.
PREFERRED = (24, 124, 80, 40, 103, 23, 84, 44, 104, 100, 20)
RANKING, AXES, AXIS_COST = {}, {}, {}
for name, f in FRAMES.items():
    choices = [q for q in PREFERRED if q not in f.base | f.before]
    choices += sorted(d.BOARD-f.base-f.before-set(choices))
    RANKING[name] = [{"reply": q} for q in choices]
    AXES[name] = {q: [0, 1, 2] for q in choices}
    AXIS_COST[name] = {q: [0, 0, 0] for q in choices}

def journals(path):
    if not path.exists():
        return []
    caps = {"positive.jsonl": 128 << 10, "attempts.jsonl": 512 << 10,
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
            "attempts.jsonl": (512 << 10, 2048),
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
    assert len(rows) <= {"h7": 23, "virtual_x32": 22, "virtual_x34": 32}[name]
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
    # but can never restart or extend its per-frame allowance.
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
    RAW, support_cap = f.total, f.total
    entry = ENTRIES[name]
    role = ROLES[name]
    frame_seconds = FRAME_SECONDS[name]
    imports = proposals(name, entry["supports"])
    all_masks = set(GLOBAL_MASKS)
    all_masks.update(h for row in imports for h in row[2])
    folder = a.output/name
    folder.mkdir(exist_ok=True)
    identity = {"candidate_only": True, "complete_source": False, "frame": f.spec(),
                "fixed_reply": None, "inputs": meta(HERE/"pins.json"),
                "target_selection": SELECTION[name], "target_count": COUNTS[name],
                "seed_file": meta(SEED_PATHS[name]), "frame_role": role, "parent_variable": 116,
                "scope_name": name, "import_pool_sha256": r.digest(r.encoded(imports))}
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
    assert len(history) <= QUERY_CAPS[name]
    old = []
    for event in saved:
        assert event["candidate_only"] is True and event["public_checked"] is True
        assert event["frame_sha256"] == frame_hash
        assert event["witness_x"] == sorted(f.decode(event["witness"]))
        old.append(r.normalize(event["row"], f))
    assert len(old) <= support_cap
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
    limit_queries, seconds_per_query = QUERY_CAPS[name], 2.0
    old_runtime = r.runtime.state()

    def targets_done():
        return "cover" in t and all(t["cover"].get(i) for i in SELECTED[name])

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
                 "target_selection": SELECTION[name], "seed_file": meta(SEED_PATHS[name]),
                 "frame_role": role,
                 "parent_variable": 116, "scope_name": name,
                 "domain_coverage": {"raw": RAW, "required": RAW-cover.flags.count(1), "covered": covered},
                 "candidate_covered_targets": COUNTS[name]-missing,
                 "unknown_bitset": bitset, "inputs": meta(HERE/"pins.json"),
                 "saved_selectors_used": False, "proposal_selector": list(values),
                 "finite_books_materialized": False}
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
                  "import_slice_seconds": IMPORT_SECONDS[name], "frame_deadline_seconds": frame_seconds,
                  "public_check_cap_seconds": 3, "global_local_mask_count": len(GLOBAL_MASKS),
                  "query_cap_per_frame_pass": limit_queries, "attempt_history_cap": limit_queries,
                  "import_cursor": t["cursor"], "import_rows": len(t["imports"]),
                  "support_cap": support_cap, "budget_stopped": stopped,
                  "seconds": time.monotonic()-started, "statistics": dict(cover.statistics),
                  "finite_books_materialized": False}
        # These are pure virtual leaf proposals, including when O already has a line.
        # The H7 book omits special X7=90; its general-counter recipe is separate.
        book, unknown_cells = {}, []
        for index in sorted(SELECTED[name]):
            token, xp = values[index], f.variables[index]
            if not token:
                unknown_cells.append(xp)
                continue
            assert 1 <= token <= len(t["supports"])
            row = t["supports"][token-1]
            q, = frozenset(row[0])-f.before
            assert q not in f.decode(index) | f.before and r.flat(row[1:])
            book[str(xp)] = [q, row[1:]]
        assert len(book)+len(unknown_cells) == COUNTS[name] and len(unknown_cells) == missing
        node = {"x": sorted(f.base), "o": sorted(f.before),
                "book": book, "unknown": sorted(unknown_cells)}
        partial = {"format": "EARLIER-PARENT116-EARLY104-PARTIAL-PURE-BOOK-V1",
                   "candidate_only": True, "complete_source": False,
                   "parent_variable": 116, "scope_name": name, "frame_role": role,
                   "frame": f.spec(), "node": node, "all_selected_children_have_candidates": missing == 0,
                   "inputs": meta(HERE/"pins.json"), "saved_selectors_used": False,
                   "ordinary_strategy_claimed": False}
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
        if len(t["supports"]) >= support_cap:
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
            stack.enter_context(r.deadline(frame_seconds))
            t["cover"] = stack.enter_context(Coverage(f))
            assert all(flag != 1 for i, flag in enumerate(t["cover"].flags) if targeted(name, i))
            for row in t["old"]:
                admit(name, row, {"kind": "journal_replay"}, saved=True)
            t["journal_replayed"] = True
            import_until = time.monotonic()+IMPORT_SECONDS[name]
            while time.monotonic() < import_until and not targets_done():
                position = t["cursor"]
                if position == len(imports):
                    break
                admit(name, imports[position], {"kind": "current_frame_proposal", "index": position})
                t["cursor"] = position+1
                if t["cursor"] % 64 == 0:
                    with r.commit_section():
                        snapshot(name)
                    r.runtime.collect_and_check()
            with r.commit_section():
                snapshot(name)

            all_masks.update(h for row in t["supports"] for h in row[2])
            finder = stack.enter_context(engine.Finder(sorted(all_masks),
                        seed=101+130*a.pass_number+FRAME_SEEDS[name],
                        local_calls=500000, options=256))
            scan_cursor = 0
            offset = (a.pass_number*29+FRAME_SEEDS[name]) % RAW

            def next_target():
                nonlocal scan_cursor
                for _ in range(RAW):
                    index = (offset+scan_cursor*STEP) % RAW
                    scan_cursor += 1
                    if targeted(name, index) and not t["cover"].get(index):
                        return index
                return None

            while queries < limit_queries and not targets_done():
                index = next_target()
                if index is None:
                    break
                x = f.decode(index)
                n = attempts[index]
                choices = replies(name, x, (a.pass_number-1)*2+n)
                seen_replies = tried.get(index, set())
                fresh = [q for q in choices if q not in seen_replies]
                q = fresh[0] if fresh else choices[n % len(choices)] if choices else None
                event = {"candidate_only": True, "frame_sha256": frame_hash, "index": index,
                         "x": sorted(x), "reply": q, "result": "UNKNOWN", "pass": a.pass_number}
                if q is None:
                    event["result"] = "NO_LEGAL_SINGLE_BLOCK"
                else:
                    growth = 8
                    axes = sorted(AXES[name][q],
                                  key=lambda axis: (AXIS_COST[name][q][axis],
                                                    (axis-n-a.pass_number) % 3))
                    cert = finder.fixed(x, f.before | {q}, seconds=seconds_per_query,
                                        growth=growth, nodes=500000, axes=axes, check=False)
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


def current_table(output, name):
    f = FRAMES[name]
    path = output/name/"candidates.json"
    if not path.is_file():
        return None
    table = read(path, 32 << 10)
    assert table["format"] == "COMPANION-PURE-COMPACT-CANDIDATES-V1"
    assert table["candidate_only"] is True and table["complete_source"] is False
    assert table["frame"] == f.spec() and table["fixed_reply"] is None
    assert table["frame_role"] == ROLES[name]
    assert table["inputs"] == meta(HERE/"pins.json") and table["seed_file"] == meta(SEEDS)
    assert table["parent_variable"] == 116 and table["scope_name"] == name
    assert table["target_selection"] == SELECTION[name] and table["target_count"] == COUNTS[name]
    assert table["saved_selectors_used"] is False and table["finite_books_materialized"] is False
    rows = [r.normalize(row, f) for row in table["supports"]]
    assert len(rows) <= f.total
    values = table["proposal_selector"]
    assert len(values) == f.total and all(type(v) is int and 0 <= v <= len(rows) for v in values)
    missing = [i for i in range(f.total) if targeted(name, i) and not values[i]]
    bits = bytearray((f.total+7)//8)
    for i in missing:
        bits[i >> 3] |= 1 << (i & 7)
    raw = bytes(bits)
    assert table["unknown_bitset"] == {
        "encoding": "LSB0-COLEX-UNKNOWN-BITSET-V1", "universe": f.total,
        "bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest(),
        "set_bits": len(missing), "base64": base64.b64encode(raw).decode("ascii")}
    assert table["candidate_covered_targets"] == COUNTS[name]-len(missing)
    flags, _ = d.classify(f)
    assert flags.count(1) == 0
    assert table["domain_coverage"] == {
        "raw": f.total, "required": f.total, "covered": sum(bool(v) for v in values)}
    for i, token in enumerate(values):
        if token:
            q, = frozenset(rows[token-1][0])-f.before
            x = f.decode(i)
            assert q not in x | f.before and not r.v.won(x)
            holes = d.holes(x, f.before)
            assert not holes or holes == {q}
    book = {str(f.variables[i]): [next(iter(frozenset(rows[t-1][0])-f.before)), rows[t-1][1:]]
            for i, t in enumerate(values) if targeted(name, i) and t}
    node = {"x": sorted(f.base), "o": sorted(f.before), "book": book,
            "unknown": [f.variables[i] for i in missing]}
    partial = read(output/name/"partial_child.json", 32 << 10)
    assert partial["format"] == "EARLIER-PARENT116-EARLY104-PARTIAL-PURE-BOOK-V1"
    assert partial["candidate_only"] is True and partial["complete_source"] is False
    assert partial["inputs"] == meta(HERE/"pins.json")
    assert partial["parent_variable"] == 116 and partial["scope_name"] == name
    assert partial["frame_role"] == ROLES[name] and partial["frame"] == f.spec()
    assert partial["saved_selectors_used"] is False and partial["ordinary_strategy_claimed"] is False
    assert partial["node"] == node
    assert partial["all_selected_children_have_candidates"] == (not missing)
    return node, missing


def finalize(output):
    current, absent, unknown = {}, [], {}
    for name in NAMES:
        value = current_table(output, name)
        if value is None:
            absent.append(name)
            unknown[name] = [FRAMES[name].variables[i] for i in sorted(SELECTED[name])]
        else:
            current[name] = value[0]
            unknown[name] = value[0]["unknown"]
    complete_virtual = {name: current[name] for name in ("virtual_x32", "virtual_x34")
                        if name in current and not unknown[name]}
    direct = current.get("h7")
    all_candidates = not absent and all(not missing for missing in unknown.values())
    # No ordinary finite tree is fabricated for the general two-book counter.
    # Its proof may repeat common virtual replies before the eventual handoff.
    result = {"format": "EARLIER-PARENT116-EARLY104-ROUTE-CANDIDATES-V1",
              "candidate_only": True, "complete_source": False,
              "parent_variable": 116, "X6": sorted(X6), "before_O5": sorted(O5), "O6": 104,
              "direct_selected_target_count": 112, "direct_partial_book": direct,
              "special_X7": 90, "mandatory_O7": 30,
              "counter_actual_x": sorted(X6 | {90}), "counter_actual_o": sorted(BEFORE | {30}),
              "counter_endpoints": [32, 34], "complete_pure_virtual_books": complete_virtual,
              "all330_selected_leaves_have_candidates": all_candidates,
              "selected_candidate_coverage": {name: COUNTS[name]-len(unknown[name]) for name in NAMES},
              "unknown_cells": unknown, "absent_frames": absent,
              "composition_contract": "CounterDefenseGeneral.two_endpoint_nonloss_of_books",
              "ordinary_finite_book_materialized": False, "maximum_handoff_round_claimed": False,
              "inputs": meta(HERE/"pins.json"), "saved_selectors_used": False,
              "current_seeds": meta(SEEDS), "current_targets": meta(TARGETS),
              "ordinary_opening_complete": False, "complete_local_H6_controller": False,
              "concrete_Lean_instance": False}
    emit(output/"route_candidates.json", result)
    print(json.dumps({"phase": "candidate_assembly", "candidate_covered": sum(result["selected_candidate_coverage"].values()),
                      "unknown": sum(map(len, unknown.values())), "absent_frames": len(absent),
                      "pure_virtual_candidate_books": len(complete_virtual),
                      "candidate_only": True, "complete_source": False}), flush=True)

def main(a):
    a.output.mkdir(parents=True, exist_ok=True)
    if a.task == "prepare":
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
        frame_main(a, a.task)
    check_inputs()
    check_loaded()

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--task", choices=("prepare", "finalize", *NAMES), required=True)
    parser.add_argument("--pass-number", type=int, choices=(1,), default=1)
    parser.add_argument("--output", type=Path, required=True)
    main(parser.parse_args())
