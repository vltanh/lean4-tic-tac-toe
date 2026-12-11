"""Exact compressed early104 H8 geometry; no source certificate premise.

The common reply is O7=100 when legal and not forced.  The own100 split
91/31 is a candidate grouping only; a completed source is still required.
All H8 states, including forced and fork states, are retained when reachable.
"""
if not __debug__:
    raise RuntimeError("Assertions required")

from collections import Counter
from itertools import combinations, product
from math import comb
from pathlib import Path
import argparse
import hashlib
import json
import time

HERE = Path(__file__).resolve().parent
BOARD = frozenset(range(125))
ALL = (1 << 125)-1


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()


def bitset(cells):
    return sum(1 << p for p in cells)


def cells(bits):
    result = []
    while bits:
        low = bits & -bits
        result.append(low.bit_length()-1)
        bits ^= low
    return result


def generate_lines():
    lines = set()
    for start in product(range(5),repeat=3):
        for step in product((-1,0,1),repeat=3):
            if not any(step) or next(t for t in step if t) != 1:
                continue
            if all(0 <= start[j]+4*step[j] < 5 for j in range(3)):
                lines.add(frozenset(sum((start[j]+k*step[j])*(25,5,1)[j]
                                        for j in range(3)) for k in range(5)))
    # Independent endpoint construction.
    other = set()
    coordinates = [(p//25,p//5%5,p%5) for p in range(125)]
    for a,b in combinations(range(125),2):
        delta = tuple(coordinates[b][j]-coordinates[a][j] for j in range(3))
        if all(v in (-4,0,4) for v in delta):
            other.add(frozenset(sum((coordinates[a][j]+k*delta[j]//4)*(25,5,1)[j]
                                    for j in range(3)) for k in range(5)))
    assert len(lines) == 109 and lines == other
    return tuple(sorted((bitset(e) for e in lines)))


LINES = generate_lines()


def live(o):
    return tuple(e for e in LINES if not e & o)


def tactical(x,targets):
    holes, tails, maximum = set(),[],0
    for e in targets:
        n = (e & x).bit_count()
        maximum = max(maximum,n)
        if n == 4:
            holes.add((e & ~x).bit_length()-1)
        elif n == 3:
            tails.append(e & ~x)
    neighborhoods = {a | b for i,a in enumerate(tails) for b in tails[:i]
                     if a != b and a & b}
    if maximum == 5:
        kind = "X_win"
    elif len(holes) > 1:
        kind = "multiple_fours"
    elif holes:
        kind = "single_four"
    elif neighborhoods:
        kind = "quiet_fork"
    else:
        kind = "quiet"
    blocks = ALL
    for n in neighborhoods:
        blocks &= n
    return {"kind":kind,"holes":sorted(holes),"maximum":maximum,
            "fork_neighborhoods":sorted(neighborhoods),
            "fork_preemptions":cells(blocks) if neighborhoods else []}


def colex(n,degree):
    if degree == 0:
        yield ()
        return
    for last in range(degree-1,n):
        for prefix in colex(last,degree-1):
            yield prefix+(last,)


def frame(ghost):
    assert ghost in (63,123)
    base = frozenset({0,1,4,104,ghost})
    before = frozenset({3,20,33,62,93,186-ghost})
    variables = tuple(sorted(BOARD-base-before))
    assert len(variables) == 114
    rows = []
    for index,ij in enumerate(colex(114,2)):
        assert index == ij[0]+comb(ij[1],2)
        x = base | {variables[i] for i in ij}
        status = tactical(bitset(x),live(bitset(before)))
        assert status["kind"] in ("quiet","single_four")
        if status["holes"]:
            q, = status["holes"]
            name = "forced_"+str(q)
        elif 100 not in x:
            q,name = 100,"main100"
        elif 91 not in x:
            q,name = 91,"own100_reply91"
        else:
            q,name = 31,"own100_and91_reply31"
        assert q in BOARD-x-before
        rows.append({"index":index,"x":x,"xb":bitset(x),"status":status,
                     "reply":q,"group":name})
    assert len(rows) == 6441
    assert Counter(r["status"]["kind"] for r in rows) == {"quiet":6435,"single_four":6}
    assert Counter(r["group"] for r in rows)["main100"] == 6322
    assert sum(100 in r["x"] for r in rows) == 113
    return {"ghost":ghost,"base":base,"before":before,"variables":variables,"parents":rows}


def groups(f):
    by_name = {}
    for row in f["parents"]:
        by_name.setdefault(row["group"],[]).append(row)
    result = []
    for name,parents in sorted(by_name.items()):
        q = parents[0]["reply"]
        assert all(p["reply"] == q for p in parents)
        base = frozenset.intersection(*(p["x"] for p in parents))
        o = f["before"] | {q}
        variables = tuple(sorted(BOARD-base-o))
        degree = 8-len(base)
        assert 1 <= degree <= 3
        result.append({"name":name,"reply":q,"base":base,"o":o,
                       "variables":variables,"degree":degree,"parents":parents})
    return result


def raw_roots(group):
    base = bitset(group["base"])
    variables = group["variables"]
    for index,positions in enumerate(colex(len(variables),group["degree"])):
        assert index == sum(comb(p,j+1) for j,p in enumerate(positions))
        extra = tuple(variables[p] for p in positions)
        yield index,base | bitset(extra),extra


def group_census(f,group):
    parent_by_bits = {p["xb"]:p["index"] for p in group["parents"]}
    assert len(parent_by_bits) == len(group["parents"])
    ob = bitset(group["o"])
    targets = live(ob)
    kinds,weighted,multiplicities,maximum = Counter(),Counter(),Counter(),Counter()
    postblock_max,postblock_kinds,preemption_sizes = Counter(),Counter(),Counter()
    all_raw,ordered,required = 0,0,0
    excluded,bad,forced_states,fork_states = [],[],[],[]
    parent_calls = Counter()
    source_digest,binding_digest = hashlib.sha256(),hashlib.sha256()
    for index,xb,extra in raw_roots(group):
        all_raw += 1
        predecessors = sorted(parent_by_bits[xb ^ (1<<p)] for p in extra
                              if xb ^ (1<<p) in parent_by_bits)
        status = tactical(xb,targets)
        if not predecessors:
            excluded.append({"index":index,"x8":cells(xb),"kind":status["kind"],
                             "holes":status["holes"]})
            continue
        n = len(predecessors)
        assert status["kind"] != "X_win", (group["name"],index,status)
        required += 1
        ordered += n
        kinds[status["kind"]] += 1
        weighted[status["kind"]] += n
        multiplicities[n] += 1
        maximum[status["maximum"]] += 1
        for p in predecessors:
            parent_calls[p] += 1
        source_digest.update(encoded([index,xb,status["kind"],status["holes"]]))
        binding_digest.update(encoded([index,predecessors]))
        if status["kind"] == "multiple_fours":
            bad.append({"index":index,"x8":cells(xb),"reason":"multiple_immediate_X_holes",
                        "holes":status["holes"],"parent_indices":predecessors})
        if status["kind"] == "single_four":
            hole, = status["holes"]
            post = tactical(xb,tuple(e for e in targets if not e & (1<<hole)))
            postblock_max[post["maximum"]] += 1
            postblock_kinds[post["kind"]] += 1
            record = {"index":index,"x8":cells(xb),"forced_O8":hole,
                      "parent_indices":predecessors,"after_block_maximum":post["maximum"],
                      "after_block_kind":post["kind"]}
            forced_states.append(record)
            if post["kind"] != "quiet":
                bad.append({**record,"reason":"forced_reply_leaves_a_tactical_fork_or_four"})
        if status["fork_neighborhoods"]:
            available_preemptions = [p for p in status["fork_preemptions"]
                                    if not ((xb|ob) & (1<<p))]
            if not status["holes"]:
                for q in available_preemptions:
                    assert tactical(xb,tuple(e for e in targets if not e & (1<<q)))["kind"] == "quiet"
            preemption_sizes[len(available_preemptions)] += 1
            fork_states.append({"index":index,"x8":cells(xb),"kind":status["kind"],
                                "parent_indices":predecessors,
                                "preemptions":available_preemptions,
                                "fork_neighborhoods":[cells(n) for n in status["fork_neighborhoods"]]})
            if not status["holes"] and not available_preemptions:
                bad.append({"index":index,"x8":cells(xb),"reason":"no_single_move_preempts_all_quiet_forks",
                            "parent_indices":predecessors})
    assert all_raw == comb(len(group["variables"]),group["degree"])
    assert set(parent_calls) == set(parent_by_bits.values())
    assert set(parent_calls.values()) == {111}
    assert ordered == 111*len(group["parents"])
    for row in group["parents"]:
        assert tactical(row["xb"],targets)["kind"] == "quiet"
    return {
        "name":group["name"],"actual_O7":group["reply"],
        "fixed_x":sorted(group["base"]),"before_o7":sorted(group["o"]),
        "degree":group["degree"],"variables":list(group["variables"]),
        "H7_parent_count":len(group["parents"]),
        "H7_parent_indices":[r["index"] for r in group["parents"]],
        "raw_H8_states":all_raw,"required_unique_H8_states":required,
        "ordered_H7_H8_bindings":ordered,"every_parent_has_111_children":True,
        "multiplicity_counts":dict(sorted(multiplicities.items())),
        "tactical_counts":dict(sorted(kinds.items())),
        "ordered_tactical_counts":dict(sorted(weighted.items())),
        "maximum_live_X_counts":dict(sorted(maximum.items())),
        "excluded_unreachable_H8":excluded,
        "forced_block_maximum_counts":dict(sorted(postblock_max.items())),
        "forced_block_tactical_counts":dict(sorted(postblock_kinds.items())),
        "fork_preemption_size_counts":dict(sorted(preemption_sizes.items())),
        "forced_H8_states":forced_states,"fork_H8_states":fork_states,
        "tactical_obstructions":bad,
        "source_domain_sha256":source_digest.hexdigest(),
        "ordered_binding_sha256":binding_digest.hexdigest(),
    }


def run():
    report = {"format":"EARLY104-COMPRESSED-H8-GEOMETRY-V1",
              "complete_source":False,"complete_guard":False,
              "source_search_performed":False,"ordinary_loss_claimed":False,
              "own100_replies_are_proposed_grouping_only":True,
              "line_count":len(LINES),"frames":{}}
    for ghost in (63,123):
        f = frame(ghost)
        grouped = groups(f)
        assert len(grouped) == 9 and len({tuple(sorted(g["o"]))for g in grouped}) == 9
        entries = {g["name"]:group_census(f,g) for g in grouped}
        main = entries["main100"]
        assert main["raw_H8_states"] == 234136 and main["required_unique_H8_states"] == 234134
        assert len(main["excluded_unreachable_H8"]) == 2
        assert all(e["kind"] == "X_win" for e in main["excluded_unreachable_H8"])
        assert main["tactical_counts"] == {"quiet":233416,"quiet_fork":6,"single_four":712}
        assert main["multiplicity_counts"] == {2:660,3:233474}
        assert all(26 in e["preemptions"] for e in main["fork_H8_states"])
        assert entries["own100_reply91"]["tactical_counts"] == {"quiet":6197,"quiet_fork":4,"single_four":15}
        assert all(52 in e["preemptions"] for e in entries["own100_reply91"]["fork_H8_states"])
        assert all(not g["excluded_unreachable_H8"] for n,g in entries.items()if n != "main100")
        forced = [{"index":r["index"],"x7":sorted(r["x"]),"forced_O7":r["reply"]}
                  for r in f["parents"] if r["status"]["holes"]]
        summary = {"base_x5":sorted(f["base"]),"before_o6":sorted(f["before"]),
                   "H7_states":6441,"H7_quiet":6435,"H7_single_fours":6,
                   "H7_X_wins":0,"H7_multiple_fours":0,"H7_quiet_forks":0,
                   "H7_own100":113,"forced_H7":forced,"groups":entries,
                   "required_unique_H8_states":sum(g["required_unique_H8_states"]for g in entries.values()),
                   "ordered_H7_H8_bindings":sum(g["ordered_H7_H8_bindings"]for g in entries.values()),
                   "tactical_obstructions":sum(len(g["tactical_obstructions"])for g in entries.values())}
        assert summary["ordered_H7_H8_bindings"] == 6441*111
        assert sum(g["H7_parent_count"]for g in entries.values()) == 6441
        assert summary["required_unique_H8_states"] == 241127
        assert summary["tactical_obstructions"] == 0
        report["frames"][str(ghost)] = summary
        print(json.dumps({"ghost":ghost,"required_H8":summary["required_unique_H8_states"],
                          "bindings":summary["ordered_H7_H8_bindings"],
                          "obstructions":summary["tactical_obstructions"],
                          "main100":entries["main100"]["tactical_counts"]},sort_keys=True),flush=True)
    path = Path(__file__).resolve()
    raw = path.read_bytes()
    report["input"] = {"file":path.name,"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}
    return report


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--report",type=Path,default=HERE/"continuation_geometry.json")
    args = parser.parse_args()
    started = time.monotonic()
    result = run()
    raw = encoded(result)
    if args.report.exists():
        assert args.report.read_bytes() == raw
    else:
        args.report.write_bytes(raw)
    print(json.dumps({"report":str(args.report),"sha256":hashlib.sha256(raw).hexdigest(),
                      "bytes":len(raw),"seconds":time.monotonic()-started},sort_keys=True),flush=True)
