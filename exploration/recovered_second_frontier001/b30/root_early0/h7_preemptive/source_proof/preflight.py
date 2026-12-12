"""Independent geometry/default-rejection preflight; no certificate theorem."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
import json
from pathlib import Path
import subprocess
import tempfile
import time
if __package__:
    from . import source as s
else:
    import source as s


def run():
    started=time.monotonic()
    reduction=s.HERE.parent/'reduction.json'
    before={**s.code_inputs(),str(Path(__file__).resolve().relative_to(s.ROOT)):s.meta(__file__),
            str(reduction.relative_to(s.ROOT)):s.meta(reduction)}
    expected=s.read(reduction)
    assert set(expected['frames'])==set(s.d.SPECS)|{'early91_union'}
    assert len(s.d.SPECS)==13
    result={}
    saved=s.runtime.state()
    with s.runtime.bounded_runtime():
        with tempfile.TemporaryDirectory(prefix='b30-early0-h7-preflight-') as temporary:
            temporary=Path(temporary);exe=temporary/'checker'
            subprocess.run(['g++','-O3','-std=c++20','-I',str(s.CASE),
                            str(s.HERE/'source_check.cpp'),'-o',str(exe)],check=True)
            for name in s.d.SPECS:
                f=s.d.frame(name);flags=s.d.flags(f);geometry=s.d.geometry(f)
                external=expected['frames'][name]
                assert external['frame']==f.spec() and external['required']==f.total
                assert external['counts']==dict(zip(('quiet','win','four','fork'),s.d.EXPECTED[name]))
                assert external['double_fours']==0
                output=temporary/(name+'.flags')
                proc=subprocess.run([str(exe),name,'--geometry-only','unused',str(output)],
                                    check=True,capture_output=True,text=True)
                native=json.loads(proc.stdout)
                assert native['geometry_only'] is True and native['complete_matching_binding_gate'] is False
                assert output.read_bytes()==flags
                assert native['raw_positions']==native['nonwinning_positions']==f.total
                assert native['excluded_X_wins']==native['quiet_forks']==0
                for index,x in s.d.positions(f):
                    assert f.index(x)==index and len(x)==7 and not x&f.before
                try:
                    s.Family(name)
                except s.MissingSourceContract:
                    rejected=True
                else:
                    raise AssertionError('Absent completed receipt was accepted')
                result[name]={**geometry,'native':native,'default_missing_receipt_rejected':rejected,
                              'exact_colex_roundtrips':f.total}
                print(json.dumps({'frame':name,'raw':f.total,'fours':geometry['current_fours'],'passed':True}),flush=True)
    assert s.runtime.state()==saved
    assert all(s.meta(s.ROOT/key)==value for key,value in before.items())
    assert sum(row['raw_positions'] for row in result.values())==526693
    assert sum(row['current_fours'] for row in result.values())==106
    report={'format':'B30-EARLY0-H7-CODE-PREFLIGHT-V1','complete_source':False,
            'source_certificate_replay':False,'source_frames':13,'raw_required_positions':526693,
            'current_fours':106,'X_wins':0,'forks':0,'double_fours':0,
            'all_native_python_flags_equal':True,'all_default_missing_receipts_rejected':True,
            'all_colex_roundtrips_checked':True,'ordinary_union_is_separate':True,
            'runtime_restored':True,'frames':result,'proof_inputs':before}
    return report,time.monotonic()-started


if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--report',type=Path,required=True)
    args=parser.parse_args();assert args.report.name!='verified.json'
    report,seconds=run()
    if args.report.exists():assert args.report.read_bytes()==s.d.encoded(report)
    else:
        args.report.parent.mkdir(parents=True,exist_ok=True)
        args.report.write_bytes(s.d.encoded(report))
    print(json.dumps({'report':str(args.report),'seconds':seconds,**s.meta(args.report)}),flush=True)
