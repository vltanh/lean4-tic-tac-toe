"""Read-only independent review of the shared91 composition boundaries."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
from math import comb
import hashlib
import importlib
import json
import sys

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0,str(ROOT))
peer=ROOT/'exploration/recovered_second_frontier001/adversarial/generic_early91_001'
d=importlib.import_module('exploration.recovered_second_frontier001.adversarial.generic_early91_001.domains')


def pin(p):
    raw=p.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


paths=[peer/n for n in ('domains.py','source.py','controller.py','verify.py','controller_verify.py','facade_geometry.cpp')]
paths += [peer/'source_proof/domains.py',peer/'source_proof/source.py',Path(__file__)]
pins={str(p.relative_to(ROOT)):pin(p) for p in paths}
board=set(range(125))
lines=set()
for a,b in combinations(range(125),2):
    aa=(a//25,a//5%5,a%5)
    bb=(b//25,b//5%5,b%5)
    delta=tuple(y-x for x,y in zip(aa,bb))
    if all(v in (-4,0,4) for v in delta):
        lines.add(frozenset(sum((aa[j]+t*delta[j]//4)*(25,5,1)[j] for j in range(3)) for t in range(5)))
assert len(lines)==109 and lines==set(d.LINES)
assert {frozenset(d.XY[p] for p in e) for e in lines}==lines
B,O=d.BASE,d.BEFORE


def wins(x):
    return any(e<=x for e in lines)


def holes(x,o):
    return {next(iter(e-x)) for e in lines if not e&o and len(e&x)==4}


fours={}
wins6=set()
variables=board-B-O
for e in lines:
    if e&O:
        continue
    fixed=B|e
    if len(fixed)<=6:
        for extra in combinations(sorted(board-fixed-O),6-len(fixed)):
            wins6.add(fixed|frozenset(extra))
    for h in e-B:
        fixed=B|(e-{h})
        if len(fixed)>6:
            continue
        for extra in combinations(sorted(board-fixed-O-{h}),6-len(fixed)):
            x=fixed|frozenset(extra)
            if wins(x):
                continue
            assert holes(x,O)=={h}
            assert x not in fours or fours[x]==h
            fours[x]=h
assert len(wins6)==1 and len(fours)==382
counts=Counter()
binding=hashlib.sha256()
for x,h in sorted(fours.items(),key=lambda row:tuple(sorted(row[0]))):
    assert d.initial_choice(x)==(h,'forced_wait')
    for p in sorted(board-x-O-{h}):
        xx=x|{p}
        assert not wins(xx) and not holes(xx,O|{h})
        selected=next((q for q in (24,104,20) if q not in xx),None)
        assert selected is not None and selected!=h
        assert holes(xx,O|{selected})=={h}
        assert O|{h,selected}==(O|{selected})|{h}
        q,name,flip,canonical=d.selected_frame(xx)
        assert q==selected and canonical==frozenset(d.XY[a] if flip else a for a in xx)
        counts[str(selected)]+=1
        binding.update(d.encoded([sorted(x),h,p,selected,name,flip]))
assert sum(counts.values())==43166
literal=B|{20,24,104}
assert d.initial_choice(literal)==(4,'literal_wait')
assert len(board-literal-O-{4})==113
assert all(not wins(literal|{p}) and not holes(literal|{p},O|{4}) for p in board-literal-O-{4})
assert comb(116,4)+comb(115,3)+comb(114,2)==7413591
assert 260129*113==29394577
assert all(pin(ROOT/n)==v for n,v in pins.items())
report={'format':'SHARED-EARLY91-COMPOSITION-READONLY-REVIEW-V1','passed':True,
    'review_only':True,'source_complete':False,'source_archives_replayed':False,
    'independent_lines':109,'forced_X6':382,'genuine_X6_wins':1,
    'forced_X7_retimings':43166,'forced_retimings_by_selector':dict(counts),
    'literal_H7_domain':113,'selected_raw_H7_domain':7413591,
    'ordinary_raw_nonwinning_X6_X7_histories':29394577,
    'binding_sha256':binding.hexdigest(),
    'code_review':[
        'Native geometry enumerates every colex position and all pending-source multiplicities with assertions enabled.',
        'Pure facade gate binds all selected nonwinning H7 entries and all pending H8 interfaces to completed source receipts.',
        'Ordinary gate explicitly distinguishes native exhaustive normal-arrival geometry from Python forced/literal callback replay.',
        'Retiming preserves opaque child payloads and equal post-move occupied sets; only the outer actual reply is changed.',
        'The pure facade continues through virtual O wins; the ordinary wrapper terminates only on the actual board.',
        'Every normal/finite child remains an explicit completed theorem premise; no earlier controller is a dependency.',
        'Input hashes, loaded Python code, nested runtime restoration and fail-closed constructors remain required.'],
    'proof_inputs':pins}
path=HERE/'reviews/shared91_composition_readonly001.json'
path.parent.mkdir(exist_ok=True)
with path.open('xb') as stream:stream.write(d.encoded(report))
print(json.dumps({'path':str(path.relative_to(ROOT)),**pin(path),'passed':True,'forced_X7':43166},sort_keys=True))
