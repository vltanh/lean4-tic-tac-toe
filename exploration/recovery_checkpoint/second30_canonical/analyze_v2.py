"""Read-only39-gate extension; no canonical write or public-base authority."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
import ast
import hashlib
import json
from pathlib import Path
if __package__:
    from . import analyze as old, gates_v2 as g
else:
    import analyze as old, gates_v2 as g

HERE,ROOT,TASK=old.HERE,old.ROOT,old.TASK


def proposed(raw,name):
    before='exploration.recovered_second_frontier001.winning_attack.inventory_closure001'
    after='recovered_second_1_123.winning_attack.inventory_closure001'
    text=raw.decode();count=text.count(before);changes=[]
    if count:
        text=text.replace(before,after)
        changes.append({'old':before,'new':after,'occurrences':count})
    out,tail=old.proposed_code(text.encode(),name)
    return out,changes+tail


def run(public):
    result=old.analyze(public)
    assert result['gate_count']==38 and result['currently_complete_gates']==38
    frozen=HERE/'plan_draft001.json'
    assert old.meta(frozen)['sha256']=='85dc537f093bc7e598c711f5cb86be2de7d74643628c7f55ab0025ec0b396b55'
    gate=g.GATES[-1];script=TASK/gate['script'];receipt_path=TASK/gate['receipt']
    receipt=old.read(receipt_path)
    assert receipt['complete_inventory_union'] is True and receipt['thirds']==659
    assert receipt['new_second_choices']==[30,94]
    flags={a.value for node in ast.walk(ast.parse(script.read_text()))
           if isinstance(node,ast.Call) and isinstance(node.func,ast.Attribute) and node.func.attr=='add_argument'
           for a in node.args if isinstance(a,ast.Constant) and isinstance(a.value,str) and a.value.startswith('--')}
    assert '--report' in flags
    ids={old.g.RESEARCH_PREFIX+x['receipt']:x['id'] for x in g.GATES}
    row={**gate,'canonical_command':['python3','-B','-u',old.g.CANONICAL_PREFIX+gate['script']],
         'canonical_receipt':old.g.CANONICAL_PREFIX+gate['receipt'],
         'declared_cli_flags':sorted(flags),'research_receipt_present':True,
         'research_receipt':old.meta(receipt_path),'receipt_format':receipt['format'],
         'observed_transitive_gate_dependencies':sorted(ids[n] for n in receipt['proof_inputs'] if n in ids),
         'path_metadata_fields':{k:type(v).__name__ for k,v in receipt.items() if 'loaded' in k or 'path' in k}}
    row['dependencies']=sorted(set(row['declared_dependencies'])|set(row['observed_transitive_gate_dependencies']))
    assert 'inventory659' not in row['dependencies']
    result['gates'].append(row)
    result['all_research_receipts_to_omit'][str(receipt_path.relative_to(ROOT))]={
        'canonical_path':row['canonical_receipt'],**old.meta(receipt_path)}
    prior_path=ROOT/g.PRIOR_RESEARCH/'verified.json';prior=old.read(prior_path)
    assert prior['complete_inventory_union'] is True and prior['thirds']==654
    assert prior['third_sha256']==receipt['prior_third_sha256']
    assert old.meta(prior_path)['sha256']=='7b07eae8714b0bc5cd377b6d5bbc85db0088b351b0ab0b5d213dafc00820ee8e'
    prior_pins={**prior['proof_inputs'],str(prior_path.relative_to(ROOT)):old.meta(prior_path)}
    replaced={}
    for name,pin in sorted(receipt['proof_inputs'].items()):
        assert old.meta(ROOT/name)==pin,('Changed inventory input',name)
        if name in ids:continue
        if name.startswith(old.g.RESEARCH_PREFIX):
            target=old.mapping(name)
            item={'canonical_path':target,'research_pin':pin,'preserve_bytes':not name.endswith('.py')}
            if name.endswith('.py'):
                raw,changes=proposed((ROOT/name).read_bytes(),name)
                item['preserve_bytes']=not changes
                if changes:result['proposed_exact_code_changes'][name]={
                    'substitutions':changes,'proposed_bytes':len(raw),'proposed_sha256':hashlib.sha256(raw).hexdigest()}
            if name in result['selected_nonreceipt_inputs']:
                assert result['selected_nonreceipt_inputs'][name]==item
            result['selected_nonreceipt_inputs'][name]=item
            for parent in (ROOT/name).parents:
                if parent==TASK.parent:break
                if not parent.is_relative_to(TASK):continue
                p=parent/'__init__.py';key=str(p.relative_to(ROOT))
                result['ancestor_initializer_state'][key]={'canonical_path':old.mapping(key),'present':p.is_file(),
                    **({'pin':old.meta(p)} if p.is_file() else {})}
        elif name.startswith('exploration/'):
            assert prior_pins.get(name)==pin,('External research file outside prior654 closure',name)
            if name==old.g.SHARED_RESEARCH:continue
            replaced[name]={'research_pin':pin,'replacement_contract':g.PRIOR_CANONICAL+'verified.json',
                            'copy_this_research_file':False}
        else:
            assert name.startswith(('ordinary-5x5x5/','TicTacToe/'))
            if name not in result['existing_public_premises']:
                item={'canonical_path':name,'research_pin':pin,'completed_existing_premise':True}
                if public is not None:
                    p=public/name;item['staged_counterpart_present']=p.is_file()
                    if p.is_file():item.update(staged_pin=old.meta(p),staged_bytes_equal=old.meta(p)==pin)
                result['existing_public_premises'][name]=item
    # Authenticate the canonical prior654 receipt as a whole completed premise
    # once the new public HEAD is supplied. Its own fresh transitive closure
    # replaces these research-only historical paths; they are not copied.
    result['prior654_completed_premise']={
        'research_receipt':str(prior_path.relative_to(ROOT)),'research_pin':old.meta(prior_path),
        'canonical_receipt':g.PRIOR_CANONICAL+'verified.json','complete_field':'complete_inventory_union',
        'expected_format':'SECOND123-COMPLETED-INVENTORY-TRANSPORT-V1','thirds':654,
        'third_sha256':prior['third_sha256'],'known_second_choices':prior['known_second_choices'],
        'canonical_contract_and_all_current_pins_must_be_authenticated':True,
        'underlying_old_source_archives_will_not_be_replayed':True,
        'runtime_imports':[g.PRIOR_CANONICAL+'__init__.py',g.PRIOR_CANONICAL+'domains.py']}
    result['historical_research_inputs_replaced_by_prior654']=replaced
    result['projection_json_policy']={
        'path':old.g.CANONICAL_PREFIX+'root_opening30/inventory_projection002.json',
        'preserve_original_bytes':True,'embedded_research_proof_inputs_are_ignored_metadata':True,
        'independent_current_geometry_rechecks_all_used_semantic_fields':True,
        'no_research_runtime_imports_or_hash_dependencies_are_created_by_its_metadata':True}
    done=set();layers=[]
    while len(done)<39:
        layer=sorted(r['id'] for r in result['gates'] if r['id'] not in done and set(r['dependencies'])<=done)
        assert layer;layers.append(layer);done.update(layer)
    result.update(format='SECOND30-CANONICAL-READONLY-PLAN-DRAFT-V2',gate_count=39,file_mode_gates=39,
                  report_output_gates=38,currently_complete_gates=39,pending_research_receipts=[],dependency_layers=layers)
    result['top_authentication_receipts'].append(old.g.RESEARCH_PREFIX+'inventory_closure001/verified.json')
    result['preserved38_gate_draft']={'path':str(frozen.relative_to(ROOT)),**old.meta(frozen)}
    result['prepare_requirements']=[
        'Wait for an explicit immutable public HEAD containing the completed canonical second123 and prior654 inventory.',
        'Authenticate all39 complete research receipts and the complete prior654 public receipt/current transitive closure.',
        'Freeze all initializer presence and absence before any canonical import.',
        'Apply only exact counted code namespace/path changes; preserve normalized source and comparison-projection bytes.',
        'Run39 fresh file-mode gates in dependency order; no historical research receipt is copied.',
        'CI uses38 temporary --report outputs and one default install-and-compare gate; outputs stay outside proof inputs.',
        'No seal, public checkout mutation or replay is authorized by this read-only plan.']
    result['helper_inputs'].update({str(p.relative_to(ROOT)):old.meta(p) for p in (Path(__file__),HERE/'gates_v2.py',frozen)})
    return result


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--public-root',type=Path)
    parser.add_argument('--output',type=Path,required=True);args=parser.parse_args()
    result=run(args.public_root.resolve() if args.public_root else None)
    out=args.output.resolve();assert out.is_relative_to(HERE) and not out.exists()
    raw=(json.dumps(result,sort_keys=True,separators=(',',':'))+'\n').encode();out.write_bytes(raw)
    print(json.dumps({'path':str(out.relative_to(ROOT)),**old.meta(out),'gates':39,
        'complete':39,'copy_inputs':len(result['selected_nonreceipt_inputs']),
        'public_premises':len(result['existing_public_premises']),
        'replaced_research_prior654_inputs':len(result['historical_research_inputs_replaced_by_prior654'])},sort_keys=True))
