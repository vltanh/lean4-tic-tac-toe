"""Reproduce sparse routing and optionally audit against the old loops.

This command checks routing only.  It does not replay the continuation-table
certificates; the complete early91 verifier still does that independently.
"""
from argparse import ArgumentParser
from pathlib import Path
from time import perf_counter
import json
import sys

sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from early91 import routing


def legacy_default_reply(label,x):
    """The exact pre-refactor policy, retained only as an independent audit."""
    if label=='force93':
        for q,name in [(92,'force93_block92'),(94,'force93_pin92_block94'),
                       (90,'force93_pin92_94_block90')]:
            if q not in x:return q,name
    elif label=='force124':
        for q,name in [(120,'force124_default120'),(122,'force124_block122'),
                       (123,'force124_pin122_block123'),(121,'force124_pin122_123_block121')]:
            if q not in x:return q,name
    else:
        assert label=='early0'
        for q,name in [(120,'early0_default120'),(24,'early0_pin120_corner24'),
                       (104,'early0_pin120_24_corner104'),(20,'early0_pin120_24_104_corner20')]:
            if q not in x:return q,name
    raise AssertionError((label,x,'no free default'))


def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('--compare-exhaustive',action='store_true',
                        help='also run the original core and prefix position audits')
    args=parser.parse_args()
    if not __debug__:raise RuntimeError('Python assertions must be enabled')
    start=perf_counter();reduced=routing.check_cores();prefix=routing.check_prefix()
    elapsed=perf_counter()-start
    expected={
        'force93':{'table':246856,'commutation':48,'already_won':1},
        'force124':{'table':246857,'commutation':48},
        'early0':{'table':246854,'commutation':51},
    }
    assert reduced==expected
    assert prefix['x4_x5_x6_x7_histories']==179408970
    report={'covered_core_positions':740715,'covered_prefix_positions':266915,
            'explicit_core_threat_positions':148,'explicit_prefix_threat_positions':36,
            'explicit_already_winning_witnesses':1,
            'priority_families':27,'positions_covered_symbolically':1007445,
            'sparse_seconds':elapsed,'routing':reduced,
            'prefix':prefix,
            'continuation_tables_replayed':False}
    if args.compare_exhaustive:
        current=routing.default_reply
        try:
            routing.default_reply=legacy_default_reply
            start=perf_counter();original=routing.check_cores_exhaustive()
            original_prefix=routing.check_prefix_exhaustive()
            report['exhaustive_seconds']=perf_counter()-start
        finally:routing.default_reply=current
        assert original==reduced
        assert original_prefix==prefix
        report['exhaustive_comparison']='passed'
    print(json.dumps(report,sort_keys=True,indent=2))


if __name__=='__main__':main()
