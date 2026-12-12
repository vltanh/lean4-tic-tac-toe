"""Read-only replay inventory; no canonical preparation or execution authority."""
if not __debug__:
    raise RuntimeError('Assertions required')

RESEARCH_PREFIX='exploration/recovered_second_frontier001/b30/'
CANONICAL_PREFIX='ordinary-5x5x5/recovered_second_1_30/'
SHARED_RESEARCH='exploration/recovered_second_frontier001/adversarial/large_sources.py'
SHARED_CANONICAL='ordinary-5x5x5/recovered_second_1_123/adversarial/large_sources.py'


def inventory():
    gates=[]
    def add(key,script,receipt,complete,arguments=(),report=True,dependencies=()):
        gates.append({'id':key,'script':script,'arguments':list(arguments),'receipt':receipt,
                      'complete_field':complete,'entry_mode':'file','supports_report':report,
                      'declared_dependencies':list(dependencies)})
    add('normal_double','adversarial/normal/verify_double.py','adversarial/normal/double_verified.json','complete_source')
    add('normal_guards','adversarial/normal/guards/verify.py','adversarial/normal/guards/complete/verified.json','complete_source')
    add('normal_controller','adversarial/normal/controller_proof/verify.py','adversarial/normal/controller_proof/verified.json',
        'complete_normal_controller',dependencies=('normal_double','normal_guards'))
    for frame in ('endpoint','midpoint','intercepted4'):
        folder='winning_attack/early33_'+frame+'/source_proof/'
        add('early33_'+frame,folder+'verify.py',folder+'complete/'+frame+'/verified.json','complete_source',('--frame',frame))
    folder='winning_attack/early33_main/source_proof/'
    add('early33_main',folder+'verify.py',folder+'complete/verified.json','complete_source')
    add('early33_controller','winning_attack/early33_controller/verify.py','winning_attack/early33_controller/verified.json',
        'complete_ordinary_fifth_family',report=False,
        dependencies=('early33_endpoint','early33_midpoint','early33_intercepted4','early33_main'))
    for frame in ('corner','force90','force92','force94','main24'):
        folder='adversarial/early91/source_proof/'
        add('early91_'+frame,folder+'verify.py',folder+'complete/'+frame+'/verified.json','complete_source',('--frame',frame))
    add('early91_controller','adversarial/early91/controller_proof/verify.py','adversarial/early91/controller_proof/verified.json',
        'complete_ordinary_family',dependencies=tuple('early91_'+f for f in ('corner','force90','force92','force94','main24')))
    add('normal_prefix','adversarial/normal_prefix/verify.py','adversarial/normal_prefix/verified.json',
        'complete_normal_fourth_family',dependencies=('normal_controller','early33_controller','early91_controller'))
    for frame in ('ghost43','ghost81','ghost100','both43_81','both43_100'):
        folder='components/collision/source_proof/'
        add('collision_'+frame,folder+'verify.py',folder+'complete/'+frame+'/verified.json','complete_source',('--frame',frame))
    add('collision_controller','components/collision/controller_proof/verify.py','components/collision/controller_proof/verified.json',
        'complete_fourth',dependencies=tuple('collision_'+f for f in ('ghost43','ghost81','ghost100','both43_81','both43_100')))
    folder='root_early0/h7_preemptive/'
    add('early0_ordinary_union',folder+'ordinary_union/verify.py',folder+'ordinary_union/verified.json','complete_ordinary_adapter')
    frames=('main60','force90','force60_owned91','force90_owned91','early33_93','early33_owned93',
            'early33_owned93_24','early91_owned93','early91_owned93_24','both33_120_preempt60',
            'both33_120_force90','both91_120_preempt60','both91_120_force90')
    for frame in frames:
        add('early0_'+frame,folder+'source_proof/verify.py',folder+'source_proof/complete/'+frame+'/verified.json',
            'complete_source',('--frame',frame))
    add('early0_controller','root_early0/controller_proof/verify.py','root_early0/controller_proof/verified.json',
        'complete_third_position',dependencies=('early0_ordinary_union',)+tuple('early0_'+f for f in frames))
    add('second30','root_opening30/verify.py','root_opening30/verified.json','complete_second_position',
        dependencies=('normal_prefix','collision_controller','early0_controller'))
    add('second94','root_second94/verify.py','root_second94/verified.json','complete_second_position',dependencies=('second30',))
    assert len(gates)==38 and len({g['id'] for g in gates})==38
    assert sum(g['supports_report'] for g in gates)==37
    return gates


GATES=inventory()
