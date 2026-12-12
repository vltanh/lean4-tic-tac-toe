"""Create a separate, exact 39-gate canonical recovery helper; no replay here."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import hashlib
import json
import pprint

HERE = Path(__file__).resolve().parent
OLD = HERE.parent / 'second123_canonical'
OUT = HERE / 'replay001'
draft_raw = (HERE/'plan_draft002.json').read_bytes()
assert hashlib.sha256(draft_raw).hexdigest() == '34af6694d629b48ff13787620b86a3815598cda515a0e16139f33ae3eb184dd5'
draft = json.loads(draft_raw)
assert draft['gate_count'] == draft['currently_complete_gates'] == 39
assert not OUT.exists()
OUT.mkdir()

def write(name, text):
    compile(text, str(OUT/name), 'exec')
    (OUT/name).write_text(text)

rows = []
for row in draft['gates']:
    rows.append({'id':row['id'], 'entry':draft['canonical_prefix']+row['script'],
                 'receipt':row['canonical_receipt'],
                 'research_receipt':draft['research_prefix']+row['receipt'],
                 'complete_field':row['complete_field'], 'mode':'file',
                 'args':row['arguments'], 'supports_report':row['supports_report'],
                 'dependencies':row['dependencies']})
gates = '''"""Frozen second30/94 and inventory659 replay graph."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
import hashlib,json
PUBLIC_REF = 'c7c2b073bb0961c805b8a913c720519af96573ab'
RESEARCH = 'exploration/recovered_second_frontier001/b30/'
CANONICAL = 'ordinary-5x5x5/recovered_second_1_30/'
MODULE = 'recovered_second_1_30.'
FORMAT = 'SECOND30-CANONICAL-RECOVERY-V1'
SHARED_RESEARCH = 'exploration/recovered_second_frontier001/adversarial/large_sources.py'
SHARED_CANONICAL = 'ordinary-5x5x5/recovered_second_1_123/adversarial/large_sources.py'
PRIOR_RESEARCH = 'exploration/recovered_second_frontier001/winning_attack/inventory_closure001/'
PRIOR_CANONICAL = 'ordinary-5x5x5/recovered_second_1_123/winning_attack/inventory_closure001/'
PUBLIC_PREMISES = [(PRIOR_CANONICAL+'verified.json','complete_inventory_union')]
OLD_PREMISE_PREFIXES = ('exploration/',)
_raw=(Path(__file__).resolve().parent.parent/'plan_draft002.json').read_bytes()
assert hashlib.sha256(_raw).hexdigest() == '34af6694d629b48ff13787620b86a3815598cda515a0e16139f33ae3eb184dd5'
DRAFT=json.loads(_raw)
'''
gates += 'GATES = ' + pprint.pformat(rows, width=110, sort_dicts=True) + '\n'
gates += "BY_ID={g['id']:g for g in GATES}\nassert len(GATES)==len(BY_ID)==39\nassert sum(g['supports_report'] for g in GATES)==38\n"
write('gates.py', gates)

text = (OLD/'recover_canonical.py').read_text()
text = text.replace('complete second123 package', 'complete second30/94 package and inventory659')
text = text.replace('All 32 canonical gates', 'All 39 canonical gates')
text = text.replace('BY_ID, PUBLIC_PREMISES, OLD_PREMISE_PREFIXES)',
                    'BY_ID, PUBLIC_PREMISES, OLD_PREMISE_PREFIXES, DRAFT,\n                   SHARED_RESEARCH, SHARED_CANONICAL, PRIOR_RESEARCH, PRIOR_CANONICAL)')
text = text.replace("OUTER = RESEARCH + 'root_opening123/verified.json'", "OUTER = RESEARCH + 'inventory_closure001/verified.json'")
text = text.replace("STATE_DIR = '.second123_recovery'", "STATE_DIR = '.second30_recovery'")

start, end = text.index('def relocate('), text.index('\ndef helpers():')
text = text[:start] + '''def relocate(relative, raw):
    """Apply the exact fourteen counted code changes in the authenticated draft."""
    name = RESEARCH + relative
    item = DRAFT['selected_nonreceipt_inputs'][name]
    checked(raw, item['research_pin'], name)
    if not relative.endswith('.py'):
        assert item['preserve_bytes'] is True
        return raw, []
    code, changes = raw.decode('utf-8'), []
    expected = DRAFT['proposed_exact_code_changes'].get(name)
    if expected:
        for change in expected['substitutions']:
            code = substitute(code, change['old'], change['new'], change['occurrences'], name, changes)
    assert 'exploration.' not in code and 'exploration/' not in code, ('Research runtime reference', name)
    compile(code, CANONICAL + relative, 'exec')
    result = code.encode('utf-8')
    if expected:
        checked(result, {'bytes':expected['proposed_bytes'],'sha256':expected['proposed_sha256']}, name)
    else:
        assert result == raw and item['preserve_bytes'] is True
    return result, changes

