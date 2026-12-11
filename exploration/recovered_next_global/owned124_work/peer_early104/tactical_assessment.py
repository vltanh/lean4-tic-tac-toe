"""Necessary source-format/tactical screens; no defense or loss inference."""
if not __debug__:
    raise RuntimeError('Assertions required')

from collections import Counter
from pathlib import Path
import json
import sys
import time
import geometry_assessment as d

DIAG = d.ROOT/'exploration/recovered_last4_early104/diagnosis'
sys.path.insert(0,str(DIAG))
import bounds


def live(o):
    mask=d.bits(o)
    return tuple(e for e in d.MASKS if not e&mask)


def main():
    started=time.monotonic()
    geometry=d.HERE/'geometry_assessment.json'
    report=json.loads(geometry.read_text())
    pins={str(p.relative_to(d.ROOT)):d.meta(p) for p in
          (Path(__file__),d.HERE/'geometry_assessment.py',geometry,DIAG/'verified_bounds.json')}
    pins.update(bounds.inputs())
    assert set(bounds.lines())==set(d.LINES)
    preferred=[]
    for q in sorted(d.BOARD-d.BASE-d.BEFORE):
        lower=[bounds.capacity(d.BEFORE|{q},axis,d.BASE) for axis in range(3)]
        preferred.append({'reply':q,'fixed_X_lower':lower})
    preferred.sort(key=lambda r:(min(r['fixed_X_lower']),r['reply']))
    forced=[];arrivals=0;bad=[];after_counts=Counter()
    for entry in report['forced_roots']:
        x=frozenset(entry['x7']);q=entry['reply'];o=d.BEFORE|{q}
        assert d.classify(d.bits(x),d.LIVE)==('four',(q,))
        lower=[bounds.capacity(o,axis,x) for axis in range(3)]
        forced.append({'index':entry['index'],'reply':q,'lower':lower,
                       'flat_axes':[a for a,n in enumerate(lower) if n<=111]})
        current=live(o)
        for p in sorted(d.BOARD-x-o):
            kind,hs=d.classify(d.bits(x|{p}),current)
            after_counts[kind]+=1;arrivals+=1
            if kind in ('win','double_four'):
                bad.append({'index':entry['index'],'reply':q,'xp8':p,'kind':kind,'holes':list(hs)})
    assert arrivals==1040*111
    forks=[]
    for entry in report['quiet_forks']:
        x=frozenset(entry['x7']);assert d.classify(d.bits(x),d.LIVE)[0]=='fork'
        safe=[]
        for q in sorted(d.BOARD-x-d.BEFORE):
            o=d.BEFORE|{q};current=live(o)
            if all(d.classify(d.bits(x|{p}),current)[0] not in ('win','double_four')
                   for p in d.BOARD-x-o):
                lower=[bounds.capacity(o,axis,x) for axis in range(3)]
                safe.append({'reply':q,'lower':lower,
                             'flat_axes':[a for a,n in enumerate(lower) if n<=111]})
        forks.append({'index':entry['index'],'x7':entry['x7'],'safe_replies':safe})
    excluded=[r for r in forced if not r['flat_axes']]
    result={
        'format':'OWNED124-EARLY104-NECESSARY-SCREENS-V1',
        'complete_source':False,'ordinary_loss_claimed':False,
        'capacity_is_necessary_not_sufficient':True,
        'capacity_bound_premise':'freshly verified planar templates, exact pins below',
        'available_after_O7':111,'fixed_X_reply_order':preferred,
        'forced_roots':len(forced),'forced_actual_X8_arrivals':arrivals,
        'forced_after_block_classification':dict(after_counts),
        'forced_after_block_win_or_double':bad,
        'forced_flat_format_exclusions':excluded,
        'forced_lower_minimum_counts':dict(Counter(min(r['lower']) for r in forced)),
        'forced_rows':forced,'quiet_fork_roots':forks,'proof_inputs':pins,
    }
    assert all(d.meta(d.ROOT/name)==pin for name,pin in pins.items())
    target=d.HERE/'tactical_assessment.json';raw=d.encoded(result)
    if target.exists():assert target.read_bytes()==raw
    else:target.write_bytes(raw)
    print(json.dumps({'preferred':preferred[:8],
        'forced_flat_format_exclusions':len(excluded),
        'forced_after_block_classification':dict(after_counts),
        'forced_after_block_win_or_double':len(bad),
        'quiet_forks':[{ 'index':r['index'],'safe_replies':[s['reply'] for s in r['safe_replies']]}
                       for r in forks],
        'seconds':time.monotonic()-started,'report':str(target.relative_to(d.ROOT)),
        **d.meta(target)},sort_keys=True),flush=True)


if __name__=='__main__':main()
