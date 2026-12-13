"""Bounded search of 109 leaves below the force30 index4022 exception."""
if not __debug__:
    raise RuntimeError("Assertions required")

import argparse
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
POOL = ROOT/"exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery003/recovery001/pure_union_candidates.json"
PREVIOUS = ROOT/"exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery003/runs/actions-49069909863-1"
NARROW = GENERIC/"source_proof/complete/force90"
CAPACITY = HERE/"seeds/reply_hints.json"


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


PARENT_BASE = frozenset((0, 1, 60, 90, 120))
PARENT_BEFORE = frozenset((4, 30, 31, 33, 62, 91))
PARENT_FRAME = d.Frame("force30_free_o7", PARENT_BASE, PARENT_BEFORE)
ROOT_INDEX = 4022
ROOT_X = frozenset((0, 1, 20, 60, 90, 100, 120))
assert PARENT_FRAME.decode(ROOT_INDEX) == ROOT_X
BASE = ROOT_X | {34}
BEFORE = PARENT_BEFORE | {32, 40}
FRAMES = {"h9": d.Frame("force30_4022_counter32_block40_h9", BASE, BEFORE)}
FIXED = {}
f = FRAMES["h9"]
assert f.nx == 9 and f.degree == 1 and f.total == 109
assert not BASE & BEFORE and not d.won(BASE) and not d.won(BEFORE)
assert d.live_max(BASE, BEFORE) == 2
for index in range(f.total):
    assert d.status(f.decode(index), BEFORE)["kind"] == 0
PARENTS = list(range(f.total))
TARGET_INDEX = {"h9": {i: i for i in PARENTS}}
PARENT_INDEX = {"h9": dict(TARGET_INDEX["h9"])}

HINTS = read(CAPACITY)
assert HINTS["format"] == "FORCE30-4022-H9-REPLY-HINTS-V1"
assert HINTS["base_x"] == sorted(BASE) and HINTS["before_o8"] == sorted(BEFORE)
assert HINTS["available_free_cells_after_O9"] == 107
assert HINTS["raw_X9_positions"] == 109 and HINTS["allowed_reply_count"] == 109
assert HINTS["candidate_only"] is True and HINTS["complete_source"] is False
RANKING = {"h9": HINTS["ranking"]}
AXES, AXIS_COST = {}, {}
for name, ranking in RANKING.items():
    assert len({row["reply"] for row in ranking}) == len(ranking)
    assert all(row["axes"] == sorted(set(row["axes"])) and row["axes"] and
               all(type(axis) is int and axis in range(3) for axis in row["axes"])
               for row in ranking)
    AXES[name] = {row["reply"]: row["axes"] for row in ranking}
    AXIS_COST[name] = {row["reply"]: row["totals"] for row in ranking}


