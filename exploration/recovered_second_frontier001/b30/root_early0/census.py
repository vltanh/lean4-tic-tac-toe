#!/usr/bin/env python3
"""Exact post-O4 source-reuse census; it proves no new ordinary opening."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter,defaultdict
from pathlib import Path
import hashlib
import json
import sys

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
sys.path[:0]=[str(ROOT),str(CASE)]
from exploration.recovered_second_frontier001.adversarial.next_inventory001 import geometry as g
from two_round_121 import domains as d121

BOARD,LINES,MOTIONS=g.BOARD,g.LINES,g.MOTIONS
X3=frozenset((0,1,30));O2=frozenset((31,62))
P=ROOT/'exploration/recovered_second_frontier001/adversarial/next_inventory001'
PROVIDERS={
    'second0':(frozenset((0,1)),frozenset((33,62))),
    'second57':(frozenset((1,57)),frozenset((33,62))),
    'second121':(frozenset((1,121)),frozenset((31,62))),
    'third31_new':(frozenset((1,120)),frozenset((33,62))),
    'second123_new_conditional':(frozenset((1,123)),frozenset((31,62))),
}


def meta(path):
    b=Path(path).read_bytes()
    return {'bytes':len(b),'sha256':hashlib.sha256(b).hexdigest()}


def image(x,m):return frozenset(m[p] for p in x)


def prefix(name,a,b):
    """Literal first two reply rules of the explicitly pinned source code.

    These are geometric reply calculations, not source-family constructors.
    Published source completeness and a future actual adapter gate remain
    separate obligations if this census finds a full cover.
    """
    base,before=PROVIDERS[name]
    assert a in BOARD-base-before
    x3=base|{a};x4=x3|{b}
    if name=='second0':
        if a==4:
            q3=3
            q4=91 if b==120 else 100 if b in (20,104) else 20
        else:
            q3=4
            if 91 not in x4:q4=91
            else:
                marker,=x4-frozenset((0,1,91))
                q4=100 if marker in (20,43) else 20
    elif name=='second57':
        if a==91:q3,q4=4,(83 if b==31 else 31)
        else:
            q3=91
            q4=(3 if 0 in x4 else 0)if 4 in x4 else 4
    elif name=='second121':
        q3=d121.third_reply(a)
        if b in x3|before|{q3}:return None
        q4=d121.fourth_reply(a,b)[0]
    elif name=='third31_new':
        # All other second120 branches are already in the regular catalog.
        if a!=91:return None
        q3,q4=31,(124 if b==0 else 0)
    else:
        assert name=='second123_new_conditional'
        # Its three prior branches are global images of the regular/broad
        # sources already included in this union.
        if a in (0,120,124):return None
        q3,q4=0,(120 if b==124 else 124)
    if b in x3|before|{q3}:return None
    assert len(x4)==4 and not x4&before
    assert q3 in BOARD-x3-before and q4 in BOARD-x4-before-{q3}
    final=before|{q3,q4}
    assert len(final)==4 and not x4&final
    assert not any(len(line&x4)==4 and not line&final for line in LINES)
    return q3,q4,final


def summarize(choices):
    rows=[]
    for q,bindings in sorted(choices.items()):
        legal=BOARD-X3-O2-{q}
        assert q in BOARD-X3-O2 and len(legal)==119 and set(bindings)<=legal
        rows.append({'O3':q,'covered_X4':len(bindings),'missing_X4':sorted(legal-bindings.keys()),
                     'bindings':{str(p):row for p,row in sorted(bindings.items())}})
    return sorted(rows,key=lambda row:(-row['covered_X4'],row['O3']))


def run():
    prior_path=P/'post_o4_retiming001.json'
    prior=json.loads(prior_path.read_text())
    assert prior['geometry_only'] is True and prior['catalog_fourth_roots']==52749
    prior30=next(row for row in prior['reports'] if row['b']==30)
    assert prior30['X3']==sorted(X3) and prior30['before_O2']==sorted(O2)
    ordinary=defaultdict(dict)
    for row in prior30['choices']:
        for p,binding in row['bindings'].items():
            ordinary[row['O3']][int(p)]={'catalog':'regular_52749','binding':binding}
    additions=defaultdict(lambda:defaultdict(dict))
    counts=Counter();digest=hashlib.sha256()
    for mi,m in enumerate(MOTIONS):
        inverse=tuple(m.index(p) for p in range(125))
        for xp in sorted(BOARD-X3-O2):
            actual=X3|{xp};canonical=image(actual,inverse)
            for name,(base,before) in PROVIDERS.items():
                if not base<=canonical or canonical&before:continue
                extra=canonical-base
                assert len(extra)==2
                for a in sorted(extra):
                    b,=extra-{a}
                    result=prefix(name,a,b)
                    if result is None:continue
                    q3,q4,final=result
                    counts[name+'_legal_source_prefixes']+=1
                    moved=image(final,m)
                    if not O2<=moved or moved&actual:continue
                    for q in sorted(moved-O2):
                        reply,=moved-O2-{q}
                        assert q in BOARD-X3-O2 and xp!=q
                        assert reply in BOARD-actual-O2-{q}
                        row={'provider':name,'motion':mi,'canonical_X2':sorted(base),
                             'canonical_X3_move':a,'canonical_X4_move':b,
                             'canonical_X4':sorted(canonical),'canonical_O2':sorted(before),
                             'canonical_O3_reply':q3,'canonical_O4_reply':q4,
                             'canonical_O4':sorted(final),'actual_O4_reply':reply}
                        additions[name][q].setdefault(xp,row)
                        digest.update(g.json.dumps([name,mi,xp,a,b,q,reply],separators=(',',':')).encode())
                        counts[name+'_transport_witnesses']+=1
    complete=defaultdict(dict,{q:dict(v) for q,v in ordinary.items()})
    for name,rows in additions.items():
        if name=='second123_new_conditional':continue
        for q,bindings in rows.items():
            for xp,row in bindings.items():complete[q].setdefault(xp,row)
    conditional=defaultdict(dict,{q:dict(v) for q,v in complete.items()})
    for q,bindings in additions['second123_new_conditional'].items():
        for xp,row in bindings.items():conditional[q].setdefault(xp,row)
    old_summary=summarize(ordinary);new_summary=summarize(complete);conditional_summary=summarize(conditional)
    code=[Path(__file__),P/'geometry.py',P/'post_o4_retiming001.py',prior_path,
          CASE/'broad_counter_openings/strategy.py',CASE/'last4_controller/controller.py',
          CASE/'two_round/verify.py',CASE/'endpoint_four/verify.py',CASE/'two_round_121/domains.py',
          CASE/'recovered_third_1_91_120/opening_lifts/strategy.py',
          ROOT/'exploration/recovered_second_frontier001/root_opening123/strategy.py',
          ROOT/'exploration/recovered_second_frontier001/root_opening123/domains.py']
    # The separately published third31 controller is the source of the new
    # second120 branch's literal O3/O4 replies.
    if not code[-3].is_file():
        code[-3]=ROOT/'exploration/recovered_third_1_91_120/opening_lifts/strategy.py'
    report={'format':'B30-EARLY0-NONREGULAR-POST-O4-REUSE-CENSUS-V1',
            'geometry_only':True,'new_complete_source_or_adapter_claim':False,
            'target_X3':sorted(X3),'target_O2':sorted(O2),'motions':len(MOTIONS),
            'historical_X3_X4_order_may_be_reversed':True,
            'historical_O3_O4_order_may_be_reversed':True,
            'regular_catalog_fourths':52749,'source_prefixes':dict(PROVIDERS),
            'counts':dict(sorted(counts.items())), 'witness_sha256':digest.hexdigest(),
            'regular_only':old_summary,'published_source_union':new_summary,
            'with_conditional_second123':conditional_summary,
            'individual_source_covers':{name:summarize(rows) for name,rows in sorted(additions.items())},
            'published_uniform_O3':sorted(row['O3'] for row in new_summary if row['covered_X4']==119),
            'conditional_uniform_O3':sorted(row['O3'] for row in conditional_summary if row['covered_X4']==119),
            'notes':[
                'Only the stated source catalog is tested; an uncovered reply is UNKNOWN for the actual game.',
                'First two O replies are computed from literal pinned source rules. Source archives and actual adapters are not replayed here.',
                'Any successful transport is legal after O4 because both players have at most four marks before that cut; no earlier five-in-a-row terminal can occur.',
                'The second123 contribution is kept conditional independently of whether its eventual full receipt has appeared.',
                'A uniform O3 cover, if found, would still require authenticated completed source contracts and an actual adapter gate.'
            ],
            'inputs':{str(path.relative_to(ROOT)):meta(path) for path in code}}
    report['source_prefixes']={name:{'X2':sorted(x),'O2':sorted(o)} for name,(x,o) in PROVIDERS.items()}
    raw=(json.dumps(report,sort_keys=True,separators=(',',':'))+'\n').encode()
    target=HERE/'census.json'
    if target.exists():assert target.read_bytes()==raw
    else:target.write_bytes(raw)
    print(json.dumps({'path':str(target.relative_to(ROOT)),'sha256':hashlib.sha256(raw).hexdigest(),
                      'published_best':[{k:v for k,v in row.items() if k!='bindings'} for row in new_summary[:3]],
                      'conditional_best':[{k:v for k,v in row.items() if k!='bindings'} for row in conditional_summary[:3]],
                      'published_uniform_O3':report['published_uniform_O3'],
                      'conditional_uniform_O3':report['conditional_uniform_O3']},sort_keys=True))


if __name__=='__main__':run()
