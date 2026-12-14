"""Fresh complete replay and actual responses for double interception.

All C(115,3) positions X7 >= {1,4,93,120}, O6={0,31,33,62,91,124}
receive a permanent O7 defense. Archive entries are proof instructions:
local games, geometry, and actual-position matchings are recomputed.
"""
from collections import Counter
from functools import cache
from itertools import combinations
from math import comb
from pathlib import Path
import argparse,gzip,hashlib,json,resource,struct,subprocess,tempfile,time

from opening_transport_double import (
    BOARD,LINES,BASE_X,BASE_O,defender,geometry,reply_after_x,unique_object,
)

HERE=Path(__file__).resolve().parent
STEM='global_quiet_double_complete'
DATA=HERE/(STEM+'.json.gz')
COVERAGE=HERE/(STEM+'.coverage.gz')
MANIFEST=HERE/(STEM+'.manifest.json')
FORMAT='five-cube-double-complete-v1'
VARIABLES=tuple(sorted(BOARD-BASE_X-BASE_O))
RANK={p:i for i,p in enumerate(VARIABLES)}
TOTAL=comb(115,3)


def reject_constant(value):
    raise ValueError('Non-finite JSON value: '+value)


def read_json(path,compressed=False,limit=16<<20):
    opener=gzip.open if compressed else open
    with opener(path,'rt',encoding='utf-8') as source:
        contents=source.read(limit+1)
    assert len(contents)<=limit
    return json.loads(contents,object_pairs_hook=unique_object,parse_constant=reject_constant)


def point_list(raw,minimum=0,maximum=125):
    assert isinstance(raw,list) and minimum<=len(raw)<=maximum
    assert all(type(p) is int and p in BOARD for p in raw)
    assert len(raw)==len(set(raw))
    return frozenset(raw)


def load():
    manifest=read_json(MANIFEST)
    assert set(manifest)=={'format','base_x','base_o','total','rows','slice_rows','literal_rows','files'}
    assert manifest['format']==FORMAT
    assert manifest['base_x']==sorted(BASE_X) and manifest['base_o']==sorted(BASE_O)
    assert type(manifest['total']) is int and manifest['total']==TOTAL
    assert set(manifest['files'])=={DATA.name,COVERAGE.name}
    for path in (DATA,COVERAGE):
        assert hashlib.sha256(path.read_bytes()).hexdigest()==manifest['files'][path.name]
    data=read_json(DATA,True)
    assert set(data)=={'format','base_x','base_o','rows'}
    assert data['format']==FORMAT and data['base_x']==sorted(BASE_X) and data['base_o']==sorted(BASE_O)
    rows=data['rows'];assert isinstance(rows,list) and 0<len(rows)<=10000
    assert type(manifest['rows']) is int and len(rows)==manifest['rows']
    counts=Counter()
    for row in rows:
        assert isinstance(row,list) and len(row) in (3,4)
        kind,q=row[:2]
        assert type(kind) is int and kind in (0,1)
        assert type(q) is int and q in BOARD-BASE_X-BASE_O
        counts[kind]+=1
        if kind==0:
            assert len(row)==4
            _,_,axis,masks=row
            assert type(axis) is int and axis in range(3)
            assert isinstance(masks,list) and len(masks)==5
            assert all(type(m) is int and 0<=m<1<<25 for m in masks)
        else:
            assert len(row)==3 and isinstance(row[2],list) and 0<len(row[2])<=63
            for component in row[2]:
                assert isinstance(component,list) and 0<len(component)<=109
                targets=[point_list(t,2,5) for t in component]
                assert len(targets)==len(set(targets))
    assert counts=={0:manifest['slice_rows'],1:manifest['literal_rows']}
    with gzip.open(COVERAGE,'rb') as source:
        coverage=source.read(4*TOTAL+1)
    assert len(coverage)==4*TOTAL
    return rows,coverage,manifest


def position(x7):
    x=frozenset(x7)
    assert len(x)==7 and all(type(p) is int and p in BOARD for p in x)
    assert BASE_X<=x and not x&BASE_O
    assert not any(line<=x for line in LINES)
    return x


def index(x):
    a,b,c=sorted(RANK[p] for p in x-BASE_X)
    return a+comb(b,2)+comb(c,3)


