"""Small fail-closed boundary checks, without a source-completeness claim."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
import ast
from pathlib import Path
import tempfile
if __package__:
    from . import source as s,finalize
else:
    import source as s
    import finalize

def rejects(function,allowed=(AssertionError,ValueError,s.MissingSourceContract)):
    try:
        function()
    except allowed:
        return
    raise AssertionError('Invalid or incomplete input was accepted')

def run(partial):
    before = s.runtime.state()
    files = [p for p in s.HERE.glob('*.py')]
    for p in files:
        ast.parse(p.read_text(),filename=str(p))
    with tempfile.TemporaryDirectory(prefix='early104-boundary-',dir=s.HERE) as temp:
        temp = Path(temp)
        rejects(lambda:s.Family(temp))
        rejects(lambda:s.completed_receipt(temp))
        rejects(lambda:s.proof_inputs(temp))
        duplicate = temp/'duplicate.json';duplicate.write_text('{"x":1,"x":2}')
        rejects(lambda:s.read(duplicate))
        bad = temp/'bad.coverage';bad.write_bytes(b'\0'*(4*s.d.TOTAL-1))
        rejects(lambda:s.binary(bad))
        bad.write_bytes(b'\0'*(4*s.d.TOTAL+1))
        rejects(lambda:s.binary(bad))
        rejects(lambda:s.normalize_row([sorted(s.BEFORE|{1}),0,[0]*5]))
        # No finite node may use a partial response domain, even before replay.
        x=s.d.decode(0);q=min(s.BOARD-x-s.BEFORE);o=s.BEFORE|{q}
        node={'x':sorted(x),'o':sorted(o),'book':{},'unknown':[]}
        rejects(lambda:s.check_node(node,x,o,{}))
        # An immutable partial snapshot remains a candidate; its selectors are
        # never promoted to a completed source by normalization or construction.
        rejects(lambda:finalize.normalize(partial/'table.json',partial/'table.coverage'))
    saved=s.runtime.state()
    with s.runtime.bounded_runtime():
        with s.runtime.bounded_runtime():
            pass
    assert s.runtime.state()==saved
    class Exit(Exception):
        pass
    try:
        with s.runtime.bounded_runtime():
            with s.runtime.bounded_runtime():
                raise Exit()
    except Exit:
        pass
    assert s.runtime.state()==before
    for index in (0,1,s.d.OPTIONAL,*sorted(s.d.WINS),s.d.TOTAL-2,s.d.TOTAL-1):
        assert s.d.index_of(s.d.decode(index))==index
    return {'complete_source':False,'source_certificate_replay':False,
            'all_python_syntax_valid':True,'missing_receipt_rejected':True,
            'duplicate_JSON_and_wrong_binary_sizes_rejected':True,
            'occupied_fixed_reply_rejected':True,'incomplete_finite_child_domain_rejected':True,
            'partial_source_normalization_rejected':True,'runtime_normal_and_nested_exception_restored':True,
            'partial_input_pins':{str((partial/name).relative_to(s.ROOT)):s.meta(partial/name)
                                  for name in ('table.json','table.coverage','manifest.json')},
            'proof_inputs':{**s.code_inputs(),str(Path(__file__).relative_to(s.ROOT)):s.meta(Path(__file__))}}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--partial',type=Path,required=True)
    p.add_argument('--report',type=Path)
    a=p.parse_args();report=run(a.partial.resolve());raw=s.d.encoded(report)
    if a.report:
        assert a.report.name!='verified.json'
        if a.report.exists():
            assert a.report.read_bytes()==raw
        else:
            a.report.write_bytes(raw)
    print(raw.decode(),end='',flush=True)
