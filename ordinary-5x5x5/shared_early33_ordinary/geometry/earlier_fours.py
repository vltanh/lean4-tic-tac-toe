"""Exact small earlier forced-prefix obligations, without source claims."""
if not __debug__:
    raise RuntimeError('Assertions required')
from itertools import permutations
from pathlib import Path
import json
if __package__:
    from . import normal_geometry as d
else:
    import normal_geometry as d

HERE=d.HERE
O3=frozenset((0,31,62))
O4=O3|{124}


def build():
    fourth=[]
    for x,hs in sorted(d.four_roots(frozenset((1,)),O3,4).items(),key=lambda r:tuple(sorted(r[0]))):
        h=next(iter(hs));assert h!=124 and not d.holes(x,O3|{h})
        histories=[{'second':b,'third':a,'fourth':p} for b,a,p in permutations(sorted(x-{1}))]
        assert len(histories)==6 and all(row['second'] not in {0,1,31,62} for row in histories)
        fourth.append({'index':len(fourth),'x4':sorted(x),'before_o3':sorted(O3),
                       'forced_o4':h,'after_o4':sorted(O3|{h}),
                       'ordinary_setup_reply124_is_wrong':True,'histories':histories})
    assert len(fourth)==8
    fifth=[]
    for x,hs in sorted(d.four_roots(frozenset((1,93)),O4,5).items(),key=lambda r:tuple(sorted(r[0]))):
        h=next(iter(hs));assert not d.holes(x,O4|{h})
        predecessors=[]
        for p in sorted(x-{1}):
            xx=x-{p};old=d.holes(xx,O3)
            predecessors.append({'x4':sorted(xx),'arrival_x5':p,'prior_x4_holes':sorted(old),
                                 'normal_o4_124_was_tactically_legal':not old or old=={124}})
        assert any(row['normal_o4_124_was_tactically_legal'] for row in predecessors)
        branch='owned33' if 33 in x else ('compatible33' if h==33 else 'other_forced_reply')
        fifth.append({'index':len(fifth),'x5':sorted(x),'before_o4':sorted(O4),
                      'forced_o5':h,'after_o5':sorted(O4|{h}),
                      'branch':branch,'physical_predecessors':predecessors})
    assert len(fifth)==32
    assert sum(row['branch']=='owned33' for row in fifth)==3
    assert sum(row['branch']=='compatible33' for row in fifth)==1
    assert sum(row['branch']=='other_forced_reply' for row in fifth)==28
    return {'format':'GENERIC-FIRST1-EARLIER-FORCED-PREFIX-GEOMETRY-V1',
            'geometry_only':True,'source_complete':False,'first_class_complete':False,
            'first_x':1,'first_o':62,'proposed_o2':31,'proposed_o3':0,
            'X4_four_count':8,'X4_ordered_histories':48,'X5_four_count':32,
            'X5_owned33_count':3,'X5_compatible_O5_33_count':1,'X5_other_forced_O5_count':28,
            'fourth_entries':fourth,'fifth_entries':fifth,
            'scope':['The exact pre-O4 set is {0,31,62}; O4 must be the listed hole, not124.',
                     'The exact pre-O5 set is {0,31,62,124}; O5 must be the listed hole.',
                     'These are equal-turn after-block roots for a future ordinary continuation contract, not supplied pure certificates.',
                     'All three owned33 fifths are delegated to these guards, before the proposed shared early33 quiet selector.',
                     'The one compatible33 fifth already follows the intended normal O5=33 but is retained in this complete finite envelope.',
                     'Some physical X4 predecessors of a fifth already needed an earlier block. The full predecessor list marks those histories explicitly.',
                     'No completion is inferred for early0, early124, early33, early91 or the whole first opening.'],
            'proof_inputs':{str(p.relative_to(d.ROOT)):d.meta(p) for p in (Path(__file__),Path(d.__file__))}}


if __name__=='__main__':
    report=build();path=HERE/'earlier_fours.json';assert not path.exists()
    path.write_bytes(d.encoded(report))
    print(json.dumps({'path':str(path.relative_to(d.ROOT)),**d.meta(path),'X4':8,'X5':32},sort_keys=True))
