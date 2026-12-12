#!/usr/bin/env python3
"""Bounded positive-only ordinary attack search; misses are never values."""
if not __debug__:
    raise RuntimeError("Assertions required")
import hashlib
import json
import os
import signal
import time

import verify as checker

FULL = (1 << 125) - 1


class Budget(Exception):
    pass


def bits(value):
    while value:
        low = value & -value
        yield low.bit_length() - 1
        value ^= low


def block_signals():
    return signal.pthread_sigmask(signal.SIG_BLOCK, {signal.SIGTERM, signal.SIGINT})


def restore_signals(old):
    signal.pthread_sigmask(signal.SIG_SETMASK, old)


class Attack:
    def __init__(self, geometry, journal, stopped=lambda: False):
        self.geometry = geometry
        self.lines = tuple(sum(1 << p for p in line) for line in geometry["lines"])
        self.templates = tuple(
            (sum(1 << p for p in row["x_core"]), 1 << row["play"],
             sum(1 << p for p in set().union(*map(set, row["lines"]))))
            for row in geometry["two_core"]["adjacent_edge_fork_templates"])
        self.journal = journal
        self.stopped = stopped
        self.nodes = {}
        self.checker = checker.Checker(self.nodes)
        self.proved = {}
        self.misses = set()
        self.total_visits = 0
        self.attempt_visits = 0
        self.deadline = 0
        self.node_limit = 0
        self.max_proof_nodes = 2500
        self.max_journal_bytes = 8 << 20
        self.journal_bytes = 0
        self.miss_cap = 100000
        self.beam = 12
        self.seed = 0
        self.preferred = {}
        self.root_choices = {}
        self.callback = lambda: None
        self.recovered_bytes = 0

    def replay(self):
        """Every complete prior record is freshly checked; no miss cache is trusted."""
        if not self.journal.exists():
            return {"records": 0, "complete_bytes": 0, "trailing_bytes": 0}
        raw = self.journal.read_bytes()
        complete = raw.rfind(b"\n") + 1
        assert len(raw) <= 128 << 20
        if complete < len(raw):
            suffix = self.journal.with_name("interrupted_suffix." +
                                          hashlib.sha256(raw[complete:]).hexdigest() + ".bin")
            if not suffix.exists():
                with suffix.open("xb") as stream:
                    stream.write(raw[complete:])
                    stream.flush()
                    os.fsync(stream.fileno())
        records = 0
        offset = 0
        for line in raw[:complete].splitlines(keepends=True):
            if self.stopped():
                raise Budget("Interrupted during fresh journal replay")
            row = json.loads(line)
            assert set(row) == {"id", "node"}
            ident, node = row["id"], row["node"]
            assert ident == checker.node_id(node)
            if ident in self.nodes:
                assert self.nodes[ident] == node
            else:
                assert len(self.nodes) < self.max_proof_nodes
                self.nodes[ident] = node
                depth = self.checker.check(ident)
                key = (int(node["x"], 16), int(node["o"], 16))
                old = self.proved.get(key)
                if old is None or depth < old[1]:
                    self.proved[key] = (ident, depth)
            offset += len(line)
            self.recovered_bytes = offset
            records += 1
        # Only after every complete record was rechecked may a torn suffix be removed.
        if complete < len(raw):
            old_mask = block_signals()
            try:
                with self.journal.open("r+b") as stream:
                    stream.truncate(complete)
                    stream.flush()
                    os.fsync(stream.fileno())
            finally:
                restore_signals(old_mask)
        self.journal_bytes = complete
        return {"records": records, "complete_bytes": complete,
                "trailing_bytes": len(raw) - complete}

    def won(self, marks):
        return any(marks & line == line for line in self.lines)

    def finishers(self, own, other):
        result = 0
        for line in self.lines:
            if line & other:
                continue
            missing = line & ~own
            if missing and not missing & (missing - 1):
                result |= missing
        return result

    def tick(self):
        self.total_visits += 1
        self.attempt_visits += 1
        if (self.stopped() or self.attempt_visits > self.node_limit
                or time.monotonic() >= self.deadline):
            raise Budget("Search budget reached")
        if self.total_visits % 1024 == 0:
            self.callback()

    def ranks(self, own, other):
        scores = [0] * 125
        for line in self.lines:
            if not line & other:
                weight = 1 << (3 * (line & own).bit_count())
                for p in bits(line & ~(own | other)):
                    scores[p] += weight
            if not line & own:
                count = (line & other).bit_count()
                weight = (1 << (3 * count)) if count >= 2 else 1
                for p in bits(line & ~(own | other)):
                    scores[p] += weight // 2
        for core, shared, support in self.templates:
            if support & other:
                continue
            held = (core & own).bit_count()
            bonus = 1 << max(0, 2 * held - 2)
            if not shared & (own | other):
                scores[shared.bit_length() - 1] += bonus
            if shared & own:
                bonus *= 4
            for p in bits(core & ~(own | other)):
                scores[p] += bonus
        return scores

    def order(self, own, other):
        scores = self.ranks(own, other)
        salt = self.seed ^ (own & ((1 << 64) - 1)) ^ (other >> 61)
        def noise(p):
            z = (salt ^ (p * 0x9e3779b97f4a7c15)) & ((1 << 64) - 1)
            z = ((z ^ (z >> 30)) * 0xbf58476d1ce4e5b9) & ((1 << 64) - 1)
            return z ^ (z >> 27)
        return sorted(bits(FULL ^ (own | other)),
                      key=lambda p: (-scores[p], noise(p), p))

    def admit(self, node):
        ident = checker.node_id(node)
        if ident in self.nodes:
            assert self.nodes[ident] == node
            return ident
        if len(self.nodes) >= self.max_proof_nodes:
            raise Budget("Proof-node cap reached")
        row = json.dumps({"id": ident, "node": node}, sort_keys=True,
                         separators=(",", ":")).encode() + b"\n"
        if self.journal_bytes + len(row) > self.max_journal_bytes:
            raise Budget("Positive journal byte cap reached")
        # This independent physical-board check must finish before durable admission.
        self.nodes[ident] = node
        try:
            depth = self.checker.check(ident)
        except BaseException:
            self.nodes.pop(ident, None)
            raise
        old_mask = block_signals()
        try:
            with self.journal.open("ab", buffering=0) as stream:
                offset = 0
                while offset < len(row):
                    count = stream.write(row[offset:])
                    assert count
                    offset += count
                os.fsync(stream.fileno())
            self.journal_bytes += len(row)
            key = (int(node["x"], 16), int(node["o"], 16))
            old = self.proved.get(key)
            if old is None or depth < old[1]:
                self.proved[key] = (ident, depth)
        finally:
            restore_signals(old_mask)
        return ident

    def prove(self, x, o, left):
        self.tick()
        key = (x, o)
        known = self.proved.get(key)
        if known is not None and known[1] <= left:
            return known[0]
        if left <= 0 or self.won(x) or self.won(o):
            return None
        assert not x & o and x.bit_count() == o.bit_count()
        misses = (x, o, left)
        if misses in self.misses:
            return None
        own_tips = self.finishers(x, o)
        common = {"x": hex(x), "o": hex(o)}
        if own_tips:
            p = next(bits(own_tips))
            return self.admit({**common, "kind": "win", "play": p})
        if left == 1:
            return None
        enemy_tips = self.finishers(o, x)
        if enemy_tips.bit_count() > 1:
            return None
        if enemy_tips:
            candidates = list(bits(enemy_tips))
        else:
            candidates = self.order(x, o)
            choices = self.root_choices.get(key)
            if choices is not None:
                candidates = [p for p in candidates if p in choices]
            preferred = self.preferred.get(key, [])
            candidates = list(dict.fromkeys([p for p in preferred if p in candidates] + candidates))
            if choices is None:
                candidates = candidates[:self.beam]
        for p in candidates:
            self.tick()
            after = x | 1 << p
            if self.finishers(o, after):
                continue
            tips = self.finishers(after, o)
            if tips.bit_count() >= 2:
                return self.admit({**common, "kind": "fork", "play": p,
                                   "tips": sorted(list(bits(tips))[:2])})
            if tips:
                q = next(bits(tips))
                child = self.prove(after, o | 1 << q, left - 1)
                if child is not None:
                    return self.admit({**common, "kind": "force", "play": p,
                                       "hole": q, "child": child})
                continue
            children = {}
            # Every legal O reply is included. Only their order is heuristic.
            for q in self.order(o, after):
                child = self.prove(after, o | 1 << q, left - 1)
                if child is None:
                    break
                children[str(q)] = child
            else:
                if children:
                    return self.admit({**common, "kind": "branch", "play": p,
                                       "children": children})
        if len(self.misses) >= self.miss_cap:
            self.misses.clear()
        self.misses.add(misses)
        return None

    def attempt(self, x, o, left, beam, seed, seconds, nodes):
        assert left >= 0 and beam > 0 and seconds > 0 and nodes > 0
        self.deadline = time.monotonic() + seconds
        self.node_limit = nodes
        self.attempt_visits = 0
        self.beam, self.seed = beam, seed
        self.misses.clear()  # Beam/profile-specific misses are never portable facts.
        started = time.monotonic()
        found = None
        reason = "Selective search finished without a positive proof"
        try:
            found = self.prove(x, o, left)
        except Budget as error:
            reason = str(error)
        return {"status": "PROVED_X_WIN" if found else "UNKNOWN",
                "root": found, "visits": self.attempt_visits,
                "seconds": time.monotonic() - started,
                "remaining_x_limit": left, "beam": beam, "seed": seed,
                "reason": "Fresh independent DAG admission" if found else reason}
