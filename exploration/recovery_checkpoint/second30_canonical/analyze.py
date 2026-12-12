"""Inspect the b30 proof closure without copying, sealing, replaying, or Git writes."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
import ast
import hashlib
import json
import sys
if __package__:from . import gates as g
else:import gates as g
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
TASK=ROOT/g.RESEARCH_PREFIX


def read(p):
    def unique(items):
        result=dict(items);assert len(result)==len(items);return result
    return json.loads(Path(p).read_bytes(),object_pairs_hook=unique)


def meta(p):
    h=hashlib.sha256();size=0
    with Path(p).open('rb') as stream:
        for part in iter(lambda:stream.read(1<<20),b''):h.update(part);size+=len(part)
    return {'bytes':size,'sha256':h.hexdigest()}


def mapping(path):
    if path.startswith(g.RESEARCH_PREFIX):return g.CANONICAL_PREFIX+path[len(g.RESEARCH_PREFIX):]
    if path==g.SHARED_RESEARCH:return g.SHARED_CANONICAL
    assert path.startswith(('ordinary-5x5x5/','TicTacToe/')),('Unexpected research dependency',path)
    return path


def proposed_code(raw,name):
    text=raw.decode();changes=[]
    # These are proposals only. A future authenticated preparer must pin exact
    # old/new bytes and counts, and perform a canonical import-closure check.
    substitutions=[
      ('exploration.recovered_second_frontier001.b30.','recovered_second_1_30.'),
      ('exploration.recovered_second_frontier001.adversarial','recovered_second_1_123.adversarial'),
      ('exploration/recovered_second_frontier001/b30/','ordinary-5x5x5/recovered_second_1_30/'),
      ('sys.path.insert(0,str(d.ROOT))',"sys.path.insert(0,str(d.ROOT/'ordinary-5x5x5'))"),
      ('sys.path.insert(0,str(ROOT))',"sys.path.insert(0,str(ROOT/'ordinary-5x5x5'))"),
      ("==d.ROOT/((PREFIX+which).replace('.','/')+'.py')", "==(d.ROOT/'ordinary-5x5x5')/((PREFIX+which).replace('.','/')+'.py')"),
      ("path=ROOT/(MODULES[name].replace('.','/')+'.py')", "path=(ROOT/'ordinary-5x5x5')/(MODULES[name].replace('.','/')+'.py')"),
      ("==d.ROOT/(PARENT.replace('.','/')+'.py')", "==d.CASE/(PARENT.replace('.','/')+'.py')"),
    ]
    for old,new in substitutions:
        count=text.count(old)
        if count:text=text.replace(old,new);changes.append({'old':old,'new':new,'occurrences':count})
    assert 'exploration.recovered_second_frontier001' not in text,('Unmapped import',name)
    compile(text,mapping(name),'exec')
    return text.encode(),changes


def analyze(public):
    records=[];union={};receipt_ids={g.RESEARCH_PREFIX+x['receipt']:x['id'] for x in g.GATES}
    def add(name,pin):
        path=(ROOT/name).resolve();assert path.is_relative_to(ROOT) and str(path.relative_to(ROOT))==name
        assert meta(path)==pin,('Changed research input',name)
        assert name not in union or union[name]==pin;union[name]=pin
    for gate in g.GATES:
        script=TASK/gate['script'];tree=ast.parse(script.read_text());flags=set()
        for node in ast.walk(tree):
            if isinstance(node,ast.Call) and isinstance(node.func,ast.Attribute) and node.func.attr=='add_argument':
                flags.update(a.value for a in node.args if isinstance(a,ast.Constant) and isinstance(a.value,str) and a.value.startswith('--'))
        assert ('--report' in flags)==gate['supports_report'],gate['id']
        for argument in gate['arguments']:
            if argument.startswith('--'):assert argument in flags,(gate['id'],argument)
        row={**gate,'canonical_command':['python3','-B','-u',g.CANONICAL_PREFIX+gate['script'],*gate['arguments']],
             'canonical_receipt':g.CANONICAL_PREFIX+gate['receipt'],'declared_cli_flags':sorted(flags)}
        path=TASK/gate['receipt']
        if path.is_file():
            report=read(path);assert report[gate['complete_field']] is True
            row.update(research_receipt_present=True,research_receipt=meta(path),receipt_format=report['format'])
            row['observed_transitive_gate_dependencies']=sorted(receipt_ids[n] for n in report['proof_inputs'] if n in receipt_ids)
            row['path_metadata_fields']={k:type(v).__name__ for k,v in report.items() if 'loaded' in k or 'path' in k}
            for name,pin in report['proof_inputs'].items():add(name,pin)
            add(str(path.relative_to(ROOT)),meta(path))
        else:row.update(research_receipt_present=False,observed_transitive_gate_dependencies=[])
        add(str(script.relative_to(ROOT)),meta(script));records.append(row)
    # Parent code exists before its receipt; keep it visible in this draft.
    for sub,code in [('root_early0/controller_proof',('__init__.py','domains.py','source.py','verify.py','geometry_check.cpp')),
                     ('root_opening30',('__init__.py','domains.py','strategy.py','verify.py','geometry_check.cpp')),
                     ('root_second94',('__init__.py','domains.py','source.py','verify.py'))]:
        for name in code:
            path=TASK/sub/name;add(str(path.relative_to(ROOT)),meta(path))
    known={x['id'] for x in records}
    for row in records:
        deps=set(row['declared_dependencies'])|set(row['observed_transitive_gate_dependencies'])
        assert deps<=known and row['id'] not in deps
        row['dependencies']=sorted(deps)
    done=set();layers=[]
    while len(done)<len(records):
        layer=sorted(r['id'] for r in records if r['id'] not in done and set(r['dependencies'])<=done)
        assert layer,'Gate dependency cycle';layers.append(layer);done.update(layer)
    copied={};receipts={};premises={};code_changes={};initializers={}
    for name,pin in sorted(union.items()):
        target=mapping(name)
        if name in receipt_ids:receipts[name]={'canonical_path':target,**pin};continue
        if not name.startswith(g.RESEARCH_PREFIX):
            item={'canonical_path':target,'research_pin':pin,'completed_existing_premise':True}
            if public is not None:
                p=public/target;item['staged_counterpart_present']=p.is_file()
                if p.is_file():item['staged_pin']=meta(p);item['staged_bytes_equal']=item['staged_pin']==pin
            premises[name]=item;continue
        copied[name]={'canonical_path':target,'research_pin':pin,'preserve_bytes':not name.endswith('.py')}
        if name.endswith('.py'):
            proposed,changes=proposed_code((ROOT/name).read_bytes(),name)
            copied[name]['preserve_bytes']=not changes
            if changes:code_changes[name]={'substitutions':changes,'proposed_bytes':len(proposed),
                                          'proposed_sha256':hashlib.sha256(proposed).hexdigest()}
        path=ROOT/name
        for ancestor in path.parents:
            if ancestor==TASK.parent:break
            if not ancestor.is_relative_to(TASK):continue
            init=ancestor/'__init__.py';key=str(init.relative_to(ROOT))
            initializers[key]={'canonical_path':mapping(key),'present':init.is_file(),
                               **({'pin':meta(init)} if init.is_file() else {})}
    assert not (TASK/'__init__.py').exists()
    for key in ('ordinary-5x5x5/__init__.py','ordinary-5x5x5/recovered_second_1_30/__init__.py'):
        assert public is None or not (public/key).exists()
    return {'format':'SECOND30-CANONICAL-READONLY-PLAN-DRAFT-V1','sealed':False,'canonical_prepared':False,
            'await_explicit_new_public_HEAD':True,'public_base_commit':None,
            'research_prefix':g.RESEARCH_PREFIX,'canonical_prefix':g.CANONICAL_PREFIX,
            'top_authentication_receipts':[g.RESEARCH_PREFIX+'root_opening30/verified.json',g.RESEARCH_PREFIX+'root_second94/verified.json'],
            'gate_count':38,'file_mode_gates':38,'report_output_gates':37,
            'default_output_only_gate':'early33_controller','gates':records,'dependency_layers':layers,
            'currently_complete_gates':sum(r['research_receipt_present'] for r in records),
            'pending_research_receipts':[r['id'] for r in records if not r['research_receipt_present']],
            'selected_nonreceipt_inputs':copied,'all_research_receipts_to_omit':receipts,
            'existing_public_premises':premises,'proposed_exact_code_changes':code_changes,
            'ancestor_initializer_state':dict(sorted(initializers.items())),
            'namespace_root_initializer_must_remain_absent':True,
            'all_current_receipt_pins_rehashed':True,'all_proposed_python_compiles':True,
            'data_and_certificate_bytes_must_stay_identical':True,
            'fresh_canonical_receipts_required':True,'no_old_receipt_will_be_copied':True,
            'no_research_runtime_imports_allowed':True,
            'unused_prior124_and_candidate_repair_receipts_excluded':True,
            'semantic_comparison_policy':['Fresh proof_inputs must name only canonical/existing public files and match every current byte.',
                'Normalize only explicit relocated repository path metadata, including loaded-module lists.',
                'All board/response counts, domains, forced/win exclusions, finite depths, binding digests and fullplay results must agree.',
                'Any path-bearing JSON proof-input map is regenerated/authenticated explicitly before sealing; no broad JSON rewrite.',
                'Code labels and opaque policy payload fields stay unchanged except declared namespace/path metadata.'],
            'prepare_requirements':['Wait for complete root30 and root94 receipts and an explicit immutable public base HEAD.',
                'Recompute the exact final transitive closure from both top receipts and authenticate all38 completed research gates.',
                'Freeze every present/absent initializer before importing canonical modules or running any gate.',
                'Authenticate the public second123 large_sources counterpart and all existing public primitive bytes; do not copy or replay their old large source archives.',
                'Use a new isolated canonical destination, exact counted substitutions and current public import closure checks.',
                'Run38 cold gates in dependency order; retain per-gate completed receipts only under matching exact plan/input pins.',
                'CI uses37 temporary --report outputs and one install-and-compare gate; outputs and proof inputs must remain disjoint.'],
            'helper_inputs':{str(p.relative_to(ROOT)):meta(p) for p in (Path(__file__).resolve(),HERE/'gates.py')}}


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--public-root',type=Path);p.add_argument('--output',type=Path,required=True)
    args=p.parse_args();result=analyze(args.public_root.resolve() if args.public_root else None)
    out=args.output.resolve();assert out.is_relative_to(HERE) and not out.exists()
    raw=(json.dumps(result,sort_keys=True,separators=(',',':'))+'\n').encode();out.write_bytes(raw)
    print(json.dumps({'path':str(out.relative_to(ROOT)),'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),
          'gates':38,'currently_complete':result['currently_complete_gates'],'pending':result['pending_research_receipts'],
          'copy_inputs':len(result['selected_nonreceipt_inputs']),'code_changes':len(result['proposed_exact_code_changes']),
          'public_premises':len(result['existing_public_premises'])},sort_keys=True))