def xy_cell(p):
    return (p // 5 % 5)*25+(p // 25)*5+p % 5


def xy_row(row):
    axis = (1, 0, 2)[row[1]]
    masks = [0]*5
    for p in d.BOARD:
        old = r.v.ORIENTED[row[1]][p]
        if row[2][old % 5] & (1 << (old // 5)):
            new = r.v.ORIENTED[axis][xy_cell(p)]
            masks[new % 5] |= 1 << (new // 5)
    return [sorted(xy_cell(p) for p in row[0]), axis, masks]


def journals(path):
    if not path.exists():
        return []
    assert path.stat().st_size <= 2 << 20
    raw = path.read_bytes()
    if raw and not raw.endswith(b"\n"):
        end = raw.rfind(b"\n")+1
        with path.open("r+b") as stream:
            stream.truncate(end)
            stream.flush()
            os.fsync(stream.fileno())
        raw = raw[:end]
    return [json.loads(line, object_pairs_hook=r.v.unique_object) for line in raw.splitlines() if line]


def proposals(name, groups):
    f = FRAMES[name]
    rows = {}
    # Original/XY donor rows are only proposals; this O40 frame is not XY-invariant.
    for priority, (label, source_before, originals) in enumerate(groups):
        source_before = frozenset(source_before)
        for original in originals:
            assert isinstance(original, list) and len(original) == 3 and r.flat(original[1:])
            for moved in (False, True):
                old = xy_row(original) if moved else original
                old_before = frozenset(map(xy_cell, source_before)) if moved else source_before
                final = frozenset(old[0])
                assert old_before < final and len(final) == len(old_before)+1
                q, = final-old_before
                if q in f.base | f.before:
                    continue
                final = f.before | {q}
                axis, masks = old[1], list(old[2])
                for p in f.base | final:
                    oriented = r.v.ORIENTED[axis][p]
                    masks[oriented % 5] &= ~(1 << (oriented // 5))
                row = r.normalize([sorted(final), axis, masks], f)
                rows.setdefault(r.encoded(row), (priority, row))
    ranked = sorted(rows.values(), key=lambda item:
                    (item[0], sum(h.bit_count() for h in item[1][2]), item[1]))
    return [row for _, row in ranked]


def replies(name, x, rotation=0):
    f = FRAMES[name]
    status = d.status(x, f.before)
    assert status["kind"] != 1
    allowed = AXES[name]
    if status["holes"]:
        return [q for q in status["holes"] if q in allowed] if len(status["holes"]) == 1 else []
    leading = [row["reply"] for row in RANKING[name][:4]]
    assert leading
    rotation %= len(leading)
    preferred = leading[rotation:]+leading[:rotation]
    preferred += [row["reply"] for row in RANKING[name] if row["reply"] not in preferred]
    return [q for q in preferred if q in allowed and q not in x | f.before]


class PublicCheckUnknown(Exception):
    """A stopped exact check has no truth value."""


@contextmanager
def public_check_budget(seconds=3.0):
    # Read the time before the remaining outer timer. This is conservative:
    # restoration can shorten the outer deadline by this tiny read interval,
    # but can never restart or extend its 170-second allowance.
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


def main(a):
    a.output.mkdir(parents=True, exist_ok=True)
    if a.task == "prepare":
        libraries = [coverage_build(), engine.build()]
        check_inputs()
        check_loaded()
        r.atomic(a.output/"build.json", {"candidate_only": True, "complete_source": False,
                 "inputs": meta(HERE/"pins.json"),
                 "compiled": {str(p.relative_to(ROOT)): meta(p) for p in libraries}})
        print(json.dumps({"phase": "prepared", "libraries": len(libraries)}), flush=True)
        return

    names = setup_names = ["h9"]
    union = read(POOL)
    assert union["format"] == "COMPANION-PURE-CANDIDATES-V1"
    assert union["candidate_only"] is True and union["complete_source"] is False
    assert union["frame"] == PARENT_FRAME.spec() and len(union["supports"]) == 693
    assert union["fixed_reply"] is None
    counter = {}
    for q in (32, 34):
        raw = read(PREVIOUS/f"counter{q}/candidates.json")
        assert raw["format"] == "COMPANION-PURE-CANDIDATES-V1"
        assert raw["candidate_only"] is True and raw["complete_source"] is False
        assert raw["frame"]["before_o"] == sorted(PARENT_BEFORE | {q})
        assert raw["frame"]["base_x"] == sorted(PARENT_BASE | ({34} if q == 32 else {32}))
        counter[q] = raw["supports"]
    assert len(counter[32]) == 302 and len(counter[34]) == 202
    narrow = read(NARROW/"source.json")
    assert narrow["format"] == "B30-EARLY0-H7-FRAME-SOURCE-V1"
    assert narrow["frame"]["base_x"] == [0, 1, 30, 60, 120]
    assert narrow["frame"]["before_o"] == [4, 31, 33, 62, 90, 91]
    assert len(narrow["supports"]) == 788
    late = read(NARROW/"late.json")
    assert late["format"] == "B30-EARLY0-H7-FRAME-FINITE-V1"
    assert set(late["entries"]) == {"14"}
    node = late["entries"]["14"]["node"]
    assert node["x"] == [0, 1, 7, 8, 30, 60, 120]
    assert node["o"] == [4, 20, 31, 33, 62, 90, 91]
    assert node["unknown"] == [] and len(node["book"]) == 111
    late_rows = []
    for q, certificate in node["book"].values():
        assert type(q) is int and q in d.BOARD-frozenset(node["o"])
        assert r.flat(certificate)
        late_rows.append([sorted(set(node["o"]) | {q}), *certificate])
    groups = [("counter32", PARENT_BEFORE | {32}, counter[32]),
              ("union693", PARENT_BEFORE, union["supports"]),
              ("counter34", PARENT_BEFORE | {34}, counter[34]),
              ("narrow788", narrow["frame"]["before_o"], narrow["supports"]),
              ("narrow_finite111", node["o"], late_rows)]
    all_masks = {h for _, _, rows in groups for row in rows for h in row[2]}
    frames = {}
    for name in setup_names:
        f = FRAMES[name]
        folder = a.output/name
        folder.mkdir(exist_ok=True)
        imports = proposals(name, groups)
        all_masks.update(h for row in imports for h in row[2])
        identity = {"candidate_only": True, "complete_source": False, "frame": f.spec(),
                    "fixed_reply": FIXED.get(name), "inputs": meta(HERE/"pins.json"),
                    "target_indices": sorted(PARENT_INDEX[name]),
                    "import_pool_sha256": r.digest(r.encoded(imports))}
        lease = folder/"inputs.json"
        if lease.exists():
            assert read(lease) == identity
        else:
            r.atomic(lease, identity, immutable=True)
        saved = journals(folder/"positive.jsonl")
        history = journals(folder/"attempts.jsonl")
        frame_hash = r.digest(r.encoded(f.spec()))
        attempts = Counter()
        tried = {}
        for event in history:
            assert event["frame_sha256"] == frame_hash
            assert event["x"] == sorted(f.decode(event["index"]))
            assert event["result"] in ("UNKNOWN", "POSITIVE", "NO_LEGAL_SINGLE_BLOCK")
            attempts[event["index"]] += 1
            if type(event["reply"]) is int:
                tried.setdefault(event["index"], set()).add(event["reply"])
        old = []
        for event in saved:
            assert event["candidate_only"] is True and event["public_checked"] is True
            assert event["frame_sha256"] == frame_hash
            assert event["witness_x"] == sorted(f.decode(event["witness"]))
            row = r.normalize(event["row"], f)
            if name in FIXED:
                assert frozenset(row[0]) == f.before | {FIXED[name]}
            old.append(row)
        cursor = 0
        if (folder/"state.json").exists():
            state = read(folder/"state.json")
            assert state["identity"] == identity
            cursor = state["import_cursor"]
            assert type(cursor) is int and 0 <= cursor <= len(imports)
        frames[name] = {"f": f, "folder": folder, "imports": imports, "identity": identity,
                        "frame_hash": frame_hash, "attempts": attempts, "tried": tried, "old": old,
                        "cursor": cursor, "supports": [], "seen": set(), "rejected": 0,
                        "journal_replayed": False, "public_check_unknowns": 0,
                        "last_admission_unknown": False}

    started = time.monotonic()
    queries = positive_queries = 0
    stopped = False
    limit_queries = 128
    seconds_per_query = 1.5
    old_runtime = r.runtime.state()

    def parent_done(parent):
        return any("cover" in t and t["cover"].get(TARGET_INDEX[name][parent])
                   for name, t in frames.items())

    def snapshot(name):
        t = frames[name]
        if "cover" not in t:
            return
        cover, f = t["cover"], t["f"]
        values, covered = cover.copy()
        target = sorted(PARENT_INDEX[name])
        assert len(target) == 109 and all(cover.flags[i] != 1 for i in target)
        unknown = [i for i in target if not values[i]]
        table = {"format": "COMPANION-PURE-CANDIDATES-V1", "candidate_only": True,
                 "complete_source": False, "frame": f.spec(), "fixed_reply": FIXED.get(name),
                 "supports": t["supports"], "target_count": len(target),
                 "target_indices": target,
                 "domain_coverage": {"raw": f.total, "required": f.total-cover.flags.count(1),
                                     "covered": covered},
                 "candidate_covered_targets": len(target)-len(unknown),
                 "unknown_indices": unknown, "inputs": meta(HERE/"pins.json"),
                 "saved_selectors_used": False}
        report = {"candidate_only": True, "complete_source": False, "pass": a.pass_number,
                  "target_count": len(target), "candidate_covered_targets": len(target)-len(unknown),
                  "all_targets_have_candidates": not unknown, "unknown": len(unknown),
                  "parent_root_index": ROOT_INDEX,
                  "unknown_leaf_indices": [i for i in PARENTS if not parent_done(i)],
                  "journal_replayed": t["journal_replayed"],
                  "raw": f.total, "excluded_actual_x_wins": cover.flags.count(1),
                  "fixed_reply_illegal_indices_excluded": int(name in FIXED),
                  "retained_originals": len(t["supports"]), "queries_this_pass": queries,
                  "positive_queries_this_pass": positive_queries,
                  "rejected_actual_proposals": t["rejected"],
                  "public_check_unknowns": t["public_check_unknowns"],
                  "import_slice_seconds": 30, "public_check_cap_seconds": 3,
                  "import_cursor": t["cursor"],
                  "import_rows": len(t["imports"]), "budget_stopped": stopped,
                  "seconds": time.monotonic()-started, "statistics": dict(cover.statistics)}
        r.atomic(t["folder"]/"candidates.json", table)
        r.atomic(t["folder"]/"state.json", {"identity": t["identity"], "import_cursor": t["cursor"]})
        r.atomic(t["folder"]/"report.json", report)
        print(json.dumps({"phase": "snapshot", "frame": name, **report}, sort_keys=True), flush=True)

    def finite_candidates():
        t = frames["h9"]
        if "cover" not in t:
            return
        book, missing = {}, []
        for index in PARENTS:
            x = t["f"].decode(index)
            p, = x-BASE
            token = t["cover"].get(index)
            if not token:
                missing.append(p)
                continue
            row = t["supports"][token-1]
            q, = frozenset(row[0])-BEFORE
            assert q in d.BOARD-x-BEFORE and not d.won(x)
            book[str(p)] = [q, row[1:]]
        child = {"x": sorted(BASE), "o": sorted(BEFORE),
                 "book": book, "unknown": sorted(missing)}
        r.atomic(a.output/"partial_child.json",
                 {"format": "FORCE30-4022-H8-CHILD-CANDIDATES-V1",
                  "candidate_only": True, "complete_source": False,
                  "root_index": ROOT_INDEX, "reply_chain": [32, 40],
                  "h9_frame": t["f"].spec(), "node": child})
        entries = []
        if not missing:
            assert len(book) == 109
            o7 = PARENT_BEFORE | {32}
            top = {}
            for p in sorted(d.BOARD-ROOT_X-o7):
                assert not d.won(ROOT_X | {p})
                if p == 34:
                    assert 40 in d.BOARD-ROOT_X-o7-{p}
                    top[str(p)] = [40, child]
                else:
                    assert 34 in d.BOARD-ROOT_X-o7-{p} and d.won(o7 | {34})
                    top[str(p)] = [34, "OWIN"]
            assert len(top) == 111
            entries = [{"index": ROOT_INDEX, "reply": 32,
                        "node": {"x": sorted(ROOT_X), "o": sorted(o7),
                                 "unknown": [], "book": top}}]
        r.atomic(a.output/"finite_candidates.json",
                 {"format": "FORCE30-FREE-O7-FINITE-CANDIDATES-V1",
                  "candidate_only": True, "complete_source": False,
                  "frame": PARENT_FRAME.spec(), "target_indices": [ROOT_INDEX],
                  "entries": entries,
                  "unknown_indices": [ROOT_INDEX] if missing else [],
                  "unknown_X9_cells": sorted(missing),
                  "adoption": "Proposals only. Every flat leaf and actual OWIN edge needs the cold source walker."})

    def admit(name, row, origin, saved=False):
        t = frames[name]
        t["last_admission_unknown"] = False
        row = r.normalize(row, t["f"])
        key = r.encoded(row)
        if key in t["seen"]:
            return False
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
                r.append(t["folder"]/"public_check_unknown.jsonl",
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
                r.append(t["folder"]/"positive.jsonl", event)
            token = t["cover"].commit(ticket)
            t["supports"].append(row)
            t["seen"].add(key)
            assert token == len(t["supports"])
        return True

    with ExitStack() as stack:
        try:
            # The public recurrence stays literal; these bounds only limit retention.
            stack.enter_context(engine.limits(512))
            stack.enter_context(r.runtime.bounded_runtime())
            stack.enter_context(r.deadline(170))
            for name, t in frames.items():
                t["cover"] = stack.enter_context(Coverage(t["f"]))
                for row in t["old"]:
                    admit(name, row, {"kind": "journal_replay"}, saved=True)
                t["journal_replayed"] = True
            # Reserve search time after donor imports.
            import_until = time.monotonic()+30.0
            while time.monotonic() < import_until:
                advanced = False
                for name in names:
                    t = frames[name]
                    if time.monotonic() >= import_until or all(parent_done(i) for i in PARENTS):
                        break
                    position = t["cursor"]
                    if position == len(t["imports"]):
                        continue
                    admit(name, t["imports"][position], {"kind": "retargeted_pool", "index": position})
                    t["cursor"] = position+1
                    advanced = True
                    if t["cursor"] % 64 == 0:
                        with r.commit_section():
                            snapshot(name)
                        r.runtime.collect_and_check()
                if not advanced:
                    break
            with r.commit_section():
                for name in names:
                    snapshot(name)

            all_masks.update(h for t in frames.values() for row in t["supports"] for h in row[2])
            finder = stack.enter_context(engine.Finder(sorted(all_masks),
                        seed=101+110*a.pass_number, local_calls=200000, options=128))
            agendas = {}
            cursors = {}
            turn = 0

            def refill():
                agendas.clear()
                cursors.clear()
                for order, name in enumerate(names):
                    t, f = frames[name], frames[name]["f"]
                    items = [index for parent, index in TARGET_INDEX[name].items()
                             if not parent_done(parent)]
                    items.sort(key=lambda i: (t["attempts"][i],
                               (i*7919+order*7919+a.pass_number*15259) % max(1, f.total)))
                    agendas[name] = items
                    cursors[name] = 0

            refill()
            while queries < limit_queries:
                selected = None
                for offset in range(len(names)):
                    name = names[(turn+offset) % len(names)]
                    items = agendas[name]
                    while cursors[name] < len(items):
                        index = items[cursors[name]]
                        cursors[name] += 1
                        if not parent_done(PARENT_INDEX[name][index]):
                            selected = (index, name)
                            turn = (turn+offset+1) % len(names)
                            break
                    if selected:
                        break
                if selected is None:
                    refill()
                    if not any(agendas.values()):
                        break
                    continue
                index, name = selected
                t, f = frames[name], FRAMES[name]
                x = f.decode(index)
                n = t["attempts"][index]
                choices = replies(name, x, a.pass_number-1)
                tried = t["tried"].get(index, set())
                fresh = [q for q in choices if q not in tried]
                q = fresh[0] if fresh else choices[n % len(choices)] if choices else None
                cert = None
                event = {"candidate_only": True, "frame_sha256": t["frame_hash"], "index": index,
                         "x": sorted(x), "reply": q, "result": "UNKNOWN", "pass": a.pass_number}
                if q is None:
                    event["result"] = "NO_LEGAL_SINGLE_BLOCK"
                else:
                    growth = 0 if n == 0 and a.pass_number < 3 else min(8, max(2, 2*n))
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
                            accepted = admit(name, [sorted(f.before | {q}), *cert],
                                             {"kind": "native_search", "index": index, "reply": q})
                            if accepted:
                                event["result"] = "POSITIVE"
                                positive_queries += 1
                            else:
                                assert t["last_admission_unknown"]
                                event["public_check_time_cap"] = True
                with r.commit_section():
                    r.append(t["folder"]/"attempts.jsonl", event)
                    t["attempts"][index] += 1
                    if q is not None:
                        t["tried"].setdefault(index, set()).add(q)
                    queries += 1
                    if queries % 8 == 0:
                        for frame_name in names:
                            snapshot(frame_name)
                if queries % 8 == 0:
                    r.runtime.collect_and_check()
        except r.BudgetStop:
            stopped = True
        finally:
            # Snapshot before native handles are closed, after disarming the alarm.
            signal.setitimer(signal.ITIMER_REAL, 0)
            for name in names:
                snapshot(name)
            finite_candidates()
    assert r.runtime.state() == old_runtime
    check_inputs()
    check_loaded()
    gc.collect()
    print(json.dumps({"phase": "pass_done", "task": a.task, "pass": a.pass_number,
                      "candidate_only": True, "complete_source": False, "queries": queries,
                      "positive_queries": positive_queries, "budget_stopped": stopped,
                      **r.runtime.collect_and_check()}, sort_keys=True), flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--task", choices=("prepare", "h9"), required=True)
    parser.add_argument("--pass-number", type=int, choices=(1, 2, 3), default=1)
    parser.add_argument("--output", type=Path, required=True)
    main(parser.parse_args())
