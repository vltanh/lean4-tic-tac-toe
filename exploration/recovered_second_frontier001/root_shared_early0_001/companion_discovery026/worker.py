"""Two bounded endpoint-only passes over the remaining regular primary roots."""
if not __debug__:
    raise RuntimeError("Assertions required")

import argparse
import base64
from math import comb
from array import array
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
SEEDS = HERE/"seeds/mask_hints.json"
CAPACITY = HERE/"seeds/reply_hints.json"
TARGETS = HERE/"seeds/targets.json"
SCHEDULE = HERE/"seeds/query_schedule.json"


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


BASE = frozenset((0, 1, 60, 120))
BEFORE = frozenset((4, 30, 31, 33, 62, 91))
FRAMES = {"counter32": d.Frame("alternate30_counter32_h8", BASE | {34}, BEFORE | {32})}
FIXED = {}
RAW = 234136
MAX_SUPPORTS = 4096
target_data = read(TARGETS)
assert target_data["format"] == "PRIMARY026-UNION-RESIDUAL-TARGETS-V1"
assert target_data["candidate_only"] is True and target_data["complete_source"] is False
assert target_data["coverage_validity_inherited"] is False
f = FRAMES["counter32"]
assert f.nx == 8 and f.degree == 3 and f.total == RAW and len(f.variables) == 113
assert target_data["frame"] == f.spec()
mask = target_data["target_mask"]
assert set(mask) == {"encoding", "universe", "bytes", "sha256", "base64"}
assert mask["encoding"] == "LSB0-COLEX-BITSET-V1" and mask["universe"] == RAW and mask["bytes"] == 29267
assert isinstance(mask["base64"], str) and len(mask["base64"]) == 39024
SELECTED = base64.b64decode(mask["base64"], validate=True)
assert len(SELECTED) == mask["bytes"] and hashlib.sha256(SELECTED).hexdigest() == mask["sha256"]
assert base64.b64encode(SELECTED).decode("ascii") == mask["base64"]
selection = target_data["selection"]
assert selection == {"mode": "only_pinned_bitset", **{k: mask[k] for k in ("encoding", "universe", "bytes", "sha256")}}
SELECTION = {"counter32": selection}
TARGET_INDICES = array("I", (i for i in range(RAW) if SELECTED[i >> 3] & (1 << (i & 7))))
assert TARGET_INDICES.itemsize == 4 and len(TARGET_INDICES) == 170
assert mask["sha256"] == "724997c6b38bb7041ae9040b2f76f4020efc31bf0931bdd3666d40efffc67feb"
COUNTS = {"counter32": len(TARGET_INDICES)}
assert target_data["target_count"] == COUNTS["counter32"] == 170
assert target_data["prior_target_count"] == 60395 and target_data["prior_candidate_covered"] == 60225
assert target_data["prior_candidate_covered"]+COUNTS["counter32"] == target_data["prior_target_count"]
assert (target_data["prior_base_candidate_covered"], target_data["prior_residual_candidate_covered"],
        target_data["current020_additional_covered"], target_data["current021_additional_covered"],
        target_data["current022_additional_covered"], target_data["current023_additional_covered"],
        target_data["current024_additional_covered"], target_data["current025_additional_covered"]) == (53262, 6188, 469, 56, 30, 150, 36, 34)
assert target_data["accepted_primary_positions"] == 60225
assert target_data["accepted_source008_position_count"] == 34 and target_data["previous_accepted_primary_positions"] == 60191
assert target_data["accepted_positions_are_external_premises"] is True and target_data["accepted_sources_revalidated_here"] is False
assert target_data["query_scope"] == "regular_endpoint_only" and target_data["endpoint_only"] is True
assert target_data["unaccepted_prior_candidate_positions"] == 0
assert target_data["pending_source005_positions"] == 0 and target_data["pending_source006_positions"] == 0
assert target_data["source005_acceptance_assumed"] is False and target_data["source006_acceptance_assumed"] is False
assert target_data["prior_coverage_is_candidate_only"] is True
assert target_data["current_Coverage_prior_imports"] == 0
assert target_data["query_scope_from_prior_candidates"] is True
assert target_data["residual_only"] is True and target_data["full_revised_primary_domain"] is False
for flag in ("finite_books_materialized", "ordinary_opening_complete", "concrete_Lean_instance"):
    assert target_data[flag] is False