''' + text[end:]
text = text.replace("for name in ('gates.py', 'recover_canonical.py', 'make_public_release.py')}",
                    "for name in ('gates.py', 'recover_canonical.py', 'make_public_release.py', '../plan_draft002.json')}")

start = text.index("    assert outer['format'] == 'SECOND123-")
end = text.index("    source_pins = dict(outer['proof_inputs'])", start)
text = text[:start] + '''    assert outer['format'] == 'SECOND30-SECOND94-COMPLETED-INVENTORY-TRANSPORT-V1'
    assert outer['complete_inventory_union'] is True and outer['unresolved'] == []
    assert outer['thirds'] == 659 and outer['prior_thirds'] == 654 and outer['new_thirds'] == 5
    assert outer['new_second_choices'] == [30, 94]
    assert outer['third_entry_bindings'] == 5 and outer['fourth_interface_bindings'] == 595
    assert outer['complete_first_position_claimed'] is False and outer['empty_board_claimed'] is False
    top_receipts = {}
    for folder, second, o2, fmt in (
        ('root_opening30',30,[31,62],'SECOND30-ORDINARY-OPENING-COMPOSITION-VERIFIED-V1'),
        ('root_second94',94,[62,91],'SECOND94-ORDINARY-M12-TRANSPORT-VERIFIED-V1')):
        name = RESEARCH + folder + '/verified.json'
        raw = checked(reader.read(name), outer['proof_inputs'][name], name)
        report = read_json(raw)
        assert report['format'] == fmt and report['complete_second_position'] is True
        assert report['root_X2'] == [1,second] and report['root_O2'] == o2
        assert report['third_entry_bindings'] == 121 and report['fourth_interface_bindings'] == 14399
        assert report['unresolved'] == [] and report['complete_first_position_claimed'] is False
        assert report['empty_board_claimed'] is False
        top_receipts[name] = metadata(raw)
    prior_spec = DRAFT['prior654_completed_premise']
    historical_prior = read_json(checked(reader.read(prior_spec['research_receipt']),
                                        prior_spec['research_pin'], prior_spec['research_receipt']))
    public_prior = read_json(git_read(public_repo, PUBLIC_REF, prior_spec['canonical_receipt']))
    for key, expected in (('format',prior_spec['expected_format']),('complete_inventory_union',True),
                          ('thirds',654),('third_sha256',prior_spec['third_sha256']),
                          ('known_second_choices',prior_spec['known_second_choices'])):
        assert historical_prior[key] == public_prior[key] == expected, ('Prior654 premise changed',key)
''' + text[end:]
old = '''        else:
            assert name.startswith(OLD_PREMISE_PREFIXES), ('Unknown research dependency', name)
            old_inputs[name] = actual
'''
new = '''        else:
            if name == SHARED_RESEARCH:
                counterpart = git_read(public_repo, PUBLIC_REF, SHARED_CANONICAL)
                assert counterpart == raw, 'Shared large-source facade must stay byte-identical'
                assert shared[SHARED_CANONICAL] == metadata(counterpart)
            else:
                expected = DRAFT['historical_research_inputs_replaced_by_prior654'].get(name)
                assert expected is not None, ('Unknown research dependency',name)
                checked(raw, expected['research_pin'], name)
            old_inputs[name] = actual
    assert set(selected) == {x['canonical_path'] for x in DRAFT['selected_nonreceipt_inputs'].values()}
    assert set(old_inputs) == set(DRAFT['historical_research_inputs_replaced_by_prior654']) | {SHARED_RESEARCH}
