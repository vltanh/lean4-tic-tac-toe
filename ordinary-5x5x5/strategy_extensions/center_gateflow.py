"""Check the first +2/-2 gate exchange on the actual cube geometry.

The result concerns only the 72 noncentral cycle-attached lines.  It does
not supply a strategy for the 13 central rays or the 24 mixed axes, nor a
closure theorem for subsequent exchanges.
"""

from collections import deque
from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
import json
import runpy

with redirect_stdout(StringIO()):
    geometry = runpy.run_path(str(Path(__file__).parents[1] / "core_structure/verify.py"))

MIXED = geometry["mixed"]
CORE = sorted((geometry["outer"] | geometry["inner"]) - {(2, 2, 2)})
CYCLES = sorted(geometry["cycles"], key=lambda c: sorted(c))
LINES = sorted(geometry["outer_noncentral"] | geometry["inner_noncentral"],
               key=lambda line: sorted(line))
CYCLE_LINES = [[i for i, line in enumerate(LINES) if line & MIXED <= cycle]
               for cycle in CYCLES]
CYCLE_OF = {p: i for i, cycle in enumerate(CYCLES) for p in cycle}
assert (len(CORE), len(CYCLES), len(LINES)) == (52, 18, 72)


class Flow:
    def __init__(self, n):
        self.adj = [[] for _ in range(n)]

    def add(self, a, b, capacity):
        edge = [b, capacity, len(self.adj[b])]
        self.adj[a].append(edge)
        self.adj[b].append([a, 0, len(self.adj[a]) - 1])
        return edge

    def maximum(self, source, sink):
        value = 0
        while True:
            parent = {source: None}
            queue = deque([source])
            while queue and sink not in parent:
                a = queue.popleft()
                for j, edge in enumerate(self.adj[a]):
                    if edge[1] and edge[0] not in parent:
                        parent[edge[0]] = (a, j)
                        queue.append(edge[0])
            if sink not in parent:
                return value
            node = sink
            while node != source:
                previous, index = parent[node]
                edge = self.adj[previous][index]
                edge[1] -= 1
                self.adj[node][edge[2]][1] += 1
                node = previous
            value += 1


def allocate(o_tail, promoted=None):
    """Return distinct gates, with one optional unanswered-X cycle.

    Every untouched cycle requests three gates on distinct edges.  Each
    cycle containing an O tail requests one gate on one of its two live
    edges.  The promoted cycle requests one gate on every edge and a
    second gate on one edge.  O tail marks must be in distinct cycles.
    """
    assert len({CYCLE_OF[p] for p in o_tail}) == len(o_tail)
    assert promoted not in {CYCLE_OF[p] for p in o_tail}
    killed = {i for i, line in enumerate(LINES) if line & o_tail}
    choices = CYCLE_LINES[promoted] if promoted is not None else (None,)
    for extra in choices:
        source = 18 + 72 + 52
        sink = source + 1
        flow = Flow(sink + 1)
        demand = 0
        for ci, local_lines in enumerate(CYCLE_LINES):
            live = [i for i in local_lines if i not in killed]
            requested = 5 if ci == promoted else 3 if len(live) == 4 else 1
            assert len(live) in (2, 4)
            demand += requested
            flow.add(source, ci, requested)
            for i in live:
                flow.add(ci, 18 + i, 1 + (i == extra))
        gate_edges = {}
        for i, line in enumerate(LINES):
            if i in killed:
                continue
            for j, point in enumerate(CORE):
                if point in line:
                    gate_edges[i, point] = flow.add(18 + i, 90 + j, 1)
        for j in range(len(CORE)):
            flow.add(90 + j, sink, 1)
        if flow.maximum(source, sink) != demand:
            continue
        gates = {i: {p for (j, p), edge in gate_edges.items() if j == i and edge[1] == 0}
                 for i in range(len(LINES))}
        all_gates = [p for group in gates.values() for p in group]
        assert len(all_gates) == len(set(all_gates)) == demand
        assert all(gates[i] <= LINES[i] for i in gates)
        for ci, local_lines in enumerate(CYCLE_LINES):
            counts = sorted(len(gates[i]) for i in local_lines if i not in killed)
            assert counts == ([1, 1, 1, 2] if ci == promoted else
                              [0, 1, 1, 1] if len(counts) == 4 else [0, 1])
        return gates
    return None


def check():
    counts = {}
    for first_o in ((0, 0, 1), (0, 1, 2)):
        assert allocate({first_o}) is not None
        checked = 0
        for x in sorted(MIXED):
            if CYCLE_OF[x] == CYCLE_OF[first_o]:
                continue
            choices = {q for line in geometry["mixed_lines"] if x in line for q in line
                       if CYCLE_OF[q] not in (CYCLE_OF[x], CYCLE_OF[first_o])}
            for second_o in choices:
                assert allocate({first_o, second_o}, CYCLE_OF[x]) is not None
                checked += 1
        counts[str(first_o)] = checked
    assert sorted(counts.values()) == [416, 448]
    return {
        "scope": "first gate exchange only, protecting the 72 noncentral attached lines",
        "free_core_cells": len(CORE),
        "initial_allocations": 2,
        "feasible_axis_replies_by_first_o": counts,
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    print(json.dumps(check(), indent=2, sort_keys=True))
