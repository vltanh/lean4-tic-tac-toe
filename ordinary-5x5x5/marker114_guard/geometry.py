"""Regenerate marker114 controller obligations, without assuming sources."""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from itertools import combinations
from pathlib import Path
import json, sys
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/"ordinary-5x5x5"))
from early81_guard.proof import BOARD, lines, holes, fork, v
F=frozenset({0,1,91,114})
D=frozenset({4,20,33,43,62})
R=frozenset({41,83,104})
LS=lines()
def unsafe(x,o):
    return v.won(x) or bool(holes(x,o,LS)) or fork(x,o,LS)
def main():
    counts=Counter(); selected=set(); forced=[]; small={}; collisions=[]
    o6=D|{104}
    shared=F|{41,83}
    for p in BOARD-shared-o6:
        small[tuple(sorted(shared|{p}))]="shared"
    for u in (41,83):
        mate,={41,83}-{u}
        for pair in combinations(sorted(BOARD-F-{u}-o6-{mate}),2):
            x=F|{u}|set(pair)
            if unsafe(x,o6|{mate}):
                small[tuple(sorted(x))]="literal"+str(u)
    for pair in combinations(sorted(BOARD-F-D),2):
        x=F|set(pair); assert len(x)==6 and not v.won(x)
        hs=holes(x,D,LS); assert len(hs)<=1 and not fork(x,D,LS)
        if hs:
            h,=hs;forced.append((x,h));counts["forced"]+=1;continue
        owned=x&R
        if owned:
            if 104 in owned: counts["owns31" if 31 in x else "take31"]+=1
            else: counts["interception_pair"]+=1
            continue
        bad=[u for u in sorted(R) if unsafe(x|{u},D|(R-{u}))]
        if len(bad)>1:
            collisions.append({"x6":sorted(x),"bad":bad});continue
        q=bad[0] if bad else 104
        counts["counter_reply_"+str(q)]+=1
        if q!=104:selected.add(tuple(sorted(x|{104})))
    post=Counter(); unresolved=[]
    for x,h in forced:
        for p in sorted(BOARD-x-D-{h}):
            xx=x|{p}
            if p in (41,83):
                assert tuple(sorted(xx)) in small
                post["small"]+=1;continue
            if p==104:
                post["take31" if h==31 or 31 not in xx else "owns31"]+=1;continue
            success=False
            for q in (104,41,83):
                if q not in BOARD-xx-D-{h}:continue
                needed=[]
                for u in sorted(R-{q}):
                    target=xx|{u};vo=D|(R-{u})
                    if holes(target,vo,LS)!={h}:break
                    for erased in sorted(x-F):
                        source=target-{erased}
                        if unsafe(source,vo):continue
                        if u==104:needed.append(tuple(sorted(source)))
                        break
                    else:break
                else:
                    selected.update(needed);post["counter_reply_"+str(q)]+=1;success=True;break
            if not success:unresolved.append({"x6":sorted(x),"h":h,"x7":p})
    report={"format":"MARKER114-CONDITIONAL-GEOMETRY-V1","fixed_x":sorted(F),"o5":sorted(D),
        "initial_x6_positions":sum(counts.values())+len(collisions),"initial_routes":dict(counts),
        "initial_collisions":collisions,"selected104":[list(x) for x in sorted(selected)],
        "small_interceptions":[{"x7":list(x),"kind":kind} for x,kind in sorted(small.items())],
        "small_counts":dict(Counter(small.values())),
        "forced":[{"x6":sorted(x),"hole":h} for x,h in forced],
        "postblock_routes":dict(post),"postblock_unresolved":unresolved,
        "all_sources_still_required":True,"complete_guard":False}
    out=Path(__file__).with_suffix(".json");out.write_text(json.dumps(report,indent=2,sort_keys=True)+"\n")
    print(json.dumps({k:v for k,v in report.items() if k not in ("small_interceptions","selected104")}|{
        "selected104_count":len(selected),"small_count":len(small)},sort_keys=True),flush=True)
if __name__=="__main__":main()
