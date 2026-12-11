"""Exact source consumers for the conditional owned124 composition.

The constructor requires completed primary and selected104 source receipts.
This module is an adapter draft, not a completed whole-fifth theorem. Its
ordinary interface retains the exact forced reply and a finite pure child.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parent), str(HERE)]
from owned124_sources import source as s
ROOT, CASE, BOARD = s.ROOT, s.CASE, s.BOARD
B, O5, R = s.d.B, s.d.O5, s.d.R
O6 = O5 | {104}
U = B | {4}
from normal_owned124_double import strategy as old_double


def holes(x, o):
    return {next(iter(line - x)) for line in s.d.LINES
            if not line & o and len(line & x) == 4}


def policy_shape(policy):
    x, o = s.cells(policy['x']), s.cells(policy['o'])
    assert not x & o and not s.v.won(set(x))
    assert type(policy['remaining']) is int and policy['remaining'] >= 0
    if policy['mode'] == 'DRAW':
        assert policy['remaining'] == 0 and x | o == BOARD
        assert len(x) == 63 and len(o) == 62
    else:
        assert len(x) == len(o) and policy['mode'] != 'OWIN'
        assert (policy['mode'] == 'pure') == (policy['remaining'] == 0)
    return x, o


class Sources:
    """Completed pure providers and their exact ordinary forced-block lift.