def local_game(targets):
    points=sorted({p for t in targets for p in t});rank={p:i for i,p in enumerate(points)}
    masks=tuple(sorted({sum(1<<rank[p] for p in t) for t in targets}))
    assert defender(masks), 'A fresh literal local game has no defense.'
    if defender.cache_info().currsize>500000: defender.cache_clear()
    return len(points)


def slice_parts(row):
    _,q,axis,masks=row
    others=[a for a in range(3) if a!=axis]
    def xyz(p):return p//25,p//5%5,p%5
    support={p for p in BOARD if masks[xyz(p)[axis]] >>
             (5*xyz(p)[others[0]]+xyz(p)[others[1]])&1}
    o=BASE_O|{q}
    assert not support&(BASE_X|o)
    groups=[[] for _ in range(5)];crossing=[]
    for line in LINES:
        if line&o:continue
        layers={xyz(p)[axis] for p in line}
        if len(layers)==1:
            target=frozenset(line&support)
            assert len(target)>=2
            groups[next(iter(layers))].append(target)
        else:crossing.append(line)
    return support,[tuple(sorted(set(g),key=lambda t:tuple(sorted(t)))) for g in groups if g],crossing


def literal_parts(row):
    _,q,raw=row;o=BASE_O|{q};used=set();targets=[];groups=[]
    for component in raw:
        edges=tuple(point_list(t,2,5) for t in component)
        assert len(edges)==len(set(edges))
        support=set().union(*edges)
        assert not support&(BASE_X|o|used)
        assert all(sum(t<=l for l in LINES)==1 for t in edges)
        used|=support;targets.extend(edges);groups.append(edges)
    assert all(line&o or any(t<=line for t in targets) for line in LINES)
    return used,groups,[]


def parts(row):
    return slice_parts(row) if row[0]==0 else literal_parts(row)


def validate_rows(rows):
    seen=set();largest=0
    for row in rows:
        _,groups,_=parts(row)
        for group in groups:
            points=sorted({p for t in group for p in t});rank={p:i for i,p in enumerate(points)}
            key=tuple(sorted(sum(1<<rank[p] for p in t) for t in group))
            if key not in seen:
                local_game(group);seen.add(key)
            largest=max(largest,len(points))
    return {'fresh_local_games':len(seen),'maximum_local_cells':largest}


def reserved_pairs(crossing,spare):
    slots=[tuple(sorted(line&spare)) for line in crossing for _ in (0,1)]
    owner={}
    def augment(slot,seen):
        for p in slots[slot]:
            if p in seen:continue
            seen.add(p)
            if p not in owner or augment(owner[p],seen):
                owner[p]=slot;return True
        return False
    assert all(augment(slot,set()) for slot in range(len(slots)))
    inverse={slot:p for p,slot in owner.items()}
    assert set(inverse)==set(range(len(slots)))
    result=[]
    for i,line in enumerate(crossing):
        pair={inverse[2*i],inverse[2*i+1]}
        assert len(pair)==2 and pair<=line&spare
        result.append(pair)
    assert sum(map(len,result))==len(set().union(*result)) if result else True
    return result


def check_state(x,o,components):
    x,o=frozenset(x),frozenset(o)
    assert not x&o and x|o<=BOARD and not any(line<=x for line in LINES)
    used=set();targets=[]
    for component in components:
        edges=[frozenset(t) for t in component]
        assert edges and all(len(t)>=2 for t in edges)
        support=set().union(*edges)
        assert support<=BOARD and not support&(x|o|used)
        local_game(edges);used|=support;targets.extend(edges)
    assert all(line&o or any(t<=line for t in targets) for line in LINES)


class Family:
    def __init__(self):
        self.rows,self.coverage,self.manifest=load()

    def respond(self,x7):
        x=position(x7)
        token,=struct.unpack_from('<I',self.coverage,4*index(x))
        assert 1<=token<=len(self.rows)
        row=self.rows[token-1];q=row[1];o=BASE_O|{q}
        assert q in BOARD-x-BASE_O
        support,groups,crossing=parts(row)
        assert not support&x
        for group in groups:local_game(group)
        pairs=reserved_pairs(crossing,BOARD-x-o-support)
        components=[[sorted(t) for t in group] for group in groups]+[[sorted(pair)] for pair in pairs]
        check_state(x,o,components)
        holes={next(iter(line-x)) for line in LINES if not line&BASE_O and len(line&x)==4}
        assert not holes or holes=={q}
        return {'kind':'permanent','reply':q,'x':sorted(x),'o':sorted(o),'components':components}


