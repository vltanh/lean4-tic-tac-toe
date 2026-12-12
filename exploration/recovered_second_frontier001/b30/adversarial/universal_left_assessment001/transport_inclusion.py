"""Exact domain inclusion only; completed old sources remain named premises."""
from itertools import permutations,product
from math import comb
from pathlib import Path
import ast,json
import geometry as g

HERE=Path(__file__).resolve().parent


def declared(path,name):
    for node in ast.parse(path.read_text()).body:
        if isinstance(node,ast.Assign)and any(isinstance(t,ast.Name)and t.id==name for t in node.targets):
            assert isinstance(node.value,ast.Call)and isinstance(node.value.func,ast.Name)and node.value.func.id=='frozenset'
            return frozenset(ast.literal_eval(node.value.args[0]))
    raise AssertionError(name)


def main():
    motions=[]
    for rank in permutations(range(5)):
        if rank[2]!=2 or rank[0]>=rank[4]or any(rank[4-j]!=4-rank[j]for j in range(5)):continue
        for axes in permutations(range(3)):
            for flips in product((0,1),repeat=3):
                image=[]
                for p in range(125):
                    c=(p//25,p//5%5,p%5)
                    z=[rank[c[axes[j]]]for j in range(3)]
                    z=[4-z[j]if flips[j]else z[j]for j in range(3)]
                    image.append(25*z[0]+5*z[1]+z[2])
                assert len(set(image))==125
                assert {frozenset(image[p]for p in e)for e in g.L}==set(g.L)
                motions.append(image)
    assert len(motions)==192 and len({tuple(m)for m in motions})==192
    rows=[];markers=set();pins={}
    for name in ('normal_universal','normal_companion'):
        path=g.ROOT/'ordinary-5x5x5'/name/'proof.py';B,O=declared(path,'B'),declared(path,'O');pins[str(path.relative_to(g.ROOT))]=g.meta(path)
        found={}
        for m in motions:
            if frozenset(m[p]for p in O)!=g.O:continue
            base=frozenset(m[p]for p in B);extra=base-g.B
            assert len(extra)==1
            marker,=extra;markers.add(marker)
            found.setdefault(tuple(sorted(base)),[]).append(m)
        for base,images in sorted(found.items()):
            rows.append({'source':name,'mapped_base':list(base),'extra_marker':next(iter(set(base)-g.B)),
                         'motion_count':len(images),'motion':images[0]})
    assert markers=={30,34,121,123}
    wins=set()
    for e in g.LIVE:
        need=e-g.B
        if len(need)==5:wins.add(g.bits(g.B|need))
        else:wins.update(g.bits(g.B|need|{p})for p in g.VARIABLES-need)
    old=json.loads((HERE/'geometry.json').read_text())
    doubles=[frozenset(r['x8'])for r in old['double_four_states']]
    assert all(not x&markers for x in doubles)
    bad=sum(bool(set(g.cells(x))&markers)for x in wins)
    raw=comb(115,5)-comb(111,5);assert raw==25311441 and bad==48
    report={'geometry_only':True,'source_archives_replayed':False,
        'completed_old_sources_are_explicit_premises':True,'new_source_claim':False,
        'motions_checked':192,'same_O_source_images':rows,'extra_marker_union':sorted(markers),
        'raw_union':raw,'winning_union':bad,'double_four_union':0,'safe_union':raw-bad,
        'remaining_target':153474966-(raw-bad),
        'proof_inputs':{**pins,**{str(p.relative_to(g.ROOT)):g.meta(p)for p in (Path(__file__),HERE/'geometry.py',HERE/'geometry.json')}}}
    path=HERE/'transport_inclusion.json';assert not path.exists();path.write_bytes(g.encoded(report))
    print(json.dumps({k:v for k,v in report.items()if k not in ('proof_inputs','same_O_source_images')},sort_keys=True),flush=True)


if __name__=='__main__':main()
