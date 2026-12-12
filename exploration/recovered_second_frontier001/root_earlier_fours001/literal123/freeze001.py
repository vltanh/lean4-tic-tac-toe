"""Freeze both completed literal source layers and their read-only audit."""
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
sys.path.insert(0,str(ROOT))
from exploration.recovered_second_frontier001.root_earlier_fours001.literal123.source_proof import source as pure
from exploration.recovered_second_frontier001.root_earlier_fours001.literal123.controller_proof import source as ordinary

review = HERE.parents[1]/'adversarial/generic_early91_001/reviews/literal123_readonly001.json'
audit = pure.read(review)
assert audit['passed'] is True
pure_receipt, receipt = pure.completed_receipt(),ordinary.completed_receipt()
default = pure.read(HERE/'default_check001.json')
assert default['pure_default_contracts'] is True and default['ordinary_default_contract'] is True
paths = {HERE/n for n in ('README.md','geometry.py','geometry001.json','normalize001.py','freeze001.py','default_check001.json')}
paths |= {pure.HERE/n for n in ('__init__.py','source.py','verify.py','originals.json','verified.json')}
paths |= {ordinary.HERE/n for n in ('__init__.py','source.py','verify.py','verified.json')}
paths.add(review)
release = {'format':'LITERAL-FORCED123-COMPLETE-ORDINARY-RELEASE-V1',
           'complete_ordinary_fifth':True,'root_X5':sorted(ordinary.BASE),
           'before_O4':sorted(ordinary.BEFORE),'forced_actual_O5':123,
           'pure_source_positions':6554,'pure_original_allocations':799,
           'sixth_entry_bindings':115,'ordered_seventh_bindings':12995,
           'ordinary_fullplays':receipt['ordinary_fullplays'],
           'default_contracts_passed':True,
           'files':{str(p.relative_to(ROOT)):pure.meta(p) for p in sorted(paths)},
           'transitive_proof_inputs':ordinary.proof_inputs(),
           'pure_source_receipt':pure.meta(pure.HERE/'verified.json'),
           'ordinary_receipt':pure.meta(ordinary.HERE/'verified.json'),
           'whole_early_guard_family_claimed':False,'empty_board_claimed':False,
           'new_kernel_checked_Lean_instance':False}
target = HERE/'release001.json'
with target.open('xb') as stream:stream.write(pure.encoded(release))
print(json.dumps({'release':str(target.relative_to(ROOT)),**pure.meta(target),
                  'payload_files':len(paths),'transitive_proof_inputs':len(release['transitive_proof_inputs'])}))
