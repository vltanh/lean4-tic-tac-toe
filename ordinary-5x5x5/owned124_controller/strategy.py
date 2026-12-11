"""Actual fifth controller, conditional until its independent gate completes.

The two main pure sources, selected104 finite policies, early104 ordinary
source and145 old entries are separately completed premises. A generic
two-LocalBook counter handles arbitrary later forcing without a round bound.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from owned124_controller import providers as p, composition_domains as d
from last4_controller.counter import Counter, policy_shape

s, HERE, ROOT, CASE = p.s, p.HERE, p.ROOT, p.CASE
BOARD, B, A, O5, O6, R = d.BOARD, d.B, d.A, d.O5, d.O6, d.R


class MissingComposition(RuntimeError):
    pass


def code_inputs():
    paths = [HERE / name for name in ('strategy.py', 'composition_domains.py', 'verify_strategy.py')]
    paths += [CASE / name for name in ('last4_controller/counter.py',
              'last4_early104_guards/runtime.py', 'last4_early104_guards/domains.py',
              'FiveCube/CounterDefenseGeneral.lean', 'FiveCube/CounterDefense.lean')]
    paths += [HERE / name for name in ('inventory.json', 'geometry.json', 'forced_contract.json')]
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:
                break
            init = parent / '__init__.py'
            if init.is_file():
                paths.append(init)
    return {str(path.relative_to(ROOT)): s.meta(path) for path in sorted(set(paths))}


class _Composition:
    """Used by the binding gate only; all underlying source receipts required."""
    def __init__(self):
        # These independently owned adapters remain fail-closed until ready.
        from owned124_controller.prior_entries import source as known_source
        from owned124_early104 import source as early_source
        self.sources = p.Sources()
        self.known = known_source.Family()
        self.early = early_source.Family()
        assert frozenset(early_source.BASE) == B | {104}
        assert frozenset(early_source.BEFORE) == O5 | {4}
        assert type(self.early.receipt['max_reply_remaining']) is int
        assert 0 <= self.early.receipt['max_reply_remaining'] <= 55
        self.inputs = code_inputs()
        self._include(self.sources.proof_inputs())
        self._include(self.known.proof_inputs())
        self._include(self.early.proof_inputs())
        for module in (known_source, early_source):
            self.inputs[str(Path(module.__file__).relative_to(ROOT))] = s.meta(Path(module.__file__))
        receipt_path = HERE / 'providers_verified.json'
        receipt = s.read(receipt_path)
        assert receipt['format'] == 'OWNED124-PROVIDER-INTERFACES-VERIFIED-V1'
        assert receipt['complete_ordinary_primary_interfaces'] is True
        assert receipt['complete_selected104_callbacks'] is True
        expected = {**self.sources.proof_inputs(),
                    str((HERE / 'verify_providers.py').relative_to(ROOT)): s.meta(HERE / 'verify_providers.py')}
        assert receipt['proof_inputs'] == expected
        self._include(expected)
        self.inputs[str(receipt_path.relative_to(ROOT))] = s.meta(receipt_path)
        inventory = s.read(HERE / 'inventory.json')
        self.known_roots = frozenset(frozenset(map(int, key.split(','))) for key in inventory['covered_roots'])
        assert len(self.known_roots) == 145
        self.target_roots = d.targets()
        assert len(self.target_roots) == 6903 and self.known_roots <= self.target_roots
        self.normal_roots = frozenset(d.normalized(x, self.known_roots)[0]
                                     for x in self.target_roots - self.known_roots)
        assert len(self.normal_roots) == 6537
        self.counter = Counter(self.policy_step)
        self.pin_check()

    def _include(self, pins):
        for name, pin in pins.items():
            assert s.meta(ROOT / name) == pin, name
            assert name not in self.inputs or self.inputs[name] == pin
            self.inputs[name] = pin

    def pin_check(self):
        assert all(s.meta(ROOT / name) == pin for name, pin in self.inputs.items())
        self.sources.pin_check()
        self.known.pin_check()
        self.early.pin_check()

    def proof_inputs(self):
        self.pin_check()
        return dict(self.inputs)

    def _early_policy(self, source):
        x, o = p.policy_shape(source)
        assert source['mode'] != 'DRAW'
        if source['remaining'] == 0:
            assert source['mode'] == 'pure'
            return s.pure_policy(x, o, source['certificate'])
        assert source['remaining'] <= self.early.receipt['max_reply_remaining']
        return {'mode': 'owned124_early104', 'remaining': source['remaining'],
                'x': sorted(x), 'o': sorted(o), 'source': deepcopy(source)}

    def policy_step(self, policy, xp):
        if policy['mode'] != 'owned124_early104':
            return self.sources.step(policy, xp)
        x, o = p.policy_shape(policy)
        assert p.policy_shape(policy['source']) == (x, o)
        assert policy['remaining'] == policy['source']['remaining']
        q, child = self.early.step(policy['source'], xp)
        assert q is not None
        result = self._early_policy(child)
        assert result['remaining'] < policy['remaining']
        assert p.policy_shape(result) == (x | {xp}, o | {q})
        return q, result

    def _early_adopt(self, q, policy):
        """Keep arbitrary finite ordinary depth outside the virtual counter."""
        x, o = p.policy_shape(policy)
        assert q in o and policy['mode'] != 'DRAW'
        if policy['mode'] == 'pure':
            return self.counter.adopt(q, policy)
        assert policy['mode'] == 'owned124_early104' and policy['remaining'] > 0
        if s.v.won(set(o)):
            return {'kind': 'OWIN', 'reply': q, 'x': sorted(x), 'o': sorted(o)}
        return {'kind': 'early_policy', 'reply': q, 'x': sorted(x), 'o': sorted(o),
                'policy': deepcopy(policy)}

    def _known_node(self, child, actual_reply=None):
        x, o = s.cells(child['x']), s.cells(child['o'])
        q = child['reply'] if actual_reply is None else actual_reply
        assert not x & o and not s.v.won(set(x))
        if child['kind'] == 'DRAW':
            assert q is None and x | o == BOARD and len(x) == 63 and len(o) == 62
            return {'kind': 'DRAW', 'reply': None, 'x': sorted(x), 'o': sorted(o)}
        assert len(x) == len(o) and q in o
        if s.v.won(set(o)):
            return {'kind': 'OWIN', 'reply': q, 'x': sorted(x), 'o': sorted(o)}
        assert child['kind'] != 'OWIN'
        return {'kind': 'known', 'reply': q, 'x': sorted(x), 'o': sorted(o), 'child': deepcopy(child)}

    def _counter_at_six(self, x, forced_reply=None):
        assert len(x) == 6 and not x & R and not x & O5
        safe = []
        for ghost in (41, 83):
            frame = self.sources.main[ghost]
            if frame.flags[frame.frame.index_of(x | {ghost})] == 0:
                safe.append(ghost)
        if len(safe) == 2:
            pair = (41, 83)
        else:
            assert len(safe) == 1 and x | {104} in self.sources.special_index
            pair = tuple(sorted((safe[0], 104)))
        c, = R - set(pair)
        if forced_reply is not None:
            assert c == forced_reply
        a, b = pair
        left = self.sources.completion(a, x | {a})
        right = self.sources.completion(b, x | {b})
        return self.counter.dual(x, O5 | {c}, a, b, left, right, c)

    def sixth(self, raw):
        x = s.cells(raw)
        assert len(x) == 6 and not x & O5 and B <= x
        assert any(x - {erased} in self.normal_roots for erased in x - B)
        assert not s.v.won(set(x))
        if 4 in x:
            result = self._known_node(self.known.uniform_sixth(x))
            assert s.cells(result['x']) == x and s.cells(result['o']) == O5 | {result['reply']}
            return result
        forced = d.holes(x, O5)
        assert len(forced) <= 1
        if forced:
            h, = forced
            assert d.maximum(x, O5 | {h}) <= 2
            if h in R:
                assert h == 104 and not x & R
                return self._counter_at_six(x, h)
            return {'kind': 'forced_sixth', 'reply': h, 'hole': h,
                    'x': sorted(x), 'o': sorted(O5 | {h})}
        if 104 in x:
            assert 4 in BOARD - x - O5
            return {'kind': 'early_sixth', 'reply': 4, 'x': sorted(x), 'o': sorted(O5 | {4})}
        if x & {41, 83}:
            return {'kind': 'ordinary_primary', 'reply': 104, 'ghost': min(x & {41, 83}),
                    'x': sorted(x), 'o': sorted(O6)}
        return self._counter_at_six(x)

    def _forced_sixth_step(self, state, xp):
        x, o = s.cells(state['x']), s.cells(state['o'])
        h = state['hole']
        assert len(x) == len(o) == 6 and state['reply'] == h
        assert d.holes(x, O5) == {h} and o == O5 | {h} and h not in R
        xx = x | {xp}
        assert not s.v.won(set(xx)) and not d.holes(xx, o)
        if 4 in xx:
            for erased in sorted(xx - d.U):
                shadow = xx - {erased}
                if d.holes(shadow, O5):
                    continue
                virtual = self.known.uniform_sixth(shadow)
                q = virtual['reply']
                if q in xx:
                    continue
                assert s.cells(virtual['x']) == shadow and s.cells(virtual['o']) == O5 | {q}
                if q != h:
                    assert d.holes(xx, O5 | {q}) == {h}
                    assert d.maximum(O5 | {q}, xx) <= 3
                child = self.known.advance(virtual, erased)
                actual = child['reply'] if q == h else q
                if q != h:
                    assert child['reply'] == h
                assert s.cells(child['x']) == xx and s.cells(child['o']) == o | {actual}
                return self._known_node(child, actual)
            raise AssertionError('Missing exact uniform retiming')
        if 104 in xx:
            q, source = self.early.reply(xx)
            child = self._early_policy(source)
            actual = q if h == 4 else 4
            if h != 4:
                assert d.holes(xx, O5 | {4}) == {h} and q == h
            assert p.policy_shape(child) == (xx, o | {actual})
            return self._early_adopt(actual, child)
        if xx & {41, 83}:
            ghost = min(xx & {41, 83})
            q, child = self.sources.ordinary(ghost, xx)
            assert q == h and policy_shape(child) == (xx, o | {104})
            return self.counter.adopt(104, child)
        # Each source consumes one pure response at its forced h. The actual
        # board instead places104; both exact resulting completions are pure.
        policies = {}
        for ghost in (41, 83):
            vx = xx | {ghost}
            vo = O5 | (R - {ghost})
            assert d.holes(vx, vo) == {h}
            for erased in sorted(vx - B - {ghost}):
                shadow = vx - {erased}
                frame = self.sources.main[ghost]
                if frame.flags[frame.frame.index_of(shadow)] != 0:
                    continue
                q, child = self.sources.step(self.sources.primary(ghost, shadow), erased)
                assert q == h and child['mode'] == 'pure'
                assert policy_shape(child) == (vx, vo | {h})
                policies[ghost] = child
                break
            assert ghost in policies, 'Missing postblock primary lift'
        return self.counter.dual(xx, o | {104}, 41, 83, policies[41], policies[83], 104)

    def _canonical_advance(self, state, xp):
        x, o = s.cells(state['x']), s.cells(state['o'])
        assert type(xp) is int and xp in BOARD - x - o
        xx, kind = x | {xp}, state['kind']
        assert not s.v.won(set(xx))
        if kind in ('dual', 'pending', 'policy'):
            return self.counter.advance(state, xp)
        if kind == 'early_policy':
            assert p.policy_shape(state['policy']) == (x, o)
            assert state['policy']['mode'] == 'owned124_early104'
            q, child = self.policy_step(state['policy'], xp)
            assert p.policy_shape(child) == (xx, o | {q})
            return self._early_adopt(q, child)
        if kind == 'known':
            assert s.cells(state['child']['x']) == x and s.cells(state['child']['o']) == o
            return self._known_node(self.known.advance(state['child'], xp))
        if kind == 'normal_sixth':
            assert x in self.normal_roots and o == O5 and state['reply'] == 20
            return self.sixth(xx)
        if kind == 'forced_sixth':
            return self._forced_sixth_step(state, xp)
        if kind == 'early_sixth':
            assert len(x) == 6 and B | {104} <= x and o == O5 | {4}
            q, source = self.early.reply(xx)
            child = self._early_policy(source)
            assert p.policy_shape(child) == (xx, o | {q})
            return self._early_adopt(q, child)
        assert kind == 'ordinary_primary'
        ghost = state['ghost']
        assert len(x) == 6 and B | {ghost} <= x and o == O6 and state['reply'] == 104
        q, child = self.sources.ordinary(ghost, xx)
        assert policy_shape(child) == (xx, o | {q})
        return self.counter.adopt(q, child)

    def _physical(self, canonical, swapped):
        x, o = d.image(canonical['x'], swapped), d.image(canonical['o'], swapped)
        q = canonical['reply']
        if q is not None and swapped:
            q = d.XY[q]
        kind = canonical['kind']
        assert not x & o and not s.v.won(set(x))
        if kind == 'DRAW':
            assert q is None and x | o == BOARD and len(x) == 63 and len(o) == 62
            return {'kind': 'DRAW', 'reply': None, 'x': sorted(x), 'o': sorted(o)}
        assert len(x) == len(o) and q in o
        if kind == 'OWIN':
            assert s.v.won(set(o))
            return {'kind': 'OWIN', 'reply': q, 'x': sorted(x), 'o': sorted(o)}
        assert not s.v.won(set(o))
        return {'kind': 'owned124', 'reply': q, 'x': sorted(x), 'o': sorted(o),
                'swapped': swapped, 'canonical': deepcopy(canonical)}

    def start(self, raw):
        x = s.cells(raw)
        assert x in self.target_roots
        if x in self.known_roots:
            node, swapped = self._known_node(self.known.start(x)), False
        else:
            canonical, swapped = d.normalized(x, self.known_roots)
            node = {'kind': 'normal_sixth', 'reply': 20,
                    'x': sorted(canonical), 'o': sorted(O5)}
        result = self._physical(node, swapped)
        assert s.cells(result['x']) == x and s.cells(result['o']) == A | {result['reply']}
        assert result['reply'] in BOARD - x - A
        return result

    def advance(self, state, xp):
        state = deepcopy(state)
        assert state['kind'] == 'owned124' and type(state['swapped']) is bool
        x, o = s.cells(state['x']), s.cells(state['o'])
        assert len(x) == len(o) and not x & o and not s.v.won(set(x)) and not s.v.won(set(o))
        assert type(xp) is int and xp in BOARD - x - o
        swapped, canonical = state['swapped'], state['canonical']
        assert d.image(canonical['x'], swapped) == x and d.image(canonical['o'], swapped) == o
        cp = d.XY[xp] if swapped else xp
        result = self._physical(self._canonical_advance(canonical, cp), swapped)
        assert s.cells(result['x']) == x | {xp}
        q = result['reply']
        if q is None:
            assert result['kind'] == 'DRAW' and s.cells(result['o']) == o
        else:
            assert q in BOARD - x - o - {xp} and s.cells(result['o']) == o | {q}
        return result


class Family(_Composition):
    """Default runtime is unavailable until the complete composition receipt."""
    def __init__(self):
        path = HERE / 'verified.json'
        if not path.is_file():
            raise MissingComposition('The whole-fifth composition has not passed its gate')
        receipt = s.read(path)
        assert receipt['format'] == 'OWNED124-WHOLE-FIFTH-VERIFIED-V1'
        assert receipt['complete_fifth_roots'] == 6903 and receipt['unresolved'] == []
        super().__init__()
        assert receipt['proof_inputs'] == self.proof_inputs()
        self.receipt = receipt
        self.receipt_pin = s.meta(path)

    def pin_check(self):
        super().pin_check()
        if hasattr(self, 'receipt_pin'):
            assert s.meta(HERE / 'verified.json') == self.receipt_pin

    def proof_inputs(self):
        result = super().proof_inputs()
        if hasattr(self, 'receipt_pin'):
            path = HERE / 'verified.json'
            assert s.meta(path) == self.receipt_pin
            result[str(path.relative_to(ROOT))] = self.receipt_pin
        return result
