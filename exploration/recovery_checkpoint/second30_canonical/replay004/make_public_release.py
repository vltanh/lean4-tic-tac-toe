#!/usr/bin/env python3
"""Emit an exact publication whitelist after all 39 canonical gates pass.

This is release bookkeeping. The freshly generated source and ordinary
composition receipts remain the proof boundary. No Git operation mutates state.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
from pathlib import Path

import recover_canonical as r
from gates import PUBLIC_REF, CANONICAL, GATES, BY_ID


def build(target, public_repo):
    target, public_repo = target.resolve(), public_repo.resolve()
    plan, state = r.read_plan(target), r.read_state(target)
    r.validate_inputs(target, plan)
    assert set(state['passed']) == set(BY_ID) and not state['failed'], 'Every fresh gate is required'
    selected = r.read_json((r.state_path(target) / 'selected_files.json').read_bytes())
    assert selected['complete'] is True and selected['gates_pending'] == []
    base = r.git_tree(public_repo)
    files = {entry['path']: entry for entry in selected['files']}
    assert len(files) == len(selected['files'])
    for name, pin in files.items():
        assert name.startswith(CANONICAL)
        r.checked(r.local(target, name).read_bytes(), pin, name)
    comparisons, external, all_inputs = [], {}, {}
    for gate in GATES:
        actual = r.validate_receipt(target, gate, plan, state)
        assert actual == state['passed'][gate['id']]['receipt']
        raw = r.local(target, gate['receipt']).read_bytes()
        report = r.read_json(raw)
        for name, pin in report['proof_inputs'].items():
            data = r.checked(r.local(target, name).read_bytes(), pin, name)
            meta = r.metadata(data)
            if name not in files:
                assert meta['git_blob'] == base.get(name), ('External input not in public base', name)
                external[name] = meta
            assert name not in all_inputs or all_inputs[name] == meta
            all_inputs[name] = meta
        comparisons.append({'gate': gate['id'], 'complete_field': gate['complete_field'],
                            'mode': gate['mode'], 'canonical_receipt': {'path': gate['receipt'], **actual},
                            'research_receipt': {'path': gate['research_receipt'],
                                **plan['gate_records'][gate['id']]['research_receipt_pin']},
                            'all_other_semantic_fields_exact': True})
    outer = r.read_json(r.local(target, BY_ID['second30']['receipt']).read_bytes())
    assert outer['complete_second_position'] is True and outer['unresolved'] == []
    release = {'format': 'SECOND30-CANONICAL-PUBLIC-RELEASE-V1',
               'complete_canonical_replay': True, 'all_39_receipts_fresh': True,
               'public_base': PUBLIC_REF, 'authenticated_research_outer': plan['source_root_receipt'],
               'historical_receipts_installed': False, 'all_proof_inputs_public': True,
               'initializer_presence_and_absence_frozen': True,
               'proof_files': files, 'proof_file_count': len(files),
               'semantic_relocation_comparisons': comparisons,
               'external_inputs_unchanged_from_public_base': external,
               'scope': {'X2': [1, 30], 'O2': [31, 62], 'additional_second_X2': [1,94], 'additional_second_O2': [62,91], 'fixed_O2_thirds': 659, 'known_second_choices': [0,4,30,37,57,67,87,94,120,121,123,124], 'complete_second_position': True,
                         'third_entry_bindings': outer['third_entry_bindings'],
                         'fourth_interface_bindings': outer['fourth_interface_bindings'],
                         'complete_first_position_claimed': False, 'empty_board_claimed': False,
                         'uniform_early_handoff_round_claimed': False},
               'proof_boundary': {'external_Python_CPP_checks': True,
                                  'old_public_source_contracts_are_explicit_premises': True,
                                  'old_large_source_archives_replayed_here': False,
                                  'new_concrete_Lean_instances': False}}
    return release, files, base, len(all_inputs)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--target', type=Path, required=True)
    parser.add_argument('--public-repo', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    target = args.target.resolve()
    release, files, base, unique_inputs = build(target, args.public_repo)
    path = CANONICAL + 'release.json'
    raw = r.encode(release)
    destination = r.local(target, path)
    if destination.exists():
        assert destination.read_bytes() == raw, 'Completed release is immutable'
    else:
        r.atomic(destination, raw)
    files = {name: {k: item[k] for k in ('bytes', 'sha256', 'git_blob')}
             for name, item in files.items()}
    files[path] = r.metadata(raw)
    assert all(name not in base for name in files), 'This task publishes a new canonical prefix only'
    result = {'format': 'SECOND30-CANONICAL-PUBLICATION-FILES-V1',
              'public_base': PUBLIC_REF, 'complete_canonical_replay': True,
              'gates': 39, 'files': files, 'file_count': len(files),
              'total_bytes': sum(x['bytes'] for x in files.values()),
              'unique_proof_inputs': unique_inputs,
              'release': {'path': path, **r.metadata(raw)}, 'scope': release['scope']}
    output = args.output.resolve()
    assert not output.exists(), 'Use a new publication plan path'
    r.atomic(output, r.encode(result))
    r.emit_file(target, path, 'completed canonical release bookkeeping')
    r.emit('FIVECUBE_CANONICAL_PUBLICATION', {k: v for k, v in result.items() if k != 'files'})


if __name__ == '__main__':
    main()