The ordinary adapter's complete execution gate is still required before a
new whole-family claim. No candidate table or incomplete source is loaded.
"""
    def __init__(self, ghosts=(41, 83)):
        assert isinstance(ghosts, tuple) and ghosts and set(ghosts) <= {41, 83}
        assert len(set(ghosts)) == len(ghosts)
        self.main = {g: s.Family(g) for g in ghosts}
        self.inputs = {}
        for family in self.main.values():
            self.inputs.update(family.proof_inputs())
        self.double = old_double.Family()
        self.inputs.update(self.double.inputs)
        self._pin(CASE / 'normal_owned124_double/verified.json')
        uniform_pins = HERE / 'uniform_premise_pins.json'
        premise = s.read(uniform_pins)
        assert premise['format'] == 'OWNED124-UNIFORM-PREMISE-PINS-V1'
        assert premise['recorded_replay_hashes_match'] is True
        assert premise['completed_uniform_fifth_roots'] == 117
        self._include(premise['proof_inputs'])
        self._pin(uniform_pins)
        raw = s.read(CASE / 'strategy_extensions/uniform_endpoint_exception.json')
        assert raw['format'] == 'uniform-endpoint-exception-v1'
        self.uniform = {}
        for g in (41, 83):
            book = raw['books']['virtual' + str(g)]
            assert book['later'] == []
            rows = []
            for q, axis, masks in book['rows']:
                assert type(q) is int and q in BOARD - U - {g} - O6
                s.flat([axis, masks])
                oo = O6 | {q}
                mapped = s.v.ORIENTED[axis]
                local = frozenset(p for p in BOARD if masks[mapped[p] % 5] >> (mapped[p] // 5) & 1)
                assert not local & (U | {g} | oo)
                crossing = tuple(line for line in s.d.LINES if not line & oo and
                                 len({mapped[p] % 5 for p in line}) > 1)
                rows.append((q, axis, tuple(masks), local, crossing))
            self.uniform[g] = tuple(rows)
        special = HERE / 'special104'
        receipt = s.read(special / 'verified.json')
        assert receipt['format'] == 'OWNED124-SPECIAL104-VERIFIED-V1'
        assert receipt['complete'] is True and receipt['required'] == 32
        assert receipt['post_round'] == 7 and receipt['maximum_remaining'] == 2
        assert receipt['fresh_actual_terminal_checks'] is True and receipt['no_virtual_OWIN'] is True
        self._include(receipt['proof_inputs'])
        self._pin(special / 'verified.json')
        self.special = s.read(special / 'catalog.json')['entries']
        assert len(self.special) == 32
        task = s.read(HERE / 'selected104_tasks.json')
        required = {frozenset(row['x']): row['index'] for row in task['targets']}
        assert len(required) == 32
        self.special_index = {}
        self.special_depths = receipt['depth_by_index']
        self.depths = {}
        for key, node in self.special.items():
            assert str(int(key)) == key
            x, o = s.cells(node['x']), s.cells(node['o'])
            assert len(x) == len(o) == 7 and B | {104} <= x
            assert o == O5 | {41, 83} and required[x] == int(key)
            self.special_index[x] = int(key)
            depth = self._node_depth(node, x, o)
            assert depth == self.special_depths[key] and 1 <= depth <= 2
        self._pin(HERE / 'selected104_tasks.json')
        self._pin(Path(__file__))
        for relative in tuple(self.inputs):
            for parent in (ROOT / relative).parents:
                if parent == ROOT:
                    break
                init = parent / '__init__.py'
                if init.is_file():
                    self._pin(init)
        self.pin_check()

    def _pin(self, path):
        self.inputs[str(path.relative_to(ROOT))] = s.meta(path)

    def _include(self, pins):
        for relative, pin in pins.items():
            assert s.meta(ROOT / relative) == pin, relative
            if relative in self.inputs:
                assert self.inputs[relative] == pin
            self.inputs[relative] = pin

    def pin_check(self):
        assert all(s.meta(ROOT / relative) == pin for relative, pin in self.inputs.items())
        for family in self.main.values():
            family.pin_check()
        self.double.pin_check()

    def proof_inputs(self):
        self.pin_check()
        return dict(self.inputs)

    def _node_depth(self, node, x, o):
        assert isinstance(node, dict) and set(node) == {'x', 'o', 'book', 'unknown'}
        assert node['x'] == sorted(x) and node['o'] == sorted(o) and node['unknown'] == []
        assert len(x) == len(o) and not x & o and not s.v.won(set(x))
        book = s.v.indexed_book(node['book'])
        assert set(book) == BOARD - x - o
        result = 1
        for xp, (q, child) in book.items():
            assert type(q) is int and q in BOARD - x - o - {xp}
            xx, oo = x | {xp}, o | {q}
            assert not s.v.won(set(xx))
            if isinstance(child, dict):
                result = max(result, 1 + self._node_depth(child, xx, oo))
            else:
                s.flat(child)
        self.depths[id(node)] = result
        return result

    def _special_node(self, index, path):
        assert str(index) in self.special and isinstance(path, list)
        node = self.special[str(index)]
        for xp in path:
            assert type(xp) is int and str(xp) in node['book']
            node = node['book'][str(xp)][1]
            assert isinstance(node, dict)
        return node

    def _special_policy(self, index, path):
        node = self._special_node(index, path)
        return {'mode': 'owned124_special104', 'remaining': self.depths[id(node)],
                'x': list(node['x']), 'o': list(node['o']), 'index': index, 'path': list(path)}

    def uniform_lookup(self, ghost, raw, required_reply=None):
        x = s.cells(raw)
        assert ghost in (41, 83) and len(x) == 7 and U | {ghost} <= x
        mate = 124 - ghost
        assert not x & O6 and mate not in x and not s.v.won(set(x))
        forced = holes(x, O6)
        assert len(forced) <= 1
        q = next(iter(forced)) if forced else mate
        if required_reply is not None:
            assert q == required_reply
        for reply, axis, masks, local, crossing in self.uniform[ghost]:
            if reply != q or local & x:
                continue
            if not s.v.covers_twice(crossing, BOARD - x - O6 - {q} - local):
                continue
            cert = [axis, list(masks)]
            s.v.check_cert(set(x), set(O6 | {q}), cert)
            return q, cert
        raise AssertionError('The completed uniform premise has no applicable literal row')

    def primary(self, ghost, raw):
        x = s.cells(raw)
        assert ghost in self.main and len(x) == 7 and B | {ghost} <= x
        final = O5 | (R - {ghost})
        assert not x & final and not holes(x, final) and not s.v.won(set(x))
        if 4 in x:
            q, cert = self.uniform_lookup(ghost, x, 124 - ghost)
            assert O6 | {q} == final
            return s.pure_policy(x, final, cert)
        return self.main[ghost].policy(x)

    def completion(self, ghost, raw):
        x = s.cells(raw)
        if ghost in (41, 83):
            return self.primary(ghost, x)
        assert ghost == 104 and x in self.special_index
        return self._special_policy(self.special_index[x], [])

    def ordinary(self, ghost, raw):
        """Actual O7 reply at X7 containing B+ghost, before O6=O5+104."""
        x = s.cells(raw)
        assert ghost in self.main and len(x) == 7 and B | {ghost} <= x
        assert not x & O6 and not s.v.won(set(x))
        mate = 124 - ghost
        if mate in x:
            q, cert = self.double.lookup(x)
            return q, s.pure_policy(x, O6 | {q}, cert)
        if 4 in x:
            q, cert = self.uniform_lookup(ghost, x)
            return q, s.pure_policy(x, O6 | {q}, cert)
        family = self.main[ghost]
        index = family.frame.index_of(x)
        if family.flags[index] == 0:
            return mate, family.policy(x)
        assert family.flags[index] == 2
        h, = holes(x, O6)
        assert h != mate and h in BOARD - x - O6
        assert max(len(line & x) for line in s.d.LINES if not line & (O6 | {h})) <= 2
        return h, {'mode': 'owned124_primary_block', 'remaining': 1,
                   'x': sorted(x), 'o': sorted(O6 | {h}), 'ghost': ghost, 'index': index}

    def _blocked_step(self, policy, xp):
        x, o = policy_shape(policy)
        ghost, index = policy['ghost'], policy['index']
        h, expected = self.ordinary(ghost, x)
        assert expected == policy and self.main[ghost].frame.index_of(x) == index
        assert type(xp) is int and xp in BOARD - x - o
        xx = x | {xp}
        assert not s.v.won(set(xx)) and not holes(xx, o)
        mate = 124 - ghost
        if xp == mate:
            for erased in sorted(x - B - {ghost}):
                shadow = xx - {erased}
                q, cert = self.double.lookup(shadow)
                if q in xx:
                    continue
                r, child = s.pure_step(s.pure_policy(shadow, O6 | {q}, cert), erased)
                assert r is not None
                if q == h:
                    actual = r
                else:
                    assert r == h
                    actual = q
                assert policy_shape(child) == (xx, o | {actual})
                return actual, child
            raise AssertionError('No exact completed double-source insertion')
        virtual_o = O6 | {mate}
        assert holes(xx, virtual_o) == {h}
        for erased in sorted(xx - B - {ghost}):
            shadow = xx - {erased}
            if s.v.won(set(shadow)) or holes(shadow, virtual_o):
                continue
            if 4 not in shadow:
                frame = self.main[ghost].frame
                if self.main[ghost].flags[frame.index_of(shadow)] != 0:
                    continue
            source = self.primary(ghost, shadow)
            r, child = s.pure_step(source, erased)
            assert r == h and policy_shape(child) == (xx, o | {mate})
            return mate, child
        raise AssertionError('No exact pure-primary insertion')

    def step(self, policy, xp):
        policy = deepcopy(policy)
        x, o = policy_shape(policy)
        assert policy['mode'] != 'DRAW' and type(xp) is int and xp in BOARD - x - o
        if policy['mode'] == 'pure':
            return s.pure_step(policy, xp)
        if policy['mode'] == 'owned124_primary_block':
            return self._blocked_step(policy, xp)
        assert policy['mode'] == 'owned124_special104'
        index, path = policy['index'], policy['path']
        assert policy == self._special_policy(index, path)
        node = self._special_node(index, path)
        q, child = node['book'][str(xp)]
        xx, oo = x | {xp}, o | {q}
        assert q in BOARD - xx - o and not s.v.won(set(xx))
        if isinstance(child, dict):
            result = self._special_policy(index, path + [xp])
        else:
            result = s.pure_policy(xx, oo, child)
        assert policy_shape(result) == (xx, oo) and result['remaining'] < policy['remaining']
        return q, result
