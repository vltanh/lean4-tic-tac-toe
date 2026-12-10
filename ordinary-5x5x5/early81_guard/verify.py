"""Fresh source replay and complete finite controller gate for all 116 roots."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from pathlib import Path
import argparse
import hashlib
import json
import resource
import sys
from time import monotonic

CASE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(CASE))
from early81_guard import (data, source_ghost41, source_ghost83,
                           source_special104, source_small, source_owns31,
                           source_take31, actual, extended)
from early81_guard.proof import (HERE, ROOT, meta, proof_inputs,
                                 completed_receipt, response_runtime)
from early81_guard.strategy import Family


def verify(reuse_completed=False):
    if reuse_completed:
        report = completed_receipt()
        Family()
        print('REUSED COMPLETE EARLY81 GUARD', report['fifth_roots'],
              'maximum O'+str(report['maximum_round']), flush=True)
        return report
    started = monotonic()
    pins = proof_inputs()
    data.root()
    sources = {}
    for name, module in (
        ('ghost41', source_ghost41), ('ghost83', source_ghost83),
        ('special104', source_special104), ('small', source_small),
        ('owns31', source_owns31), ('take31', source_take31)):
        print('FRESH SOURCE', name, flush=True)
        sources[name] = module.verify()
        assert sources[name]['complete'] is True
        assert proof_inputs() == pins
    assert sources['ghost41']['fresh_pure_certificates'] == 6312
    assert sources['ghost83']['counts']['safe_X7_roots'] == 6316
    assert sources['special104']['actual_H8_replies'] == 1665
    assert sources['small']['actual_H8_replies'] == 1554
    assert sources['owns31']['actual_H8_replies'] == 888
    assert sources['take31']['actual_H8_replies'] == 222
    print('FRESH ACTUAL 112-ROOT CONTROLLER', flush=True)
    original = actual.verify()
    assert original['complete'] is True
    assert original['counts']['actual_calls'] == 94171
    assert original['counts']['actual_fifth_roots'] == 112
    assert original['counter_boards'] == 7035
    assert original['counts']['quiet_counter_histories_bound_geometrically'] == 777929
    assert original['actual_binding_sha256'] == '07056e9b2c2135c3e3e8f096aa203d2e74db5a50a2ab2f479de98f20d9b8fc1f'
    print('FRESH ADDITIONAL FOUR-ROOT GATE', flush=True)
    delta = extended.verify()
    assert delta['complete'] is True and delta['counts']['actual_calls'] == 1170
    assert delta['counts']['additional_fifth_roots'] == 4
    assert delta['actual_binding_sha256'] == '7dd5562217e5a0433d92a3c66c3a6ab2c246a87a34bdd489eefc02fcb9eba7f7'
    assert proof_inputs() == pins
    report = {
        'format': 'EARLY81-GUARD-VERIFIED-V1', 'complete': True,
        'fixed_x4': [0, 1, 81, 91], 'before_o4': [4, 33, 43, 62],
        'reply5': 20, 'fifth_roots': 116, 'maximum_round': 10,
        'fresh_source_replay': True, 'complete_actual_controller_gate': True,
        'all_source_local_games_and_actual_matchings_fresh': True,
        'source_components': sources, 'original_112': original, 'additional_four': delta,
        'all_quiet_counter_callbacks_replayed': False,
        'quiet_counter_geometry_and_pure_source_binding_complete': True,
        'source_archives_or_private_receipts_used_as_unchecked_premises': False,
        'complete_fourth_or_third_claim': False,
        'proof_inputs': pins,
    }
    raw = (json.dumps(report, indent=2, sort_keys=True)+'\n').encode()
    temporary = HERE/'verified.json.tmp'
    temporary.write_bytes(raw)
    temporary.replace(HERE/'verified.json')
    # Default construction must bind the exact complete public receipt.
    with response_runtime():
        family = Family()
        for a in (2, 41, 83, 104, 112):
            node = family.start([0, 1, 81, 91, a])
            assert node['reply'] == 20 and node['o'] == [4, 20, 33, 43, 62]
    assert proof_inputs() == pins and completed_receipt() == report
    print(json.dumps({'complete': True, 'fifth_roots': 116, 'maximum_round': 10,
                      'actual_calls': 94171+1170,
                      'verified_sha256': hashlib.sha256(raw).hexdigest(),
                      'seconds': round(monotonic()-started, 3),
                      'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss},
                     sort_keys=True), flush=True)
    return report


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--reuse-completed', action='store_true',
                        help='Validate the complete pinned receipt without repeating the proof.')
    args = parser.parse_args()
    verify(args.reuse_completed)