QUERY_ORDER = array("I", target_data["scan_order"])
assert QUERY_ORDER.itemsize == 4 and sorted(QUERY_ORDER) == list(TARGET_INDICES)
assert hashlib.sha256(encoded(list(QUERY_ORDER))).hexdigest() == target_data["scan_order_sha256"]
assert target_data["scan_order_rule"] == "H5_bundles_then_H6_regular_first_hard_queries_disabled"
assert tuple(QUERY_ORDER[:4]) == (113720, 117750, 13514, 50386)
assert target_data["hard_pair"] == [20, 100] and target_data["hard_pair_count"] == 100
HARD_TARGETS = frozenset(i for i in TARGET_INDICES if {20, 100} <= f.decode(i))
HARD_QUERY_CAP = 0
assert target_data["hard_query_cap_per_pass"] == HARD_QUERY_CAP
assert target_data["hard_growth_min_by_pass"] == [0, 0]
HARD_PREFIX = tuple(target_data["hard_prefix"])
assert len(HARD_TARGETS) == 100 and HARD_PREFIX == ()
assert target_data["hard_prefix_rule"] == "empty_hard_queries_disabled"
assert target_data["regular_query_count"] == 70 and target_data["hard_adaptive_search_separate"] is True
assert all(i not in HARD_TARGETS for i in QUERY_ORDER[:70])
assert frozenset(QUERY_ORDER[70:]) == HARD_TARGETS
assert target_data["hard_query_excluded_indices"] == sorted(HARD_TARGETS)
for subset, key, count in ((HARD_TARGETS, "hard_query_excluded_mask", 100),
                           (set(TARGET_INDICES)-HARD_TARGETS, "regular_query_mask", 70)):
    raw = bytearray(29267)
    for index in subset:
        raw[index >> 3] |= 1 << (index & 7)
    assert target_data[key] == {"encoding": "LSB0-COLEX-BITSET-V1", "universe": RAW,
        "bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest(), "set_bits": count}


ENDPOINT_RETRY = {"rule": "first_uncovered_visit_per_target_per_pass",
                  "replies_by_pass": [[20, 100], [100, 20]], "growth": 8, "cap_per_pass": 70}
assert target_data["endpoint_retry"] == ENDPOINT_RETRY
FINDER_SEED = {"base": 1513, "pass_stride": 811}
assert target_data["finder_seed"] == FINDER_SEED
assert target_data["proposal_refresh"] == {"prior_legal_endpoint_debt": 0,
    "prior_initial_hint_count": 1934, "current_hint_count": 1943, "new_masks_since_prior_initial": 9,
    "previous_finder_seeds": [8360, 9171], "finder_seeds_by_pass": [1513, 2324],
    "repeated_queries_explicit": True, "per_target_per_pass": 1, "remaining_endpoint_debt": 0}


def targeted(name, index):
    assert name == "counter32" and type(index) is int and 0 <= index < RAW
    return bool(SELECTED[index >> 3] & (1 << (index & 7)))


HINTS = read(CAPACITY)
assert HINTS["format"] == "ALTERNATE-O6-30-H8-CAPACITY-HINTS-V1"
assert HINTS["candidate_only"] is True and HINTS["complete_source"] is False
assert len(HINTS["scopes"]) == 2
RANKING, AXES, AXIS_COST = {}, {}, {}
for name, scope in [("counter32", HINTS["scopes"][0])]:
    assert scope["frame"] == FRAMES[name].spec()
    assert scope["available_free_cells_after_reply"] == 109 and scope["global_reply_count"] == 113
    ranking = scope["ranking"]
    assert len(ranking) == scope["allowed_global_replies"] == 78
    assert len({row["reply"] for row in ranking}) == len(ranking)
    assert all(type(row["reply"]) is int and row["reply"] in d.BOARD-FRAMES[name].base-FRAMES[name].before
               and row["axes"] == sorted(set(row["axes"])) and row["axes"]
               and all(type(axis) is int and axis in range(3) for axis in row["axes"])
               and len(row["totals"]) == 3 and all(type(n) is int and n >= 0 for n in row["totals"])
               for row in ranking)
    RANKING[name] = ranking
    AXES[name] = {row["reply"]: row["axes"] for row in ranking}
    AXIS_COST[name] = {row["reply"]: row["totals"] for row in ranking}


# This pinned sidecar schedules proposals; it cannot create a Coverage row.
HISTORICAL = read(SCHEDULE, 128 << 10)
assert set(HISTORICAL) == {"format", "candidate_only", "complete_source", "frame", "entries",
    "hard_targets_excluded_from_queries", "prior_coverage_imported", "prior_journal",
    "prior_validity_inherited", "prior_worker", "regular_targets", "selected_residual", "usage",
    "completed_attempts_may_repeat_replies"}
assert HISTORICAL["format"] == "PRIMARY026-HISTORICAL-QUERY-SCHEDULE-PROPOSAL-V1"
assert HISTORICAL["candidate_only"] is True and HISTORICAL["complete_source"] is False
assert HISTORICAL["prior_coverage_imported"] is False and HISTORICAL["prior_validity_inherited"] is False
assert HISTORICAL["completed_attempts_may_repeat_replies"] is True
assert target_data["historical_schedule_only"] is True
assert meta(SCHEDULE) == target_data["historical_query_schedule"]
assert HISTORICAL["frame"] == FRAMES["counter32"].spec()
assert HISTORICAL["selected_residual"] == {**mask, "set_bits": 170}
assert HISTORICAL["prior_journal"] == target_data["previous_query_journal"]
assert HISTORICAL["prior_worker"] == target_data["previous_query_worker"]
assert HISTORICAL["regular_targets"] == 70 and HISTORICAL["hard_targets_excluded_from_queries"] == 100
assert isinstance(HISTORICAL["entries"], list) and len(HISTORICAL["entries"]) == 70
assert [e["index"] for e in HISTORICAL["entries"]] == [i for i in TARGET_INDICES if i not in HARD_TARGETS]
positions = set()
for entry in HISTORICAL["entries"]:
    assert set(entry) == {"index", "x", "completed_attempts", "tried_replies", "last_growth", "prior_scan_position",
        "current025_queries", "current025_endpoint_retries_by_pass", "growth8_endpoint_replies_in025", "growth8_endpoint_replies_cumulative",
        "growth8_endpoint_debt", "repeated_attempts"}
    index, n = entry["index"], entry["completed_attempts"]
    assert type(index) is int and targeted("counter32", index) and index not in HARD_TARGETS
    x = FRAMES["counter32"].decode(index)
    assert entry["x"] == sorted(x) and type(n) is int and 19 <= n <= 27
    assert type(entry["last_growth"]) is int and entry["last_growth"] == 8
    prior_position = entry["prior_scan_position"]
    assert type(prior_position) is int and 0 <= prior_position < 104 and prior_position not in positions
    positions.add(prior_position)
    replies_seen = entry["tried_replies"]
    assert isinstance(replies_seen, list) and replies_seen == sorted(set(replies_seen)) and 1 <= len(replies_seen) <= n
    assert all(type(q) is int and q in AXES["counter32"] and q not in x | FRAMES["counter32"].before for q in replies_seen)
    assert type(entry["repeated_attempts"]) is int and entry["repeated_attempts"] == n-len(replies_seen)
    assert type(entry["current025_queries"]) is int and 8 <= entry["current025_queries"] <= 9
    assert 11 <= n-entry["current025_queries"] <= 18
    legal_endpoints = [q for q in (20, 100) if q not in x | FRAMES["counter32"].before]
    assert entry["growth8_endpoint_replies_in025"] == legal_endpoints
    assert entry["growth8_endpoint_replies_cumulative"] == legal_endpoints and entry["growth8_endpoint_debt"] == []
    prior_retries = entry["current025_endpoint_retries_by_pass"]
    assert isinstance(prior_retries, list) and len(prior_retries) == 2
    assert all(q is None or type(q) is int and q in legal_endpoints for q in prior_retries)
assert Counter(e["completed_attempts"] for e in HISTORICAL["entries"]) == {19: 17, 20: 5, 21: 10, 22: 14, 23: 15, 24: 2, 25: 4, 26: 2, 27: 1}
HISTORICAL_ATTEMPTS = sum(e["completed_attempts"] for e in HISTORICAL["entries"])
assert HISTORICAL_ATTEMPTS == 1513
assert sum(e["repeated_attempts"] for e in HISTORICAL["entries"]) == 402
assert sum(len(e["tried_replies"]) for e in HISTORICAL["entries"]) == 1111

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


assert xy_cell(90) == 90
for name, f in FRAMES.items():
    assert frozenset(map(xy_cell, f.base)) == f.base and frozenset(map(xy_cell, f.before)) == f.before
    assert all(targeted(name, f.index(frozenset(map(xy_cell, f.decode(i))))) for i in TARGET_INDICES)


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


def append_limited(path, event):
    caps = {"positive.jsonl": (2 << 20, 512),
            "attempts.jsonl": (2 << 20, 2048),
            "public_check_unknown.jsonl": (256 << 10, 1024)}
    cap, row_cap = caps[path.name]
    size = len(r.encoded(event))
    assert size <= row_cap
    if (path.stat().st_size if path.exists() else 0)+size > cap:
        raise r.BudgetStop()
    r.append(path, event)


def replies(name, x, rotation=0):
    f = FRAMES[name]
    status = d.status(x, f.before)
    assert status["kind"] != 1
    allowed = AXES[name]
    if status["holes"]:
        return [q for q in status["holes"] if q in allowed] if len(status["holes"]) == 1 else []
    leading = [20, 100]
    assert all(q in allowed for q in leading)
    rotation %= len(leading)
    preferred = leading[rotation:]+leading[:rotation]+[24, 104]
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

    name = a.task
    names = [name]
    f = FRAMES[name]
    original = read(SEEDS, 32 << 10)
    assert original["format"] == "PRIMARY025-FINDER-MASK-HINTS-V1"
    assert original["candidate_only"] is True and original["complete_source"] is False
    assert original["frame"] == f.spec()
    assert original["source_previous_hints"] == target_data["prior_finder_hints"]
    assert original["source_original025"] == target_data["original025"]
    assert original["hints_only"] is True and original["native_or_public_validity_inherited"] is False
    assert original["current_Coverage_prior_imports"] == 0
    assert original["mask_count"] == len(original["masks"]) == 1943
    assert original["masks"] == sorted(set(original["masks"]))
    assert all(type(h) is int and 0 <= h < 1 << 25 for h in original["masks"])
    # Hints can guide Finder proposals. They never create Coverage rows or tokens.
    imports = []
    all_masks = set(original["masks"])
    folder = a.output/name
    folder.mkdir(exist_ok=True)
    identity = {"candidate_only": True, "complete_source": False, "frame": f.spec(),
                "fixed_reply": None, "inputs": meta(HERE/"pins.json"),
                "target_selection": SELECTION[name], "target_count": COUNTS[name],
                "target_file": meta(TARGETS), "import_pool_sha256": r.digest(r.encoded(imports)),
                "search_scope": "literal_residual_only", "prior_coverage_imported": False,
                "finder_hint_file": meta(SEEDS), "finder_hint_mask_count": len(all_masks),
                "query_scope": "regular_endpoint_only", "query_target_count": 70, "held_out_hard_targets": 100,
                "historical_query_schedule": meta(SCHEDULE), "historical_completed_attempts": HISTORICAL_ATTEMPTS,
                "historical_schedule_only": True, "endpoint_retry": ENDPOINT_RETRY,
                "finder_seed": FINDER_SEED}
    lease = folder/"inputs.json"
    if lease.exists():
        assert read(lease) == identity
    else:
        r.atomic(lease, identity, immutable=True)
    saved = journals(folder/"positive.jsonl")
    history = journals(folder/"attempts.jsonl")
    frame_hash = r.digest(r.encoded(f.spec()))
    # Restore only scheduling counters, then replay this run's separate current journal.
    attempts = Counter({e["index"]: e["completed_attempts"] for e in HISTORICAL["entries"]})
    tried = {e["index"]: set(e["tried_replies"]) for e in HISTORICAL["entries"]}
    history_slots = set()
    for event in history:
        assert event["frame_sha256"] == frame_hash and targeted(name, event["index"])
        assert event["x"] == sorted(f.decode(event["index"]))
        assert event["index"] not in HARD_TARGETS
        assert type(event["pass"]) is int and 1 <= event["pass"] < a.pass_number <= 2
        slot = (event["pass"], event["index"])
        assert slot not in history_slots
        history_slots.add(slot)
        assert event["result"] in ("UNKNOWN", "POSITIVE")
        assert event["endpoint_retry"] is True and event["reply"] in (20, 100) and event["growth"] == 8
        assert event["reply"] not in set(event["x"]) | f.before
        attempts[event["index"]] += 1
        if type(event["reply"]) is int:
            tried.setdefault(event["index"], set()).add(event["reply"])
    assert len(history) <= 140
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
    queries = positive_queries = hard_queries = endpoint_retry_queries = 0
    endpoint_retry_seen = set()
    stopped = False
    limit_queries, seconds_per_query = 70, 1.5
    old_runtime = r.runtime.state()

    def targets_done():
        if "cover" not in t or t["covered_domain"] < COUNTS[name]:
            return False
        return all(t["cover"].get(i) for i in TARGET_INDICES)

    def snapshot(frame_name):
        assert frame_name == name
        if "cover" not in t:
            return
        cover = t["cover"]
        values, covered = cover.copy()
        assert covered == t["covered_domain"]
        unknown = bytearray((RAW+7)//8)
        missing = hard_missing = 0
        sample = []
        indices = TARGET_INDICES
        for index in indices:
            if not targeted(name, index):
                continue
            assert cover.flags[index] != 1
            if not values[index]:
                unknown[index >> 3] |= 1 << (index & 7)
                missing += 1
                hard_missing += index in HARD_TARGETS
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
                 "target_selection": SELECTION[name], "target_file": meta(TARGETS),
                 "domain_coverage": {"raw": RAW, "required": RAW-cover.flags.count(1), "covered": covered},
                 "candidate_covered_targets": COUNTS[name]-missing,
                 "unknown_bitset": bitset, "inputs": meta(HERE/"pins.json"),
                 "saved_selectors_used": False, "finite_books_materialized": False}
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
                  "hard_queries_this_pass": hard_queries, "hard_query_cap_per_pass": HARD_QUERY_CAP,
                  "endpoint_retry_queries_this_pass": endpoint_retry_queries,
                  "endpoint_retry_cap_per_pass": ENDPOINT_RETRY["cap_per_pass"],
                  "endpoint_retry_growth": ENDPOINT_RETRY["growth"],
                  "finder_seed_this_pass": FINDER_SEED["base"]+FINDER_SEED["pass_stride"]*(a.pass_number-1),
                  "query_scope": "regular_endpoint_only", "query_target_count": 70,
                  "query_unknown": missing-hard_missing, "held_out_hard_targets": 100,
                  "held_out_hard_unknown": hard_missing,
                  "rejected_actual_proposals": t["rejected"],
                  "public_check_unknowns": t["public_check_unknowns"],
                  "import_slice_seconds": 0, "public_check_cap_seconds": 3,
                  "import_complete": t["cursor"] == len(t["imports"]) == 0,
                  "prior_coverage_imported": False, "search_scope": "literal_residual_only",
                  "finder_hint_mask_count": original["mask_count"],
                  "historical_query_schedule": meta(SCHEDULE), "historical_completed_attempts": HISTORICAL_ATTEMPTS,
                  "historical_schedule_only": True,
                  "import_cursor": t["cursor"], "import_rows": len(t["imports"]),
                  "support_cap": MAX_SUPPORTS, "budget_stopped": stopped,
                  "seconds": time.monotonic()-started, "statistics": dict(cover.statistics),
                  "finite_books_materialized": False}
        r.atomic(folder/"candidates.json", table)
        r.atomic(folder/"state.json", {"identity": identity, "import_cursor": t["cursor"]})
        r.atomic(folder/"report.json", report)
        print(json.dumps({"phase": "snapshot", **report}, sort_keys=True), flush=True)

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
            stack.enter_context(r.deadline(170))
            t["cover"] = stack.enter_context(Coverage(f))
            assert all(flag != 1 for i, flag in enumerate(t["cover"].flags) if targeted(name, i))
            for row in t["old"]:
                admit(name, row, {"kind": "journal_replay"}, saved=True)
            t["journal_replayed"] = True
            assert not imports and t["cursor"] == 0
            with r.commit_section():
                snapshot(name)

            all_masks.update(h for row in t["supports"] for h in row[2])
            finder = stack.enter_context(engine.Finder(sorted(all_masks),
                        seed=FINDER_SEED["base"]+FINDER_SEED["pass_stride"]*(a.pass_number-1),
                        local_calls=200000, options=128))
            scan_cursor = 0

            def next_target():
                nonlocal scan_cursor
                for _ in range(len(QUERY_ORDER)):
                    index = QUERY_ORDER[scan_cursor % len(QUERY_ORDER)]
                    scan_cursor += 1
                    if index in HARD_TARGETS or index in endpoint_retry_seen:
                        continue
                    if not t["cover"].get(index):
                        return index
                return None

            while queries < limit_queries and not targets_done():
                index = next_target()
                if index is None:
                    break
                assert index not in HARD_TARGETS
                x = f.decode(index)
                n = attempts[index]
                choices = replies(name, x, a.pass_number-1)
                endpoints = [q for q in ENDPOINT_RETRY["replies_by_pass"][a.pass_number-1] if q in choices]
                assert len(endpoints) == 1 and index not in endpoint_retry_seen
                endpoint_retry = True
                q = endpoints[0]
                event = {"candidate_only": True, "frame_sha256": frame_hash, "index": index,
                         "x": sorted(x), "reply": q, "result": "UNKNOWN", "pass": a.pass_number,
                         "endpoint_retry": endpoint_retry}
                if q is None:
                    event["result"] = "NO_LEGAL_SINGLE_BLOCK"
                else:
                    growth = ENDPOINT_RETRY["growth"]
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
                                event["XY_admitted"] = admit(name, xy_row(row),
                                    {"kind": "XY_of_native_search", "index": index, "reply": q})
                            else:
                                assert t["last_admission_unknown"]
                                event["public_check_time_cap"] = True
                with r.commit_section():
                    append_limited(folder/"attempts.jsonl", event)
                    attempts[index] += 1
                    if q is not None:
                        tried.setdefault(index, set()).add(q)
                    queries += 1
                    if endpoint_retry:
                        endpoint_retry_seen.add(index)
                        endpoint_retry_queries += 1
                        assert endpoint_retry_queries == len(endpoint_retry_seen) <= ENDPOINT_RETRY["cap_per_pass"]
                    if index in HARD_TARGETS:
                        hard_queries += 1
                        assert hard_queries <= HARD_QUERY_CAP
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
    print(json.dumps({"phase": "pass_done", "task": a.task, "pass": a.pass_number,
                      "candidate_only": True, "complete_source": False, "queries": queries,
                      "positive_queries": positive_queries, "hard_queries": hard_queries,
                      "endpoint_retry_queries": endpoint_retry_queries,
                      "endpoint_retry_cap": ENDPOINT_RETRY["cap_per_pass"],
                      "finder_seed": FINDER_SEED["base"]+FINDER_SEED["pass_stride"]*(a.pass_number-1),
                      "hard_query_cap": HARD_QUERY_CAP, "budget_stopped": stopped,
                      **r.runtime.collect_and_check()}, sort_keys=True), flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--task", choices=("prepare", "counter32"), required=True)
    parser.add_argument("--pass-number", type=int, choices=(1, 2), default=1)
    parser.add_argument("--output", type=Path, required=True)
    main(parser.parse_args())