'''
assert text.count(old) == 1
text = text.replace(old,new)
text = text.replace('assert len(gate_records) == 32','assert len(gate_records) == 39')
text = text.replace("'complete_research_outer_receipt_authenticated': True,", "'complete_research_outer_receipt_authenticated': True,\n                'authenticated_whole_second_receipts': top_receipts,\n                'prior654_completed_public_premise': prior_spec['canonical_receipt'],")
text = text.replace("'files': len(prepared), 'gates': 32", "'files': len(prepared), 'gates': 39")

start, end = text.index('def semantic_value('), text.index('\ndef validate_receipt(')
text = text[:start] + '''def semantic_path(value):
    if value.startswith(RESEARCH):
        return CANONICAL + value[len(RESEARCH):]
    if value == SHARED_RESEARCH:
        return SHARED_CANONICAL
    if value.startswith(PRIOR_RESEARCH):
        return PRIOR_CANONICAL + value[len(PRIOR_RESEARCH):]
    assert not value.startswith('exploration/'), ('Unmapped loaded module path',value)
    return value


def compare_semantics(gate, old, now):
    actual = {k:v for k,v in now.items() if k != 'proof_inputs'}
    assert set(actual) == set(old), ('Changed report fields',gate['id'],set(actual)^set(old))
    differences = []
    for key in sorted(old):
        expected = old[key]
        if key in ('loaded_repository_python_inputs','loaded_repository_python_modules') and isinstance(expected,list):
            assert all(isinstance(p,str) and p.endswith('.py') for p in expected)
            expected = sorted(semantic_path(p) for p in expected)
        assert actual[key] == expected, ('Unexpected semantic relocation difference',gate['id'],key,old[key],actual[key])
        if actual[key] != old[key]:
            differences.append({'field':key,'reason':'Exact canonical loaded-module path relocation'})
    return differences

''' + text[end:]
write('recover_canonical.py',text)

release = (OLD/'make_public_release.py').read_text().replace('all 32 canonical gates','all 39 canonical gates')
release = release.replace("BY_ID['second123']", "BY_ID['second30']")
release = release.replace('SECOND123-CANONICAL','SECOND30-CANONICAL').replace('all_32_receipts_fresh','all_39_receipts_fresh')
release = release.replace("'X2': [1, 123], 'O2': [31, 62]", "'X2': [1, 30], 'O2': [31, 62], 'additional_second_X2': [1,94], 'additional_second_O2': [62,91], 'fixed_O2_thirds': 659, 'known_second_choices': [0,4,30,37,57,67,87,94,120,121,123,124]")
release = release.replace("'gates': 32", "'gates': 39")
write('make_public_release.py',release)

ci = (OLD/'ci.py').read_text().replace('SECOND123-CANONICAL-CI','SECOND30-CANONICAL-CI')
ci = ci.replace('== 32','== 39').replace("prefix='second123-ci-'","prefix='second30-ci-'")
write('ci.py',ci)

files={}
for path in sorted(OUT.iterdir()):
    raw=path.read_bytes();files[path.name]={'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
result={'format':'SECOND30-CANONICAL-HELPER-CODE-V1','public_base':'c7c2b073bb0961c805b8a913c720519af96573ab',
        'draft_sha256':hashlib.sha256(draft_raw).hexdigest(),'gate_count':39,'copied_input_count':172,
        'exact_code_relocations':14,'source_receipts_copied':False,'helper_files':files,
        'code_compile_passed':True,'canonical_replay_started':False}
(OUT/'code_release001.json').write_text(json.dumps(result,sort_keys=True,indent=2)+'\n')
print(json.dumps(result,sort_keys=True))