@cache
def family():return Family()


def respond(x7):return family().respond(x7)


def advance(state,xp):
    """Actual ordinary-game continuation, including real wins and full draws."""
    assert state['kind']=='permanent'
    x,o=frozenset(state['x']),frozenset(state['o'])
    assert len(x)==len(o) and type(xp) is int and xp in BOARD-x-o
    assert not any(line<=x or line<=o for line in LINES)
    xx=x|{xp};reply=reply_after_x(xx,o,state['components'])
    if reply is None:
        assert xx|o==BOARD and not any(line<=xx for line in LINES)
        return {'kind':'DRAW','reply':None,'x':sorted(xx),'o':sorted(o),'components':[]}
    assert reply in BOARD-xx-o
    oo=o|{reply};remaining=[]
    for component in state['components']:
        targets={tuple(sorted(set(t)-xx)) for t in component if not set(t)&oo}
        if targets:remaining.append([list(t) for t in sorted(targets)])
    check_state(xx,oo,remaining)
    kind='OWIN' if any(line<=oo for line in LINES) else 'permanent'
    return {'kind':kind,'reply':reply,'x':sorted(xx),'o':sorted(oo),'components':remaining}


def native_input(rows):
    out=[f'GLOBAL-QUIET-DOUBLE-V1 {len(rows)} {TOTAL}']
    for row in rows:
        if row[0]==0:
            out.append(' '.join(map(str,[0,row[1],row[2],*row[3]])))
        else:
            out.append(f'1 {row[1]} {len(row[2])}')
            for group in row[2]:
                out.append(str(len(group)))
                out.extend(' '.join(map(str,[len(t),*t])) for t in group)
    return '\n'.join(out)+'\n'


def verify(compiler='c++'):
    started=time.monotonic();geometry()
    rows,coverage,manifest=load()
    local=validate_rows(rows)
    with tempfile.TemporaryDirectory(prefix='fivecube-double-complete-') as temporary:
        folder=Path(temporary);source=HERE/(STEM+'.cpp');binary=folder/'check'
        text=folder/'rows.txt';tokens=folder/'coverage.bin'
        text.write_text(native_input(rows));tokens.write_bytes(coverage)
        subprocess.run([compiler,'-std=c++20','-O2',str(source),'-o',str(binary)],check=True,
                       capture_output=True,text=True)
        result=subprocess.run([str(binary),str(text),str(tokens)],check=True,
                              capture_output=True,text=True)
        checked=json.loads(result.stdout)
    assert checked['actual_positions']==TOTAL and checked['forced_roots']==56
    assert checked['quiet_roots']==TOTAL-56 and checked['used_rows']==len(rows)
    instance=Family();_,_,forced=geometry();probes=[x for x,h in sorted(forced,key=lambda r:tuple(sorted(r[0])))]
    quiet=[]
    for triple in combinations(VARIABLES,3):
        x=BASE_X|set(triple)
        if all(len(line&x)<4 for line in LINES if not line&BASE_O):quiet.append(x)
        if len(quiet)==12:break
    probes.extend(quiet);next_replies=0
    for x in probes:
        plan=instance.respond(x)
        for xp in sorted(BOARD-set(plan['x'])-set(plan['o']))[:2]:
            child=advance(plan,xp)
            assert len(child['x'])==len(child['o'])==8
            next_replies+=1
    return {**checked,**local,'slice_rows':manifest['slice_rows'],
            'literal_rows':manifest['literal_rows'],'actual_root_probes':len(probes),
            'actual_next_replies':next_replies,'permanent_defense_after_o7':True,
            'missing_roots':0,'empty_board_solution_claimed':False,
            'seconds':round(time.monotonic()-started,3)}


if __name__=='__main__':
    if not __debug__:raise SystemExit('Run with Python assertions enabled.')
    soft,hard=resource.getrlimit(resource.RLIMIT_AS)
    bound=512<<20
    if soft!=resource.RLIM_INFINITY:bound=min(bound,soft)
    resource.setrlimit(resource.RLIMIT_AS,(bound,hard))
    parser=argparse.ArgumentParser();parser.add_argument('--compiler',default='c++')
    parser.add_argument('--report',type=Path);args=parser.parse_args()
    report=verify(args.compiler);text=json.dumps(report,indent=2)+'\n'
    if args.report:args.report.write_text(text)
    print(text,end='')
