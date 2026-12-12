"""The exact fresh canonical replay DAG; no source data are loaded here."""

PUBLIC_REF = '9619aef47cacd25137b1a13f568d0e3023c66b22'
RESEARCH = 'exploration/recovered_second_frontier001/'
CANONICAL = 'ordinary-5x5x5/recovered_second_1_123/'
MODULE = 'recovered_second_1_123.'
FORMAT = 'SECOND123-CANONICAL-RECOVERY-V1'


def gate(name, entry, receipt, complete, dependencies=(), args=()):
    return {'id': name, 'mode': 'file', 'entry': CANONICAL + entry,
            'args': list(args), 'receipt': CANONICAL + receipt,
            'research_receipt': RESEARCH + receipt,
            'complete_field': complete, 'dependencies': list(dependencies)}


GATES = []
SMALL = 'winning_attack/offline_recovery001/proof_small/'
for name in ('double123', 'endpoint', 'midpoint', 'intercepted4'):
    GATES.append(gate(name, SMALL + 'verify.py',
                      SMALL + 'complete/' + name + '/verified.json',
                      'complete_source', args=('--frame', name)))
MAIN = 'winning_attack/offline_recovery001/main/source_proof/'
GATES.append(gate('early33_main', MAIN + 'verify.py', MAIN + 'complete/verified.json',
                  'complete_source'))
EC = 'winning_attack/offline_recovery001/controller/'
GATES.append(gate('early33_controller', EC + 'verify.py', EC + 'verified.json',
                  'complete_ordinary_fifth_family',
                  ('endpoint', 'midpoint', 'intercepted4', 'early33_main')))
NG = 'adversarial/normal_guards/'
GATES.append(gate('normal_guards', NG + 'verify.py', NG + 'complete/verified.json',
                  'complete_source'))
NC = 'adversarial/normal_controller/'
GATES.append(gate('normal_controller', NC + 'verify.py', NC + 'verified.json',
                  'complete_normal_controller', ('normal_guards', 'double123')))
E91 = 'components/early91_recovery001/'
for name in ('corner', 'force90', 'force92', 'force94', 'main24'):
    GATES.append(gate('early91_' + name, E91 + 'source_proof/verify.py',
                      E91 + 'source_proof/complete/' + name + '/verified.json',
                      'complete_source', args=('--frame', name)))
GATES.append(gate('early91_controller', E91 + 'controller_proof/verify.py',
                  E91 + 'controller_proof/verified.json', 'complete_ordinary_family',
                  tuple('early91_' + n for n in ('corner', 'force90', 'force92', 'force94', 'main24'))))
INNER = 'adversarial/early124_inner_reuse/'
GATES.append(gate('early124_inner', INNER + 'verify.py', INNER + 'verified.json',
                  'complete_ordinary_adapter', args=('--report', '{receipt}')))
EARLY124_FRAMES = (
    'late93', 'early4_main', 'early4_91', 'early4_64',
    'early91_axis_main', 'early91_axis92', 'early91_axis9290',
    'early91_axis63', 'early91_axis6392', 'early4_9193_axis',
    'early4_9193_axis92', 'early4_64_93_h8', 'first_h3_collision',
)
E124 = 'root_early124/'
for name in EARLY124_FRAMES:
    GATES.append(gate('early124_' + name, E124 + 'source_proof/verify.py',
                      E124 + 'source_proof/complete/' + name + '/verified.json',
                      'complete_source', args=('--frame', name)))
GATES.append(gate('early124_guards', E124 + 'guards/verify.py',
                  E124 + 'guards/complete/verified.json', 'complete_source'))
GATES.append(gate('early124_controller', E124 + 'controller_proof/verify.py',
                  E124 + 'controller_proof/verified.json', 'complete_ordinary_family',
                  ('early124_inner', 'early124_guards',
                   *('early124_' + n for n in EARLY124_FRAMES))))
OPEN = 'root_opening123/'
GATES.append(gate('prior_three', OPEN + 'verify_prior_three.py',
                  OPEN + 'prior_three_verified.json', 'complete_third_interfaces'))
GATES.append(gate('second123', OPEN + 'verify.py', OPEN + 'verified.json',
                  'complete_second_position',
                  ('normal_controller', 'early33_controller', 'early91_controller',
                   'early124_controller', 'prior_three')))
BY_ID = {g['id']: g for g in GATES}
assert len(GATES) == len(BY_ID) == 32
assert len({g['receipt'] for g in GATES}) == 32
seen = set()
for item in GATES:
    assert set(item['dependencies']) <= seen
    seen.add(item['id'])

# These already-completed public contracts replace only the prior-three
# adapter's research imports. They remain explicit, immutable premises.
PUBLIC_PREMISES = (
    ('ordinary-5x5x5/recovered_third_1_91_120/opening_lifts/old_fourths_verified.json',
     'complete_fourth_interfaces'),
    ('ordinary-5x5x5/owned124_openings/verified.json', 'complete'),
    ('ordinary-5x5x5/broad_counter_openings/verified.json', 'complete'),
)

# Every old external research input must belong to one of these published
# premise closures. None is copied into the new package or used at runtime.
OLD_PREMISE_PREFIXES = (
    'exploration/recovered_third_1_91_120/',
    'exploration/recovered_next_global/owned124_lifts/',
    'exploration/recovered_next_global/owned124_work/',
)
