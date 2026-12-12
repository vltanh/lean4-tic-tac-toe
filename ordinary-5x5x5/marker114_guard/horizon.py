"""Independent finite geometry bound; source defenses remain explicit premises."""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter,deque
from itertools import combinations
from pathlib import Path
import hashlib,json,time
from geometry import BOARD,F,D,R,LS,holes,unsafe

def mask(ps):return sum(1<<p for p in ps)
FULL=(1<<125)-1;LINES=tuple(sorted(map(mask,LS)))
def bits(v):
    while v:
        b=v&-v;yield b.bit_length()-1;v^=b
def won(v):return any(v&e==e for e in LINES)
def main():
    start=time.monotonic();queue=deque();seen=set();counts=Counter();depth=Counter();digest=hashlib.sha256()
    def add(x,o,ends,origin):
        key=(mask(x),mask(o),tuple(sorted(ends)))
        counts['entries_'+origin]+=1
        if key not in seen:seen.add(key);queue.append(key)
    forced=[]
    for pair in combinations(sorted(BOARD-F-D),2):
        x=F|set(pair);hs=holes(x,D,LS)
        if hs:
            h,=hs;forced.append((x,h));continue
        if x&R:continue
        bad=[u for u in R if unsafe(x|{u},D|(R-{u}))];assert len(bad)<=1
        q=bad[0] if bad else 104;add(x,D|{q},R-{q},'normal')
    for x,h in forced:
        for p in BOARD-x-D-{h}-R:
            add(x|{p},D|{h,104},{41,83},'postblock')
    maximum=0
    while queue:
        x,o,ends=queue.popleft();r,t=ends;em=(1<<r)|(1<<t);n=o.bit_count()
        assert x.bit_count()==n and not x&o and not won(x) and not won(o)
        assert not (x|o)&em and won(o|em)
        forced_here={}
        for e in LINES:
            if e&o:continue
            used=(e&x).bit_count();assert used<=3
            if used!=3:continue
            ps=tuple(bits(e&~x));assert len(ps)==2
            for p,h in (ps,ps[::-1]):
                assert p not in ends and h not in ends
                if p in forced_here:assert forced_here[p]==h
                forced_here[p]=h
        legal=FULL&~(x|o);quiet=legal.bit_count()-len(forced_here)-2
        assert quiet>=0
        depth[n]+=1;counts['quiet_arrivals']+=quiet;counts['endpoints']+=2
        maximum=max(maximum,n+(2 if quiet else 1))
        for p,h in sorted(forced_here.items()):
            xx=x|(1<<p);oo=o|(1<<h);assert not won(xx)
            counts['forced_transitions']+=1
            if won(oo):counts['forced_O_wins']+=1;continue
            key=(xx,oo,ends)
            if key not in seen:seen.add(key);queue.append(key)
        digest.update(json.dumps([x,o,ends,sorted(forced_here.items()),quiet],separators=(',',':')).encode())
    assert counts['entries_normal']==6325 and counts['entries_postblock']==330
    report={'format':'MARKER114-CONDITIONAL-HORIZON-V1','complete_sources_assumed':True,
        'actual_controller_verified':False,'counter_boards':len(seen),'boards_by_O_round':dict(depth),
        'maximum_counter_win_or_handoff_round':maximum,'counts':dict(counts),
        'geometry_sha256':digest.hexdigest()}
    Path(__file__).with_suffix('.json').write_text(json.dumps(report,indent=2,sort_keys=True)+'\n')
    print(json.dumps(report|{'seconds':time.monotonic()-start},sort_keys=True),flush=True)
if __name__=='__main__':main()
