"""Freshly replay every finite template and the X0-specific strengthening."""
import argparse,json,subprocess,time
from pathlib import Path
import bounds as b

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--report',type=Path,default=b.HERE/'verified_bounds.json');a=parser.parse_args()
    started=time.monotonic()
    for stem in ('strong_capacity','actual_plane_bound'):
        subprocess.run(['g++','-std=c++20','-O3','-I',str(b.ROOT/'ordinary-5x5x5'),str(b.HERE/(stem+'.cpp')),'-o',str(b.HERE/stem)],check=True,timeout=30)
    table=json.loads(subprocess.check_output([str(b.HERE/'strong_capacity'),'--table'],text=True))
    assert len(table)==4096
    raw=json.dumps(table,separators=(',',':'))+'\n';path=b.HERE/'planar_bounds.json'
    if path.exists():assert path.read_text()==raw
    else:path.write_text(raw)
    pins=b.inputs();templates=[]
    for i in range(24):
        r=json.loads(subprocess.check_output([str(b.HERE/'strong_capacity'),'--check',str(i)],text=True,timeout=30))
        assert r['template']==i and r['fresh_pass']is True;templates.append(r)
    actual=json.loads(subprocess.check_output([str(b.HERE/'actual_plane_bound')],text=True,timeout=30))
    assert actual['all_supports_at_most9_losing']is True
    census={}
    for ghost in (63,123):
        base=frozenset({0,1,4,104,ghost});before=frozenset({3,20,33,62,93,186-ghost})
        rows=[]
        for q in sorted(b.BOARD-base-before):
            totals=[b._capacity(table,before|{q},axis,base)for axis in range(3)]
            rows.append({'reply':q,'lower':totals,'axes':[axis for axis in range(3)if totals[axis]<=111]})
        census[str(ghost)]={'base_x':sorted(base),'before_o6':sorted(before),'free_after_O7':111,'minimum_required':min(min(r['lower'])for r in rows),'admissible': [r for r in rows if r['axes']],'all_replies':rows}
    assert all(census[str(g)]['admissible']==[] and census[str(g)]['minimum_required']>=112 for g in (63,123))
    assert pins==b.inputs()
    # q100/axis2/z3: the remaining row4 and column4 intersect only at fixed X123.
    targets=[{103,108,113,118},{23,48,73,98}]
    assert not targets[0]&targets[1]
    x=frozenset({0,1,4,104,123});o=frozenset({3,20,33,62,63,93,100})
    live=[line-x for line in b.lines()if not line&o and all(b.coord(p)[2]==3 for p in line)]
    assert set(map(frozenset,live))==set(map(frozenset,targets))
    targets63=[{53,58,68,73},{13,38,88,113},{23,43,83,103}]
    assert all(not a&z for i,a in enumerate(targets63)for z in targets63[:i])
    x63=frozenset({0,1,4,63,104});o63=frozenset({3,20,33,62,93,100,123})
    live63=[line-x63 for line in b.lines()if not line&o63 and all(b.coord(p)[2]==3 for p in line)]
    assert set(map(frozenset,live63))==set(map(frozenset,targets63))
    report={'format':'EARLY104-FRESH-SLICE-CAPACITY-V1','complete_capacity_check':True,'template_count':24,'templates':templates,'actual_plane_at_least10':True,'actual_plane':actual,'disjoint_actual_targets_bound':True,'ghost123_q100_axis2_z3_targets':[sorted(t)for t in targets],'ghost63_q100_axis2_z3_targets':[sorted(t)for t in targets63],'ghost123_flat_H7_excluded':True,'ghost63_flat_H7_excluded':True,'ordinary_strategy_impossibility_claimed':False,'census':census,'inputs':pins}
    encoded=json.dumps(report,sort_keys=True,indent=2)+'\n'
    if a.report.exists():assert a.report.read_text()==encoded
    else:a.report.write_text(encoded)
    print(json.dumps({'complete_capacity_check':True,'both_flat_H7_frames_excluded':True,'minimum_required':{g:census[g]['minimum_required']for g in census},'seconds':time.monotonic()-started},sort_keys=True),flush=True)
if __name__=='__main__':main()
