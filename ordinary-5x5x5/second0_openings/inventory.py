"""Exact opening-set census after the completed last4 and second0 gates.

Earlier completed source theorems are explicit premises. This gate checks
their finite set union and the completed new contracts, not their archives.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
import hashlib
import json
from pathlib import Path
if __package__:
    from . import strategy as s
else:
    import strategy as s
d = s.d

def digest(roots):
    return hashlib.sha256('\n'.join(sorted(','.join(map(str,sorted(x))) for x in roots)).encode()).hexdigest()

def run():
    completed = s.completed_receipt()
    extension = d.CASE/'strategy_extensions'
    initial = extension/'endpoint0_120_reuse.json'
    stages = [extension/'normal_fiber_openings_replay.json',
              extension/'normal_pair24_openings_replay.json',
              extension/'early81_openings_replay.json',
              extension/'general43_openings_replay.json',
              d.CASE/'marker114_guard/openings_verified.json']
    broad_path = d.CASE/'broad_counter_openings/verified.json'
    last4_path = d.CASE/'last4_controller/verified.json'
    paths = [Path(__file__).resolve(),initial,*stages,broad_path,last4_path,s.HERE/'verified.json']
    pins = s.merge_pins(s.proof_inputs(),{str(p.relative_to(d.ROOT)):d.meta(p) for p in paths})
    prior = d.read(initial)
    thirds = {frozenset(x) for x in prior['third_roots']}
    assert len(thirds) == 284 and digest(thirds) == prior['expected']['third_sha256']
    for path in stages:
        inventory = d.read(path)['inventory']
        assert len(thirds) == inventory['prior_thirds']
        thirds.update(frozenset(x) for x in inventory['new_third_roots'])
        assert len(thirds) == inventory['thirds'] and digest(thirds) == inventory['third_sha256']
    assert len(thirds) == 303
    broad = d.read(broad_path)
    assert broad['complete'] is True and broad['complete_target_thirds'] == 120
    thirds.update(frozenset(x) for x in broad['target_thirds'])
    old_digest = digest(thirds)
    assert len(thirds) == 408 and old_digest == broad['inventory']['third_sha256']
    assert broad['inventory']['fourths'] == 45827
    assert broad['inventory']['fixed_O3_91_thirds'] == 289
    last4 = d.read(last4_path)
    root = frozenset(last4['root_x3'])
    assert last4['complete_third'] is True and root == frozenset((0,1,4))
    assert last4['before_o2'] == [33,62] and last4['actual_O3'] == 3
    assert root not in thirds
    thirds.add(root)
    assert len(thirds) == 409
    assert all(len(x) == 3 and 1 in x and not x&{33,62} for x in thirds)
    assert completed['physical_second_positions'] == [[0,1],[1,4]]
    assert completed['actual_O2_replies'] == [33,93]
    assert completed['third_entry_bindings'] == 242 and completed['fourth_interface_bindings'] == 28798
    assert all(d.meta(d.ROOT/name) == pin for name,pin in pins.items())
    return {'format':'SECOND0-COMPLETED-OPENING-INVENTORY-V1',
        'complete_inventory_union':True,'fourths':45827,'prior_thirds':408,'thirds':409,
        'new_third_roots':[[0,1,4]],'fixed_O3_91_thirds':289,
        'prior_third_sha256':old_digest,'third_sha256':digest(thirds),
        'fourth_sha256':broad['inventory']['fourth_sha256'],
        'first_X':1,'before_O1':[62],'new_complete_second_positions':[[0,1],[1,4]],
        'actual_O2_replies':[33,93],'new_complete_first_classes':0,'empty_board_solved':False,
        'earlier_completed_source_theorems_are_explicit_premises':True,
        'source_archives_replayed':False,'concrete_Lean_theorem_claimed':False,
        'proof_inputs':pins}

if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--report',type=Path,default=s.HERE/'inventory_verified.json')
    a = p.parse_args()
    report = run()
    output = a.report.resolve()
    assert output not in {(d.ROOT/name).resolve() for name in report['proof_inputs']}
    raw = d.encoded(report)
    if output.exists():
        assert output.read_bytes() == raw
    else:
        output.write_bytes(raw)
    print(json.dumps({'report':str(output),'sha256':hashlib.sha256(raw).hexdigest(),
        'fourths':report['fourths'],'thirds':report['thirds'],
        'new_complete_second_positions':report['new_complete_second_positions']},sort_keys=True))
